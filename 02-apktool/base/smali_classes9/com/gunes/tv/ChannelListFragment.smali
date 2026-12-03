.class public final Lcom/gunes/tv/ChannelListFragment;
.super Landroidx/fragment/app/Fragment;
.source "ChannelListFragment.kt"

# interfaces
.implements Lcom/gunes/tv/IListFragment;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ChannelListFragment$Companion;,
        Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelListFragment.kt\ncom/gunes/tv/ChannelListFragment\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,453:1\n1#2:454\n1#2:465\n1#2:478\n1617#3,9:455\n1869#3:464\n1870#3:466\n1626#3:467\n1617#3,9:468\n1869#3:477\n1870#3:479\n1626#3:480\n774#3:481\n865#3,2:482\n774#3:484\n865#3,2:485\n1563#3:487\n1634#3,3:488\n37#4,2:491\n*S KotlinDebug\n*F\n+ 1 ChannelListFragment.kt\ncom/gunes/tv/ChannelListFragment\n*L\n348#1:465\n349#1:478\n348#1:455,9\n348#1:464\n348#1:466\n348#1:467\n349#1:468,9\n349#1:477\n349#1:479\n349#1:480\n197#1:481\n197#1:482,2\n375#1:484\n375#1:485,2\n377#1:487\n377#1:488,3\n377#1:491,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00f0\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0012\u0008\u0007\u0018\u0000 \u00e2\u00012\u00020\u00012\u00020\u0002:\u0004\u00e1\u0001\u00e2\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u000f\u0010\u00bd\u0001\u001a\u00020[H\u0000\u00a2\u0006\u0003\u0008\u00be\u0001J\u0013\u0010\u00bf\u0001\u001a\u00030\u00c0\u00012\u0007\u0010\u00c1\u0001\u001a\u00020[H\u0016J\u0016\u0010\u00c2\u0001\u001a\u00030\u00c0\u00012\n\u0010\u00c3\u0001\u001a\u0005\u0018\u00010\u00c4\u0001H\u0016J\u0014\u0010\u00c5\u0001\u001a\u00030\u00c0\u00012\u0008\u0010\u00c6\u0001\u001a\u00030\u00c4\u0001H\u0016J,\u0010\u00c7\u0001\u001a\u00030\u00c8\u00012\u0008\u0010\u00c9\u0001\u001a\u00030\u00ca\u00012\n\u0010\u00cb\u0001\u001a\u0005\u0018\u00010\u00cc\u00012\n\u0010\u00c3\u0001\u001a\u0005\u0018\u00010\u00c4\u0001H\u0016J \u0010\u00cd\u0001\u001a\u00030\u00c0\u00012\u0008\u0010\u00ce\u0001\u001a\u00030\u00c8\u00012\n\u0010\u00c3\u0001\u001a\u0005\u0018\u00010\u00c4\u0001H\u0017J\u0014\u0010\u00cf\u0001\u001a\u00030\u00c0\u00012\u0008\u0010\u00d0\u0001\u001a\u00030\u00d1\u0001H\u0016J\t\u0010\u00d2\u0001\u001a\u00020[H\u0002J\n\u0010\u00d3\u0001\u001a\u00030\u00c0\u0001H\u0016J\n\u0010\u00d4\u0001\u001a\u00030\u00c0\u0001H\u0016J\n\u0010\u00d5\u0001\u001a\u00030\u00c0\u0001H\u0016J\u0013\u0010\u00d6\u0001\u001a\u00030\u00c0\u00012\u0007\u0010\u00d7\u0001\u001a\u00020&H\u0016J\u0013\u0010\u00d8\u0001\u001a\u00030\u00c0\u00012\u0007\u0010\u00d9\u0001\u001a\u00020[H\u0016J\u0014\u0010\u00da\u0001\u001a\u00030\u00c0\u00012\u0008\u0010}\u001a\u0004\u0018\u00010&H\u0016J\u0013\u0010\u00db\u0001\u001a\u00030\u00c0\u00012\u0007\u0010\u00dc\u0001\u001a\u00020&H\u0016J\n\u0010\u00dd\u0001\u001a\u00030\u00c0\u0001H\u0003JB\u0010\u00de\u0001\u001a\u00030\u00c0\u00012\r\u0010\u00df\u0001\u001a\u0008\u0012\u0004\u0012\u00020-0,2\'\u0010\u00e0\u0001\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u00010Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u0001`HH\u0017R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u00068@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\u0008R\u001a\u0010\r\u001a\u00020\u000eX\u0080.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u001c\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0004\u0008\u001d\u0010\u001eR\u001c\u0010\u001f\u001a\u0004\u0018\u00010 X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$R\u001c\u0010%\u001a\u0004\u0018\u00010&X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\'\u0010(\"\u0004\u0008)\u0010*R \u0010+\u001a\u0008\u0012\u0004\u0012\u00020-0,X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008.\u0010/\"\u0004\u00080\u00101R \u00102\u001a\u0008\u0012\u0004\u0012\u00020-03X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00084\u0010/\"\u0004\u00085\u00101R\u0014\u00106\u001a\u000207X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00088\u00109R\u001b\u0010:\u001a\u00020;8@X\u0080\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008>\u0010?\u001a\u0004\u0008<\u0010=R\u001b\u0010@\u001a\u00020A8@X\u0080\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008D\u0010?\u001a\u0004\u0008B\u0010CR4\u0010E\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010G0Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010G`HX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008I\u0010JR\u001c\u0010K\u001a\u0004\u0018\u00010&X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008L\u0010(\"\u0004\u0008M\u0010*R \u0010N\u001a\u0008\u0012\u0004\u0012\u00020&0,X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008O\u0010/\"\u0004\u0008P\u00101R\u001c\u0010Q\u001a\u0004\u0018\u00010&X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008R\u0010(\"\u0004\u0008S\u0010*R\u001c\u0010T\u001a\u0004\u0018\u00010&X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008U\u0010(\"\u0004\u0008V\u0010*R \u0010W\u001a\u0008\u0012\u0004\u0012\u00020&0,X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008X\u0010/\"\u0004\u0008Y\u00101R\u001a\u0010Z\u001a\u00020[X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\\\u0010]\"\u0004\u0008^\u0010_R\u001a\u0010`\u001a\u00020[X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008a\u0010]\"\u0004\u0008b\u0010_R\u001a\u0010c\u001a\u00020[X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008d\u0010]\"\u0004\u0008e\u0010_R\u001a\u0010f\u001a\u00020gX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008h\u0010i\"\u0004\u0008j\u0010kR\u001a\u0010l\u001a\u00020[X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008m\u0010]\"\u0004\u0008n\u0010_R\u0014\u0010o\u001a\u00020&X\u0080D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008p\u0010(R\u0014\u0010q\u001a\u00020gX\u0080D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008r\u0010iR:\u0010s\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u00010Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&\u0018\u0001`HX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008t\u0010J\"\u0004\u0008u\u0010vR\u001c\u0010w\u001a\u0004\u0018\u00010xX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008y\u0010z\"\u0004\u0008{\u0010|R\u001c\u0010}\u001a\u0004\u0018\u00010&X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008~\u0010(\"\u0004\u0008\u007f\u0010*R\u001d\u0010\u0080\u0001\u001a\u00020[X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0081\u0001\u0010]\"\u0005\u0008\u0082\u0001\u0010_R\"\u0010\u0083\u0001\u001a\u0005\u0018\u00010\u0084\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u0085\u0001\u0010\u0086\u0001\"\u0006\u0008\u0087\u0001\u0010\u0088\u0001R\"\u0010\u0089\u0001\u001a\u0005\u0018\u00010\u008a\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u008b\u0001\u0010\u008c\u0001\"\u0006\u0008\u008d\u0001\u0010\u008e\u0001R \u0010\u008f\u0001\u001a\u00030\u0090\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u0091\u0001\u0010\u0092\u0001\"\u0006\u0008\u0093\u0001\u0010\u0094\u0001R\u0018\u0010\u0095\u0001\u001a\u00030\u0090\u0001X\u0080\u0004\u00a2\u0006\n\n\u0000\u001a\u0006\u0008\u0096\u0001\u0010\u0092\u0001R\u0018\u0010\u0097\u0001\u001a\u00030\u0090\u0001X\u0080\u0004\u00a2\u0006\n\n\u0000\u001a\u0006\u0008\u0098\u0001\u0010\u0092\u0001R2\u0010\u0099\u0001\u001a\u001e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&0Fj\u000e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&`HX\u0080\u0004\u00a2\u0006\t\n\u0000\u001a\u0005\u0008\u009a\u0001\u0010JR\"\u0010\u009b\u0001\u001a\u0005\u0018\u00010\u009c\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u009d\u0001\u0010\u009e\u0001\"\u0006\u0008\u009f\u0001\u0010\u00a0\u0001R2\u0010\u00a1\u0001\u001a\u001e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&0Fj\u000e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&`HX\u0080\u0004\u00a2\u0006\t\n\u0000\u001a\u0005\u0008\u00a2\u0001\u0010JR6\u0010\u00a3\u0001\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&0Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&`HX\u0080\u0004\u00a2\u0006\t\n\u0000\u001a\u0005\u0008\u00a4\u0001\u0010JR6\u0010\u00a5\u0001\u001a\"\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&0Fj\u0010\u0012\u0004\u0012\u00020&\u0012\u0006\u0012\u0004\u0018\u00010&`HX\u0080\u0004\u00a2\u0006\t\n\u0000\u001a\u0005\u0008\u00a6\u0001\u0010JR\u001f\u0010\u00a7\u0001\u001a\u0004\u0018\u00010&X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u00a8\u0001\u0010(\"\u0005\u0008\u00a9\u0001\u0010*R\"\u0010\u00aa\u0001\u001a\u0005\u0018\u00010\u00ab\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u00ac\u0001\u0010\u00ad\u0001\"\u0006\u0008\u00ae\u0001\u0010\u00af\u0001R!\u0010\u00b0\u0001\u001a\u0004\u0018\u00010-X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u00b1\u0001\u0010\u00b2\u0001\"\u0006\u0008\u00b3\u0001\u0010\u00b4\u0001R\"\u0010\u00b5\u0001\u001a\u0005\u0018\u00010\u0084\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u00b6\u0001\u0010\u0086\u0001\"\u0006\u0008\u00b7\u0001\u0010\u0088\u0001R \u0010\u00b8\u0001\u001a\u00030\u00b9\u00018@X\u0080\u0084\u0002\u00a2\u0006\u000f\n\u0005\u0008\u00bc\u0001\u0010?\u001a\u0006\u0008\u00ba\u0001\u0010\u00bb\u0001\u00a8\u0006\u00e3\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelListFragment;",
        "Landroidx/fragment/app/Fragment;",
        "Lcom/gunes/tv/IListFragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/FragmentChannelListBinding;",
        "get_binding$app_release",
        "()Lcom/gunes/tv/databinding/FragmentChannelListBinding;",
        "set_binding$app_release",
        "(Lcom/gunes/tv/databinding/FragmentChannelListBinding;)V",
        "binding",
        "getBinding$app_release",
        "categoryAdapter",
        "Lcom/gunes/tv/CategoryAdapter;",
        "getCategoryAdapter$app_release",
        "()Lcom/gunes/tv/CategoryAdapter;",
        "setCategoryAdapter$app_release",
        "(Lcom/gunes/tv/CategoryAdapter;)V",
        "gridChannelAdapter",
        "Lcom/gunes/tv/ChannelAdapter;",
        "getGridChannelAdapter$app_release",
        "()Lcom/gunes/tv/ChannelAdapter;",
        "setGridChannelAdapter$app_release",
        "(Lcom/gunes/tv/ChannelAdapter;)V",
        "gridItemDecoration",
        "Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;",
        "getGridItemDecoration$app_release",
        "()Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;",
        "setGridItemDecoration$app_release",
        "(Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;)V",
        "itemTouchHelper",
        "Landroidx/recyclerview/widget/ItemTouchHelper;",
        "getItemTouchHelper$app_release",
        "()Landroidx/recyclerview/widget/ItemTouchHelper;",
        "setItemTouchHelper$app_release",
        "(Landroidx/recyclerview/widget/ItemTouchHelper;)V",
        "providerId",
        "",
        "getProviderId$app_release",
        "()Ljava/lang/String;",
        "setProviderId$app_release",
        "(Ljava/lang/String;)V",
        "allChannels",
        "",
        "Lcom/gunes/tv/Channel;",
        "getAllChannels$app_release",
        "()Ljava/util/List;",
        "setAllChannels$app_release",
        "(Ljava/util/List;)V",
        "favoriteChannels",
        "",
        "getFavoriteChannels$app_release",
        "setFavoriteChannels$app_release",
        "gson",
        "Lcom/google/gson/Gson;",
        "getGson$app_release",
        "()Lcom/google/gson/Gson;",
        "prefsManager",
        "Lcom/gunes/tv/CategoryPreferenceManager;",
        "getPrefsManager$app_release",
        "()Lcom/gunes/tv/CategoryPreferenceManager;",
        "prefsManager$delegate",
        "Lkotlin/Lazy;",
        "sortPrefs",
        "Landroid/content/SharedPreferences;",
        "getSortPrefs$app_release",
        "()Landroid/content/SharedPreferences;",
        "sortPrefs$delegate",
        "categoryScrollStates",
        "Ljava/util/HashMap;",
        "Landroid/os/Parcelable;",
        "Lkotlin/collections/HashMap;",
        "getCategoryScrollStates$app_release",
        "()Ljava/util/HashMap;",
        "selectedCountry",
        "getSelectedCountry$app_release",
        "setSelectedCountry$app_release",
        "allCountries",
        "getAllCountries$app_release",
        "setAllCountries$app_release",
        "selectedCategory",
        "getSelectedCategory$app_release",
        "setSelectedCategory$app_release",
        "authorizedHiddenCategoryName",
        "getAuthorizedHiddenCategoryName$app_release",
        "setAuthorizedHiddenCategoryName$app_release",
        "allCategories",
        "getAllCategories$app_release",
        "setAllCategories$app_release",
        "isGridMode",
        "",
        "isGridMode$app_release",
        "()Z",
        "setGridMode$app_release",
        "(Z)V",
        "isEditMode",
        "isEditMode$app_release",
        "setEditMode$app_release",
        "isReordering",
        "isReordering$app_release",
        "setReordering$app_release",
        "reorderPosition",
        "",
        "getReorderPosition$app_release",
        "()I",
        "setReorderPosition$app_release",
        "(I)V",
        "isMenuVisible",
        "isMenuVisible$app_release",
        "setMenuVisible$app_release",
        "RECENTLY_WATCHED_KEY",
        "getRECENTLY_WATCHED_KEY$app_release",
        "MAX_RECENT_CHANNELS",
        "getMAX_RECENT_CHANNELS$app_release",
        "customHeaders",
        "getCustomHeaders$app_release",
        "setCustomHeaders$app_release",
        "(Ljava/util/HashMap;)V",
        "categoryListLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getCategoryListLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "setCategoryListLongPressHandler$app_release",
        "(Lcom/gunes/tv/RemoteLongPressHandler;)V",
        "epgUrl",
        "getEpgUrl$app_release",
        "setEpgUrl$app_release",
        "isEpgLoading",
        "isEpgLoading$app_release",
        "setEpgLoading$app_release",
        "epgRefreshJob",
        "Lkotlinx/coroutines/Job;",
        "getEpgRefreshJob$app_release",
        "()Lkotlinx/coroutines/Job;",
        "setEpgRefreshJob$app_release",
        "(Lkotlinx/coroutines/Job;)V",
        "epgCache",
        "Lcom/gunes/tv/EpgCache;",
        "getEpgCache$app_release",
        "()Lcom/gunes/tv/EpgCache;",
        "setEpgCache$app_release",
        "(Lcom/gunes/tv/EpgCache;)V",
        "lastEpgNetworkFetchAt",
        "",
        "getLastEpgNetworkFetchAt$app_release",
        "()J",
        "setLastEpgNetworkFetchAt$app_release",
        "(J)V",
        "epgCacheTtlMs",
        "getEpgCacheTtlMs$app_release",
        "epgMinNetworkIntervalMs",
        "getEpgMinNetworkIntervalMs$app_release",
        "normalizedChannelNames",
        "getNormalizedChannelNames$app_release",
        "lastEpgResult",
        "Lcom/gunes/tv/EpgParser$EpgResult;",
        "getLastEpgResult$app_release",
        "()Lcom/gunes/tv/EpgParser$EpgResult;",
        "setLastEpgResult$app_release",
        "(Lcom/gunes/tv/EpgParser$EpgResult;)V",
        "epgStringPool",
        "getEpgStringPool$app_release",
        "channelEpgCache",
        "getChannelEpgCache$app_release",
        "channelEpgFullCache",
        "getChannelEpgFullCache$app_release",
        "pendingEpgRefreshReason",
        "getPendingEpgRefreshReason$app_release",
        "setPendingEpgRefreshReason$app_release",
        "previewPlayer",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "getPreviewPlayer$app_release",
        "()Landroidx/media3/exoplayer/ExoPlayer;",
        "setPreviewPlayer$app_release",
        "(Landroidx/media3/exoplayer/ExoPlayer;)V",
        "currentPreviewChannel",
        "getCurrentPreviewChannel$app_release",
        "()Lcom/gunes/tv/Channel;",
        "setCurrentPreviewChannel$app_release",
        "(Lcom/gunes/tv/Channel;)V",
        "previewJob",
        "getPreviewJob$app_release",
        "setPreviewJob$app_release",
        "playerViewModel",
        "Lcom/gunes/tv/PlayerViewModel;",
        "getPlayerViewModel$app_release",
        "()Lcom/gunes/tv/PlayerViewModel;",
        "playerViewModel$delegate",
        "isCategoryAdapterInitialized",
        "isCategoryAdapterInitialized$app_release",
        "onHiddenChanged",
        "",
        "hidden",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onSaveInstanceState",
        "outState",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onViewCreated",
        "view",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "moveFocusToBottomNavIfAtListEnd",
        "onPause",
        "onDestroyView",
        "showLoading",
        "showError",
        "message",
        "showRefreshIndicator",
        "show",
        "updateEpgUrl",
        "triggerEpgRefreshIfPossible",
        "reason",
        "loadChannels",
        "updateChannels",
        "channels",
        "headers",
        "GridSpacingItemDecoration",
        "Companion",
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

