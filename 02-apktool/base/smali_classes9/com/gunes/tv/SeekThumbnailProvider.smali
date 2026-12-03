.class public final Lcom/gunes/tv/SeekThumbnailProvider;
.super Ljava/lang/Object;
.source "SeekThumbnailProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SeekThumbnailProvider$Companion;,
        Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;,
        Lcom/gunes/tv/SeekThumbnailProvider$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSeekThumbnailProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SeekThumbnailProvider.kt\ncom/gunes/tv/SeekThumbnailProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,1890:1\n295#2,2:1891\n2423#2,14:1901\n1#3:1893\n504#4,7:1894\n*S KotlinDebug\n*F\n+ 1 SeekThumbnailProvider.kt\ncom/gunes/tv/SeekThumbnailProvider\n*L\n332#1:1891,2\n1722#1:1901,14\n634#1:1894,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00d7\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0008\u0003\n\u0002\u0010#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0008\u0013\n\u0002\u0018\u0002\n\u0002\u00081\n\u0002\u0018\u0002\n\u0002\u0008#\n\u0002\u0018\u0002\n\u0002\u0008\t*\u0001M\u0008\u0007\u0018\u0000 \u00bd\u00012\u00020\u0001:\u0004\u00bd\u0001\u00be\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0008\u0010Q\u001a\u00020\u001aH\u0002J,\u0010R\u001a\u00020\u000c2\u0008\u0010S\u001a\u0004\u0018\u00010$2\u001a\u0010T\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\'\u0012\u0004\u0012\u00020\'0&\u0018\u00010\u000bJ\u000e\u0010U\u001a\u00020\u000c2\u0006\u0010V\u001a\u00020\'J\u0006\u0010W\u001a\u00020\u000cJ\u0010\u0010X\u001a\u00020\u000c2\u0008\u0010Y\u001a\u0004\u0018\u000106JD\u0010Z\u001a\u00020\u000c2\u0006\u0010[\u001a\u00020\u00132\u0006\u0010\\\u001a\u0002032\u0014\u0010]\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u001e2\u0006\u0010^\u001a\u00020\u001a2\u000e\u0008\u0002\u0010_\u001a\u0008\u0012\u0004\u0012\u00020`0\u0017J\u000e\u0010a\u001a\u00020\u000c2\u0006\u0010b\u001a\u00020\'J\u0010\u0010c\u001a\u00020\u000c2\u0006\u0010V\u001a\u00020\'H\u0002J\u0010\u0010d\u001a\u00020\'2\u0006\u0010e\u001a\u00020\'H\u0002J\u0008\u0010f\u001a\u00020\u000cH\u0002J\u000e\u0010g\u001a\u00020\u000c2\u0006\u0010e\u001a\u00020\'J\u0006\u0010h\u001a\u00020\u001aJ\u0006\u0010i\u001a\u00020\u001aJ\u0006\u0010j\u001a\u00020\u001aJ\u0008\u0010k\u001a\u00020\u001aH\u0002J\u0010\u0010l\u001a\u00020\u001a2\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0010\u0010n\u001a\u00020\u001a2\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0008\u0010o\u001a\u00020\u001aH\u0002J\u0010\u0010p\u001a\u0004\u0018\u00010\u00142\u0006\u0010e\u001a\u00020\'J&\u0010q\u001a\u00020\u000c2\u0006\u0010r\u001a\u00020\u00132\u0016\u0008\u0002\u0010]\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u001eJ\u001c\u0010s\u001a\u00020\u000c2\u0014\u0010]\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u001eJ\u000e\u0010t\u001a\u00020\u000c2\u0006\u0010u\u001a\u00020\u0013J\u000e\u0010v\u001a\u00020\u000c2\u0006\u0010w\u001a\u00020\u0013J$\u0010x\u001a\u00020\u000c2\u0006\u0010e\u001a\u00020\'2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\u000c0FJ.\u0010x\u001a\u00020\u000c2\u0006\u0010e\u001a\u00020\'2\u0008\u0008\u0002\u0010z\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\u000c0FJ.\u0010{\u001a\u00020\u000c2\u0006\u0010e\u001a\u00020\'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\u000c0FH\u0002J\u0018\u0010}\u001a\u00020\u000c2\u0006\u0010~\u001a\u00020D2\u0006\u0010|\u001a\u00020DH\u0002J.\u0010\u007f\u001a\u00020\u000c2\u0006\u0010e\u001a\u00020\'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\u000c0FH\u0002J\u001a\u0010\u0080\u0001\u001a\u00020\u000c2\u0007\u0010\u0081\u0001\u001a\u00020\u00182\u0006\u0010|\u001a\u00020DH\u0002J/\u0010\u0082\u0001\u001a\u00020\u000c2\u0006\u0010e\u001a\u00020\'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\u000c0FH\u0002J8\u0010\u0083\u0001\u001a\u00020\u000c2\u0006\u0010m\u001a\u00020\u00132\u0007\u0010\u0084\u0001\u001a\u00020\'2\u0006\u0010|\u001a\u00020D2\u0014\u0010y\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\u000c0FH\u0002J\"\u0010\u0085\u0001\u001a\u00020\u000c2\u0006\u0010m\u001a\u00020\u00132\u0007\u0010\u0086\u0001\u001a\u00020\'2\u0006\u0010|\u001a\u00020DH\u0002J\u001b\u0010\u0087\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\u0006\u0010e\u001a\u00020\'H\u0002J\u0013\u0010\u0088\u0001\u001a\u0004\u0018\u00010,2\u0006\u0010m\u001a\u00020\u0013H\u0002J\t\u0010\u0089\u0001\u001a\u00020\u000cH\u0002J#\u0010\u008a\u0001\u001a\u00020\u000c2\u0007\u0010\u008b\u0001\u001a\u00020\'2\u0006\u0010|\u001a\u00020D2\u0007\u0010\u008c\u0001\u001a\u00020\u001aH\u0002J\u001f\u0010\u008d\u0001\u001a\u0004\u0018\u00010\u00142\u0007\u0010\u008e\u0001\u001a\u00020\'2\t\u0008\u0002\u0010\u008f\u0001\u001a\u00020\'H\u0002J\t\u0010\u0090\u0001\u001a\u00020\u001aH\u0002J.\u0010\u0091\u0001\u001a\u00030\u0092\u00012\u0006\u0010m\u001a\u00020\u00132\u0006\u0010\\\u001a\u0002032\u0012\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00130\u001eH\u0002J\u0012\u0010\u0093\u0001\u001a\u00020\u000c2\u0007\u0010\u0094\u0001\u001a\u00020\u001aH\u0002J\u001b\u0010\u0095\u0001\u001a\u00020\u000c2\u0007\u0010\u0084\u0001\u001a\u00020\'2\u0007\u0010\u0094\u0001\u001a\u00020\u001aH\u0002J\t\u0010\u0096\u0001\u001a\u00020\u000cH\u0002J\t\u0010\u0097\u0001\u001a\u00020\u000cH\u0002J\u0012\u0010\u0098\u0001\u001a\u00020\u001a2\u0007\u0010\u0099\u0001\u001a\u00020\u0014H\u0002J\t\u0010\u009a\u0001\u001a\u00020\u000cH\u0002J\u0007\u0010\u009b\u0001\u001a\u00020\u000cJ\u0018\u0010\u009c\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u00172\u0007\u0010\u009d\u0001\u001a\u00020\u0013H\u0002J!\u0010\u009e\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u00172\u0007\u0010\u009d\u0001\u001a\u00020\u00132\u0007\u0010\u009f\u0001\u001a\u00020\u0013H\u0002J&\u0010\u00a0\u0001\u001a\u0004\u0018\u00010\u00182\u0007\u0010\u00a1\u0001\u001a\u00020\u00132\u0007\u0010\u00a2\u0001\u001a\u00020\'2\u0007\u0010\u00a3\u0001\u001a\u00020\'H\u0002J\u0011\u0010\u00a4\u0001\u001a\u00020\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u001a\u0010\u00a5\u0001\u001a\u00020\u00132\u0006\u0010m\u001a\u00020\u00132\u0007\u0010\u00a6\u0001\u001a\u00020\u0013H\u0002J\u0012\u0010\u00a7\u0001\u001a\u00020\'2\u0007\u0010\u00a8\u0001\u001a\u00020\u0013H\u0002J\u0013\u0010\u00a9\u0001\u001a\u0004\u0018\u00010\u00182\u0006\u0010e\u001a\u00020\'H\u0002J\u001d\u0010\u00aa\u0001\u001a\u0004\u0018\u00010\u00132\u0007\u0010\u00ab\u0001\u001a\u00020\u00132\u0007\u0010\u00ac\u0001\u001a\u00020\u0013H\u0002J\u001e\u0010\u00ad\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\t\u0008\u0002\u0010\u00ae\u0001\u001a\u00020DH\u0002J\u001c\u0010\u00af\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\u0007\u0010\u00ae\u0001\u001a\u00020DH\u0002J\u001c\u0010\u00b0\u0001\u001a\u0004\u0018\u00010\u00142\u0006\u0010m\u001a\u00020\u00132\u0007\u0010\u00ae\u0001\u001a\u00020DH\u0002J\u0013\u0010\u00b1\u0001\u001a\u0004\u0018\u00010\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0013\u0010\u00b2\u0001\u001a\u0004\u0018\u00010\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0013\u0010\u00b3\u0001\u001a\u0004\u0018\u00010\u00132\u0006\u0010m\u001a\u00020\u0013H\u0002J\u0013\u0010\u00b4\u0001\u001a\u00020\u000c2\u0008\u0010\u00b5\u0001\u001a\u00030\u00b6\u0001H\u0002J8\u0010\u00b7\u0001\u001a\u0004\u0018\u00010\u00142\u0007\u0010\u00b8\u0001\u001a\u00020\u00142\u0007\u0010\u00b9\u0001\u001a\u00020D2\u0007\u0010\u00ba\u0001\u001a\u00020D2\u0007\u0010\u00bb\u0001\u001a\u00020D2\u0007\u0010\u00bc\u0001\u001a\u00020DH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00140\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00140\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00130\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u00130\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010%\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\'\u0012\u0004\u0012\u00020\'0&\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u000200X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u000106X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00107\u001a\u0004\u0018\u000108X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010<\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010=R\u000e\u0010>\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010@\u001a\u0004\u0018\u00010\'X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010=R\u0014\u0010A\u001a\u0008\u0012\u0004\u0012\u00020\'0BX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010E\u001a\u0012\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0012\u0004\u0012\u00020\u000c\u0018\u00010FX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u00020\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010H\u001a\u00060Ij\u0002`JX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010K\u001a\u00060Ij\u0002`JX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010L\u001a\u00020MX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010NR\u0012\u0010O\u001a\u00060Ij\u0002`JX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010P\u001a\u00060Ij\u0002`JX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00bf\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/SeekThumbnailProvider;",
        "",
        "context",
        "Landroid/content/Context;",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "dataSourceFactory",
        "Landroidx/media3/datasource/DataSource$Factory;",
        "<init>",
        "(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/datasource/DataSource$Factory;)V",
        "onLiveTextureFrameRendered",
        "Lkotlin/Function0;",
        "",
        "getOnLiveTextureFrameRendered",
        "()Lkotlin/jvm/functions/Function0;",
        "setOnLiveTextureFrameRendered",
        "(Lkotlin/jvm/functions/Function0;)V",
        "frameCache",
        "Landroid/util/LruCache;",
        "",
        "Landroid/graphics/Bitmap;",
        "spriteSheetCache",
        "thumbnailCues",
        "",
        "Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;",
        "isVttLoaded",
        "",
        "isVttLoading",
        "vttBaseUrl",
        "requestHeaders",
        "",
        "thumbnailBaseUrl",
        "thumbnailUrlPattern",
        "activeDownloads",
        "",
        "mainPlayerView",
        "Landroidx/media3/ui/PlayerView;",
        "mainPlayerPositionSupplier",
        "Lkotlin/Pair;",
        "",
        "isPixelCopyInFlight",
        "localRetrieverDispatcher",
        "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
        "localMetadataRetriever",
        "Landroid/media/MediaMetadataRetriever;",
        "localRetrieverInitializedUrl",
        "isLocalRetrieverFailed",
        "mainHandler",
        "Landroid/os/Handler;",
        "currentMediaUrl",
        "currentMediaFormat",
        "Lcom/gunes/tv/MediaSourceType;",
        "isLiveStream",
        "previewTextureView",
        "Landroid/view/TextureView;",
        "previewPlayer",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "isExtractorPrepared",
        "isExtractorTimelineReady",
        "isExtractorFailed",
        "activeSeekBucketMs",
        "Ljava/lang/Long;",
        "isActiveSeekPrefetch",
        "hasCurrentSeekDispatchedFrame",
        "queuedSeekBucketMs",
        "prefetchQueueBuckets",
        "Lkotlin/collections/ArrayDeque;",
        "lastSeekDirection",
        "",
        "latestExtractorCallback",
        "Lkotlin/Function1;",
        "pendingPreWarmPositionMs",
        "preWarmRunnable",
        "Ljava/lang/Runnable;",
        "Lkotlinx/coroutines/Runnable;",
        "captureFrameRunnable",
        "backgroundSpiderRunnable",
        "com/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1",
        "Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;",
        "extractorSeekTimeoutRunnable",
        "idleReleaseExtractorRunnable",
        "isConstrainedMemoryDevice",
        "bindMainPlayerSource",
        "playerView",
        "positionSupplier",
        "onSeekSessionStarted",
        "startPositionMs",
        "onSeekSessionEnded",
        "bindPreviewTextureView",
        "textureView",
        "prepareForMedia",
        "mediaUrl",
        "format",
        "headers",
        "isLive",
        "externalSubtitles",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
        "schedulePreWarm",
        "currentPositionMs",
        "performPreWarm",
        "quantizeExtractorBucketMs",
        "positionMs",
        "runBackgroundSpiderTick",
        "captureMainPlayerSurfaceSnapshot",
        "canProvidePreview",
        "isUsingLiveTextureExtractor",
        "isAvailable",
        "isServerThumbnailAvailable",
        "isLocalFileMedia",
        "url",
        "shouldUseFastLocalMetadataRetriever",
        "canUseLocalFrameExtractor",
        "getImmediateCachedOrNearestBitmap",
        "setThumbnailPattern",
        "baseUrl",
        "setRequestHeaders",
        "loadThumbnailTrack",
        "trackUrl",
        "loadFromMasterPlaylist",
        "masterPlaylistUrl",
        "requestThumbnail",
        "callback",
        "seekDirection",
        "requestThumbnailByPattern",
        "direction",
        "prefetchPatternIndices",
        "centerIndex",
        "requestThumbnailByVtt",
        "prefetchVttCueAndNeighbors",
        "currentCue",
        "requestThumbnailByLocalExtractor",
        "requestThumbnailByLocalMetadataRetriever",
        "bucketMs",
        "prefetchLocalRetrieverBuckets",
        "centerBucketMs",
        "extractFrameWithMetadataRetriever",
        "ensureLocalMetadataRetriever",
        "releaseLocalRetriever",
        "enqueueLookaheadBuckets",
        "baseBucketMs",
        "includeBase",
        "findNearestCachedExtractorBitmap",
        "targetBucketMs",
        "maxDistanceMs",
        "ensureLocalExtractorInitialized",
        "buildExtractorMediaSource",
        "Landroidx/media3/exoplayer/source/MediaSource;",
        "scheduleExtractorTimeout",
        "isPrefetch",
        "performExtractorSeek",
        "captureCurrentExtractorFrame",
        "processNextQueuedExtractorSeek",
        "isBitmapNonEmpty",
        "bmp",
        "releaseExtractorOnly",
        "release",
        "parseWebVTT",
        "content",
        "parseHlsImagePlaylist",
        "playlistUrl",
        "parseImageUrl",
        "urlLine",
        "startMs",
        "endMs",
        "resolveUrl",
        "resolveUrlWithBase",
        "baseUrlStr",
        "parseVttTimestamp",
        "timestamp",
        "findCueForPosition",
        "findThumbnailTrackUrl",
        "playlistContent",
        "masterUrl",
        "downloadBitmap",
        "sampleSize",
        "downloadBitmapViaCronet",
        "downloadBitmapViaHttp",
        "downloadText",
        "downloadTextViaDataSource",
        "downloadTextViaHttp",
        "applyRequestHeaders",
        "connection",
        "Ljava/net/HttpURLConnection;",
        "cropSpriteSheet",
        "src",
        "x",
        "y",
        "w",
        "h",
        "Companion",
        "ThumbnailCue",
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
.field public static final $stable:I

