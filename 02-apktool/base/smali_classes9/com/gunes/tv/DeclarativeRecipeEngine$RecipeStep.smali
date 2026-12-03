.class public final Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;
.super Ljava/lang/Object;
.source "DeclarativeRecipeEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/DeclarativeRecipeEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RecipeStep"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0010$\n\u0002\u0008G\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u00b7\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\t\u0012\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0011\u0012\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0013\u0012\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0013\u0012\u0008\u0008\u0002\u0010\u0015\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u001d\u001a\u00020\u0003\u0012\u0014\u0008\u0002\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001f\u0012\u0008\u0008\u0002\u0010 \u001a\u00020\u0011\u0012\u0008\u0008\u0002\u0010!\u001a\u00020\u0011\u0012\u0008\u0008\u0002\u0010\"\u001a\u00020\t\u00a2\u0006\u0004\u0008#\u0010$J\t\u0010E\u001a\u00020\u0003H\u00c6\u0003J\t\u0010F\u001a\u00020\u0003H\u00c6\u0003J\t\u0010G\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010H\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010I\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010J\u001a\u00020\tH\u00c6\u0003J\u000b\u0010K\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010L\u001a\u00020\u0003H\u00c6\u0003J\t\u0010M\u001a\u00020\u0003H\u00c6\u0003J\t\u0010N\u001a\u00020\tH\u00c6\u0003J\t\u0010O\u001a\u00020\tH\u00c6\u0003J\u000b\u0010P\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010Q\u001a\u00020\u0011H\u00c6\u0003J\t\u0010R\u001a\u00020\u0013H\u00c6\u0003J\t\u0010S\u001a\u00020\u0013H\u00c6\u0003J\t\u0010T\u001a\u00020\tH\u00c6\u0003J\t\u0010U\u001a\u00020\u0003H\u00c6\u0003J\t\u0010V\u001a\u00020\u0003H\u00c6\u0003J\t\u0010W\u001a\u00020\u0003H\u00c6\u0003J\t\u0010X\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010Y\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010Z\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010[\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\\\u001a\u00020\u0003H\u00c6\u0003J\u0015\u0010]\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001fH\u00c6\u0003J\t\u0010^\u001a\u00020\u0011H\u00c6\u0003J\t\u0010_\u001a\u00020\u0011H\u00c6\u0003J\t\u0010`\u001a\u00020\tH\u00c6\u0003J\u00bb\u0002\u0010a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\t2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00132\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u00132\u0008\u0008\u0002\u0010\u0015\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0019\u001a\u00020\u00032\n\u0008\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u001d\u001a\u00020\u00032\u0014\u0008\u0002\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001f2\u0008\u0008\u0002\u0010 \u001a\u00020\u00112\u0008\u0008\u0002\u0010!\u001a\u00020\u00112\u0008\u0008\u0002\u0010\"\u001a\u00020\tH\u00c6\u0001J\u0013\u0010b\u001a\u00020\u00112\u0008\u0010c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010d\u001a\u00020\tH\u00d6\u0001J\t\u0010e\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010&R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010&R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010&R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010&R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010,R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008-\u0010&R\u0011\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008.\u0010&R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008/\u0010&R\u0011\u0010\r\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00080\u0010,R\u0011\u0010\u000e\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00081\u0010,R\u0013\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00082\u0010&R\u0011\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00083\u00104R\u0011\u0010\u0012\u001a\u00020\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00085\u00106R\u0011\u0010\u0014\u001a\u00020\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00087\u00106R\u0011\u0010\u0015\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00088\u0010,R\u0011\u0010\u0016\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00089\u0010&R\u0011\u0010\u0017\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008:\u0010&R\u0011\u0010\u0018\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008;\u0010&R\u0011\u0010\u0019\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008<\u0010&R\u0013\u0010\u001a\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008=\u0010&R\u0013\u0010\u001b\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008>\u0010&R\u0013\u0010\u001c\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008?\u0010&R\u0011\u0010\u001d\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008@\u0010&R\u001d\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u001f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008A\u0010BR\u0011\u0010 \u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008C\u00104R\u0011\u0010!\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u00104R\u0011\u0010\"\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008D\u0010,\u00a8\u0006f"
    }
    d2 = {
        "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;",
        "",
        "op",
        "",
        "input",
        "out",
        "pattern",
        "replacement",
        "group",
        "",
        "value",
        "charset",
        "mode",
        "mod",
        "offset",
        "key",
        "subtract",
        "",
        "seed",
        "",
        "prime",
        "rounds",
        "format",
        "roundMode",
        "inputEncoding",
        "keyEncoding",
        "path",
        "url",
        "body",
        "contentType",
        "headers",
        "",
        "required",
        "isRegex",
        "index",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)V",
        "getOp",
        "()Ljava/lang/String;",
        "getInput",
        "getOut",
        "getPattern",
        "getReplacement",
        "getGroup",
        "()I",
        "getValue",
        "getCharset",
        "getMode",
        "getMod",
        "getOffset",
        "getKey",
        "getSubtract",
        "()Z",
        "getSeed",
        "()J",
        "getPrime",
        "getRounds",
        "getFormat",
        "getRoundMode",
        "getInputEncoding",
        "getKeyEncoding",
        "getPath",
        "getUrl",
        "getBody",
        "getContentType",
        "getHeaders",
        "()Ljava/util/Map;",
        "getRequired",
        "getIndex",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component15",
        "component16",
        "component17",
        "component18",
        "component19",
        "component20",
        "component21",
        "component22",
        "component23",
        "component24",
        "component25",
        "component26",
        "component27",
        "component28",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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