.field private static final ARG_PROVIDER_ID:Ljava/lang/String; = "provider_id"

.field public static final Companion:Lcom/gunes/tv/ChannelListFragment$Companion;


# instance fields
.field private final MAX_RECENT_CHANNELS:I

.field private final RECENTLY_WATCHED_KEY:Ljava/lang/String;

.field private _binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

.field private allCategories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private allChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private allCountries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private authorizedHiddenCategoryName:Ljava/lang/String;

.field public categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

.field private categoryListLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field private final categoryScrollStates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation
.end field

.field private final channelEpgCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final channelEpgFullCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private currentPreviewChannel:Lcom/gunes/tv/Channel;

.field private customHeaders:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private epgCache:Lcom/gunes/tv/EpgCache;

.field private final epgCacheTtlMs:J

.field private final epgMinNetworkIntervalMs:J

.field private epgRefreshJob:Lkotlinx/coroutines/Job;

.field private final epgStringPool:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private epgUrl:Ljava/lang/String;

.field private favoriteChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

.field private gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

.field private final gson:Lcom/google/gson/Gson;

.field private isEditMode:Z

.field private isEpgLoading:Z

.field private isGridMode:Z

.field private isMenuVisible:Z

.field private isReordering:Z

.field private itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

.field private lastEpgNetworkFetchAt:J