.field private static final BACKGROUND_SPIDER_INITIAL_DELAY_MS:J = 0x1770L

.field private static final BACKGROUND_SPIDER_INTERVAL_MS:J = 0x9c4L

.field public static final Companion:Lcom/gunes/tv/SeekThumbnailProvider$Companion;

.field private static final DOWNLOAD_TIMEOUT_MS:I = 0xbb8

.field private static final EXTRACTOR_BITMAP_HEIGHT:I = 0x90

.field private static final EXTRACTOR_BITMAP_WIDTH:I = 0x100

.field private static final EXTRACTOR_BUCKET_MS:J = 0x1388L

.field private static final EXTRACTOR_IDLE_RELEASE_MS:J = 0x2ee0L

.field private static final EXTRACTOR_PREFETCH_TIMEOUT_MS:J = 0x960L

.field private static final EXTRACTOR_USER_SEEK_TIMEOUT_MS:J = 0x1068L

.field private static final FRAME_CACHE_SIZE:I = 0xa0

.field private static final PREWARM_DELAY_MS:J = 0x384L

.field private static final SPRITE_CACHE_SIZE:I = 0x8

.field private static final TAG:Ljava/lang/String; = "SeekThumbnail"

.field private static final THUMBNAIL_INTERVAL_SEC:I = 0x3

.field private static final VTT_DOWNLOAD_TIMEOUT_MS:I = 0x1388


# instance fields
.field private final activeDownloads:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private activeSeekBucketMs:Ljava/lang/Long;

.field private final backgroundSpiderRunnable:Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;

.field private final captureFrameRunnable:Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private currentMediaFormat:Lcom/gunes/tv/MediaSourceType;

.field private currentMediaUrl:Ljava/lang/String;

.field private final dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

.field private final extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

.field private final frameCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile hasCurrentSeekDispatchedFrame:Z

.field private final idleReleaseExtractorRunnable:Ljava/lang/Runnable;

.field private isActiveSeekPrefetch:Z

.field private isExtractorFailed:Z

.field private isExtractorPrepared:Z

.field private isExtractorTimelineReady:Z

.field private isLiveStream:Z

.field private isLocalRetrieverFailed:Z

.field private isPixelCopyInFlight:Z

.field private isVttLoaded:Z

.field private isVttLoading:Z

.field private lastSeekDirection:I

.field private latestExtractorCallback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private localMetadataRetriever:Landroid/media/MediaMetadataRetriever;

.field private final localRetrieverDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private localRetrieverInitializedUrl:Ljava/lang/String;

.field private final mainHandler:Landroid/os/Handler;

.field private mainPlayerPositionSupplier:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field private mainPlayerView:Landroidx/media3/ui/PlayerView;

.field private onLiveTextureFrameRendered:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private pendingPreWarmPositionMs:J

.field private final preWarmRunnable:Ljava/lang/Runnable;

.field private final prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/collections/ArrayDeque<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

.field private previewTextureView:Landroid/view/TextureView;

.field private queuedSeekBucketMs:Ljava/lang/Long;

.field private requestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final spriteSheetCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private thumbnailBaseUrl:Ljava/lang/String;

.field private thumbnailCues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;",
            ">;"
        }
    .end annotation
.end field

.field private thumbnailUrlPattern:Ljava/lang/String;

.field private vttBaseUrl:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$6KqhklgNRWT-5-IjD9jWj2HDk24(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;Ljava/lang/String;JJI)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SeekThumbnailProvider;->captureMainPlayerSurfaceSnapshot$lambda$2(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;Ljava/lang/String;JJI)V

    return-void
.end method