# instance fields
.field private final body:Ljava/lang/String;

.field private final charset:Ljava/lang/String;

.field private final contentType:Ljava/lang/String;

.field private final format:Ljava/lang/String;

.field private final group:I

.field private final headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final index:I

.field private final input:Ljava/lang/String;

.field private final inputEncoding:Ljava/lang/String;

.field private final isRegex:Z

.field private final key:Ljava/lang/String;

.field private final keyEncoding:Ljava/lang/String;

.field private final mod:I

.field private final mode:Ljava/lang/String;

.field private final offset:I

.field private final op:Ljava/lang/String;

.field private final out:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private final pattern:Ljava/lang/String;

.field private final prime:J

.field private final replacement:Ljava/lang/String;

.field private final required:Z

.field private final roundMode:Ljava/lang/String;

.field private final rounds:I

.field private final seed:J

.field private final subtract:Z

.field private final url:Ljava/lang/String;

.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "ZJJI",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZI)V"
        }
    .end annotation

    move-object/from16 v0, p8

    move-object/from16 v1, p9

    move-object/from16 v2, p19

    move-object/from16 v3, p20

    move-object/from16 v4, p21

    move-object/from16 v5, p22

    move-object/from16 v6, p26

    move-object/from16 v7, p27

    const-string v8, "op"

    invoke-static {p1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "input"

    invoke-static {p2, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "out"

    invoke-static {p3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "charset"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "mode"

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "format"

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v8, "roundMode"

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "inputEncoding"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "keyEncoding"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "contentType"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "headers"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    .line 31
    iput-object p2, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    .line 33
    iput-object p4, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    .line 34
    iput-object p5, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    .line 35
    iput p6, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    move-object/from16 p1, p7

    .line 36
    iput-object p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    .line 38
    iput-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    move/from16 p1, p10

    .line 39
    iput p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    move/from16 p1, p11

    .line 40
    iput p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    move-object/from16 p1, p12

    .line 41
    iput-object p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    move/from16 p1, p13

    .line 42
    iput-boolean p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    move-wide/from16 p1, p14

    .line 43
    iput-wide p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    move-wide/from16 p1, p16

    .line 44
    iput-wide p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    move/from16 p1, p18

    .line 45
    iput p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    .line 46
    iput-object v2, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    .line 47
    iput-object v3, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    .line 48
    iput-object v4, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    .line 49
    iput-object v5, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    move-object/from16 p1, p23

    .line 50
    iput-object p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    move-object/from16 p1, p24

    .line 51
    iput-object p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    move-object/from16 p1, p25

    .line 52
    iput-object p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    .line 53
    iput-object v6, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    .line 54
    iput-object v7, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    move/from16 p1, p28

    .line 55
    iput-boolean p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    move/from16 p1, p29

    .line 56
    iput-boolean p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    move/from16 p1, p30

    .line 57
    iput p1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 30

    move/from16 v0, p31

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_0

    .line 31
    const-string v1, "html"

    goto :goto_0

    :cond_0
    move-object/from16 v1, p2

    :goto_0
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_1

    .line 32
    const-string/jumbo v2, "result"

    goto :goto_1

    :cond_1
    move-object/from16 v2, p3

    :goto_1
    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    move-object/from16 v3, p4

    :goto_2
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_3

    const/4 v5, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v5, p5

    :goto_3
    and-int/lit8 v6, v0, 0x20

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    move v6, v7

    goto :goto_4

    :cond_4
    move/from16 v6, p6

    :goto_4
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_5

    const/4 v8, 0x0

    goto :goto_5

    :cond_5
    move-object/from16 v8, p7

    :goto_5
    and-int/lit16 v9, v0, 0x80

    if-eqz v9, :cond_6

    .line 37
    const-string/jumbo v9, "utf8"

    goto :goto_6

    :cond_6
    move-object/from16 v9, p8

    :goto_6
    and-int/lit16 v10, v0, 0x100

    if-eqz v10, :cond_7

    .line 38
    const-string v10, "mod"

    goto :goto_7

    :cond_7
    move-object/from16 v10, p9

    :goto_7
    and-int/lit16 v11, v0, 0x200

    if-eqz v11, :cond_8

    const v11, 0x3cff81

    goto :goto_8

    :cond_8
    move/from16 v11, p10

    :goto_8
    and-int/lit16 v12, v0, 0x400

    if-eqz v12, :cond_9

    const/4 v12, 0x5

    goto :goto_9

    :cond_9
    move/from16 v12, p11

    :goto_9
    and-int/lit16 v13, v0, 0x800

    if-eqz v13, :cond_a

    const/4 v13, 0x0

    goto :goto_a

    :cond_a
    move-object/from16 v13, p12

    :goto_a
    and-int/lit16 v14, v0, 0x1000

    if-eqz v14, :cond_b

    move v14, v7

    goto :goto_b

    :cond_b
    move/from16 v14, p13

    :goto_b
    and-int/lit16 v15, v0, 0x2000

    if-eqz v15, :cond_c

    const-wide v15, 0x811c9dc5L

    goto :goto_c

    :cond_c
    move-wide/from16 v15, p14

    :goto_c
    and-int/lit16 v4, v0, 0x4000

    if-eqz v4, :cond_d

    const-wide/32 v17, 0x1000193

    goto :goto_d

    :cond_d
    move-wide/from16 v17, p16

    :goto_d
    const v4, 0x8000

    and-int/2addr v4, v0

    if-eqz v4, :cond_e

    move v4, v7

    goto :goto_e

    :cond_e
    move/from16 v4, p18

    :goto_e
    const/high16 v19, 0x10000

    and-int v19, v0, v19

    if-eqz v19, :cond_f

    .line 46
    const-string v19, "hex"

    goto :goto_f

    :cond_f
    move-object/from16 v19, p19

    :goto_f
    const/high16 v20, 0x20000

    and-int v20, v0, v20

    if-eqz v20, :cond_10

    .line 47
    const-string/jumbo v20, "repeat_input"

    goto :goto_10

    :cond_10
    move-object/from16 v20, p20

    :goto_10
    const/high16 v21, 0x40000

    and-int v21, v0, v21

    .line 29
    const-string/jumbo v22, "text"

    if-eqz v21, :cond_11

    move-object/from16 v21, v22

    goto :goto_11

    :cond_11
    move-object/from16 v21, p21

    :goto_11
    const/high16 v23, 0x80000

    and-int v23, v0, v23

    if-eqz v23, :cond_12

    goto :goto_12

    :cond_12
    move-object/from16 v22, p22

    :goto_12
    const/high16 v23, 0x100000

    and-int v23, v0, v23

    if-eqz v23, :cond_13

    const/16 v23, 0x0

    goto :goto_13

    :cond_13
    move-object/from16 v23, p23

    :goto_13
    const/high16 v24, 0x200000

    and-int v24, v0, v24

    if-eqz v24, :cond_14

    const/16 v24, 0x0

    goto :goto_14

    :cond_14
    move-object/from16 v24, p24

    :goto_14
    const/high16 v25, 0x400000

    and-int v25, v0, v25

    if-eqz v25, :cond_15

    const/16 v25, 0x0

    goto :goto_15

    :cond_15
    move-object/from16 v25, p25

    :goto_15
    const/high16 v26, 0x800000

    and-int v26, v0, v26

    if-eqz v26, :cond_16

    .line 53
    const-string v26, "application/x-www-form-urlencoded"

    goto :goto_16

    :cond_16
    move-object/from16 v26, p26

    :goto_16
    const/high16 v27, 0x1000000

    and-int v27, v0, v27

    if-eqz v27, :cond_17

    .line 54
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v27

    goto :goto_17

    :cond_17
    move-object/from16 v27, p27

    :goto_17
    const/high16 v28, 0x2000000

    and-int v28, v0, v28

    if-eqz v28, :cond_18

    move/from16 v28, v7

    goto :goto_18

    :cond_18
    move/from16 v28, p28

    :goto_18
    const/high16 v29, 0x4000000

    and-int v29, v0, v29

    if-eqz v29, :cond_19

    goto :goto_19

    :cond_19
    move/from16 v7, p29

    :goto_19
    const/high16 v29, 0x8000000

    and-int v0, v0, v29

    if-eqz v0, :cond_1a

    const/4 v0, 0x0

    move/from16 p32, v0

    goto :goto_1a

    :cond_1a
    move/from16 p32, p30

    :goto_1a
    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    move-object/from16 p6, v3

    move/from16 p20, v4

    move-object/from16 p7, v5

    move/from16 p8, v6

    move/from16 p31, v7

    move-object/from16 p9, v8

    move-object/from16 p10, v9

    move-object/from16 p11, v10

    move/from16 p12, v11

    move/from16 p13, v12

    move-object/from16 p14, v13

    move/from16 p15, v14

    move-wide/from16 p16, v15

    move-wide/from16 p18, v17

    move-object/from16 p21, v19

    move-object/from16 p22, v20

    move-object/from16 p23, v21

    move-object/from16 p24, v22

    move-object/from16 p25, v23

    move-object/from16 p26, v24

    move-object/from16 p27, v25

    move-object/from16 p28, v26

    move-object/from16 p29, v27

    move/from16 p30, v28

    .line 29
    invoke-direct/range {p2 .. p32}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZIILjava/lang/Object;)Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p31

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-boolean v14, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    goto :goto_c

    :cond_c
    move/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    if-eqz v15, :cond_d

    iget-wide v2, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    goto :goto_d

    :cond_d
    move-wide/from16 v2, p14

    :goto_d
    and-int/lit16 v15, v1, 0x4000

    move-wide/from16 p3, v2

    if-eqz v15, :cond_e

    iget-wide v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    goto :goto_e

    :cond_e
    move-wide/from16 v1, p16

    :goto_e
    const v3, 0x8000

    and-int v3, p31, v3

    if-eqz v3, :cond_f

    iget v3, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    goto :goto_f

    :cond_f
    move/from16 v3, p18

    :goto_f
    const/high16 v15, 0x10000

    and-int v15, p31, v15

    if-eqz v15, :cond_10

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    goto :goto_10

    :cond_10
    move-object/from16 v15, p19

    :goto_10
    const/high16 v16, 0x20000

    and-int v16, p31, v16

    move-wide/from16 p5, v1

    if-eqz v16, :cond_11

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    goto :goto_11

    :cond_11
    move-object/from16 v1, p20

    :goto_11
    const/high16 v2, 0x40000

    and-int v2, p31, v2

    if-eqz v2, :cond_12

    iget-object v2, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    goto :goto_12

    :cond_12
    move-object/from16 v2, p21

    :goto_12
    const/high16 v16, 0x80000

    and-int v16, p31, v16

    move-object/from16 p7, v1

    if-eqz v16, :cond_13

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    goto :goto_13

    :cond_13
    move-object/from16 v1, p22

    :goto_13
    const/high16 v16, 0x100000

    and-int v16, p31, v16

    move-object/from16 p8, v1

    if-eqz v16, :cond_14

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    goto :goto_14

    :cond_14
    move-object/from16 v1, p23

    :goto_14
    const/high16 v16, 0x200000

    and-int v16, p31, v16

    move-object/from16 p9, v1

    if-eqz v16, :cond_15

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    goto :goto_15

    :cond_15
    move-object/from16 v1, p24

    :goto_15
    const/high16 v16, 0x400000

    and-int v16, p31, v16

    move-object/from16 p10, v1

    if-eqz v16, :cond_16

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    goto :goto_16

    :cond_16
    move-object/from16 v1, p25

    :goto_16
    const/high16 v16, 0x800000

    and-int v16, p31, v16

    move-object/from16 p11, v1

    if-eqz v16, :cond_17

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    goto :goto_17

    :cond_17
    move-object/from16 v1, p26

    :goto_17
    const/high16 v16, 0x1000000

    and-int v16, p31, v16

    move-object/from16 p12, v1

    if-eqz v16, :cond_18

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    goto :goto_18

    :cond_18
    move-object/from16 v1, p27

    :goto_18
    const/high16 v16, 0x2000000

    and-int v16, p31, v16

    move-object/from16 p13, v1

    if-eqz v16, :cond_19

    iget-boolean v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    goto :goto_19

    :cond_19
    move/from16 v1, p28

    :goto_19
    const/high16 v16, 0x4000000

    and-int v16, p31, v16

    move/from16 p14, v1

    if-eqz v16, :cond_1a

    iget-boolean v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    goto :goto_1a

    :cond_1a
    move/from16 v1, p29

    :goto_1a
    const/high16 v16, 0x8000000

    and-int v16, p31, v16

    if-eqz v16, :cond_1b

    move/from16 p15, v1

    iget v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    move/from16 p30, p15

    move/from16 p31, v1

    move-wide/from16 p17, p5

    move-object/from16 p21, p7

    move-object/from16 p23, p8

    move-object/from16 p24, p9

    move-object/from16 p25, p10

    move-object/from16 p26, p11

    move-object/from16 p27, p12

    move-object/from16 p28, p13

    move/from16 p29, p14

    move-object/from16 p22, v2

    move/from16 p19, v3

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move/from16 p7, v7

    move-object/from16 p8, v8

    move-object/from16 p9, v9

    move-object/from16 p10, v10

    move/from16 p11, v11

    move/from16 p12, v12

    move-object/from16 p13, v13

    move/from16 p14, v14

    move-object/from16 p20, v15

    move-wide/from16 p15, p3

    move-object/from16 p4, v4

    goto :goto_1b

    :cond_1b
    move/from16 p31, p30

    move/from16 p30, v1

    move-wide/from16 p15, p3

    move-wide/from16 p17, p5

    move-object/from16 p21, p7

    move-object/from16 p23, p8

    move-object/from16 p24, p9

    move-object/from16 p25, p10

    move-object/from16 p26, p11

    move-object/from16 p27, p12

    move-object/from16 p28, p13

    move/from16 p29, p14

    move-object/from16 p22, v2

    move/from16 p19, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move/from16 p7, v7

    move-object/from16 p8, v8

    move-object/from16 p9, v9

    move-object/from16 p10, v10

    move/from16 p11, v11

    move/from16 p12, v12

    move-object/from16 p13, v13

    move/from16 p14, v14

    move-object/from16 p20, v15

    :goto_1b
    move-object/from16 p3, p2

    move-object/from16 p2, p1

    move-object/from16 p1, v0

    invoke-virtual/range {p1 .. p31}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    return v0
.end method

.method public final component11()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    return v0
.end method

.method public final component12()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    return-object v0
.end method

.method public final component13()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    return v0
.end method

.method public final component14()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    return-wide v0
.end method

.method public final component15()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    return-wide v0
.end method

.method public final component16()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    return v0
.end method

.method public final component17()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    return-object v0
.end method

.method public final component18()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    return-object v0
.end method

.method public final component19()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    return-object v0
.end method

.method public final component20()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public final component21()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final component22()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component23()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    return-object v0
.end method

.method public final component24()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public final component25()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public final component26()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    return v0
.end method

.method public final component27()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    return v0
.end method

.method public final component28()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    return v0
.end method

.method public final component7()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "ZJJI",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZI)",
            "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;"
        }
    .end annotation

    const-string v0, "op"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "input"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "out"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "charset"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "format"

    move-object/from16 v1, p19

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "roundMode"

    move-object/from16 v5, p20

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputEncoding"

    move-object/from16 v6, p21

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyEncoding"

    move-object/from16 v7, p22

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    move-object/from16 v8, p26

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    move-object/from16 v11, p27

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;

    move/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v14, p13

    move-wide/from16 v15, p14

    move-wide/from16 v17, p16

    move/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v24, p23

    move-object/from16 v25, p24

    move-object/from16 v26, p25

    move/from16 v29, p28

    move/from16 v30, p29

    move/from16 v31, p30

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move-object/from16 v27, v8

    move-object/from16 v28, v11

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v11, p10

    invoke-direct/range {v1 .. v31}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZI)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    iget v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    iget v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    iget v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    if-eq v1, v3, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget-boolean v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    iget-boolean v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    if-eq v1, v3, :cond_e

    return v2

    :cond_e
    iget-wide v3, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    iget-wide v5, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_f

    return v2

    :cond_f
    iget-wide v3, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    iget-wide v5, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_10

    return v2

    :cond_10
    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    iget v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    if-eq v1, v3, :cond_11

    return v2

    :cond_11
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    return v2

    :cond_12
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    return v2

    :cond_14
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    return v2

    :cond_15
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    return v2

    :cond_16
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    return v2

    :cond_18
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    return v2

    :cond_19
    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    iget-object v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    return v2

    :cond_1a
    iget-boolean v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    iget-boolean v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    if-eq v1, v3, :cond_1b

    return v2

    :cond_1b
    iget-boolean v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    iget-boolean v3, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    if-eq v1, v3, :cond_1c

    return v2

    :cond_1c
    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    iget p1, p1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    if-eq v1, p1, :cond_1d

    return v2

    :cond_1d
    return v0