.field private lastEpgResult:Lcom/gunes/tv/EpgParser$EpgResult;

.field private final normalizedChannelNames:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pendingEpgRefreshReason:Ljava/lang/String;

.field private final playerViewModel$delegate:Lkotlin/Lazy;

.field private final prefsManager$delegate:Lkotlin/Lazy;

.field private previewJob:Lkotlinx/coroutines/Job;

.field private previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

.field private providerId:Ljava/lang/String;

.field private reorderPosition:I

.field private selectedCategory:Ljava/lang/String;

.field private selectedCountry:Ljava/lang/String;

.field private final sortPrefs$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$3MPH88UtVjhNFwMvRvC6VWeJQ24(Lcom/gunes/tv/ChannelListFragment;)Landroid/content/SharedPreferences;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->sortPrefs_delegate$lambda$0(Lcom/gunes/tv/ChannelListFragment;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$4bTMFDv_rR1j0_4Bd8q1RMx6_Sk(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->updateChannels$lambda$6(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9sDOVBfEkrMqsDK7vTu85kyYAWw(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->prefsManager_delegate$lambda$0(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$AYqTpBud94rOcdmuHa8EOkmQZgw(Lcom/gunes/tv/ChannelListFragment;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->onViewCreated$lambda$1(Lcom/gunes/tv/ChannelListFragment;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LI5kmvVJLOMSRt3jTz1HKENWabU(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->playerViewModel_delegate$lambda$0(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SPt8Knfm9lX_t3nJf2Xo_eiAtJ0(Lcom/gunes/tv/ChannelListFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelListFragment;->onViewCreated$lambda$2(Lcom/gunes/tv/ChannelListFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$STpoJTYze8I4AWiSpeKyjg6un2o(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XuCgJ4n2EYRuGPMXv9b3QpFgTro(Ljava/util/List;Lcom/gunes/tv/ChannelListFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelListFragment;->updateChannels$lambda$5$2(Ljava/util/List;Lcom/gunes/tv/ChannelListFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$cpAub8NaZo-6i7er3SAbrg-BsI0(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->updateChannels$lambda$4(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hJxrKdm2mWTyXEuJHK2mUiOW6S0(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->onHiddenChanged$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nSUzBohg0M67YrjNkYPDMCm3uPQ(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->updateChannels$lambda$7(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pik_xNSFsGw-OrkxeykrMCUgvK4(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelListFragment;->updateChannels$lambda$5(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uMAP413VMvDMSSrAtBL4JCZ-PC4(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->onHiddenChanged$lambda$1$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yTNua0JH3wlEaLoq0vSa8KI9-Gw(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment;->updateChannels$lambda$6$0(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/ChannelListFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/ChannelListFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/ChannelListFragment;->Companion:Lcom/gunes/tv/ChannelListFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/ChannelListFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 45
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->favoriteChannels:Ljava/util/List;

    .line 47
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->gson:Lcom/google/gson/Gson;

    .line 50
    new-instance v0, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->prefsManager$delegate:Lkotlin/Lazy;

    .line 51
    new-instance v0, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->sortPrefs$delegate:Lkotlin/Lazy;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->categoryScrollStates:Ljava/util/HashMap;

    .line 58
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allCountries:Ljava/util/List;

    .line 61
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allCategories:Ljava/util/List;

    const/4 v0, -0x1

    .line 65
    iput v0, p0, Lcom/gunes/tv/ChannelListFragment;->reorderPosition:I

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isMenuVisible:Z

    .line 67
    const-string/jumbo v0, "recently_watched_channels"

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->RECENTLY_WATCHED_KEY:Ljava/lang/String;

    const/16 v0, 0x14

    .line 68
    iput v0, p0, Lcom/gunes/tv/ChannelListFragment;->MAX_RECENT_CHANNELS:I

    const-wide/32 v0, 0xdbba0

    .line 78
    iput-wide v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgCacheTtlMs:J

    const-wide/32 v0, 0xea60

    .line 79
    iput-wide v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgMinNetworkIntervalMs:J

    .line 80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->normalizedChannelNames:Ljava/util/HashMap;

    .line 82
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgStringPool:Ljava/util/HashMap;

    .line 83
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgCache:Ljava/util/HashMap;

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgFullCache:Ljava/util/HashMap;

    .line 93
    new-instance v0, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private final loadChannels()V
    .locals 6

    .line 323
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->providerId:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 324
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    instance-of v2, v1, Lcom/gunes/tv/MainActivity;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_3

    .line 325
    invoke-virtual {v1}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/Provider;

    invoke-virtual {v5}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v3, v4

    :cond_2
    check-cast v3, Lcom/gunes/tv/Provider;

    :cond_3
    if-eqz v3, :cond_4

    .line 326
    invoke-static {v1, v3}, Lcom/gunes/tv/MainActivityChannelFetchKt;->fetchChannels(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;)V

    :cond_4
    return-void
.end method

.method private final moveFocusToBottomNavIfAtListEnd()Z
    .locals 3

    .line 243
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 244
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 245
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v1, v0, Lcom/gunes/tv/MainActivity;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->requestBottomNavFocus()V

    :cond_3
    return v2

    :cond_4
    :goto_1
    return v1
.end method

.method private static final onHiddenChanged$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->forceRefreshAllChannelAdapters(Lcom/gunes/tv/ChannelListFragment;)V

    :cond_0
    return-void
.end method

.method private static final onHiddenChanged$lambda$1$0(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->findAndFocusChannel(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 5

    .line 197
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 481
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 482
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/Channel;

    .line 198
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    const-string v4, "Di\u011fer"

    .line 199
    :cond_1
    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 482
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 483
    :cond_2
    check-cast v1, Ljava/util/List;

    .line 201
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, v1, v0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->applySavedSortOrder(Lcom/gunes/tv/ChannelListFragment;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 202
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {p0, v0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->switchToGridMode(Lcom/gunes/tv/ChannelListFragment;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-void

    :catch_0
    move-exception p0

    .line 204
    const-string v0, "Ekran d\u00f6nd\u00fc\u011f\u00fcnde Grid yenileme hatas\u0131"

    check-cast p0, Ljava/lang/Throwable;

    const-string v1, "ChannelListFragment"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static final onViewCreated$lambda$1(Lcom/gunes/tv/ChannelListFragment;I)Lkotlin/Unit;
    .locals 0

    .line 212
    invoke-direct {p0}, Lcom/gunes/tv/ChannelListFragment;->moveFocusToBottomNavIfAtListEnd()Z

    .line 213
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onViewCreated$lambda$2(Lcom/gunes/tv/ChannelListFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 217
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->categoryListLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-ne p1, v0, :cond_0

    return v0

    .line 220
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_4

    const/16 p1, 0x13

    if-ne p2, p1, :cond_3

    .line 222
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    instance-of p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p2, :cond_1

    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 223
    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p1

    if-nez p1, :cond_2

    .line 224
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->showMenu(Lcom/gunes/tv/ChannelListFragment;)V

    .line 225
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButton;->requestFocus()Z

    return v0

    :cond_2
    return v1

    :cond_3
    const/16 p1, 0x14

    if-ne p2, p1, :cond_4

    .line 228
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ne p1, v0, :cond_4

    .line 229
    invoke-direct {p0}, Lcom/gunes/tv/ChannelListFragment;->moveFocusToBottomNavIfAtListEnd()Z

    move-result p0

    return p0

    :cond_4
    return v1
.end method

.method private static final playerViewModel_delegate$lambda$0(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.gunes.tv.MainActivity"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/gunes/tv/MainActivity;

    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p0

    return-object p0
.end method

.method private static final prefsManager_delegate$lambda$0(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 2

    .line 50
    new-instance v0, Lcom/gunes/tv/CategoryPreferenceManager;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v1, "requireContext(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lcom/gunes/tv/CategoryPreferenceManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static final sortPrefs_delegate$lambda$0(Lcom/gunes/tv/ChannelListFragment;)Landroid/content/SharedPreferences;
    .locals 2

    .line 52
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "channel_sort_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static final updateChannels$lambda$4(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V
    .locals 0

    .line 369
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->findAndFocusChannel(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    return-void
.end method

.method private static final updateChannels$lambda$5(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 3

    if-eqz p0, :cond_2

    .line 375
    invoke-virtual {p0}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_2

    check-cast p0, Ljava/lang/Iterable;

    .line 484
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    check-cast p3, Ljava/util/Collection;

    .line 485
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/Provider;

    .line 375
    invoke-virtual {v1}, Lcom/gunes/tv/Provider;->getSource()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TV"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 485
    invoke-interface {p3, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 486
    :cond_1
    check-cast p3, Ljava/util/List;

    goto :goto_1

    :cond_2
    const/4 p3, 0x0

    :goto_1
    if-nez p3, :cond_3

    .line 375
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p3

    .line 376
    :cond_3
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-le p0, v0, :cond_5

    .line 377
    move-object p0, p3

    check-cast p0, Ljava/lang/Iterable;

    .line 487
    new-instance p2, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 488
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 489
    check-cast v0, Lcom/gunes/tv/Provider;

    .line 377
    invoke-virtual {v0}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    .line 489
    invoke-interface {p2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 490
    :cond_4
    check-cast p2, Ljava/util/List;

    .line 487
    check-cast p2, Ljava/util/Collection;

    .line 492
    new-array p0, v1, [Ljava/lang/String;

    invoke-interface {p2, p0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    .line 377
    check-cast p0, [Ljava/lang/String;

    .line 378
    new-instance p2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 379
    const-string v0, "Kaynak / Liste Se\u00e7"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    .line 380
    check-cast p0, [Ljava/lang/CharSequence;

    new-instance v0, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3, p1}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p2, p0, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 388
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 390
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Mevcut kaynak: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final updateChannels$lambda$5$2(Ljava/util/List;Lcom/gunes/tv/ChannelListFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 381
    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/Provider;

    .line 382
    invoke-virtual {p0}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object p2

    iget-object p3, p1, Lcom/gunes/tv/ChannelListFragment;->providerId:Ljava/lang/String;

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 383
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 384
    sget p2, Lcom/gunes/tv/R$id;->main_content:I

    sget-object p3, Lcom/gunes/tv/ChannelListFragment;->Companion:Lcom/gunes/tv/ChannelListFragment$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/gunes/tv/ChannelListFragment$Companion;->newInstance(Ljava/lang/String;)Lcom/gunes/tv/ChannelListFragment;

    move-result-object p0

    check-cast p0, Landroidx/fragment/app/Fragment;

    invoke-virtual {p1, p2, p0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 385
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method

.method private static final updateChannels$lambda$6(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 2

    .line 395
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 396
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void

    .line 398
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 400
    sget v0, Lcom/gunes/tv/R$id;->channel_recycler_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p0, :cond_2

    .line 401
    new-instance v0, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda4;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method private static final updateChannels$lambda$6$0(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 402
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private static final updateChannels$lambda$7(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 2

    const/4 v0, 0x0

    .line 409
    const-string/jumbo v1, "updateChannels_post"

    invoke-static {p0, v0, v1}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->startEpgFlow(Lcom/gunes/tv/ChannelListFragment;ZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getAllCategories$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allCategories:Ljava/util/List;

    return-object v0
.end method

.method public final getAllChannels$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    return-object v0
.end method

.method public final getAllCountries$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allCountries:Ljava/util/List;

    return-object v0
.end method

.method public final getAuthorizedHiddenCategoryName$app_release()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    return-object v0
.end method

.method public final getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "categoryAdapter"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCategoryListLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->categoryListLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method

.method public final getCategoryScrollStates$app_release()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/os/Parcelable;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->categoryScrollStates:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getChannelEpgCache$app_release()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgCache:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getChannelEpgFullCache$app_release()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgFullCache:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getCurrentPreviewChannel$app_release()Lcom/gunes/tv/Channel;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->currentPreviewChannel:Lcom/gunes/tv/Channel;

    return-object v0
.end method

.method public final getCustomHeaders$app_release()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->customHeaders:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getEpgCache$app_release()Lcom/gunes/tv/EpgCache;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgCache:Lcom/gunes/tv/EpgCache;

    return-object v0
.end method

.method public final getEpgCacheTtlMs$app_release()J
    .locals 2

    .line 78
    iget-wide v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgCacheTtlMs:J

    return-wide v0
.end method

.method public final getEpgMinNetworkIntervalMs$app_release()J
    .locals 2

    .line 79
    iget-wide v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgMinNetworkIntervalMs:J

    return-wide v0
.end method

.method public final getEpgRefreshJob$app_release()Lkotlinx/coroutines/Job;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgRefreshJob:Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method public final getEpgStringPool$app_release()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgStringPool:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getEpgUrl$app_release()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getFavoriteChannels$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->favoriteChannels:Ljava/util/List;

    return-object v0
.end method

.method public final getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    return-object v0
.end method

.method public final getGridItemDecoration$app_release()Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

    return-object v0
.end method

.method public final getGson$app_release()Lcom/google/gson/Gson;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->gson:Lcom/google/gson/Gson;

    return-object v0
.end method

.method public final getItemTouchHelper$app_release()Landroidx/recyclerview/widget/ItemTouchHelper;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    return-object v0
.end method

.method public final getLastEpgNetworkFetchAt$app_release()J
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/gunes/tv/ChannelListFragment;->lastEpgNetworkFetchAt:J

    return-wide v0
.end method

.method public final getLastEpgResult$app_release()Lcom/gunes/tv/EpgParser$EpgResult;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->lastEpgResult:Lcom/gunes/tv/EpgParser$EpgResult;

    return-object v0
.end method

.method public final getMAX_RECENT_CHANNELS$app_release()I
    .locals 1

    .line 68
    iget v0, p0, Lcom/gunes/tv/ChannelListFragment;->MAX_RECENT_CHANNELS:I

    return v0
.end method

.method public final getNormalizedChannelNames$app_release()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->normalizedChannelNames:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getPendingEpgRefreshReason$app_release()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->pendingEpgRefreshReason:Ljava/lang/String;

    return-object v0
.end method

.method public final getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->playerViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/PlayerViewModel;

    return-object v0
.end method

.method public final getPrefsManager$app_release()Lcom/gunes/tv/CategoryPreferenceManager;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->prefsManager$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/CategoryPreferenceManager;

    return-object v0
.end method

.method public final getPreviewJob$app_release()Lkotlinx/coroutines/Job;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->previewJob:Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method public final getPreviewPlayer$app_release()Landroidx/media3/exoplayer/ExoPlayer;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-object v0
.end method

.method public final getProviderId$app_release()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->providerId:Ljava/lang/String;

    return-object v0
.end method

.method public final getRECENTLY_WATCHED_KEY$app_release()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->RECENTLY_WATCHED_KEY:Ljava/lang/String;

    return-object v0
.end method

.method public final getReorderPosition$app_release()I
    .locals 1

    .line 65
    iget v0, p0, Lcom/gunes/tv/ChannelListFragment;->reorderPosition:I

    return v0
.end method

.method public final getSelectedCategory$app_release()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    return-object v0
.end method

.method public final getSelectedCountry$app_release()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCountry:Ljava/lang/String;

    return-object v0
.end method

.method public final getSortPrefs$app_release()Landroid/content/SharedPreferences;
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->sortPrefs$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public final get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    return-object v0
.end method

.method public final isCategoryAdapterInitialized$app_release()Z
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isEditMode$app_release()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isEditMode:Z

    return v0
.end method

.method public final isEpgLoading$app_release()Z
    .locals 1

    .line 74
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isEpgLoading:Z

    return v0
.end method

.method public final isGridMode$app_release()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    return v0
.end method

.method public final isMenuVisible$app_release()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isMenuVisible:Z

    return v0
.end method

.method public final isReordering$app_release()Z
    .locals 1

    .line 64
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isReordering:Z

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 238
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    iget-boolean p1, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->filterChannels(Lcom/gunes/tv/ChannelListFragment;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 129
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 130
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "provider_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->providerId:Ljava/lang/String;

    :cond_0
    if-eqz p1, :cond_1

    .line 132
    const-string v0, "isGridMode"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    .line 133
    const-string/jumbo v0, "selectedCategory"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    .line 134
    const-string/jumbo v0, "selectedCountry"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCountry:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 149
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    .line 150
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 3

    .line 255
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->releaseLivePreview(Lcom/gunes/tv/ChannelListFragment;)V

    .line 256
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 257
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->persistVisibleGridOrder(Lcom/gunes/tv/ChannelListFragment;)Z

    .line 258
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgRefreshJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgStringPool:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 260
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgCache:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 261
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgFullCache:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 262
    iput-object v1, p0, Lcom/gunes/tv/ChannelListFragment;->pendingEpgRefreshReason:Ljava/lang/String;

    .line 263
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->normalizedChannelNames:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 264
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->categoryListLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 265
    :cond_1
    iput-object v1, p0, Lcom/gunes/tv/ChannelListFragment;->categoryListLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    .line 266
    iput-object v1, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    .line 267
    iput-object v1, p0, Lcom/gunes/tv/ChannelListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 6

    .line 104
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    if-eqz p1, :cond_0

    .line 106
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->stopLivePreview(Lcom/gunes/tv/ChannelListFragment;)V

    return-void

    .line 108
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->currentPreviewChannel:Lcom/gunes/tv/Channel;

    if-nez p1, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->findInitialPreviewChannel(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/Channel;

    move-result-object p1

    :cond_1
    move-object v1, p1

    if-eqz v1, :cond_2

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    .line 109
    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->setupLivePreview$default(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;JILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    move-object v0, p0

    .line 110
    :goto_0
    const-string p1, "ChannelListFragment"

    const-string v1, "Fragment g\u00f6sterildi, odak kontrol ediliyor."

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget-object p1, v0, Lcom/gunes/tv/ChannelListFragment;->channelEpgCache:Ljava/util/HashMap;

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, v0, Lcom/gunes/tv/ChannelListFragment;->channelEpgFullCache:Ljava/util/HashMap;

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 112
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v1, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 118
    :cond_4
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getPlayerViewModel$app_release()Lcom/gunes/tv/PlayerViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerViewModel;->getLastPlayedChannelId()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 119
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    new-instance v2, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 250
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 251
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->stopLivePreview(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 140
    const-string v0, "isGridMode"

    iget-boolean v1, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 141
    const-string/jumbo v0, "selectedCategory"

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string/jumbo v0, "selectedCountry"

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCountry:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 156
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->loadFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)Ljava/util/List;

    .line 157
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->setupCategoryAdapter(Lcom/gunes/tv/ChannelListFragment;)V

    .line 158
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->setupTopMenu(Lcom/gunes/tv/ChannelListFragment;)V

    .line 159
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->setupScrollListener(Lcom/gunes/tv/ChannelListFragment;)V

    .line 160
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 161
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 162
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v2, 0x18

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    .line 164
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 166
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    .line 167
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v2

    const-string v3, "getViewLifecycleOwner(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    new-instance v3, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;

    invoke-direct {v3, p0}, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    check-cast v3, Landroidx/activity/OnBackPressedCallback;

    .line 166
    invoke-virtual {v0, v2, v3}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 189
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCountry:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 190
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->filterChannels(Lcom/gunes/tv/ChannelListFragment;)V

    .line 192
    :cond_2
    invoke-direct {p0}, Lcom/gunes/tv/ChannelListFragment;->loadChannels()V

    if-eqz p2, :cond_3

    .line 194
    iget-boolean p2, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 195
    new-instance p2, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 209
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string p2, "categoryRecyclerView"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    const/16 p2, 0x14

    .line 210
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p2

    .line 209
    new-instance v0, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-static {p1, p2, v0}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->categoryListLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    .line 215
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p2, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda13;

    invoke-direct {p2, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public final setAllCategories$app_release(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allCategories:Ljava/util/List;

    return-void
.end method

.method public final setAllChannels$app_release(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    return-void
.end method

.method public final setAllCountries$app_release(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allCountries:Ljava/util/List;

    return-void
.end method

.method public final setAuthorizedHiddenCategoryName$app_release(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->authorizedHiddenCategoryName:Ljava/lang/String;

    return-void
.end method

.method public final setCategoryAdapter$app_release(Lcom/gunes/tv/CategoryAdapter;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->categoryAdapter:Lcom/gunes/tv/CategoryAdapter;

    return-void
.end method

.method public final setCategoryListLongPressHandler$app_release(Lcom/gunes/tv/RemoteLongPressHandler;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->categoryListLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method public final setCurrentPreviewChannel$app_release(Lcom/gunes/tv/Channel;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->currentPreviewChannel:Lcom/gunes/tv/Channel;

    return-void
.end method

.method public final setCustomHeaders$app_release(Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->customHeaders:Ljava/util/HashMap;

    return-void
.end method

.method public final setEditMode$app_release(Z)V
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/gunes/tv/ChannelListFragment;->isEditMode:Z

    return-void
.end method

.method public final setEpgCache$app_release(Lcom/gunes/tv/EpgCache;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->epgCache:Lcom/gunes/tv/EpgCache;

    return-void
.end method

.method public final setEpgLoading$app_release(Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/gunes/tv/ChannelListFragment;->isEpgLoading:Z

    return-void
.end method

.method public final setEpgRefreshJob$app_release(Lkotlinx/coroutines/Job;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->epgRefreshJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setEpgUrl$app_release(Ljava/lang/String;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->epgUrl:Ljava/lang/String;

    return-void
.end method

.method public final setFavoriteChannels$app_release(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->favoriteChannels:Ljava/util/List;

    return-void
.end method

.method public final setGridChannelAdapter$app_release(Lcom/gunes/tv/ChannelAdapter;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->gridChannelAdapter:Lcom/gunes/tv/ChannelAdapter;

    return-void
.end method

.method public final setGridItemDecoration$app_release(Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->gridItemDecoration:Lcom/gunes/tv/ChannelListFragment$GridSpacingItemDecoration;

    return-void
.end method

.method public final setGridMode$app_release(Z)V
    .locals 0

    .line 62
    iput-boolean p1, p0, Lcom/gunes/tv/ChannelListFragment;->isGridMode:Z

    return-void
.end method

.method public final setItemTouchHelper$app_release(Landroidx/recyclerview/widget/ItemTouchHelper;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->itemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    return-void
.end method

.method public final setLastEpgNetworkFetchAt$app_release(J)V
    .locals 0

    .line 77
    iput-wide p1, p0, Lcom/gunes/tv/ChannelListFragment;->lastEpgNetworkFetchAt:J

    return-void
.end method

.method public final setLastEpgResult$app_release(Lcom/gunes/tv/EpgParser$EpgResult;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->lastEpgResult:Lcom/gunes/tv/EpgParser$EpgResult;

    return-void
.end method

.method public final setMenuVisible$app_release(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/gunes/tv/ChannelListFragment;->isMenuVisible:Z

    return-void
.end method

.method public final setPendingEpgRefreshReason$app_release(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->pendingEpgRefreshReason:Ljava/lang/String;

    return-void
.end method

.method public final setPreviewJob$app_release(Lkotlinx/coroutines/Job;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->previewJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setPreviewPlayer$app_release(Landroidx/media3/exoplayer/ExoPlayer;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->previewPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-void
.end method

.method public final setProviderId$app_release(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->providerId:Ljava/lang/String;

    return-void
.end method

.method public final setReorderPosition$app_release(I)V
    .locals 0

    .line 65
    iput p1, p0, Lcom/gunes/tv/ChannelListFragment;->reorderPosition:I

    return-void
.end method

.method public final setReordering$app_release(Z)V
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/gunes/tv/ChannelListFragment;->isReordering:Z

    return-void
.end method

.method public final setSelectedCategory$app_release(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCategory:Ljava/lang/String;

    return-void
.end method

.method public final setSelectedCountry$app_release(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->selectedCountry:Ljava/lang/String;

    return-void
.end method

.method public final set_binding$app_release(Lcom/gunes/tv/databinding/FragmentChannelListBinding;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    return-void
.end method

.method public showError(Ljava/lang/String;)V
    .locals 2

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 283
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 284
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->refreshStatusTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 285
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 286
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 287
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 288
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 289
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorTextView:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 290
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    return-void
.end method

.method public showLoading()V
    .locals 2

    .line 273
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 274
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->refreshStatusTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 275
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 276
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 277
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 278
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 279
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->playAnimation()V

    return-void
.end method

.method public showRefreshIndicator(Z)V
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 295
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->refreshStatusTextView:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public triggerEpgRefreshIfPossible(Ljava/lang/String;)V
    .locals 2

    const-string/jumbo v0, "reason"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 311
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 313
    :cond_1
    iget-boolean v0, p0, Lcom/gunes/tv/ChannelListFragment;->isEpgLoading:Z

    if-eqz v0, :cond_2

    .line 314
    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->pendingEpgRefreshReason:Ljava/lang/String;

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EPG refresh queued: reason="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "EPG"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    const/4 v0, 0x0

    .line 318
    invoke-static {p0, v0, p1}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->startEpgFlow(Lcom/gunes/tv/ChannelListFragment;ZLjava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public updateChannels(Ljava/util/List;Ljava/util/HashMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 332
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->_binding:Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    if-nez v0, :cond_0

    return-void

    .line 333
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    sget p1, Lcom/gunes/tv/R$string;->channel_not_found:I

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "getString(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->showError(Ljava/lang/String;)V

    return-void

    .line 335
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->cancelAnimation()V

    .line 336
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    .line 337
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 338
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 340
    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragment;->customHeaders:Ljava/util/HashMap;

    .line 341
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    .line 343
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->normalizedChannelNames:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 344
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/Channel;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->normalizedChannelNames:Ljava/util/HashMap;

    check-cast v0, Ljava/util/Map;

    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->normalizeForMatch(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 345
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgCache:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 346
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->channelEpgFullCache:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 348
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 455
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/Collection;

    .line 464
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 463
    check-cast v0, Lcom/gunes/tv/Channel;

    .line 348
    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getCountry()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "Di\u011fer"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    move-object v1, v0

    :cond_4
    if-eqz v1, :cond_3

    .line 463
    invoke-interface {p2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 467
    :cond_5
    check-cast p2, Ljava/util/List;

    .line 455
    check-cast p2, Ljava/lang/Iterable;

    .line 348
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allCountries:Ljava/util/List;

    .line 349
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 468
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/Collection;

    .line 477
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 476
    check-cast v0, Lcom/gunes/tv/Channel;

    .line 349
    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_3

    :cond_7
    move-object v0, v1

    :goto_3
    if-eqz v0, :cond_6

    .line 476
    invoke-interface {p2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 480
    :cond_8
    check-cast p2, Ljava/util/List;

    .line 468
    check-cast p2, Ljava/lang/Iterable;

    .line 349
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allCategories:Ljava/util/List;

    .line 351
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 352
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p2, p1}, Lcom/google/android/material/button/MaterialButton;->setEnabled(Z)V

    .line 353
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p2, p1}, Lcom/google/android/material/button/MaterialButton;->setEnabled(Z)V

    .line 354
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 356
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->updateFavoriteChannels(Lcom/gunes/tv/ChannelListFragment;)V

    .line 357
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->filterChannels(Lcom/gunes/tv/ChannelListFragment;)V

    .line 359
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    instance-of p2, p1, Lcom/gunes/tv/MainActivity;

    if-eqz p2, :cond_9

    check-cast p1, Lcom/gunes/tv/MainActivity;

    goto :goto_4

    :cond_9
    move-object p1, v1

    :goto_4
    if-eqz p1, :cond_c

    .line 360
    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_c

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/Provider;

    invoke-virtual {v2}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/gunes/tv/ChannelListFragment;->providerId:Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    move-object v1, v0

    :cond_b
    check-cast v1, Lcom/gunes/tv/Provider;

    .line 361
    :cond_c
    const-string p2, "Tr Ulusal"

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_d

    goto :goto_5

    :cond_d
    move-object p2, v0

    :goto_5
    check-cast p2, Ljava/lang/String;

    .line 362
    :cond_e
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnProviderSwitch:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83d\udcfa Kaynak: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") \u25be"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->findInitialPreviewChannel(Lcom/gunes/tv/ChannelListFragment;)Lcom/gunes/tv/Channel;

    move-result-object v3

    if-eqz v3, :cond_f

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-wide/16 v4, 0x0

    move-object v2, p0

    .line 366
    invoke-static/range {v2 .. v7}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->setupLivePreview$default(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;JILjava/lang/Object;)V

    .line 367
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v4, "requireContext(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 368
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v3}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda7;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_6

    :cond_f
    move-object v2, p0

    .line 374
    :cond_10
    :goto_6
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnProviderSwitch:Landroid/widget/TextView;

    new-instance v1, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda8;

    invoke-direct {v1, p1, p0, p2}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 394
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p2, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 408
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p2, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0}, Lcom/gunes/tv/ChannelListFragment$$ExternalSyntheticLambda10;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateEpgUrl(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 299
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p1

    .line 300
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->epgUrl:Ljava/lang/String;

    .line 301
    iput-object v0, p0, Lcom/gunes/tv/ChannelListFragment;->epgUrl:Ljava/lang/String;

    .line 302
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 303
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "updateEpgUrl old="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " new="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "EPG"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_4

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragment;->allChannels:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 305
    const-string p1, "epg_url_updated"

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->triggerEpgRefreshIfPossible(Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method