.method public static synthetic $r8$lambda$8Dl4xAHS_ggaXXEbM_BABjv0bRE(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->preWarmRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HHPIkXx3ztcMU1SBuW6k5pfpJJs(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->captureFrameRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XqF2gWEFSA2HooCKhyv72G29cPw(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverDispatcher$lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XucvKqyOQlE6yqh83oidNeALwDk(Lkotlin/jvm/functions/Function2;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->applyRequestHeaders$lambda$0(Lkotlin/jvm/functions/Function2;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jgHx889s3VWzzyKVhFNFFIc9gTs(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ldS-Le5RURIu7T6mfkMIiabKEC0(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mNV9GemyToA-1iWZQkQg8XA0Vok(Lcom/gunes/tv/SeekThumbnailProvider;JJLandroidx/media3/common/Format;Landroid/media/MediaFormat;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/SeekThumbnailProvider;->ensureLocalExtractorInitialized$lambda$2(Lcom/gunes/tv/SeekThumbnailProvider;JJLandroidx/media3/common/Format;Landroid/media/MediaFormat;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/SeekThumbnailProvider;->Companion:Lcom/gunes/tv/SeekThumbnailProvider$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SeekThumbnailProvider;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/datasource/DataSource$Factory;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "scope"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    .line 77
    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 78
    iput-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

    .line 112
    new-instance p1, Landroid/util/LruCache;

    const/16 p2, 0xa0

    invoke-direct {p1, p2}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    .line 113
    new-instance p1, Landroid/util/LruCache;

    const/16 p2, 0x8

    invoke-direct {p1, p2}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->spriteSheetCache:Landroid/util/LruCache;

    .line 129
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    .line 132
    const-string p1, ""

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->vttBaseUrl:Ljava/lang/String;

    .line 133
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->requestHeaders:Ljava/util/Map;

    .line 139
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast p1, Ljava/util/Set;

    invoke-static {p1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    const-string/jumbo p2, "synchronizedSet(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    .line 147
    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    const-string p2, "newSingleThreadExecutor(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    invoke-static {p1}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    .line 155
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    .line 157
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->UNKNOWN:Lcom/gunes/tv/MediaSourceType;

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaFormat:Lcom/gunes/tv/MediaSourceType;

    const/4 p1, 0x1

    .line 158
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    .line 171
    new-instance p2, Lkotlin/collections/ArrayDeque;

    invoke-direct {p2}, Lkotlin/collections/ArrayDeque;-><init>()V

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    .line 172
    iput p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->lastSeekDirection:I

    .line 176
    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->preWarmRunnable:Ljava/lang/Runnable;

    .line 180
    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->captureFrameRunnable:Ljava/lang/Runnable;

    .line 184
    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->backgroundSpiderRunnable:Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;

    .line 197
    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    .line 208
    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;)V

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/datasource/DataSource$Factory;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 75
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SeekThumbnailProvider;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/datasource/DataSource$Factory;)V

    return-void
.end method

.method public static final synthetic access$captureCurrentExtractorFrame(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->captureCurrentExtractorFrame()V

    return-void
.end method

.method public static final synthetic access$cropSpriteSheet(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    .locals 0

    .line 74
    invoke-direct/range {p0 .. p5}, Lcom/gunes/tv/SeekThumbnailProvider;->cropSpriteSheet(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$downloadText(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$extractFrameWithMetadataRetriever(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;J)Landroid/graphics/Bitmap;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->extractFrameWithMetadataRetriever(Ljava/lang/String;J)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$findThumbnailTrackUrl(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->findThumbnailTrackUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    return-object p0
.end method

.method public static final synthetic access$getActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Long;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    return-object p0
.end method

.method public static final synthetic access$getCaptureFrameRunnable$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Runnable;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->captureFrameRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getCurrentMediaUrl$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getExtractorSeekTimeoutRunnable$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/Runnable;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getFrameCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    return-object p0
.end method

.method public static final synthetic access$getHasCurrentSeekDispatchedFrame$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->hasCurrentSeekDispatchedFrame:Z

    return p0
.end method

.method public static final synthetic access$getLatestExtractorCallback$p(Lcom/gunes/tv/SeekThumbnailProvider;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->latestExtractorCallback:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getMainHandler$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/os/Handler;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getPrefetchQueueBuckets$p(Lcom/gunes/tv/SeekThumbnailProvider;)Lkotlin/collections/ArrayDeque;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    return-object p0
.end method

.method public static final synthetic access$getPreviewPlayer$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroidx/media3/exoplayer/ExoPlayer;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-object p0
.end method

.method public static final synthetic access$getSpriteSheetCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->spriteSheetCache:Landroid/util/LruCache;

    return-object p0
.end method

.method public static final synthetic access$getThumbnailBaseUrl$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailBaseUrl:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getThumbnailCues$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/List;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$isActiveSeekPrefetch$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    return p0
.end method

.method public static final synthetic access$isExtractorTimelineReady$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorTimelineReady:Z

    return p0
.end method

.method public static final synthetic access$isLiveStream$p(Lcom/gunes/tv/SeekThumbnailProvider;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    return p0
.end method

.method public static final synthetic access$parseHlsImagePlaylist(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->parseHlsImagePlaylist(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$parseWebVTT(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->parseWebVTT(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$prefetchLocalRetrieverBuckets(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;JI)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchLocalRetrieverBuckets(Ljava/lang/String;JI)V

    return-void
.end method

.method public static final synthetic access$prefetchPatternIndices(Lcom/gunes/tv/SeekThumbnailProvider;II)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchPatternIndices(II)V

    return-void
.end method

.method public static final synthetic access$prefetchVttCueAndNeighbors(Lcom/gunes/tv/SeekThumbnailProvider;Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;I)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchVttCueAndNeighbors(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;I)V

    return-void
.end method

.method public static final synthetic access$quantizeExtractorBucketMs(Lcom/gunes/tv/SeekThumbnailProvider;J)J
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final synthetic access$releaseExtractorOnly(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseExtractorOnly()V

    return-void
.end method

.method public static final synthetic access$releaseLocalRetriever(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseLocalRetriever()V

    return-void
.end method

.method public static final synthetic access$requestThumbnailByLocalExtractor(Lcom/gunes/tv/SeekThumbnailProvider;JILkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByLocalExtractor(JILkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final synthetic access$runBackgroundSpiderTick(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->runBackgroundSpiderTick()V

    return-void
.end method

.method public static final synthetic access$scheduleExtractorTimeout(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->scheduleExtractorTimeout(Z)V

    return-void
.end method

.method public static final synthetic access$setActiveSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/Long;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    return-void
.end method

.method public static final synthetic access$setActiveSeekPrefetch$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    return-void
.end method

.method public static final synthetic access$setExtractorFailed$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorFailed:Z

    return-void
.end method

.method public static final synthetic access$setExtractorTimelineReady$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorTimelineReady:Z

    return-void
.end method

.method public static final synthetic access$setHasCurrentSeekDispatchedFrame$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->hasCurrentSeekDispatchedFrame:Z

    return-void
.end method

.method public static final synthetic access$setLocalRetrieverFailed$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalRetrieverFailed:Z

    return-void
.end method

.method public static final synthetic access$setQueuedSeekBucketMs$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/Long;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    return-void
.end method

.method public static final synthetic access$setThumbnailCues$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/util/List;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setThumbnailUrlPattern$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setVttLoaded$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    return-void
.end method

.method public static final synthetic access$setVttLoading$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    return-void
.end method

.method private final applyRequestHeaders(Ljava/net/HttpURLConnection;)V
    .locals 2

    .line 1867
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->requestHeaders:Ljava/util/Map;

    const-string v1, "User-Agent"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1870
    const-string v0, "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0"

    .line 1868
    invoke-virtual {p1, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1873
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->requestHeaders:Ljava/util/Map;

    new-instance v1, Lcom/gunes/tv/SeekThumbnailProvider$applyRequestHeaders$1;

    invoke-direct {v1, p1}, Lcom/gunes/tv/SeekThumbnailProvider$applyRequestHeaders$1;-><init>(Ljava/lang/Object;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda1;

    invoke-direct {p1, v1}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function2;)V

    invoke-interface {v0, p1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method private static final applyRequestHeaders$lambda$0(Lkotlin/jvm/functions/Function2;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1873
    invoke-interface {p0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final buildExtractorMediaSource(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)Landroidx/media3/exoplayer/source/MediaSource;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MediaSourceType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroidx/media3/exoplayer/source/MediaSource;"
        }
    .end annotation

    .line 1303
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalFileMedia(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 1307
    const-string v3, "/master.m3u8"

    invoke-static {p1, v3, v2}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1308
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1309
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    const-string/jumbo v5, "video.m3u8"

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v4, v1

    :goto_0
    if-eqz v4, :cond_1

    .line 1310
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-lez v3, :cond_1

    .line 1311
    invoke-static {v4}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    if-eqz v0, :cond_2

    .line 1320
    new-instance p3, Landroidx/media3/datasource/DefaultDataSource$Factory;

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    invoke-direct {p3, v0}, Landroidx/media3/datasource/DefaultDataSource$Factory;-><init>(Landroid/content/Context;)V

    check-cast p3, Landroidx/media3/datasource/DataSource$Factory;

    goto :goto_1

    .line 1322
    :cond_2
    new-instance v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    invoke-direct {v0, v3, p3, v1, v2}, Lcom/gunes/tv/ConfiguredDataSourceFactory;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/lang/Long;Z)V

    move-object p3, v0

    check-cast p3, Landroidx/media3/datasource/DataSource$Factory;

    .line 1325
    :goto_1
    new-instance v0, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v0}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    invoke-virtual {v0, p1}, Landroidx/media3/common/MediaItem$Builder;->setUri(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    const-string/jumbo v3, "setUri(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1326
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, ".ts"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v3, v4, v5, v6, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1327
    const-string/jumbo v1, "video/mp2t"

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setMimeType(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    .line 1329
    :cond_3
    invoke-virtual {v0}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1330
    new-instance v1, Landroidx/media3/exoplayer/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v1, v6}, Landroidx/media3/exoplayer/upstream/DefaultLoadErrorHandlingPolicy;-><init>(I)V

    .line 1332
    new-instance v3, Landroidx/media3/extractor/DefaultExtractorsFactory;

    invoke-direct {v3}, Landroidx/media3/extractor/DefaultExtractorsFactory;-><init>()V

    const/16 v4, 0x9

    .line 1333
    invoke-virtual {v3, v4}, Landroidx/media3/extractor/DefaultExtractorsFactory;->setTsExtractorFlags(I)Landroidx/media3/extractor/DefaultExtractorsFactory;

    move-result-object v3

    .line 1337
    invoke-virtual {v3, v2}, Landroidx/media3/extractor/DefaultExtractorsFactory;->setConstantBitrateSeekingEnabled(Z)Landroidx/media3/extractor/DefaultExtractorsFactory;

    move-result-object v3

    const-string/jumbo v5, "setConstantBitrateSeekingEnabled(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1339
    const-string v5, ".m3u8"

    invoke-static {p1, v5, v2}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1340
    sget-object p2, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 1345
    :cond_4
    sget-object p1, Lcom/gunes/tv/SeekThumbnailProvider$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/gunes/tv/MediaSourceType;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v2, :cond_6

    if-eq p1, v6, :cond_5

    .line 1370
    new-instance p1, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;

    check-cast v3, Landroidx/media3/extractor/ExtractorsFactory;

    invoke-direct {p1, p3, v3}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;Landroidx/media3/extractor/ExtractorsFactory;)V

    .line 1371
    check-cast v1, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    invoke-virtual {p1, v1}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;->setLoadErrorHandlingPolicy(Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;)Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;

    move-result-object p1

    .line 1372
    invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/source/ProgressiveMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/source/ProgressiveMediaSource;

    move-result-object p1

    .line 1369
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/MediaSource;

    return-object p1

    .line 1365
    :cond_5
    new-instance p1, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;

    invoke-direct {p1, p3}, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 1366
    check-cast v1, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    invoke-virtual {p1, v1}, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;->setLoadErrorHandlingPolicy(Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;)Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;

    move-result-object p1

    .line 1367
    invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/dash/DashMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/dash/DashMediaSource;

    move-result-object p1

    .line 1364
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/MediaSource;

    return-object p1

    .line 1347
    :cond_6
    new-instance p1, Landroidx/media3/exoplayer/hls/DefaultHlsExtractorFactory;

    invoke-direct {p1, v4, v2}, Landroidx/media3/exoplayer/hls/DefaultHlsExtractorFactory;-><init>(IZ)V

    .line 1352
    new-instance p2, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    invoke-direct {p2, p3}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 1353
    check-cast p1, Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    invoke-virtual {p2, p1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setExtractorFactory(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 1355
    new-instance v3, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;

    .line 1354
    invoke-virtual {p1, v3}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setPlaylistParserFactory(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 1360
    invoke-virtual {p1, v2}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setAllowChunklessPreparation(Z)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 1361
    check-cast v1, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    invoke-virtual {p1, v1}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->setLoadErrorHandlingPolicy(Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;)Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;

    move-result-object p1

    .line 1362
    invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->createMediaSource(Landroidx/media3/common/MediaItem;)Landroidx/media3/exoplayer/hls/HlsMediaSource;

    move-result-object p1

    .line 1346
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/media3/exoplayer/source/MediaSource;

    return-object p1
.end method

.method private final canUseLocalFrameExtractor()Z
    .locals 4

    .line 560
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 561
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    if-nez v0, :cond_1

    return v1

    .line 562
    :cond_1
    invoke-direct {p0, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalFileMedia(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 563
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorFailed:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalRetrieverFailed:Z

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v3

    .line 565
    :cond_4
    iget-boolean v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorFailed:Z

    if-eqz v2, :cond_5

    return v1

    .line 566
    :cond_5
    const-string v2, "http://"

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_7

    .line 567
    const-string v2, "https://"

    invoke-static {v0, v2, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_1

    :cond_6
    return v1

    :cond_7
    :goto_1
    return v3
.end method

.method private final captureCurrentExtractorFrame()V
    .locals 11

    .line 1411
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 1412
    iget-boolean v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->hasCurrentSeekDispatchedFrame:Z

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 1413
    :cond_0
    iget-boolean v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    .line 1414
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewTextureView:Landroid/view/TextureView;

    if-eqz v3, :cond_4

    .line 1415
    invoke-virtual {v3}, Landroid/view/TextureView;->isAvailable()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1416
    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/gunes/tv/SeekThumbnailProvider;

    const/16 v4, 0x100

    const/16 v5, 0x90

    .line 1417
    invoke-virtual {v3, v4, v5}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1416
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1418
    :goto_0
    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    move-object v3, v5

    :cond_1
    check-cast v3, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_4

    .line 1420
    invoke-direct {p0, v3}, Lcom/gunes/tv/SeekThumbnailProvider;->isBitmapNonEmpty(Landroid/graphics/Bitmap;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1421
    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v4, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1422
    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/gunes/tv/SeekThumbnailProvider;->captureFrameRunnable:Ljava/lang/Runnable;

    invoke-virtual {v4, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1423
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "local_"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1424
    iget-object v7, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v7, v4, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v7, 0x1388

    .line 1425
    div-long v9, v0, v7

    mul-long/2addr v9, v7

    cmp-long v0, v9, v0

    if-eqz v0, :cond_2

    .line 1427
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1429
    :cond_2
    iput-object v5, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    const/4 v0, 0x0

    .line 1430
    iput-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    .line 1431
    iput-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->hasCurrentSeekDispatchedFrame:Z

    .line 1432
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setPreviewSeekActive(Z)V

    if-nez v2, :cond_3

    .line 1434
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->latestExtractorCallback:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_3

    invoke-interface {v0, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1436
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->processNextQueuedExtractorSeek()V

    return-void

    :cond_4
    if-nez v2, :cond_5

    .line 1441
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->onLiveTextureFrameRendered:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_5
    :goto_1
    return-void
.end method

.method private static final captureFrameRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 0

    .line 181
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->captureCurrentExtractorFrame()V

    return-void
.end method

.method private static final captureMainPlayerSurfaceSnapshot$lambda$2(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;Ljava/lang/String;JJI)V
    .locals 1

    const/4 v0, 0x0

    .line 502
    iput-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isPixelCopyInFlight:Z

    if-nez p7, :cond_0

    .line 503
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->isBitmapNonEmpty(Landroid/graphics/Bitmap;)Z

    move-result p7

    if-eqz p7, :cond_0

    .line 504
    iget-object p7, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {p7, p2, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    cmp-long p2, p3, p5

    if-eqz p2, :cond_0

    .line 505
    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance p5, Ljava/lang/StringBuilder;

    const-string p6, "local_"

    invoke-direct {p5, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p2, p5}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_0

    .line 506
    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private final cropSpriteSheet(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    .locals 2

    if-lez p4, :cond_2

    if-gtz p5, :cond_0

    goto :goto_0

    .line 1880
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-static {p2, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    .line 1881
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-static {p3, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p3

    .line 1882
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-static {p4, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p4

    .line 1883
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int/2addr v0, p3

    invoke-static {p5, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p5

    if-lez p4, :cond_1

    if-lez p5, :cond_1

    .line 1884
    invoke-static {p1, p2, p3, p4, p5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1879
    :cond_1
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    :cond_2
    :goto_0
    return-object p1
.end method

.method private final downloadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 1

    .line 1755
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

    if-eqz v0, :cond_0

    .line 1756
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadBitmapViaCronet(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 1758
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadBitmapViaHttp(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method static synthetic downloadBitmap$default(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;IILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    const/4 p4, 0x2

    and-int/2addr p3, p4

    if-eqz p3, :cond_0

    move p2, p4

    .line 1754
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final downloadBitmapViaCronet(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 7

    .line 1762
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0}, Landroidx/media3/datasource/DataSource$Factory;->createDataSource()Landroidx/media3/datasource/DataSource;

    move-result-object v0

    const-string v1, "createDataSource(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1763
    new-instance v1, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v1}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    .line 1764
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v1

    .line 1765
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->requestHeaders:Ljava/util/Map;

    invoke-virtual {v1, v2}, Landroidx/media3/datasource/DataSpec$Builder;->setHttpRequestHeaders(Ljava/util/Map;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v1

    .line 1766
    invoke-virtual {v1}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v1

    const-string v2, "build(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1767
    invoke-interface {v0, v1}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    const/16 v1, 0x2000

    .line 1769
    new-array v2, v1, [B

    .line 1770
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_0
    const/4 v4, 0x0

    .line 1772
    invoke-interface {v0, v2, v4, v1}, Landroidx/media3/datasource/DataSource;->read([BII)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 1773
    invoke-virtual {v3, v2, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1775
    :cond_0
    invoke-interface {v0}, Landroidx/media3/datasource/DataSource;->close()V

    .line 1777
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 1778
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v1, v0

    const/4 v2, 0x1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    if-nez v1, :cond_2

    .line 1779
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    invoke-static {p2, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1780
    array-length v2, v0

    invoke-static {v0, v4, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1

    :catch_0
    move-exception v0

    .line 1783
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cronet downloadBitmap hata: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2192 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SeekThumbnail"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1784
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadBitmapViaHttp(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private final downloadBitmapViaHttp(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x0

    .line 1788
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 v1, 0xbb8

    .line 1789
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1790
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 1791
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1792
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->applyRequestHeaders(Ljava/net/HttpURLConnection;)V

    .line 1794
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_0

    .line 1795
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    invoke-static {p2, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    iput p2, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1796
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-static {p2, v0, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 1797
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p2

    .line 1800
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private final downloadText(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1808
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->get(Ljava/lang/String;)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1809
    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v1

    array-length v1, v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    new-instance p1, Ljava/lang/String;

    .line 1810
    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v0

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1

    .line 1813
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

    if-eqz v0, :cond_2

    .line 1814
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadTextViaDataSource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 1816
    :cond_2
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->downloadTextViaHttp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final downloadTextViaDataSource(Ljava/lang/String;)Ljava/lang/String;
    .locals 14

    const/4 v0, 0x0

    .line 1820
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1}, Landroidx/media3/datasource/DataSource$Factory;->createDataSource()Landroidx/media3/datasource/DataSource;

    move-result-object v1

    const-string v2, "createDataSource(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1821
    new-instance v2, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v2}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    .line 1822
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v2

    .line 1823
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->requestHeaders:Ljava/util/Map;

    invoke-virtual {v2, v3}, Landroidx/media3/datasource/DataSpec$Builder;->setHttpRequestHeaders(Ljava/util/Map;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v2

    .line 1824
    invoke-virtual {v2}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v2

    const-string v3, "build(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1825
    invoke-interface {v1, v2}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    const/16 v2, 0x1000

    .line 1827
    new-array v3, v2, [B

    .line 1828
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_0
    const/4 v5, 0x0

    .line 1830
    invoke-interface {v1, v3, v5, v2}, Landroidx/media3/datasource/DataSource;->read([BII)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    .line 1831
    invoke-virtual {v4, v3, v5, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1833
    :cond_0
    invoke-interface {v1}, Landroidx/media3/datasource/DataSource;->close()V

    .line 1835
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    .line 1836
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v1, v10

    if-nez v1, :cond_1

    const/4 v5, 0x1

    :cond_1
    if-nez v5, :cond_2

    .line 1837
    sget-object v8, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-object v9, p1

    invoke-static/range {v8 .. v13}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource$default(Lcom/gunes/tv/SharedPlaybackSegmentCache;Ljava/lang/String;[BLjava/lang/String;ILjava/lang/Object;)V

    new-instance p1, Ljava/lang/String;

    .line 1838
    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v10, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_2
    return-object v0
.end method

.method private final downloadTextViaHttp(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x0

    .line 1845
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x1388

    .line 1846
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1847
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x1

    .line 1848
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1849
    invoke-direct {p0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->applyRequestHeaders(Ljava/net/HttpURLConnection;)V

    .line 1851
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_1

    .line 1852
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v3, Ljava/io/Reader;

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v2, Ljava/io/Reader;

    invoke-static {v2}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v2

    .line 1853
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1854
    move-object v1, v2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1855
    sget-object v3, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    const-string v1, "getBytes(...)"

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    invoke-static/range {v3 .. v8}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource$default(Lcom/gunes/tv/SharedPlaybackSegmentCache;Ljava/lang/String;[BLjava/lang/String;ILjava/lang/Object;)V

    :cond_0
    return-object v2

    .line 1859
    :cond_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private final enqueueLookaheadBuckets(JIZ)V
    .locals 6

    .line 1076
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->ensureLocalExtractorInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1077
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide p1

    .line 1078
    const-string v0, "local_"

    if-eqz p4, :cond_1

    iget-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    if-nez p4, :cond_1

    iget-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p4, v1}, Lkotlin/collections/ArrayDeque;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_1

    .line 1079
    iget-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p4, v1}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 1081
    :cond_1
    sget-object p4, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const/4 v1, 0x3

    invoke-virtual {p4, p1, p2, p3, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->getAdjacentHlsSegmentStartsMs(JII)Ljava/util/List;

    move-result-object p4

    .line 1082
    move-object v1, p4

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1083
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide p2

    .line 1084
    iget-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    if-nez p4, :cond_2

    iget-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p4, v1}, Lkotlin/collections/ArrayDeque;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_2

    .line 1085
    iget-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p4, p2}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    if-ltz p3, :cond_4

    const-wide/16 p3, 0x1

    goto :goto_1

    :cond_4
    const-wide/16 p3, -0x1

    :goto_1
    const/4 v1, 0x1

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_6

    int-to-long v2, v1

    mul-long/2addr v2, p3

    const-wide/16 v4, 0x2710

    mul-long/2addr v2, v4

    add-long/2addr v2, p1

    const-wide/16 v4, 0x0

    .line 1091
    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-eqz v4, :cond_5

    .line 1092
    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Lkotlin/collections/ArrayDeque;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 1093
    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v4, v2}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1097
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    if-nez p1, :cond_7

    .line 1098
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->processNextQueuedExtractorSeek()V

    :cond_7
    :goto_3
    return-void
.end method

.method private final ensureLocalExtractorInitialized()Z
    .locals 10

    .line 1122
    const-string v0, "build(...)"

    const-string v1, "SeekThumbnail"

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorPrepared:Z

    if-eqz v2, :cond_0

    return v3

    .line 1123
    :cond_0
    iget-boolean v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorFailed:Z

    const/4 v4, 0x0

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-eqz v2, :cond_1

    goto/16 :goto_0

    .line 1124
    :cond_1
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    if-nez v2, :cond_2

    return v4

    .line 1133
    :cond_2
    :try_start_0
    iget-object v5, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    new-instance v6, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$renderersFactory$1;

    invoke-direct {v6, v5}, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$renderersFactory$1;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x2

    .line 1175
    invoke-virtual {v6, v5}, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$renderersFactory$1;->setExtensionRendererMode(I)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v5

    .line 1176
    sget-object v6, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->PREFER_SOFTWARE:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    invoke-virtual {v5, v6}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->setMediaCodecSelector(Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v5

    .line 1177
    invoke-virtual {v5, v3}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->setEnableDecoderFallback(Z)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v5

    const-string/jumbo v6, "setEnableDecoderFallback(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1179
    new-instance v6, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    iget-object v7, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;)V

    .line 1180
    invoke-virtual {v6}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->buildUponParameters()Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v7

    .line 1181
    invoke-virtual {v7, v3}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setForceLowestBitrate(Z)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v7

    .line 1182
    invoke-virtual {v7, v3, v3}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v7

    const/4 v8, 0x3

    .line 1183
    invoke-virtual {v7, v8, v3}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v7

    const/4 v8, 0x5

    .line 1184
    invoke-virtual {v7, v8, v3}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v7

    .line 1185
    invoke-virtual {v7}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->build()Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters;

    move-result-object v7

    check-cast v7, Landroidx/media3/common/TrackSelectionParameters;

    .line 1180
    invoke-virtual {v6, v7}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->setParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 1191
    new-instance v7, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    invoke-direct {v7}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;-><init>()V

    const/16 v8, 0x96

    const/16 v9, 0x258

    .line 1192
    invoke-virtual {v7, v8, v9, v4, v4}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setBufferDurationsMs(IIII)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v7

    const/high16 v8, 0x80000

    .line 1198
    invoke-virtual {v7, v8}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setTargetBufferBytes(I)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v7

    .line 1199
    invoke-virtual {v7, v4}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->setPrioritizeTimeOverSizeThresholds(Z)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;

    move-result-object v7

    .line 1200
    invoke-virtual {v7}, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->build()Landroidx/media3/exoplayer/DefaultLoadControl;

    move-result-object v7

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1202
    new-instance v8, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    iget-object v9, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 1203
    check-cast v5, Landroidx/media3/exoplayer/RenderersFactory;

    invoke-virtual {v8, v5}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setRenderersFactory(Landroidx/media3/exoplayer/RenderersFactory;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v5

    .line 1204
    check-cast v6, Landroidx/media3/exoplayer/trackselection/TrackSelector;

    invoke-virtual {v5, v6}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setTrackSelector(Landroidx/media3/exoplayer/trackselection/TrackSelector;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v5

    .line 1205
    check-cast v7, Landroidx/media3/exoplayer/LoadControl;

    invoke-virtual {v5, v7}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setLoadControl(Landroidx/media3/exoplayer/LoadControl;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v5

    .line 1206
    sget-object v6, Landroidx/media3/exoplayer/SeekParameters;->PREVIOUS_SYNC:Landroidx/media3/exoplayer/SeekParameters;

    invoke-virtual {v5, v6}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setSeekParameters(Landroidx/media3/exoplayer/SeekParameters;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v5

    .line 1207
    invoke-virtual {v5}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1209
    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 1210
    invoke-interface {v5, v4}, Landroidx/media3/exoplayer/ExoPlayer;->setPlayWhenReady(Z)V

    const/high16 v0, -0x80000000

    .line 1211
    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoChangeFrameRateStrategy(I)V

    .line 1212
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewTextureView:Landroid/view/TextureView;

    if-eqz v0, :cond_3

    .line 1213
    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoTextureView(Landroid/view/TextureView;)V

    .line 1216
    :cond_3
    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;)V

    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoFrameMetadataListener(Landroidx/media3/exoplayer/video/VideoFrameMetadataListener;)V

    .line 1228
    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;

    invoke-direct {v0, p0, v5}, Lcom/gunes/tv/SeekThumbnailProvider$ensureLocalExtractorInitialized$3;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Landroidx/media3/exoplayer/ExoPlayer;)V

    check-cast v0, Landroidx/media3/common/Player$Listener;

    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 1282
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v6, p0, Lcom/gunes/tv/SeekThumbnailProvider;->requestHeaders:Ljava/util/Map;

    invoke-direct {p0, v2, v0, v6}, Lcom/gunes/tv/SeekThumbnailProvider;->buildExtractorMediaSource(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;)Landroidx/media3/exoplayer/source/MediaSource;

    move-result-object v0

    .line 1283
    invoke-interface {v5, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setMediaSource(Landroidx/media3/exoplayer/source/MediaSource;)V

    .line 1284
    invoke-interface {v5}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    .line 1286
    iput-object v5, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1287
    iput-boolean v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorPrepared:Z

    .line 1288
    iput-boolean v4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorTimelineReady:Z

    .line 1289
    const-string/jumbo v0, "\u26a1 Ultra-H\u0131zl\u0131 Yerel Keyframe Extractor v5.0 haz\u0131rland\u0131 (FFmpeg/SW + SharedVariant + 0ms Buffer)"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :catch_0
    move-exception v0

    .line 1292
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Yerel Keyframe Extractor ba\u015flat\u0131lamad\u0131: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1293
    iput-boolean v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorFailed:Z

    :cond_4
    :goto_0
    return v4
.end method

.method private static final ensureLocalExtractorInitialized$lambda$2(Lcom/gunes/tv/SeekThumbnailProvider;JJLandroidx/media3/common/Format;Landroid/media/MediaFormat;)V
    .locals 0

    const-string p3, "<unused var>"

    invoke-static {p5, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1217
    iget-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-eqz p3, :cond_0

    const-wide/16 p4, 0x3e8

    .line 1219
    div-long/2addr p1, p4

    .line 1221
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    sub-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    const-wide/16 p3, 0x7530

    cmp-long p1, p1, p3

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    .line 1222
    iput-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->hasCurrentSeekDispatchedFrame:Z

    .line 1223
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->captureFrameRunnable:Ljava/lang/Runnable;

    const-wide/16 p2, 0x10

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private final ensureLocalMetadataRetriever(Ljava/lang/String;)Landroid/media/MediaMetadataRetriever;
    .locals 5

    .line 1042
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localMetadataRetriever:Landroid/media/MediaMetadataRetriever;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverInitializedUrl:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1043
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localMetadataRetriever:Landroid/media/MediaMetadataRetriever;

    return-object p1

    .line 1045
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseLocalRetriever()V

    .line 1047
    :try_start_0
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 1048
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 1049
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, "content"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1050
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    goto :goto_0

    .line 1052
    :cond_1
    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "file://"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 1053
    :cond_2
    invoke-virtual {v0, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 1055
    :goto_0
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localMetadataRetriever:Landroid/media/MediaMetadataRetriever;

    .line 1056
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverInitializedUrl:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1059
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MediaMetadataRetriever ba\u015flat\u0131lamad\u0131 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SeekThumbnail"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method private final extractFrameWithMetadataRetriever(Ljava/lang/String;J)Landroid/graphics/Bitmap;
    .locals 8

    const/4 v1, 0x0

    .line 1018
    :try_start_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->ensureLocalMetadataRetriever(Ljava/lang/String;)Landroid/media/MediaMetadataRetriever;

    move-result-object v2

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    const-wide/16 v3, 0x0

    .line 1019
    invoke-static {p2, p3, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v3, p1

    .line 1020
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1b

    if-lt p1, p2, :cond_1

    const/16 v6, 0x100

    const/16 v7, 0x90

    const/4 v5, 0x2

    .line 1021
    invoke-static/range {v2 .. v7}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/media/MediaMetadataRetriever;JIII)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    .line 1028
    invoke-virtual {v2, v3, v4, p1}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_3

    const/16 p2, 0x90

    const/4 p3, 0x1

    const/16 v0, 0x100

    .line 1029
    invoke-static {p1, v0, p2, p3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p2

    const-string p3, "createScaledBitmap(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eq p2, p1, :cond_2

    .line 1030
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    move-object p1, p2

    goto :goto_0

    :cond_3
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_4

    .line 1034
    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->isBitmapNonEmpty(Landroid/graphics/Bitmap;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p2, :cond_4

    return-object p1

    :cond_4
    return-object v1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 1036
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "MediaMetadataRetriever kare \u00e7\u0131karma uyar\u0131s\u0131: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SeekThumbnail"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private static final extractorSeekTimeoutRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 4

    .line 198
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-eqz v0, :cond_0

    .line 200
    iget-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u23f1\ufe0f Keyframe yakalama zaman a\u015f\u0131m\u0131 ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "ms, prefetch="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "), s\u0131radaki hedefe ge\u00e7iliyor"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SeekThumbnail"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 201
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    const/4 v0, 0x0

    .line 202
    iput-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    .line 203
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setPreviewSeekActive(Z)V

    .line 204
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->processNextQueuedExtractorSeek()V

    :cond_0
    return-void
.end method

.method private final findCueForPosition(J)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;
    .locals 8

    .line 1710
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 1712
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v2, 0x0

    :goto_0
    if-gt v2, v0, :cond_3

    add-int v3, v2, v0

    .line 1714
    div-int/lit8 v3, v3, 0x2

    .line 1715
    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    .line 1717
    invoke-virtual {v4}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getStartMs()J

    move-result-wide v5

    cmp-long v5, p1, v5

    if-gez v5, :cond_1

    add-int/lit8 v0, v3, -0x1

    goto :goto_0

    .line 1718
    :cond_1
    invoke-virtual {v4}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getEndMs()J

    move-result-wide v5

    cmp-long v2, p1, v5

    if-ltz v2, :cond_2

    add-int/lit8 v2, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v4

    .line 1722
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 1901
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1902
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 1903
    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1904
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    .line 1905
    :cond_5
    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    .line 1722
    invoke-virtual {v2}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getStartMs()J

    move-result-wide v2

    sub-long/2addr v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    .line 1907
    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1908
    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    .line 1722
    invoke-virtual {v5}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getStartMs()J

    move-result-wide v5

    sub-long/2addr v5, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    cmp-long v7, v2, v5

    if-lez v7, :cond_7

    move-object v1, v4

    move-wide v2, v5

    .line 1913
    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6

    .line 1914
    :goto_1
    check-cast v1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    return-object v1
.end method

.method private final findNearestCachedExtractorBitmap(JJ)Landroid/graphics/Bitmap;
    .locals 10

    .line 1106
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    .line 1109
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const-wide v2, 0x7fffffffffffffffL

    move-object v4, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 1110
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v7, 0x0

    const/4 v8, 0x2

    const-string v9, "local_"

    invoke-static {v6, v9, v7, v8, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    .line 1111
    :cond_1
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v6, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v6, p1

    .line 1112
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    cmp-long v8, v6, p3

    if-gtz v8, :cond_0

    cmp-long v8, v6, v2

    if-gez v8, :cond_0

    move-object v4, v5

    move-wide v2, v6

    goto :goto_0

    :cond_2
    return-object v4
.end method

.method static synthetic findNearestCachedExtractorBitmap$default(Lcom/gunes/tv/SeekThumbnailProvider;JJILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_0

    const-wide/32 p3, 0x9c40

    .line 1102
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SeekThumbnailProvider;->findNearestCachedExtractorBitmap(JJ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final findThumbnailTrackUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 1726
    const-string v0, "/"

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {p2, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1727
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p1

    .line 1728
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_4

    .line 1729
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1730
    const-string v6, "#EXT-X-IMAGE-STREAM-INF"

    invoke-static {v5, v6, v3, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    const-string v7, "URI=\"([^\"]+)\""

    const/4 v8, 0x1

    if-eqz v6, :cond_1

    .line 1731
    new-instance v6, Lkotlin/text/Regex;

    invoke-direct {v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v9, v5

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v6, v9, v3, v2, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 1732
    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1733
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->resolveUrlWithBase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v6, v4, 0x1

    .line 1735
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v6, v9, :cond_1

    .line 1736
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1737
    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_1

    const-string v9, "#"

    invoke-static {v6, v9, v3, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 1738
    invoke-direct {p0, v6, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->resolveUrlWithBase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1742
    :cond_1
    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, "URI="

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v3, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "THUMBNAILS"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v8}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "SPRITE"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v5, v6, v8}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1743
    :cond_2
    new-instance v6, Lkotlin/text/Regex;

    invoke-direct {v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v6, v5, v3, v2, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 1744
    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1745
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->resolveUrlWithBase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_4
    return-object v1
.end method

.method private static final idleReleaseExtractorRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 1

    .line 209
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isUserSeeking()Z

    move-result v0

    if-nez v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-nez v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    if-nez v0, :cond_0

    .line 213
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseExtractorOnly()V

    :cond_0
    return-void
.end method

.method private final isBitmapNonEmpty(Landroid/graphics/Bitmap;)Z
    .locals 9

    .line 1475
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v0, 0x4

    .line 1477
    new-array v2, v0, [Lkotlin/Pair;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v4, 0x2

    div-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v1

    .line 1478
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v5, 0x3

    div-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    div-int/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x1

    aput-object v3, v2, v6

    .line 1479
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    mul-int/2addr v3, v4

    div-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    mul-int/2addr v7, v4

    div-int/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v4

    .line 1480
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    mul-int/2addr v4, v5

    div-int/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v5

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_3

    .line 1482
    aget-object v4, v2, v3

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 1483
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    sub-int/2addr v7, v6

    invoke-static {v5, v1, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    sub-int/2addr v7, v6

    invoke-static {v4, v1, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    invoke-virtual {p1, v5, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    ushr-int/lit8 v5, v4, 0x18

    and-int/lit16 v5, v5, 0xff

    ushr-int/lit8 v7, v4, 0x10

    and-int/lit16 v7, v7, 0xff

    ushr-int/lit8 v8, v4, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v4, v4, 0xff

    if-lez v5, :cond_2

    const/4 v5, 0x6

    if-gt v7, v5, :cond_1

    if-gt v8, v5, :cond_1

    if-le v4, v5, :cond_2

    :cond_1
    return v6

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v1
.end method

.method private final isConstrainedMemoryDevice()Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 218
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/SeekThumbnailProvider;

    .line 219
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    const-string v3, "activity"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Landroid/app/ActivityManager;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/app/ActivityManager;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v2

    if-ne v2, v0, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 218
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 220
    :goto_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move-object v2, v3

    :cond_2
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_4

    .line 221
    sget-object v2, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    move v0, v1

    :cond_4
    :goto_3
    return v0
.end method

.method private final isLocalFileMedia(Ljava/lang/String;)Z
    .locals 2

    .line 544
    const-string v0, "file://"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 545
    const-string v0, "content://"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method private final isServerThumbnailAvailable()Z
    .locals 1

    .line 541
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private static final localRetrieverDispatcher$lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 148
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "SeekLocalRetriever"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private final parseHlsImagePlaylist(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;",
            ">;"
        }
    .end annotation

    .line 1575
    const-string v0, "/"

    const/4 v1, 0x0

    const/4 v2, 0x2

    move-object/from16 v3, p2

    invoke-static {v3, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1576
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 1577
    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v4

    .line 1587
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-wide/16 v7, 0x1388

    move/from16 v19, v5

    move/from16 v20, v19

    move v11, v6

    move v12, v11

    const-wide/16 v13, 0x0

    const-wide/16 v22, 0x0

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 1588
    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    const-wide/16 p1, 0x0

    .line 1589
    move-object v9, v15

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-nez v10, :cond_2

    :cond_1
    move-object/from16 v9, p0

    move v1, v11

    move v2, v12

    goto/16 :goto_b

    .line 1591
    :cond_2
    const-string v10, "#EXT-X-TILES:"

    invoke-static {v15, v10, v5, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    const-wide v16, 0x408f400000000000L    # 1000.0

    if-eqz v10, :cond_a

    .line 1592
    new-instance v10, Lkotlin/text/Regex;

    const-string v15, "RESOLUTION=(\\d+)x(\\d+)"

    invoke-direct {v10, v15}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v9, v5, v2, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v10

    if-eqz v10, :cond_5

    .line 1593
    invoke-interface {v10}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-static {v15}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    if-eqz v15, :cond_3

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    goto :goto_1

    :cond_3
    move v15, v5

    .line 1594
    :goto_1
    invoke-interface {v10}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_4

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_2

    :cond_4
    move v10, v5

    :goto_2
    move/from16 v20, v10

    move/from16 v19, v15

    .line 1596
    :cond_5
    new-instance v10, Lkotlin/text/Regex;

    const-string v15, "LAYOUT=(\\d+)x(\\d+)"

    invoke-direct {v10, v15}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v9, v5, v2, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v10

    if-eqz v10, :cond_8

    .line 1597
    invoke-interface {v10}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v11, :cond_6

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_3

    :cond_6
    move v11, v6

    :goto_3
    invoke-static {v11, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v11

    .line 1598
    invoke-interface {v10}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_4

    :cond_7
    move v10, v6

    :goto_4
    invoke-static {v10, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v10

    move v12, v10

    .line 1600
    :cond_8
    new-instance v10, Lkotlin/text/Regex;

    const-string v15, "DURATION=([0-9.]+)"

    invoke-direct {v10, v15}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v9, v5, v2, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 1601
    invoke-interface {v9}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v7

    if-eqz v7, :cond_9

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    goto :goto_5

    :cond_9
    const-wide/high16 v7, 0x4014000000000000L    # 5.0

    :goto_5
    mul-double v7, v7, v16

    double-to-long v7, v7

    const-wide/16 v9, 0x1f4

    .line 1602
    invoke-static {v7, v8, v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v7

    goto/16 :goto_0

    .line 1604
    :cond_a
    const-string v9, "#EXTINF:"

    invoke-static {v15, v9, v5, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    .line 1605
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v15, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    const-string v10, ","

    invoke-static {v9, v10, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1606
    invoke-static {v9}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v9

    if-eqz v9, :cond_b

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    goto :goto_6

    :cond_b
    const-wide/16 v9, 0x0

    :goto_6
    mul-double v9, v9, v16

    double-to-long v13, v9

    goto/16 :goto_0

    .line 1608
    :cond_c
    const-string v9, "#"

    invoke-static {v15, v9, v5, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    move-object/from16 v9, p0

    .line 1609
    invoke-direct {v9, v15, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->resolveUrlWithBase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    if-lez v19, :cond_10

    if-lez v20, :cond_10

    if-gt v11, v6, :cond_d

    if-le v12, v6, :cond_10

    :cond_d
    mul-int v10, v11, v12

    cmp-long v15, v13, p1

    if-lez v15, :cond_e

    add-long v13, v22, v13

    goto :goto_7

    :cond_e
    const-wide v13, 0x7fffffffffffffffL

    :goto_7
    move v15, v5

    :goto_8
    if-ge v15, v10, :cond_f

    cmp-long v17, v22, v13

    if-gez v17, :cond_f

    add-long v1, v22, v7

    .line 1616
    invoke-static {v1, v2, v13, v14}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v1

    .line 1617
    rem-int v17, v15, v11

    .line 1618
    div-int v18, v15, v11

    move/from16 v21, v11

    .line 1620
    new-instance v11, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    mul-int v17, v17, v19

    mul-int v18, v18, v20

    move/from16 v24, v21

    const/16 v21, 0x1

    move-wide/from16 v34, v1

    move v2, v12

    move/from16 v1, v24

    move/from16 v24, v15

    move-wide/from16 v36, v13

    move-wide/from16 v14, v34

    move-wide/from16 v12, v22

    move-wide/from16 v22, v36

    invoke-direct/range {v11 .. v21}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;-><init>(JJLjava/lang/String;IIIIZ)V

    .line 1619
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v24, 0x1

    move-wide/from16 v34, v22

    move-wide/from16 v22, v14

    move-wide/from16 v13, v34

    move v12, v2

    move v15, v11

    const/4 v2, 0x2

    move v11, v1

    const/4 v1, 0x0

    goto :goto_8

    :cond_f
    move v1, v11

    move v2, v12

    move-wide/from16 v12, v22

    move-wide/from16 v22, v12

    goto :goto_a

    :cond_10
    move v1, v11

    move v2, v12

    cmp-long v10, v13, p1

    if-lez v10, :cond_11

    goto :goto_9

    :cond_11
    move-wide v13, v7

    .line 1636
    :goto_9
    new-instance v21, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    add-long v24, v22, v13

    const/16 v32, 0x78

    const/16 v33, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v26, v16

    invoke-direct/range {v21 .. v33}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;-><init>(JJLjava/lang/String;IIIIZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v10, v21

    .line 1635
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-wide/from16 v22, v24

    :goto_a
    move-wide/from16 v13, p1

    :goto_b
    move v11, v1

    move v12, v2

    const/4 v1, 0x0

    const/4 v2, 0x2

    goto/16 :goto_0

    :cond_12
    move-object/from16 v9, p0

    return-object v3
.end method

.method private final parseImageUrl(Ljava/lang/String;JJ)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;
    .locals 20

    move-object/from16 v0, p1

    .line 1652
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const-string v2, "#xywh="

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    if-lez v1, :cond_4

    const/4 v2, 0x0

    .line 1654
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "substring(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v5, p0

    invoke-direct {v5, v3}, Lcom/gunes/tv/SeekThumbnailProvider;->resolveUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v1, v1, 0x6

    .line 1655
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v1

    check-cast v12, Ljava/lang/CharSequence;

    const-string v1, ","

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1656
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_5

    .line 1657
    new-instance v6, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    .line 1661
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v12, v0

    goto :goto_0

    :cond_0
    move v12, v2

    :goto_0
    const/4 v0, 0x1

    .line 1662
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v13, v0

    goto :goto_1

    :cond_1
    move v13, v2

    :goto_1
    const/4 v0, 0x2

    .line 1663
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v14, v0

    goto :goto_2

    :cond_2
    move v14, v2

    :goto_2
    const/4 v0, 0x3

    .line 1664
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_3
    move v15, v2

    const/16 v16, 0x1

    move-wide/from16 v7, p2

    move-wide/from16 v9, p4

    .line 1657
    invoke-direct/range {v6 .. v16}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;-><init>(JJLjava/lang/String;IIIIZ)V

    return-object v6

    :cond_4
    move-object/from16 v5, p0

    .line 1669
    :cond_5
    invoke-direct/range {p0 .. p1}, Lcom/gunes/tv/SeekThumbnailProvider;->resolveUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1670
    move-object v0, v12

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_6

    new-instance v7, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    const/16 v18, 0xf8

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-wide/from16 v8, p2

    move-wide/from16 v10, p4

    invoke-direct/range {v7 .. v19}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;-><init>(JJLjava/lang/String;IIIIZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v7

    :cond_6
    const/4 v0, 0x0

    return-object v0
.end method

.method private final parseVttTimestamp(Ljava/lang/String;)J
    .locals 23

    const-wide/16 v0, 0x0

    .line 1689
    :try_start_0
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, ":"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 1690
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v4, 0x30

    const/16 v5, 0x3e8

    const v6, 0xea60

    const-string v7, ","

    const-string v8, "."

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x3

    const/4 v12, 0x1

    if-eq v3, v9, :cond_2

    if-eq v3, v11, :cond_0

    return-wide v0

    .line 1692
    :cond_0
    :try_start_1
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Ljava/lang/CharSequence;

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0x6

    const/16 v18, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v13 .. v18}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 1693
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    const v9, 0x36ee80

    int-to-long v13, v9

    mul-long/2addr v7, v13

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-wide v15, v0

    int-to-long v0, v6

    mul-long/2addr v13, v0

    add-long/2addr v7, v13

    .line 1694
    :try_start_2
    invoke-interface {v3, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    int-to-long v5, v5

    mul-long/2addr v0, v5

    add-long/2addr v7, v0

    .line 1695
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v12, :cond_1

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v11, v4}, Lkotlin/text/StringsKt;->padEnd(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_0

    :cond_1
    move-wide v0, v15

    :goto_0
    add-long/2addr v7, v0

    return-wide v7

    :cond_2
    move-wide v15, v0

    .line 1698
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/CharSequence;

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v18

    const/16 v21, 0x6

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 1699
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    int-to-long v6, v6

    mul-long/2addr v1, v6

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    int-to-long v8, v5

    mul-long/2addr v6, v8

    add-long/2addr v1, v6

    .line 1700
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v12, :cond_3

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v11, v4}, Lkotlin/text/StringsKt;->padEnd(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-wide v15, v3

    :cond_3
    add-long/2addr v1, v15

    return-wide v1

    :catch_0
    move-wide v15, v0

    :catch_1
    return-wide v15
.end method

.method private final parseWebVTT(Ljava/lang/String;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1542
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v6, v1

    check-cast v6, Ljava/util/List;

    .line 1543
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v7

    const/4 v8, 0x0

    move v9, v8

    .line 1545
    :goto_0
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_3

    .line 1546
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1547
    move-object v10, v1

    check-cast v10, Ljava/lang/CharSequence;

    const-string v1, "-->"

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v10, v2, v8, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1548
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1549
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v3, :cond_2

    .line 1550
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->parseVttTimestamp(Ljava/lang/String;)J

    move-result-wide v10

    const/4 v2, 0x1

    .line 1551
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    invoke-static {v1, v2, v4, v3, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->parseVttTimestamp(Ljava/lang/String;)J

    move-result-wide v1

    add-int/lit8 v5, v9, 0x1

    move v12, v5

    .line 1553
    :goto_1
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v5

    if-ge v12, v5, :cond_0

    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_0

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 1556
    :cond_0
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v5

    if-ge v12, v5, :cond_2

    .line 1557
    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1558
    move-object v13, v5

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-lez v13, :cond_2

    const-string v13, "WEBVTT"

    invoke-static {v5, v13, v8, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2

    const-string v13, "NOTE"

    invoke-static {v5, v13, v8, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    move-wide/from16 v16, v1

    move-object v1, v5

    move-wide/from16 v4, v16

    move-wide v2, v10

    .line 1559
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SeekThumbnailProvider;->parseImageUrl(Ljava/lang/String;JJ)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v9, v12, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v9, v9, 0x1

    :goto_2
    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_3
    return-object v6
.end method

.method private final performExtractorSeek(JZ)V
    .locals 4

    .line 1384
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1385
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide p1

    .line 1386
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    .line 1387
    iput-boolean p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    const/4 v1, 0x0

    .line 1388
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->hasCurrentSeekDispatchedFrame:Z

    .line 1389
    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setPreviewSeekActive(Z)V

    .line 1390
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->captureFrameRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1391
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1395
    iget-boolean v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorTimelineReady:Z

    if-eqz v2, :cond_1

    .line 1396
    invoke-direct {p0, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->scheduleExtractorTimeout(Z)V

    .line 1399
    :cond_1
    :try_start_0
    sget-object p3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p3, p0

    check-cast p3, Lcom/gunes/tv/SeekThumbnailProvider;

    .line 1400
    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    .line 1401
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1399
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1401
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 1402
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    .line 1403
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    .line 1404
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->hasCurrentSeekDispatchedFrame:Z

    .line 1405
    sget-object p1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setPreviewSeekActive(Z)V

    .line 1406
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private final performPreWarm(J)V
    .locals 4

    .line 364
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 367
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->captureMainPlayerSurfaceSnapshot(J)V

    .line 370
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 371
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->findCueForPosition(J)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    :cond_1
    if-eqz p1, :cond_6

    .line 373
    invoke-direct {p0, p1, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchVttCueAndNeighbors(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;I)V

    return-void

    .line 379
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    if-eqz v0, :cond_3

    const/16 v0, 0x3e8

    int-to-long v2, v0

    .line 380
    div-long/2addr p1, v2

    const/4 v0, 0x3

    int-to-long v2, v0

    div-long/2addr p1, v2

    long-to-int p1, p1

    .line 381
    invoke-direct {p0, p1, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchPatternIndices(II)V

    return-void

    .line 386
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    if-nez v0, :cond_4

    goto :goto_0

    .line 387
    :cond_4
    invoke-direct {p0, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->shouldUseFastLocalMetadataRetriever(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-wide/16 v2, 0x1388

    .line 388
    div-long/2addr p1, v2

    mul-long/2addr p1, v2

    .line 389
    invoke-direct {p0, v0, p1, p2, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchLocalRetrieverBuckets(Ljava/lang/String;JI)V

    return-void

    .line 394
    :cond_5
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->isConstrainedMemoryDevice()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->canUseLocalFrameExtractor()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 395
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->ensureLocalExtractorInitialized()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 396
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide p1

    .line 397
    invoke-direct {p0, p1, p2, v1, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->enqueueLookaheadBuckets(JIZ)V

    :cond_6
    :goto_0
    return-void
.end method

.method private static final preWarmRunnable$lambda$0(Lcom/gunes/tv/SeekThumbnailProvider;)V
    .locals 2

    .line 177
    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->pendingPreWarmPositionMs:J

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->performPreWarm(J)V

    return-void
.end method

.method private final prefetchLocalRetrieverBuckets(Ljava/lang/String;JI)V
    .locals 16

    move-object/from16 v1, p0

    .line 999
    iget-boolean v0, v1, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalRetrieverFailed:Z

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    if-ltz p4, :cond_1

    const-wide/16 v2, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v2, -0x1

    :goto_0
    move-wide v7, v2

    const/4 v0, 0x1

    move v9, v0

    :goto_1
    const/4 v0, 0x4

    if-ge v9, v0, :cond_4

    int-to-long v2, v9

    mul-long/2addr v2, v7

    const-wide/16 v4, 0x1388

    mul-long/2addr v2, v4

    add-long v2, p2, v2

    const-wide/16 v4, 0x0

    .line 1002
    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    .line 1003
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "local_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1004
    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v0, v5}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 1005
    :cond_2
    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1006
    iget-object v10, v1, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchLocalRetrieverBuckets$1;

    const/4 v6, 0x0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SeekThumbnailProvider$prefetchLocalRetrieverBuckets$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v13, v0

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    :goto_2
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p0

    goto :goto_1

    :cond_4
    :goto_3
    return-void
.end method

.method private final prefetchPatternIndices(II)V
    .locals 16

    move-object/from16 v0, p0

    .line 780
    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_3

    :cond_0
    const/4 v7, 0x1

    if-ltz p2, :cond_1

    move v8, v7

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    move v8, v2

    :goto_0
    move v9, v7

    :goto_1
    const/4 v2, 0x4

    if-ge v9, v2, :cond_4

    mul-int v2, v8, v9

    add-int v2, p1, v2

    .line 783
    invoke-static {v2, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 784
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string/jumbo v2, "{INDEX}"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 785
    iget-object v3, v0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3

    iget-object v3, v0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    .line 786
    :cond_2
    iget-object v3, v0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 787
    iget-object v10, v0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SeekThumbnailProvider$prefetchPatternIndices$1;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v2, v4}, Lcom/gunes/tv/SeekThumbnailProvider$prefetchPatternIndices$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v13, v3

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_4
    :goto_3
    return-void
.end method

.method private final prefetchVttCueAndNeighbors(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;I)V
    .locals 6

    .line 859
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-gez p1, :cond_0

    return-void

    :cond_0
    if-ltz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, -0x1

    .line 863
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, p2, v3}, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;IILkotlin/coroutines/Continuation;)V

    move-object v3, v2

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic prepareForMedia$default(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;ZLjava/util/List;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 303
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p5

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    .line 298
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/SeekThumbnailProvider;->prepareForMedia(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;ZLjava/util/List;)V

    return-void
.end method

.method private final processNextQueuedExtractorSeek()V
    .locals 5

    .line 1447
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    .line 1448
    const-string v1, "local_"

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 1449
    iput-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    .line 1450
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 1451
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 1452
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->latestExtractorCallback:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_1

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1454
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->performExtractorSeek(JZ)V

    return-void

    .line 1460
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1461
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v0}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    .line 1462
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 1463
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_2
    const/4 v0, 0x1

    .line 1464
    invoke-direct {p0, v2, v3, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->performExtractorSeek(JZ)V

    :cond_3
    return-void
.end method

.method private final quantizeExtractorBucketMs(J)J
    .locals 3

    const-wide/16 v0, 0x0

    .line 403
    invoke-static {p1, p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    .line 404
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaFormat:Lcom/gunes/tv/MediaSourceType;

    sget-object v1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    if-eq v0, v1, :cond_1

    .line 405
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, ".m3u8"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 406
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    if-eqz v0, :cond_2

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, ".php"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-ne v0, v1, :cond_2

    .line 408
    :cond_1
    :goto_0
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->snapToHlsSegmentStartMs(J)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_2
    const-wide/16 v0, 0x1388

    .line 410
    div-long/2addr p1, v0

    mul-long/2addr p1, v0

    return-wide p1
.end method

.method private final releaseExtractorOnly()V
    .locals 3

    .line 1496
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->preWarmRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1497
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->captureFrameRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1498
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1499
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1500
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    const/4 v1, 0x0

    .line 1501
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    .line 1502
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    .line 1503
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v2}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 1504
    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v2, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setPreviewSeekActive(Z)V

    .line 1505
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->latestExtractorCallback:Lkotlin/jvm/functions/Function1;

    .line 1506
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorPrepared:Z

    .line 1507
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorTimelineReady:Z

    .line 1508
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v1, :cond_0

    .line 1509
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/SeekThumbnailProvider;

    .line 1510
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewTextureView:Landroid/view/TextureView;

    invoke-interface {v1, v2}, Landroidx/media3/exoplayer/ExoPlayer;->clearVideoTextureView(Landroid/view/TextureView;)V

    .line 1511
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 1512
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1509
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1512
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 1514
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-void
.end method

.method private final releaseLocalRetriever()V
    .locals 8

    .line 1065
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localMetadataRetriever:Landroid/media/MediaMetadataRetriever;

    const/4 v1, 0x0

    .line 1066
    iput-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localMetadataRetriever:Landroid/media/MediaMetadataRetriever;

    .line 1067
    iput-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverInitializedUrl:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1069
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/SeekThumbnailProvider$releaseLocalRetriever$1;

    invoke-direct {v4, v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider$releaseLocalRetriever$1;-><init>(Landroid/media/MediaMetadataRetriever;Lkotlin/coroutines/Continuation;)V

    move-object v5, v4

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public static synthetic requestThumbnail$default(Lcom/gunes/tv/SeekThumbnailProvider;JILkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_0

    const/4 p3, 0x1

    .line 714
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnail(JILkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private final requestThumbnailByLocalExtractor(JILkotlin/jvm/functions/Function1;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 899
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide v2

    const-wide/16 v0, 0x1388

    .line 900
    div-long/2addr p1, v0

    mul-long/2addr p1, v0

    .line 901
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "local_"

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 903
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/graphics/Bitmap;

    :cond_0
    const/4 p1, 0x0

    if-eqz v0, :cond_2

    .line 904
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_2

    .line 905
    invoke-interface {p4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 906
    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    if-eqz p2, :cond_1

    .line 907
    invoke-direct {p0, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->shouldUseFastLocalMetadataRetriever(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 908
    invoke-direct {p0, p2, v2, v3, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchLocalRetrieverBuckets(Ljava/lang/String;JI)V

    return-void

    .line 910
    :cond_1
    invoke-direct {p0, v2, v3, p3, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->enqueueLookaheadBuckets(JIZ)V

    return-void

    :cond_2
    const-wide/32 v0, 0x186a0

    .line 917
    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->findNearestCachedExtractorBitmap(JJ)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 918
    invoke-interface {p4, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 921
    :cond_3
    iput-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->latestExtractorCallback:Lkotlin/jvm/functions/Function1;

    .line 923
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    if-nez v1, :cond_4

    move-object v0, p0

    goto/16 :goto_5

    .line 924
    :cond_4
    invoke-direct {p0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->shouldUseFastLocalMetadataRetriever(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    move-object v0, p0

    move v4, p3

    move-object v5, p4

    .line 925
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByLocalMetadataRetriever(Ljava/lang/String;JILkotlin/jvm/functions/Function1;)V

    return-void

    :cond_5
    move-object v0, p0

    move v4, p3

    .line 929
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->ensureLocalExtractorInitialized()Z

    move-result p2

    if-nez p2, :cond_6

    goto/16 :goto_5

    .line 935
    :cond_6
    iget-object p2, v0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p2}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 936
    sget-object p2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const/4 p3, 0x3

    invoke-virtual {p2, v2, v3, v4, p3}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->getAdjacentHlsSegmentStartsMs(JII)Ljava/util/List;

    move-result-object p2

    .line 937
    move-object p3, p2

    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_8

    .line 938
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_7
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->longValue()J

    move-result-wide p3

    .line 939
    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_7

    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Lkotlin/collections/ArrayDeque;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 940
    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v1, p3}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    goto :goto_0

    :cond_8
    if-ltz v4, :cond_9

    const-wide/16 p2, 0x1

    goto :goto_1

    :cond_9
    const-wide/16 p2, -0x1

    :goto_1
    const/4 p4, 0x1

    :goto_2
    const/4 v1, 0x4

    if-ge p4, v1, :cond_b

    int-to-long v4, p4

    mul-long/2addr v4, p2

    const-wide/16 v7, 0x2710

    mul-long/2addr v4, v7

    add-long/2addr v4, v2

    const-wide/16 v7, 0x0

    .line 946
    invoke-static {v4, v5, v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v4

    invoke-direct {p0, v4, v5}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-eqz v1, :cond_a

    .line 947
    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_a

    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v1, v7}, Lkotlin/collections/ArrayDeque;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 948
    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    :cond_a
    add-int/lit8 p4, p4, 0x1

    goto :goto_2

    .line 953
    :cond_b
    iget-object p2, v0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-nez p2, :cond_c

    .line 954
    invoke-direct {p0, v2, v3, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->performExtractorSeek(JZ)V

    return-void

    .line 955
    :cond_c
    iget-boolean p3, v0, Lcom/gunes/tv/SeekThumbnailProvider;->isActiveSeekPrefetch:Z

    if-eqz p3, :cond_e

    if-nez p2, :cond_d

    goto :goto_3

    :cond_d
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    cmp-long p2, p2, v2

    if-eqz p2, :cond_e

    .line 957
    :goto_3
    invoke-direct {p0, v2, v3, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->performExtractorSeek(JZ)V

    return-void

    .line 958
    :cond_e
    iget-object p1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-nez p1, :cond_f

    goto :goto_4

    :cond_f
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_10

    .line 960
    :goto_4
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    :cond_10
    :goto_5
    return-void
.end method

.method private final requestThumbnailByLocalMetadataRetriever(Ljava/lang/String;JILkotlin/jvm/functions/Function1;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 974
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "local_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 975
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v0, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 976
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 978
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->localRetrieverDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;

    const/4 v10, 0x0

    move-object v3, p0

    move-object v4, p1

    move-wide v5, p2

    move v8, p4

    move-object/from16 v9, p5

    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;JLjava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v2, v0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final requestThumbnailByPattern(JILkotlin/jvm/functions/Function1;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 744
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    invoke-interface {p4, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    const/16 v1, 0x3e8

    int-to-long v1, v1

    .line 746
    div-long/2addr p1, v1

    const/4 v1, 0x3

    int-to-long v1, v1

    div-long/2addr p1, v1

    long-to-int p1, p1

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 747
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string/jumbo v1, "{INDEX}"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 749
    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {p2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    if-eqz p2, :cond_1

    .line 750
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 751
    invoke-interface {p4, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 752
    invoke-direct {p0, p1, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchPatternIndices(II)V

    return-void

    .line 756
    :cond_1
    invoke-direct {p0, p1, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchPatternIndices(II)V

    .line 758
    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    return-void

    .line 762
    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 764
    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p3

    check-cast p3, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;

    const/4 v6, 0x0

    move-object v2, p0

    move v4, p1

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final requestThumbnailByVtt(JILkotlin/jvm/functions/Function1;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 800
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->findCueForPosition(J)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    invoke-interface {p4, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 801
    :cond_0
    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCacheKey()Ljava/lang/String;

    move-result-object v3

    .line 804
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {p1, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    .line 805
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_1

    .line 806
    invoke-interface {p4, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 807
    invoke-direct {p0, v1, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchVttCueAndNeighbors(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;I)V

    return-void

    .line 812
    :cond_1
    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 813
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->spriteSheetCache:Landroid/util/LruCache;

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_2

    .line 814
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_2

    .line 815
    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropX()I

    move-result v6

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropY()I

    move-result v7

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropW()I

    move-result v8

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropH()I

    move-result v9

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/SeekThumbnailProvider;->cropSpriteSheet(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    move-object v2, v4

    if-eqz p1, :cond_3

    .line 817
    iget-object p2, v2, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {p2, v3, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 818
    invoke-interface {p4, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 819
    invoke-direct {p0, v1, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchVttCueAndNeighbors(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;I)V

    return-void

    :cond_2
    move-object v2, p0

    .line 825
    :cond_3
    iget-object p1, v2, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    .line 828
    :cond_4
    iget-object p1, v2, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 830
    iget-object p1, v2, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    check-cast p2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;

    const/4 v6, 0x0

    move v5, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Lkotlin/jvm/functions/Function1;ILkotlin/coroutines/Continuation;)V

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object v4, p1

    move-object v5, p2

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final resolveUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1673
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->vttBaseUrl:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->resolveUrlWithBase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final resolveUrlWithBase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1676
    const-string v0, "http://"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "https://"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "file://"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "content://"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1677
    :cond_0
    const-string v0, "//"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "https:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1678
    :cond_1
    const-string v0, "/"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1679
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1680
    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1682
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1

    .line 1684
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_3
    :goto_1
    return-object p1
.end method

.method private final runBackgroundSpiderTick()V
    .locals 12

    .line 420
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-nez v0, :cond_c

    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->isUserSeeking()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 421
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainPlayerPositionSupplier:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Pair;

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-ltz v0, :cond_c

    cmp-long v3, v7, v3

    if-lez v3, :cond_c

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v7, v3

    if-nez v3, :cond_2

    goto/16 :goto_1

    .line 425
    :cond_2
    invoke-virtual {p0, v1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->captureMainPlayerSurfaceSnapshot(J)V

    .line 428
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->isServerThumbnailAvailable()Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_1

    .line 430
    :cond_3
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    if-nez v3, :cond_4

    goto/16 :goto_1

    .line 431
    :cond_4
    invoke-direct {p0, v1, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide v4

    .line 433
    invoke-direct {p0, v3}, Lcom/gunes/tv/SeekThumbnailProvider;->shouldUseFastLocalMetadataRetriever(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    const/4 v0, 0x1

    .line 434
    invoke-direct {p0, v3, v4, v5, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchLocalRetrieverBuckets(Ljava/lang/String;JI)V

    return-void

    :cond_5
    if-lez v0, :cond_c

    .line 438
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->isConstrainedMemoryDevice()Z

    move-result v0

    if-eqz v0, :cond_6

    goto/16 :goto_1

    .line 439
    :cond_6
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->canUseLocalFrameExtractor()Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_1

    .line 440
    :cond_7
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->ensureLocalExtractorInitialized()Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_1

    .line 441
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    if-eqz v0, :cond_9

    goto :goto_1

    :cond_9
    const/4 v0, 0x7

    .line 444
    new-array v9, v0, [I

    fill-array-data v9, :array_0

    const/4 v3, 0x0

    move v10, v3

    :goto_0
    if-ge v10, v0, :cond_b

    .line 445
    aget v3, v9, v10

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    add-long/2addr v3, v1

    const-wide/16 v5, 0x0

    .line 446
    invoke-static/range {v3 .. v8}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v3

    .line 447
    invoke-direct {p0, v3, v4}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide v3

    .line 448
    iget-object v5, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v11, "local_"

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_a

    iget-object v5, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Lkotlin/collections/ArrayDeque;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    .line 449
    iget-object v5, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v3}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 450
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v3}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v3

    const/4 v4, 0x3

    if-ge v3, v4, :cond_b

    :cond_a
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 454
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeSeekBucketMs:Ljava/lang/Long;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->queuedSeekBucketMs:Ljava/lang/Long;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->prefetchQueueBuckets:Lkotlin/collections/ArrayDeque;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 455
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->processNextQueuedExtractorSeek()V

    :cond_c
    :goto_1
    return-void

    :array_0
    .array-data 4
        0xa
        0x14
        0x1e
        0x2d
        -0xa
        -0x14
        0x3c
    .end array-data
.end method

.method private final scheduleExtractorTimeout(Z)V
    .locals 3

    .line 1378
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x960

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1068

    .line 1380
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->extractorSeekTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static synthetic setThumbnailPattern$default(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 605
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->setThumbnailPattern(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private final shouldUseFastLocalMetadataRetriever(Ljava/lang/String;)Z
    .locals 4

    .line 549
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalRetrieverFailed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-direct {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalFileMedia(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 550
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 553
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaFormat:Lcom/gunes/tv/MediaSourceType;

    sget-object v2, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    if-eq v0, v2, :cond_2

    const-string v0, ".m3u8"

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".ts"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v1
.end method


# virtual methods
.method public final bindMainPlayerSource(Landroidx/media3/ui/PlayerView;Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/ui/PlayerView;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;)V"
        }
    .end annotation

    .line 234
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainPlayerView:Landroidx/media3/ui/PlayerView;

    .line 235
    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainPlayerPositionSupplier:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final bindPreviewTextureView(Landroid/view/TextureView;)V
    .locals 1

    .line 265
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewTextureView:Landroid/view/TextureView;

    if-eqz p1, :cond_0

    .line 267
    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;

    invoke-direct {v0, p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider$bindPreviewTextureView$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/view/TextureView;)V

    check-cast v0, Landroid/view/TextureView$SurfaceTextureListener;

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 289
    invoke-virtual {p1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoTextureView(Landroid/view/TextureView;)V

    :cond_0
    return-void
.end method

.method public final canProvidePreview()Z
    .locals 2

    .line 523
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->isServerThumbnailAvailable()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 526
    :cond_0
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    .line 527
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->canUseLocalFrameExtractor()Z

    move-result v0

    return v0
.end method

.method public final captureMainPlayerSurfaceSnapshot(J)V
    .locals 12

    .line 464
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-nez v0, :cond_9

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_9

    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isPixelCopyInFlight:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const-wide/16 v0, 0x1388

    .line 465
    div-long v2, p1, v0

    mul-long v10, v2, v0

    .line 466
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide v8

    .line 467
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "local_"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 468
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {p1, v7}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_2

    goto/16 :goto_3

    .line 470
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainPlayerView:Landroidx/media3/ui/PlayerView;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroidx/media3/ui/PlayerView;->getVideoSurfaceView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_3

    goto/16 :goto_3

    .line 471
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_3

    .line 473
    :cond_4
    instance-of v0, p1, Landroid/view/TextureView;

    const/16 v2, 0x90

    const/16 v3, 0x100

    if-eqz v0, :cond_6

    .line 474
    move-object v0, p1

    check-cast v0, Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 475
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/SeekThumbnailProvider;

    .line 476
    check-cast p1, Landroid/view/TextureView;

    invoke-virtual {p1, v3, v2}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 475
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 477
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move-object v1, p1

    :goto_2
    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_9

    .line 478
    invoke-direct {p0, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->isBitmapNonEmpty(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 479
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {p1, v7, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    cmp-long p1, v8, v10

    if-eqz p1, :cond_9

    .line 480
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_9

    .line 481
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 488
    :cond_6
    instance-of p2, p1, Landroid/view/SurfaceView;

    if-eqz p2, :cond_9

    .line 489
    move-object p2, p1

    check-cast p2, Landroid/view/SurfaceView;

    invoke-virtual {p2}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p2

    if-eqz p2, :cond_9

    invoke-interface {p2}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p2

    if-nez p2, :cond_7

    goto :goto_3

    .line 490
    :cond_7
    invoke-virtual {p2}, Landroid/view/Surface;->isValid()Z

    move-result p2

    if-nez p2, :cond_8

    goto :goto_3

    .line 494
    :cond_8
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 491
    invoke-static {v3, v2, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    const-string p2, "createBitmap(...)"

    invoke-static {v6, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 496
    iput-boolean p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isPixelCopyInFlight:Z

    .line 499
    :try_start_1
    check-cast p1, Landroid/view/SurfaceView;

    .line 498
    new-instance v4, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v5, p0

    :try_start_2
    invoke-direct/range {v4 .. v11}, Lcom/gunes/tv/SeekThumbnailProvider$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;Ljava/lang/String;JJ)V

    .line 510
    iget-object p2, v5, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    .line 498
    invoke-static {p1, v6, v4, p2}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_0
    move-object v5, p0

    :catch_1
    const/4 p1, 0x0

    .line 513
    iput-boolean p1, v5, Lcom/gunes/tv/SeekThumbnailProvider;->isPixelCopyInFlight:Z

    return-void

    :cond_9
    :goto_3
    move-object v5, p0

    return-void
.end method

.method public final getImmediateCachedOrNearestBitmap(J)Landroid/graphics/Bitmap;
    .locals 9

    const-wide/16 v0, 0x0

    .line 574
    invoke-static {p1, p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    .line 575
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/16 v0, 0x3e8

    int-to-long v2, v0

    .line 576
    div-long v2, p1, v2

    const/4 v0, 0x3

    int-to-long v4, v0

    div-long/2addr v2, v4

    long-to-int v0, v2

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 577
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string/jumbo v3, "{INDEX}"

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 578
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v2, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    .line 580
    :cond_1
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 581
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->findCueForPosition(J)Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 583
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCacheKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v1

    :goto_1
    if-eqz v2, :cond_3

    return-object v2

    .line 584
    :cond_3
    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 585
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->spriteSheetCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/graphics/Bitmap;

    if-eqz v4, :cond_4

    .line 586
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_4

    .line 587
    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropX()I

    move-result v5

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropY()I

    move-result v6

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropW()I

    move-result v7

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropH()I

    move-result v8

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/gunes/tv/SeekThumbnailProvider;->cropSpriteSheet(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 588
    iget-object p1, v3, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCacheKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    :cond_4
    move-object v3, p0

    .line 595
    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->quantizeExtractorBucketMs(J)J

    move-result-wide v4

    .line 596
    iget-object v0, v3, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "local_"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_2

    :cond_6
    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    const-wide/16 v7, 0x1388

    .line 597
    div-long/2addr p1, v7

    mul-long/2addr p1, v7

    .line 598
    iget-object v0, v3, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_8

    move-object v1, p1

    :cond_8
    if-eqz v1, :cond_9

    return-object v1

    :cond_9
    const-wide/32 p1, 0x1d4c0

    .line 599
    invoke-direct {p0, v4, v5, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->findNearestCachedExtractorBitmap(JJ)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public final getOnLiveTextureFrameRendered()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->onLiveTextureFrameRendered:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public final isAvailable()Z
    .locals 1

    .line 538
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->isServerThumbnailAvailable()Z

    move-result v0

    return v0
.end method

.method public final isUsingLiveTextureExtractor()Z
    .locals 1

    .line 535
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->isServerThumbnailAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->canUseLocalFrameExtractor()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final loadFromMasterPlaylist(Ljava/lang/String;)V
    .locals 7

    const-string v0, "masterPlaylistUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 679
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 680
    iput-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    .line 682
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$loadFromMasterPlaylist$1;

    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/gunes/tv/SeekThumbnailProvider$loadFromMasterPlaylist$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method public final loadThumbnailTrack(Ljava/lang/String;)V
    .locals 9

    const-string/jumbo v0, "trackUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 643
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 644
    iput-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    const/4 v0, 0x2

    .line 645
    const-string v1, "/"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, v0, v2}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->vttBaseUrl:Ljava/lang/String;

    .line 647
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$loadThumbnailTrack$1;

    invoke-direct {v0, p0, p1, v2}, Lcom/gunes/tv/SeekThumbnailProvider$loadThumbnailTrack$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method public final onSeekSessionEnded()V
    .locals 4

    .line 253
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setUserSeeking(Z)V

    .line 254
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->isConstrainedMemoryDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_0

    .line 255
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 256
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2ee0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public final onSeekSessionStarted(J)V
    .locals 2

    .line 242
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 243
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setUserSeeking(Z)V

    .line 244
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-nez v0, :cond_0

    .line 245
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->captureMainPlayerSurfaceSnapshot(J)V

    :cond_0
    return-void
.end method

.method public final prepareForMedia(Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;ZLjava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MediaSourceType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;)V"
        }
    .end annotation

    const-string v0, "mediaUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "format"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "externalSubtitles"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 305
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 306
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-ne p4, v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaFormat:Lcom/gunes/tv/MediaSourceType;

    if-ne p2, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 307
    :goto_0
    invoke-virtual {p0, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->setRequestHeaders(Ljava/util/Map;)V

    const/4 p3, 0x0

    if-nez v0, :cond_1

    .line 310
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->preWarmRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 311
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->backgroundSpiderRunnable:Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 312
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->clearVodHlsSegmentStartTimes()V

    .line 313
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseExtractorOnly()V

    .line 314
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseLocalRetriever()V

    .line 315
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 316
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->spriteSheetCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 317
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    .line 318
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    .line 319
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    .line 320
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 321
    iput-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailBaseUrl:Ljava/lang/String;

    .line 322
    iput-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    .line 325
    :cond_1
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    .line 326
    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaFormat:Lcom/gunes/tv/MediaSourceType;

    .line 327
    iput-boolean p4, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    .line 328
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isExtractorFailed:Z

    .line 329
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLocalRetrieverFailed:Z

    .line 332
    check-cast p5, Ljava/lang/Iterable;

    .line 1891
    invoke-interface {p5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object p4, p2

    check-cast p4, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 333
    invoke-virtual {p4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object p5

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p5, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p5

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 334
    invoke-virtual {p4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 335
    invoke-virtual {p4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object p4

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p4, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 336
    const-string/jumbo v0, "thumbnails"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    .line 337
    check-cast p5, Ljava/lang/CharSequence;

    const-string p4, ".vtt"

    check-cast p4, Ljava/lang/CharSequence;

    const/4 v0, 0x2

    invoke-static {p5, p4, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2

    .line 338
    check-cast v2, Ljava/lang/CharSequence;

    const-string/jumbo p4, "thumb"

    move-object v3, p4

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string/jumbo v3, "sprite"

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "preview"

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v2, v5, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string/jumbo v5, "storyboard"

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v2, v6, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 339
    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p5, p4, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {p5, v3, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {p5, v5, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p5, v4, v1, v0, p3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2

    :cond_3
    move-object p3, p2

    .line 332
    :cond_4
    check-cast p3, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    if-eqz p3, :cond_5

    .line 343
    iget-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    if-nez p1, :cond_5

    .line 344
    invoke-virtual {p3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "\ud83c\udf9e\ufe0f Harici WebVTT thumbnail/sprite izi bulundu ve y\u00fckleniyor: "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SeekThumbnail"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    invoke-virtual {p3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->loadThumbnailTrack(Ljava/lang/String;)V

    .line 347
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final release()V
    .locals 3

    .line 1518
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->backgroundSpiderRunnable:Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1519
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->idleReleaseExtractorRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1520
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->setUserSeeking(Z)V

    .line 1521
    sget-object v0, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->clearVodHlsSegmentStartTimes()V

    .line 1522
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseExtractorOnly()V

    .line 1523
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->releaseLocalRetriever()V

    const/4 v0, 0x0

    .line 1524
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainPlayerView:Landroidx/media3/ui/PlayerView;

    .line 1525
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainPlayerPositionSupplier:Lkotlin/jvm/functions/Function0;

    .line 1526
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewTextureView:Landroid/view/TextureView;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 1527
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->previewTextureView:Landroid/view/TextureView;

    .line 1528
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->frameCache:Landroid/util/LruCache;

    invoke-virtual {v2}, Landroid/util/LruCache;->evictAll()V

    .line 1529
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->spriteSheetCache:Landroid/util/LruCache;

    invoke-virtual {v2}, Landroid/util/LruCache;->evictAll()V

    .line 1530
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    .line 1531
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    .line 1532
    iput-boolean v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoading:Z

    .line 1533
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->activeDownloads:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 1534
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailBaseUrl:Ljava/lang/String;

    .line 1535
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    .line 1536
    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->currentMediaUrl:Ljava/lang/String;

    return-void
.end method

.method public final requestThumbnail(JILkotlin/jvm/functions/Function1;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    .line 715
    invoke-static {p1, p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    if-eqz p3, :cond_1

    if-lez p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, -0x1

    .line 717
    :goto_0
    iput p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->lastSeekDirection:I

    .line 721
    :cond_1
    iget-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    if-eqz p3, :cond_2

    .line 722
    iget p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->lastSeekDirection:I

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByPattern(JILkotlin/jvm/functions/Function1;)V

    return-void

    .line 727
    :cond_2
    iget-boolean p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isVttLoaded:Z

    if-eqz p3, :cond_3

    iget-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailCues:Ljava/util/List;

    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_3

    .line 728
    iget p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->lastSeekDirection:I

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByVtt(JILkotlin/jvm/functions/Function1;)V

    return-void

    .line 733
    :cond_3
    invoke-direct {p0}, Lcom/gunes/tv/SeekThumbnailProvider;->canUseLocalFrameExtractor()Z

    move-result p3

    if-eqz p3, :cond_4

    .line 734
    iget p3, p0, Lcom/gunes/tv/SeekThumbnailProvider;->lastSeekDirection:I

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByLocalExtractor(JILkotlin/jvm/functions/Function1;)V

    return-void

    :cond_4
    const/4 p1, 0x0

    .line 738
    invoke-interface {p4, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final requestThumbnail(JLkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 708
    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnail(JILkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final schedulePreWarm(J)V
    .locals 2

    .line 355
    iget-boolean v0, p0, Lcom/gunes/tv/SeekThumbnailProvider;->isLiveStream:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, 0x0

    .line 356
    invoke-static {p1, p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->pendingPreWarmPositionMs:J

    .line 357
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->preWarmRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 358
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->preWarmRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x384

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 359
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->backgroundSpiderRunnable:Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;

    check-cast p2, Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 360
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->backgroundSpiderRunnable:Lcom/gunes/tv/SeekThumbnailProvider$backgroundSpiderRunnable$1;

    check-cast p2, Ljava/lang/Runnable;

    const-wide/16 v0, 0x1770

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final setOnLiveTextureFrameRendered(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->onLiveTextureFrameRendered:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final setRequestHeaders(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 1894
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1895
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1896
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 634
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1897
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1900
    :cond_1
    check-cast v0, Ljava/util/Map;

    .line 635
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 636
    :cond_2
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    .line 633
    :goto_1
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->requestHeaders:Ljava/util/Map;

    return-void
.end method

.method public final setThumbnailPattern(Ljava/lang/String;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "baseUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 606
    invoke-virtual {p0, p2}, Lcom/gunes/tv/SeekThumbnailProvider;->setRequestHeaders(Ljava/util/Map;)V

    .line 607
    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailBaseUrl:Ljava/lang/String;

    .line 608
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/main/thumbnail-{INDEX}-v1-a1.jpg"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider;->thumbnailUrlPattern:Ljava/lang/String;

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u2705 Thumbnail pattern set edildi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "SeekThumbnail"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance p2, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;

    const/4 v0, 0x0

    invoke-direct {p2, p1, p0, v0}, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/SeekThumbnailProvider;Lkotlin/coroutines/Continuation;)V

    move-object v4, p2

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