.end method

.method public final getBody()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    return-object v0
.end method

.method public final getCharset()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    return-object v0
.end method

.method public final getContentType()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public final getFormat()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    return-object v0
.end method

.method public final getGroup()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    return v0
.end method

.method public final getHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public final getIndex()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    return v0
.end method

.method public final getInput()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    return-object v0
.end method

.method public final getInputEncoding()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public final getKey()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    return-object v0
.end method

.method public final getKeyEncoding()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public final getMod()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    return v0
.end method

.method public final getMode()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    return-object v0
.end method

.method public final getOffset()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    return v0
.end method

.method public final getOp()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    return-object v0
.end method

.method public final getOut()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    return-object v0
.end method

.method public final getPath()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final getPattern()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method public final getPrime()J
    .locals 2

    .line 44
    iget-wide v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    return-wide v0
.end method

.method public final getReplacement()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    return-object v0
.end method

.method public final getRequired()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    return v0
.end method

.method public final getRoundMode()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    return-object v0
.end method

.method public final getRounds()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    return v0
.end method

.method public final getSeed()J
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    return-wide v0
.end method

.method public final getSubtract()Z
    .locals 1

    .line 42
    iget-boolean v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    return v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final getValue()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 5

    iget-object v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    if-nez v1, :cond_3

    move v1, v2

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v3, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v3, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    if-nez v1, :cond_4

    move v1, v2

    goto :goto_4

    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_4
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    if-nez v1, :cond_5

    move v1, v2

    goto :goto_5

    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_5
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    if-nez v1, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_6
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isRegex()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 32

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->op:Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->input:Ljava/lang/String;

    iget-object v3, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->out:Ljava/lang/String;

    iget-object v4, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->pattern:Ljava/lang/String;

    iget-object v5, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->replacement:Ljava/lang/String;

    iget v6, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->group:I

    iget-object v7, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->value:Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->charset:Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mode:Ljava/lang/String;

    iget v10, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->mod:I

    iget v11, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->offset:I

    iget-object v12, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->key:Ljava/lang/String;

    iget-boolean v13, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->subtract:Z

    iget-wide v14, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->seed:J

    move-wide/from16 v16, v14

    iget-wide v14, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->prime:J

    move-wide/from16 v18, v14

    iget v14, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->rounds:I

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->format:Ljava/lang/String;

    move-object/from16 v20, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->roundMode:Ljava/lang/String;

    move-object/from16 v21, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->inputEncoding:Ljava/lang/String;

    move-object/from16 v22, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->keyEncoding:Ljava/lang/String;

    move-object/from16 v23, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->path:Ljava/lang/String;

    move-object/from16 v24, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->url:Ljava/lang/String;

    move-object/from16 v25, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->body:Ljava/lang/String;

    move-object/from16 v26, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->contentType:Ljava/lang/String;

    move-object/from16 v27, v15

    iget-object v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->headers:Ljava/util/Map;

    move-object/from16 v28, v15

    iget-boolean v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->required:Z

    move/from16 v29, v15

    iget-boolean v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->isRegex:Z

    move/from16 v30, v15

    iget v15, v0, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;->index:I

    new-instance v0, Ljava/lang/StringBuilder;

    move/from16 v31, v15

    const-string v15, "RecipeStep(op="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", input="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", out="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pattern="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", replacement="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", group="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", charset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", subtract="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", seed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v1, v16

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", prime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", rounds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", format="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", roundMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", inputEncoding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", keyEncoding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", body="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", contentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", headers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", required="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isRegex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
