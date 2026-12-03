.class public final Lcom/gunes/tv/ChannelStreamHealthManager;
.super Ljava/lang/Object;
.source "ChannelStreamHealthManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;,
        Lcom/gunes/tv/ChannelStreamHealthManager$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelStreamHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Semaphore.kt\nkotlinx/coroutines/sync/SemaphoreKt\n+ 5 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,1953:1\n1869#2,2:1954\n295#2,2:1957\n1563#2:1959\n1634#2,3:1960\n360#2,7:1963\n774#2:1970\n865#2,2:1971\n774#2:1973\n865#2,2:1974\n1563#2:1984\n1634#2,3:1985\n295#2,2:1988\n1#3:1956\n81#4,6:1976\n216#5,2:1982\n*S KotlinDebug\n*F\n+ 1 ChannelStreamHealthManager.kt\ncom/gunes/tv/ChannelStreamHealthManager\n*L\n101#1:1954,2\n274#1:1957,2\n345#1:1959\n345#1:1960,3\n362#1:1963,7\n469#1:1970\n469#1:1971,2\n754#1:1973\n754#1:1974,2\n1880#1:1984\n1880#1:1985,3\n1881#1:1988,2\n1081#1:1976,6\n1139#1:1982,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00d4\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010$\n\u0002\u0008 \n\u0002\u0010\"\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0002\u00be\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\r\u0010 \u001a\u00020\tH\u0000\u00a2\u0006\u0002\u0008!J\r\u00103\u001a\u000204H\u0000\u00a2\u0006\u0002\u00085J\u001a\u00106\u001a\u00020\u00052\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u00108\u001a\u00020\u0005H\u0002J\u0010\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020(H\u0002J\u0010\u0010<\u001a\u0004\u0018\u00010(2\u0006\u0010=\u001a\u00020\u0005J\u0010\u0010>\u001a\u00020\u00152\u0008\u0010;\u001a\u0004\u0018\u00010(J*\u0010?\u001a\u0002042\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010D\u001a\u00020\u0005J6\u0010E\u001a\u0002042\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010F\u001a\u00020\u00052\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010\u0005J6\u0010H\u001a\u0002042\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010I\u001a\u00020\u00052\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010\u0005J$\u0010J\u001a\u0004\u0018\u00010K2\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ$\u0010L\u001a\u0004\u0018\u00010K2\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ$\u0010M\u001a\u0004\u0018\u00010K2\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ(\u0010N\u001a\u0008\u0012\u0004\u0012\u00020K0O2\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020CJ\u0010\u0010P\u001a\u00020\u00152\u0006\u0010Q\u001a\u00020RH\u0002J\u0018\u0010S\u001a\u00020\u00152\u0006\u0010B\u001a\u00020C2\u0008\u0010=\u001a\u0004\u0018\u00010\u0005J\u001e\u0010T\u001a\u00020\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010U\u001a\u00020K2\u0006\u0010V\u001a\u00020\u0015J<\u0010W\u001a\u0002042\u0006\u0010@\u001a\u00020A2\u0006\u00107\u001a\u00020\u00052\u000c\u0010X\u001a\u0008\u0012\u0004\u0012\u00020C0O2\u0016\u0008\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010ZJ<\u0010[\u001a\u0002042\u0006\u0010@\u001a\u00020A2\u0006\u00107\u001a\u00020\u00052\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010ZH\u0082@\u00a2\u0006\u0002\u0010\\J\u000e\u0010]\u001a\u00020\u00052\u0006\u0010=\u001a\u00020\u0005J\u0016\u0010^\u001a\u00020:2\u0006\u0010_\u001a\u00020\u00052\u0006\u0010`\u001a\u00020\u0005J\u001a\u0010a\u001a\u0004\u0018\u00010\u00052\u0006\u0010=\u001a\u00020\u00052\u0006\u0010b\u001a\u00020\u0005H\u0002J\u0012\u0010c\u001a\u0004\u0018\u00010\u00052\u0006\u0010=\u001a\u00020\u0005H\u0002J\u0010\u0010d\u001a\u0002042\u0008\u00108\u001a\u0004\u0018\u00010\u0005J\u0006\u0010e\u001a\u000204J\u001f\u0010f\u001a\u00020:2\u0008\u0010g\u001a\u0004\u0018\u00010\u00052\u0006\u0010h\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008iJ\u0015\u0010j\u001a\u00020:2\u0006\u0010=\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008kJ\u0015\u0010l\u001a\u00020:2\u0006\u0010=\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008mJ.\u0010n\u001a\u0004\u0018\u0001Ho\"\u0004\u0008\u0000\u0010o2\u0006\u0010p\u001a\u00020\t2\u000e\u0010q\u001a\n\u0012\u0006\u0012\u0004\u0018\u0001Ho0\u001bH\u0082@\u00a2\u0006\u0002\u0010rJ\'\u0010s\u001a\u0002042\u0006\u0010t\u001a\u00020\u00052\u0006\u0010;\u001a\u00020(2\u0008\u0008\u0002\u0010u\u001a\u00020:H\u0000\u00a2\u0006\u0002\u0008vJD\u0010w\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0016\u0008\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\u0008\u0008\u0002\u0010p\u001a\u00020\t2\n\u0008\u0002\u00107\u001a\u0004\u0018\u00010\u0005H\u0086@\u00a2\u0006\u0002\u0010xJt\u0010y\u001a\u0004\u0018\u00010K2\u0006\u0010B\u001a\u00020C2\u000c\u0010z\u001a\u0008\u0012\u0004\u0012\u00020\u00050{2\u0016\u0008\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\n\u0008\u0002\u0010|\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010}\u001a\u00020:2\u0008\u0008\u0002\u0010p\u001a\u00020\t2\n\u0008\u0002\u00107\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010~\u001a\u00020:H\u0086@\u00a2\u0006\u0002\u0010\u007fJy\u0010\u0080\u0001\u001a\u0004\u0018\u00010+2\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0006\u0010|\u001a\u00020\u00052\u0016\u0008\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\u0008\u0008\u0002\u0010}\u001a\u00020:2\u0008\u0008\u0002\u0010u\u001a\u00020:2\u001e\u0008\u0002\u0010\u0081\u0001\u001a\u0017\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020(0O\u0012\u0004\u0012\u000204\u0018\u00010\u0082\u0001Je\u0010\u0083\u0001\u001a\u0002042\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020C2\u0016\u0008\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\u0008\u0008\u0002\u0010u\u001a\u00020:2\u001e\u0008\u0002\u0010\u0081\u0001\u001a\u0017\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020(0O\u0012\u0004\u0012\u000204\u0018\u00010\u0082\u0001JN\u0010\u0084\u0001\u001a\u00020:2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0016\u0008\u0002\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\u0008\u0008\u0002\u0010p\u001a\u00020\t2\n\u0008\u0002\u00107\u001a\u0004\u0018\u00010\u0005H\u0086@\u00a2\u0006\u0003\u0010\u0085\u0001J`\u0010\u0086\u0001\u001a\u00020(2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\u0008\u0008\u0002\u0010u\u001a\u00020:2\u0008\u0008\u0002\u0010}\u001a\u00020:2\n\u0008\u0002\u00107\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010~\u001a\u00020:H\u0082@\u00a2\u0006\u0003\u0010\u0087\u0001J;\u0010\u0088\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010ZH\u0002J4\u0010\u0089\u0001\u001a\u00030\u008a\u00012\u0006\u0010=\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u000b\u0008\u0002\u0010\u008c\u0001\u001a\u0004\u0018\u00010\u0005H\u0002JY\u0010\u008d\u0001\u001a\u00020(2\u0006\u0010U\u001a\u00020K2\u0006\u0010B\u001a\u00020C2\u0014\u0010Y\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010Z2\u0008\u0008\u0002\u0010}\u001a\u00020:2\n\u0008\u0002\u00107\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010~\u001a\u00020:H\u0080@\u00a2\u0006\u0006\u0008\u008e\u0001\u0010\u008f\u0001JP\u0010\u0090\u0001\u001a\u00020(2\u0006\u0010t\u001a\u00020\u00052\u0013\u0010\u0091\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0006\u0010}\u001a\u00020:2\u0007\u0010\u0092\u0001\u001a\u00020\t2\u0007\u0010\u0093\u0001\u001a\u00020\u00152\u0007\u0010\u0094\u0001\u001a\u00020\tH\u0082@\u00a2\u0006\u0003\u0010\u0095\u0001JI\u0010\u0096\u0001\u001a\u00030\u0097\u00012\u0007\u0010\u0098\u0001\u001a\u00020\u00052\u0007\u0010\u0099\u0001\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0006\u0010}\u001a\u00020:2\u0007\u0010\u0092\u0001\u001a\u00020\tH\u0082@\u00a2\u0006\u0003\u0010\u009a\u0001JG\u0010\u009b\u0001\u001a\u0002Ho\"\u0004\u0008\u0000\u0010o2\u0008\u0010\u009c\u0001\u001a\u00030\u009d\u00012%\u0010q\u001a!\u0008\u0001\u0012\u0005\u0012\u00030\u009f\u0001\u0012\u000b\u0012\t\u0012\u0004\u0012\u0002Ho0\u00a0\u0001\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u009e\u0001H\u0082@\u00a2\u0006\u0003\u0010\u00a1\u0001J9\u0010\u00a2\u0001\u001a\u0004\u0018\u00010\u00052\u0007\u0010\u00a3\u0001\u001a\u00020\u00052\u0007\u0010\u00a4\u0001\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050ZH\u0082@\u00a2\u0006\u0003\u0010\u00a5\u0001JI\u0010\u00a6\u0001\u001a\u00020(2\u0007\u0010\u00a7\u0001\u001a\u00020\u00052\u0007\u0010\u00a8\u0001\u001a\u00020\u00052\u0013\u0010\u008b\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050Z2\u0007\u0010\u00a9\u0001\u001a\u00020\u00152\u0007\u0010\u00aa\u0001\u001a\u00020\tH\u0082@\u00a2\u0006\u0003\u0010\u00ab\u0001J\u001f\u0010\u00ac\u0001\u001a\u00030\u00ad\u00012\n\u0010\u00ae\u0001\u001a\u0005\u0018\u00010\u00af\u00012\u0007\u0010\u00b0\u0001\u001a\u00020\u0015H\u0002J*\u0010\u00b1\u0001\u001a\u0005\u0018\u00010\u00ad\u00012\n\u0010\u00ae\u0001\u001a\u0005\u0018\u00010\u00af\u00012\u0007\u0010\u00b0\u0001\u001a\u00020\u00152\u0007\u0010\u00b2\u0001\u001a\u00020\tH\u0002J\u0014\u0010\u00b3\u0001\u001a\u0004\u0018\u00010\u00052\u0007\u0010\u00b4\u0001\u001a\u00020\u0005H\u0002J\u001d\u0010\u00b5\u0001\u001a\u0004\u0018\u00010\u00052\u0007\u0010\u00b6\u0001\u001a\u00020\u00052\u0007\u0010\u00a4\u0001\u001a\u00020\u0005H\u0002J\u001b\u0010\u00b7\u0001\u001a\u00020\u00052\u0007\u0010\u00b8\u0001\u001a\u00020\u00052\u0007\u0010\u00b9\u0001\u001a\u00020\u0005H\u0002J$\u0010\u00ba\u0001\u001a\u0002042\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0007\u0010\u00bb\u0001\u001a\u00020\u00052\u0006\u0010=\u001a\u00020\u0005H\u0002J\u001e\u0010\u00bc\u0001\u001a\u0004\u0018\u00010\u00052\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0007\u0010\u00bb\u0001\u001a\u00020\u0005H\u0002J\u001c\u0010\u00bd\u0001\u001a\u0002042\u0008\u0010@\u001a\u0004\u0018\u00010A2\u0007\u0010\u00bb\u0001\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0015X\u0082T\u00a2\u0006\u0002\n\u0000R \u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\t0\u001bX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\"\u0004\u0008\u001e\u0010\u001fR\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020(0\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010)\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010,\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020+0\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010-\u001a\u00020.8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u00081\u00102\u001a\u0004\u0008/\u00100\u00a8\u0006\u00bf\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelStreamHealthManager;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PREFS_NAME",
        "KEY_PREFERRED_PREFIX",
        "HEALTHY_TTL_MS",
        "",
        "WEB_IFRAME_TTL_MS",
        "DEGRADED_TTL_MS",
        "UNHEALTHY_TTL_MS",
        "PERSISTED_PREF_TTL_MS",
        "PROBE_CONNECT_TIMEOUT_MS",
        "PROBE_READ_TIMEOUT_MS",
        "DEEP_RESOLVE_TIMEOUT_MS",
        "DEEP_FAILOVER_TIMEOUT_MS",
        "WEB_IFRAME_FAST_MARKER",
        "WEB_IFRAME_TIER2_MARKER",
        "MAX_CONCURRENT_BACKGROUND_PROBES",
        "",
        "MAX_INITIAL_AUDIT_CHANNELS",
        "SEGMENT_PROBE_MAX_BYTES",
        "SEGMENT_PROBE_MAX_DURATION_MS",
        "SLOW_STREAM_KBPS_THRESHOLD",
        "elapsedRealtimeProvider",
        "Lkotlin/Function0;",
        "getElapsedRealtimeProvider$app_release",
        "()Lkotlin/jvm/functions/Function0;",
        "setElapsedRealtimeProvider$app_release",
        "(Lkotlin/jvm/functions/Function0;)V",
        "currentElapsedRealtimeMs",
        "currentElapsedRealtimeMs$app_release",
        "scope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "probeSemaphore",
        "Lkotlinx/coroutines/sync/Semaphore;",
        "healthMap",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Lcom/gunes/tv/StreamHealthRecord;",
        "preferredUrlMap",
        "activeAuditJob",
        "Lkotlinx/coroutines/Job;",
        "activeChannelProbeJobs",
        "probeClient",
        "Lokhttp3/OkHttpClient;",
        "getProbeClient",
        "()Lokhttp3/OkHttpClient;",
        "probeClient$delegate",
        "Lkotlin/Lazy;",
        "clearAllForTesting",
        "",
        "clearAllForTesting$app_release",
        "buildChannelKey",
        "providerId",
        "channelId",
        "isRecordFresh",
        "",
        "record",
        "getHealthRecord",
        "url",
        "computeHealthScore",
        "markPlaybackSuccess",
        "context",
        "Landroid/content/Context;",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "workingUrl",
        "markPlaybackDegraded",
        "degradedUrl",
        "reason",
        "markPlaybackFailure",
        "failedUrl",
        "getPreferredOrBestSource",
        "Lcom/gunes/tv/ChannelStreamSource;",
        "getKnownPreferredSource",
        "getBestAlreadyHealthySource",
        "getOrderedSourcesForChannel",
        "",
        "statusRank",
        "status",
        "Lcom/gunes/tv/StreamHealthStatus;",
        "getOriginalSourceIndex",
        "getSourceDisplayLabel",
        "source",
        "originalIndex",
        "scheduleProviderHealthAudit",
        "channels",
        "providerHeaders",
        "",
        "auditSingleChannel",
        "(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "extractHost",
        "sharesSingleSessionIdentity",
        "urlA",
        "urlB",
        "extractQueryParam",
        "key",
        "extractXtreamCredentialKey",
        "cancelActiveRace",
        "cancelAllActiveRaces",
        "isHtmlResponsePayload",
        "contentType",
        "bodySnippet",
        "isHtmlResponsePayload$app_release",
        "looksLikeWebPageOrIframeUrl",
        "looksLikeWebPageOrIframeUrl$app_release",
        "needsDeepResolveBudget",
        "needsDeepResolveBudget$app_release",
        "runBlockingWithTimeout",
        "T",
        "timeoutMs",
        "block",
        "(JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "storeProbeResult",
        "cleanUrl",
        "forceRefresh",
        "storeProbeResult$app_release",
        "resolveFastestSourcePreFlight",
        "(Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "findFirstHealthyBackupSource",
        "triedUrls",
        "",
        "activeUrl",
        "measureSegmentSpeed",
        "allowDeepResolve",
        "(Lcom/gunes/tv/Channel;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;ZJLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "probeBackupSourcesPostTune",
        "onComplete",
        "Lkotlin/Function1;",
        "probeAllSourcesForChannelAsync",
        "preWarmSourceForSeamlessSwitch",
        "(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "probeSourceWithPermit",
        "(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "buildProbeHeaders",
        "buildRequest",
        "Lokhttp3/Request;",
        "headers",
        "rangeHeader",
        "performHttpProbe",
        "performHttpProbe$app_release",
        "(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "resolveAndProbeHtmlIframe",
        "baseHeaders",
        "startMs",
        "fallbackHttpCode",
        "fallbackLatencyMs",
        "(Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "probeDirectMediaUrl",
        "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;",
        "reportUrl",
        "targetUrl",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "executeCancelable",
        "call",
        "Lokhttp3/Call;",
        "Lkotlin/Function2;",
        "Lokhttp3/Response;",
        "Lkotlin/coroutines/Continuation;",
        "(Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "resolveHlsSegmentUrlForSpeedProbe",
        "manifestText",
        "manifestUrl",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "measureSegmentDownloadRecord",
        "sourceUrl",
        "segmentUrl",
        "stage1Code",
        "stage1LatencyMs",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;IJLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "readBoundedBytes",
        "",
        "stream",
        "Ljava/io/InputStream;",
        "maxBytes",
        "readBoundedBytesWithTimeBudget",
        "maxDurationMs",
        "extractFirstPlaylistCandidate",
        "masterManifest",
        "extractLastMediaSegmentUrl",
        "mediaManifest",
        "resolveRelativeUrl",
        "baseUrl",
        "target",
        "persistPreferredUrl",
        "channelKey",
        "loadPersistedPreferredUrl",
        "clearPersistedPreferredUrl",
        "DirectProbeOutcome",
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

.field private static final DEEP_FAILOVER_TIMEOUT_MS:J = 0x1d4cL

.field private static final DEEP_RESOLVE_TIMEOUT_MS:J = 0x1770L

.field private static final DEGRADED_TTL_MS:J = 0x3a980L

.field private static final HEALTHY_TTL_MS:J = 0xdbba0L

.field public static final INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

.field private static final KEY_PREFERRED_PREFIX:Ljava/lang/String; = "pref_url_"

.field private static final MAX_CONCURRENT_BACKGROUND_PROBES:I = 0x4

.field private static final MAX_INITIAL_AUDIT_CHANNELS:I = 0x28

.field private static final PERSISTED_PREF_TTL_MS:J = 0x36ee80L

.field private static final PREFS_NAME:Ljava/lang/String; = "channel_stream_health_prefs"

.field private static final PROBE_CONNECT_TIMEOUT_MS:J = 0xbb8L

.field private static final PROBE_READ_TIMEOUT_MS:J = 0xfa0L

.field private static final SEGMENT_PROBE_MAX_BYTES:I = 0x40000

.field private static final SEGMENT_PROBE_MAX_DURATION_MS:J = 0x640L

.field private static final SLOW_STREAM_KBPS_THRESHOLD:I = 0x4b0

.field private static final TAG:Ljava/lang/String; = "StreamHealthMgr"

.field private static final UNHEALTHY_TTL_MS:J = 0x2bf20L

.field private static final WEB_IFRAME_FAST_MARKER:Ljava/lang/String; = "Web/Iframe"

.field private static final WEB_IFRAME_TIER2_MARKER:Ljava/lang/String; = "Oynat\u0131nca \u00e7\u00f6z\u00fcl\u00fcr"

.field private static final WEB_IFRAME_TTL_MS:J = 0x927c0L

.field private static activeAuditJob:Lkotlinx/coroutines/Job;

.field private static final activeChannelProbeJobs:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field private static elapsedRealtimeProvider:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final healthMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;"
        }
    .end annotation
.end field

.field private static final preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final probeClient$delegate:Lkotlin/Lazy;

.field private static final probeSemaphore:Lkotlinx/coroutines/sync/Semaphore;

.field private static final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$C794fBLWczC8Rs2ssBTZv69BDBo(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveAndProbeHtmlIframe$lambda$0(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GqHx4ObknzG9wwvGr2aPeqNZwHs(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractLastMediaSegmentUrl$lambda$1(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$K6YsggwNzEoquFybkzWMEs0wO08(Lokhttp3/Call;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->executeCancelable$lambda$0(Lokhttp3/Call;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Sc9kJI5Igrxq6CKdTTHylNo_D1A()Lokhttp3/OkHttpClient;
    .locals 1

    invoke-static {}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeClient_delegate$lambda$0()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$YDSPf_U_Xwuli_P-4nxQ7VCxSew(Ljava/lang/String;Lkotlin/collections/IndexedValue;Lkotlin/collections/IndexedValue;)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->getOrderedSourcesForChannel$lambda$1(Ljava/lang/String;Lkotlin/collections/IndexedValue;Lkotlin/collections/IndexedValue;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$oNjduEVmeAea-EeszKHeSbCCeRk()J
    .locals 2

    invoke-static {}, Lcom/gunes/tv/ChannelStreamHealthManager;->elapsedRealtimeProvider$lambda$0()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$qf8Z3dDtwd0Ej1MmlXJmTI8jXHA(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractLastMediaSegmentUrl$lambda$0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 76
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->elapsedRealtimeProvider:Lkotlin/jvm/functions/Function0;

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 80
    invoke-static {v1, v0, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v2}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x4

    .line 81
    invoke-static {v3, v0, v2, v1}, Lkotlinx/coroutines/sync/SemaphoreKt;->Semaphore$default(IIILjava/lang/Object;)Lkotlinx/coroutines/sync/Semaphore;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->probeSemaphore:Lkotlinx/coroutines/sync/Semaphore;

    .line 83
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 84
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 86
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->activeChannelProbeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 88
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->probeClient$delegate:Lkotlin/Lazy;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/ChannelStreamHealthManager;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$auditSingleChannel(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct/range {p0 .. p5}, Lcom/gunes/tv/ChannelStreamHealthManager;->auditSingleChannel(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$buildProbeHeaders(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildProbeHeaders(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$executeCancelable(Lcom/gunes/tv/ChannelStreamHealthManager;Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->executeCancelable(Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$extractFirstPlaylistCandidate(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractFirstPlaylistCandidate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$extractLastMediaSegmentUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractLastMediaSegmentUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getPreferredUrlMap$p()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 53
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static final synthetic access$getProbeClient(Lcom/gunes/tv/ChannelStreamHealthManager;)Lokhttp3/OkHttpClient;
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->getProbeClient()Lokhttp3/OkHttpClient;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$measureSegmentDownloadRecord(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;IJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct/range {p0 .. p7}, Lcom/gunes/tv/ChannelStreamHealthManager;->measureSegmentDownloadRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;IJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$persistPreferredUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->persistPreferredUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$probeDirectMediaUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct/range {p0 .. p7}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeDirectMediaUrl(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct/range {p0 .. p8}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$readBoundedBytes(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/io/InputStream;I)[B
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->readBoundedBytes(Ljava/io/InputStream;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$readBoundedBytesWithTimeBudget(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/io/InputStream;IJ)[B
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/ChannelStreamHealthManager;->readBoundedBytesWithTimeBudget(Ljava/io/InputStream;IJ)[B

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$resolveAndProbeHtmlIframe(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct/range {p0 .. p9}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveAndProbeHtmlIframe(Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$resolveHlsSegmentUrlForSpeedProbe(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveHlsSegmentUrlForSpeedProbe(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$resolveRelativeUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveRelativeUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$runBlockingWithTimeout(Lcom/gunes/tv/ChannelStreamHealthManager;JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/ChannelStreamHealthManager;->runBlockingWithTimeout(JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final auditSingleChannel(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 397
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method private final buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_1

    .line 106
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    :cond_1
    const-string p1, "default"

    .line 107
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "|"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final buildProbeHeaders(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1108
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1109
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelStreamSource;->getUserAgent()Ljava/lang/String;

    move-result-object v1

    const-string v2, "User-Agent"

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-nez v1, :cond_4

    .line 1110
    :cond_1
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getUserAgent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, v3

    :goto_1
    if-nez v1, :cond_4

    if-eqz p3, :cond_3

    .line 1111
    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_3

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    move-object v1, v3

    :goto_2
    if-nez v1, :cond_4

    .line 1112
    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0"

    .line 1114
    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelStreamSource;->getReferrer()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Referer"

    if-eqz v4, :cond_6

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    goto :goto_3

    :cond_5
    move-object v4, v3

    :goto_3
    if-nez v4, :cond_9

    .line 1115
    :cond_6
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getReferrer()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_4

    :cond_7
    move-object v4, v3

    :goto_4
    if-nez v4, :cond_9

    if-eqz p3, :cond_8

    .line 1116
    invoke-interface {p3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_8

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    goto :goto_5

    :cond_8
    move-object v4, v3

    .line 1118
    :cond_9
    :goto_5
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelStreamSource;->getOrigin()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Origin"

    if-eqz v6, :cond_b

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_a

    goto :goto_6

    :cond_a
    move-object v6, v3

    :goto_6
    if-nez v6, :cond_e

    .line 1119
    :cond_b
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getOrigin()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_c

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    goto :goto_7

    :cond_c
    move-object v6, v3

    :goto_7
    if-nez v6, :cond_e

    if-eqz p3, :cond_d

    .line 1120
    invoke-interface {p3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_d

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_d

    goto :goto_8

    :cond_d
    move-object v6, v3

    .line 1122
    :cond_e
    :goto_8
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelStreamSource;->getCookie()Ljava/lang/String;

    move-result-object p1

    const-string v8, "Cookie"

    if-eqz p1, :cond_10

    move-object v9, p1

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_f

    goto :goto_9

    :cond_f
    move-object p1, v3

    :goto_9
    if-nez p1, :cond_12

    .line 1123
    :cond_10
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getCookie()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_11

    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_11

    goto :goto_a

    :cond_11
    move-object p1, v3

    :goto_a
    if-nez p1, :cond_12

    if-eqz p3, :cond_13

    .line 1124
    invoke-interface {p3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_13

    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_13

    :cond_12
    move-object v3, p1

    .line 1126
    :cond_13
    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v4, :cond_14

    .line 1127
    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    if-eqz v6, :cond_15

    .line 1128
    invoke-interface {v0, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    if-eqz v3, :cond_16

    .line 1129
    invoke-interface {v0, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16
    return-object v0
.end method

.method private final buildRequest(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lokhttp3/Request;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lokhttp3/Request;"
        }
    .end annotation

    .line 1138
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object p1

    .line 1982
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1139
    invoke-virtual {p1, v1, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 1140
    const-string p2, "Range"

    invoke-virtual {p1, p2, p3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 1141
    :cond_1
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method static synthetic buildRequest$default(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/Object;)Lokhttp3/Request;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 1133
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildRequest(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lokhttp3/Request;

    move-result-object p0

    return-object p0
.end method

.method private final clearPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-string v0, "pref_url_"

    if-eqz p1, :cond_1

    .line 1944
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1945
    :cond_0
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1946
    const-string v1, "channel_stream_health_prefs"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 1947
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1948
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1949
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1950
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1945
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method private static final elapsedRealtimeProvider$lambda$0()J
    .locals 2

    .line 76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method private final executeCancelable(Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lokhttp3/Call;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lokhttp3/Response;",
            "-",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;

    iget v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;

    invoke-direct {v0, p0, p3}, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1685
    iget v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$4:Ljava/lang/Object;

    check-cast p1, Lokhttp3/Response;

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/io/Closeable;

    iget-object p2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$2:Ljava/lang/Object;

    check-cast p2, Lkotlinx/coroutines/DisposableHandle;

    iget-object v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/functions/Function2;

    iget-object v0, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Call;

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p3

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1689
    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/JobKt;->getJob(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/Job;

    move-result-object p3

    new-instance v2, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda1;-><init>(Lokhttp3/Call;)V

    invoke-interface {p3, v2}, Lkotlinx/coroutines/Job;->invokeOnCompletion(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object p3

    .line 1691
    :try_start_1
    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v2

    check-cast v2, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    move-object v4, v2

    check-cast v4, Lokhttp3/Response;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$1:Ljava/lang/Object;

    iput-object p3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$2:Ljava/lang/Object;

    iput-object v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$3:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->L$4:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->I$0:I

    iput v3, v0, Lcom/gunes/tv/ChannelStreamHealthManager$executeCancelable$1;->label:I

    invoke-interface {p2, v4, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    move-object p2, p3

    move-object p3, p1

    move-object p1, v2

    :goto_1
    const/4 v0, 0x0

    :try_start_3
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1693
    invoke-interface {p2}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    return-object p3

    :catchall_1
    move-exception p1

    move-object p3, p2

    goto :goto_3

    :catchall_2
    move-exception p1

    move-object p2, p3

    move-object p3, p1

    move-object p1, v2

    .line 1691
    :goto_2
    :try_start_4
    throw p3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_5
    invoke-static {p1, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_4
    move-exception p1

    .line 1693
    :goto_3
    invoke-interface {p3}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    throw p1
.end method

.method private static final executeCancelable$lambda$0(Lokhttp3/Call;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 0

    .line 1689
    invoke-interface {p0}, Lokhttp3/Call;->cancel()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final extractFirstPlaylistCandidate(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 1869
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x2

    const-string v5, "#"

    const/4 v6, 0x0

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1870
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1871
    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_1

    goto :goto_0

    .line 1872
    :cond_1
    const-string v7, "#EXT-X-STREAM-INF"

    const/4 v8, 0x1

    invoke-static {v3, v7, v8}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_2

    move v2, v8

    goto :goto_0

    .line 1876
    :cond_2
    invoke-static {v3, v5, v1, v4, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    if-eqz v2, :cond_0

    return-object v3

    .line 1879
    :cond_3
    invoke-static {p1}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1984
    new-instance v0, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 1985
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1986
    check-cast v2, Ljava/lang/String;

    .line 1880
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1986
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1987
    :cond_4
    check-cast v0, Ljava/util/List;

    .line 1984
    check-cast v0, Ljava/lang/Iterable;

    .line 1988
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 1881
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-static {v2, v5, v1, v4, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    move-object v6, v0

    .line 1989
    :cond_6
    check-cast v6, Ljava/lang/String;

    return-object v6
.end method

.method private final extractLastMediaSegmentUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1885
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1886
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object p1

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda4;-><init>()V

    .line 1887
    invoke-static {p1, v0}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p1

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda5;-><init>()V

    .line 1888
    invoke-static {p1, v0}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p1

    .line 1889
    invoke-static {p1}, Lkotlin/sequences/SequencesKt;->lastOrNull(Lkotlin/sequences/Sequence;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1891
    :cond_0
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveRelativeUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static final extractLastMediaSegmentUrl$lambda$0(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1887
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final extractLastMediaSegmentUrl$lambda$1(Ljava/lang/String;)Z
    .locals 4

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1888
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x2

    const/4 v2, 0x0

    const-string v3, "#"

    invoke-static {p0, v3, v1, v0, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method private final extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const/16 v0, 0x3f

    .line 451
    const-string v1, ""

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    const/16 v1, 0x23

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, v0, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 452
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_0

    return-object v2

    :cond_0
    const/4 p1, 0x1

    .line 453
    new-array v4, p1, [C

    const/16 v0, 0x26

    const/4 v1, 0x0

    aput-char v0, v4, v1

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 454
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/16 v5, 0x3d

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v4

    .line 455
    const-string/jumbo v5, "substring(...)"

    if-ltz v4, :cond_2

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v6, v3

    .line 456
    :goto_0
    invoke-static {v6, p2, p1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_1

    if-ltz v4, :cond_1

    add-int/2addr v4, p1

    .line 457
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 458
    :try_start_0
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p2, p0

    check-cast p2, Lcom/gunes/tv/ChannelStreamHealthManager;

    const-string p2, "UTF-8"

    invoke-static {p1, p2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p2, v0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :goto_1
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move-object p1, p2

    :goto_2
    const-string p2, "getOrDefault(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    return-object v2
.end method

.method private final extractXtreamCredentialKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 465
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 466
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v6, 0x6

    const/4 v7, 0x0

    const-string v3, "/live/"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x6

    .line 468
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x3f

    const/4 v2, 0x2

    invoke-static {p1, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x23

    invoke-static {p1, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v3, v0, [C

    const/4 v4, 0x0

    const/16 v5, 0x2f

    aput-char v5, v3, v4

    invoke-static {p1, v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 469
    move-object v6, p1

    check-cast v6, Ljava/lang/CharSequence;

    new-array v7, v0, [C

    aput-char v5, v7, v4

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1970
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1971
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    .line 469
    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 1971
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1972
    :cond_2
    check-cast v3, Ljava/util/List;

    .line 470
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p1

    if-ge p1, v2, :cond_3

    return-object v1

    .line 471
    :cond_3
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic findFirstHealthyBackupSource$default(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/Channel;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;ZJLjava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 2

    and-int/lit8 p12, p11, 0x4

    const/4 v0, 0x0

    if-eqz p12, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p12, p11, 0x8

    if-eqz p12, :cond_1

    move-object p4, v0

    :cond_1
    and-int/lit8 p12, p11, 0x10

    const/4 v1, 0x1

    if-eqz p12, :cond_2

    move p5, v1

    :cond_2
    and-int/lit8 p12, p11, 0x20

    if-eqz p12, :cond_3

    const-wide/16 p6, 0xaf0

    :cond_3
    and-int/lit8 p12, p11, 0x40

    if-eqz p12, :cond_4

    move-object p8, v0

    :cond_4
    and-int/lit16 p11, p11, 0x80

    if-eqz p11, :cond_5

    move p9, v1

    .line 642
    :cond_5
    invoke-virtual/range {p0 .. p10}, Lcom/gunes/tv/ChannelStreamHealthManager;->findFirstHealthyBackupSource(Lcom/gunes/tv/Channel;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;ZJLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static final getOrderedSourcesForChannel$lambda$1(Ljava/lang/String;Lkotlin/collections/IndexedValue;Lkotlin/collections/IndexedValue;)I
    .locals 9

    .line 312
    invoke-virtual {p1}, Lkotlin/collections/IndexedValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/ChannelStreamSource;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 313
    invoke-virtual {p2}, Lkotlin/collections/IndexedValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/ChannelStreamSource;

    invoke-virtual {v1}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 314
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v3

    .line 315
    invoke-virtual {v2, v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v4

    if-eqz v3, :cond_0

    .line 316
    invoke-virtual {v3}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v5

    if-nez v5, :cond_1

    :cond_0
    sget-object v5, Lcom/gunes/tv/StreamHealthStatus;->UNKNOWN:Lcom/gunes/tv/StreamHealthStatus;

    :cond_1
    if-eqz v4, :cond_2

    .line 317
    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v6

    if-nez v6, :cond_3

    :cond_2
    sget-object v6, Lcom/gunes/tv/StreamHealthStatus;->UNKNOWN:Lcom/gunes/tv/StreamHealthStatus;

    :cond_3
    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz p0, :cond_4

    .line 320
    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 321
    sget-object v0, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v5, v0, :cond_4

    .line 322
    sget-object v0, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v5, v0, :cond_4

    move v0, v8

    goto :goto_0

    :cond_4
    move v0, v7

    :goto_0
    if-eqz p0, :cond_5

    .line 324
    invoke-static {v1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 325
    sget-object p0, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v6, p0, :cond_5

    .line 326
    sget-object p0, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v6, p0, :cond_5

    move v7, v8

    :cond_5
    if-eq v0, v7, :cond_7

    if-eqz v0, :cond_6

    const/4 p0, -0x1

    return p0

    :cond_6
    return v8

    .line 331
    :cond_7
    invoke-direct {v2, v5}, Lcom/gunes/tv/ChannelStreamHealthManager;->statusRank(Lcom/gunes/tv/StreamHealthStatus;)I

    move-result p0

    .line 332
    invoke-direct {v2, v6}, Lcom/gunes/tv/ChannelStreamHealthManager;->statusRank(Lcom/gunes/tv/StreamHealthStatus;)I

    move-result v0

    if-eq p0, v0, :cond_8

    .line 334
    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    return p0

    .line 337
    :cond_8
    invoke-virtual {v2, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result p0

    .line 338
    invoke-virtual {v2, v4}, Lcom/gunes/tv/ChannelStreamHealthManager;->computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I

    move-result v0

    if-eq p0, v0, :cond_9

    .line 340
    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    return p0

    .line 343
    :cond_9
    invoke-virtual {p1}, Lkotlin/collections/IndexedValue;->getIndex()I

    move-result p0

    invoke-virtual {p2}, Lkotlin/collections/IndexedValue;->getIndex()I

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    return p0
.end method

.method private final getProbeClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 88
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->probeClient$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private final isRecordFresh(Lcom/gunes/tv/StreamHealthRecord;)Z
    .locals 6

    .line 111
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getCheckedAtElapsedMs()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 112
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object p1

    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthStatus;->ordinal()I

    move-result p1

    aget p1, v2, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch p1, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :pswitch_0
    return v3

    :pswitch_1
    const-wide/16 v4, 0x1388

    cmp-long p1, v0, v4

    if-gtz p1, :cond_0

    return v2

    :cond_0
    return v3

    :pswitch_2
    const-wide/32 v4, 0x2bf20

    cmp-long p1, v0, v4

    if-gtz p1, :cond_1

    return v2

    :cond_1
    return v3

    :pswitch_3
    const-wide/32 v4, 0x3a980

    cmp-long p1, v0, v4

    if-gtz p1, :cond_2

    return v2

    :cond_2
    return v3

    :pswitch_4
    const-wide/32 v4, 0x927c0

    cmp-long p1, v0, v4

    if-gtz p1, :cond_3

    return v2

    :cond_3
    return v3

    :pswitch_5
    const-wide/32 v4, 0xdbba0

    cmp-long p1, v0, v4

    if-gtz p1, :cond_4

    return v2

    :cond_4
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final loadPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 1926
    const-string/jumbo v0, "substring(...)"

    .line 0
    const-string v1, "pref_url_"

    const/4 v2, 0x0

    if-eqz p1, :cond_6

    .line 1926
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 1927
    :cond_0
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1928
    const-string v3, "channel_stream_health_prefs"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 1929
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    return-object v2

    .line 1930
    :cond_1
    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/16 v6, 0x7c

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v5

    if-gtz v5, :cond_2

    return-object v2

    .line 1932
    :cond_2
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    .line 1933
    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 1934
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    const-wide/32 v5, 0x36ee80

    cmp-long v0, v7, v5

    if-gtz v0, :cond_3

    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_3

    goto :goto_0

    .line 1937
    :cond_3
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-object v4, v2

    .line 1927
    :goto_0
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_4
    return-object v2

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1940
    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    move-object v2, p1

    :goto_2
    check-cast v2, Ljava/lang/String;

    :cond_6
    :goto_3
    return-object v2
.end method

.method public static synthetic markPlaybackDegraded$default(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 182
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/ChannelStreamHealthManager;->markPlaybackDegraded(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic markPlaybackFailure$default(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 214
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/ChannelStreamHealthManager;->markPlaybackFailure(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final measureSegmentDownloadRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;IJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;IJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p7

    instance-of v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;

    iget v3, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->label:I

    sub-int/2addr v0, v4

    iput v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;

    invoke-direct {v2, v1, v0}, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1721
    iget v4, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->label:I

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    iget-wide v3, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->J$0:J

    iget v6, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->I$0:I

    iget-object v7, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$3:Ljava/lang/Object;

    check-cast v7, Lokhttp3/Call;

    iget-object v7, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/util/Map;

    iget-object v7, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v2, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v9, v2

    move-wide v10, v3

    move v12, v6

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v7, v2

    move-wide v10, v3

    move v12, v6

    goto :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1732
    invoke-direct {v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->getProbeClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    const/4 v4, 0x0

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    .line 1733
    invoke-direct {v1, v6, v7, v4}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildRequest(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lokhttp3/Request;

    move-result-object v4

    .line 1732
    invoke-virtual {v0, v4}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v13

    .line 1741
    :try_start_1
    new-instance v8, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    const/4 v14, 0x0

    move-object/from16 v9, p1

    move/from16 v12, p4

    move-wide/from16 v10, p5

    :try_start_2
    invoke-direct/range {v8 .. v14}, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$2;-><init>(Ljava/lang/String;JILokhttp3/Call;Lkotlin/coroutines/Continuation;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    :try_start_3
    check-cast v8, Lkotlin/jvm/functions/Function2;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    move-object/from16 v9, p1

    :try_start_4
    iput-object v9, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$0:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$1:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$2:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->L$3:Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move/from16 v12, p4

    :try_start_5
    iput v12, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->I$0:I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    move-wide/from16 v10, p5

    :try_start_6
    iput-wide v10, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->J$0:J

    iput v5, v2, Lcom/gunes/tv/ChannelStreamHealthManager$measureSegmentDownloadRecord$1;->label:I

    invoke-direct {v1, v13, v8, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->executeCancelable(Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_3

    return-object v3

    :cond_3
    :goto_1
    check-cast v0, Lcom/gunes/tv/StreamHealthRecord;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    return-object v0

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    goto :goto_2

    :catch_3
    move-exception v0

    goto :goto_4

    :catch_4
    move-exception v0

    move-object/from16 v9, p1

    :goto_2
    move/from16 v12, p4

    :goto_3
    move-wide/from16 v10, p5

    :goto_4
    move-object v7, v9

    .line 1818
    :goto_5
    instance-of v2, v0, Ljava/net/SocketTimeoutException;

    if-nez v2, :cond_5

    instance-of v2, v0, Ljava/io/InterruptedIOException;

    if-eqz v2, :cond_4

    goto :goto_6

    :cond_4
    const/4 v5, 0x0

    .line 1819
    :cond_5
    :goto_6
    new-instance v6, Lcom/gunes/tv/StreamHealthRecord;

    if-eqz v5, :cond_6

    .line 1821
    sget-object v2, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    goto :goto_7

    :cond_6
    sget-object v2, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    :goto_7
    move-object v8, v2

    if-eqz v5, :cond_7

    goto :goto_8

    :cond_7
    const/4 v12, -0x1

    :goto_8
    move v9, v12

    if-eqz v5, :cond_8

    .line 1824
    const-string v0, "Segment zaman a\u015f\u0131m\u0131"

    goto :goto_9

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Segment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_9
    move-object v14, v0

    const/16 v17, 0xd0

    const/16 v18, 0x0

    const-wide/16 v12, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 1819
    invoke-direct/range {v6 .. v18}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v6
.end method

.method public static synthetic performHttpProbe$app_release$default(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    and-int/lit8 p9, p8, 0x8

    const/4 v0, 0x0

    if-eqz p9, :cond_0

    move p4, v0

    :cond_0
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_1

    const/4 p5, 0x0

    :cond_1
    and-int/lit8 p8, p8, 0x20

    if-eqz p8, :cond_2

    move p6, v0

    .line 1149
    :cond_2
    invoke-virtual/range {p0 .. p7}, Lcom/gunes/tv/ChannelStreamHealthManager;->performHttpProbe$app_release(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final persistPreferredUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "pref_url_"

    if-eqz p1, :cond_1

    .line 1916
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1917
    :cond_0
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1918
    const-string v1, "channel_stream_health_prefs"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 1919
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1920
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p3, "|"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1921
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1922
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1917
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public static synthetic preWarmSourceForSeamlessSwitch$default(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    and-int/lit8 p9, p8, 0x4

    const/4 v0, 0x0

    if-eqz p9, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_1

    const-wide/16 p4, 0x708

    :cond_1
    and-int/lit8 p8, p8, 0x10

    if-eqz p8, :cond_2

    move-object p6, v0

    .line 893
    :cond_2
    invoke-virtual/range {p0 .. p7}, Lcom/gunes/tv/ChannelStreamHealthManager;->preWarmSourceForSeamlessSwitch(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic probeAllSourcesForChannelAsync$default(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p8, p7, 0x8

    const/4 v0, 0x0

    if-eqz p8, :cond_0

    move-object p4, v0

    :cond_0
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_1

    const/4 p5, 0x0

    :cond_1
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_2

    move-object p6, v0

    .line 829
    :cond_2
    invoke-virtual/range {p0 .. p6}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeAllSourcesForChannelAsync(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic probeBackupSourcesPostTune$default(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/util/Map;ZZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    .locals 1

    and-int/lit8 p10, p9, 0x10

    const/4 v0, 0x0

    if-eqz p10, :cond_0

    move-object p5, v0

    :cond_0
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_1

    const/4 p6, 0x1

    :cond_1
    and-int/lit8 p10, p9, 0x40

    if-eqz p10, :cond_2

    const/4 p7, 0x0

    :cond_2
    and-int/lit16 p9, p9, 0x80

    if-eqz p9, :cond_3

    move-object p8, v0

    .line 740
    :cond_3
    invoke-virtual/range {p0 .. p8}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeBackupSourcesPostTune(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/util/Map;ZZLkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private static final probeClient_delegate$lambda$0()Lokhttp3/OkHttpClient;
    .locals 4

    .line 89
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    .line 90
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const-wide/16 v1, 0xfa0

    .line 91
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 92
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 94
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method private final probeDirectMediaUrl(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v8, p2

    move-object/from16 v0, p3

    move-object/from16 v2, p7

    instance-of v3, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;

    iget v4, v3, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    iget v2, v3, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;

    invoke-direct {v3, v1, v2}, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v2, v3

    iget-object v3, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 1405
    iget v5, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v9, 0x1

    if-eqz v5, :cond_4

    if-eq v5, v9, :cond_3

    if-eq v5, v7, :cond_2

    if-ne v5, v6, :cond_1

    iget v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->I$0:I

    iget-wide v4, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->J$0:J

    iget-boolean v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->Z$0:Z

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$13:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$12:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$11:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$10:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$9:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$8:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$7:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$6:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$5:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$4:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Call;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->I$0:I

    iget-wide v7, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->J$0:J

    iget-boolean v5, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->Z$0:Z

    iget-object v9, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$12:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$11:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v11, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$10:Ljava/lang/Object;

    check-cast v11, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    iget-object v12, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$9:Ljava/lang/Object;

    check-cast v12, Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v13, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$8:Ljava/lang/Object;

    check-cast v13, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v14, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$7:Ljava/lang/Object;

    check-cast v14, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v15, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$6:Ljava/lang/Object;

    check-cast v15, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$5:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    move/from16 p1, v0

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$4:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Call;

    move-object/from16 p2, v0

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    move-object/from16 p3, v0

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    move-object/from16 p4, v0

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    move-object/from16 p5, v0

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v16, p3

    move-object/from16 v17, v14

    move-object/from16 v18, v15

    move-object v15, v4

    move-object v14, v11

    move-object/from16 v4, p4

    move/from16 v21, v5

    move/from16 v5, p1

    move-object/from16 p1, p5

    move-object/from16 v22, v3

    move-object/from16 v3, p2

    move-object/from16 p2, v0

    move-object v0, v12

    move-wide v11, v7

    move-object v8, v1

    move-object v1, v2

    move-object v7, v6

    move-object v2, v13

    move-object/from16 v6, v22

    move-object v13, v10

    move/from16 v10, v21

    goto/16 :goto_7

    :cond_3
    iget v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->I$0:I

    iget-wide v5, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->J$0:J

    iget-boolean v8, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->Z$0:Z

    iget-object v9, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$9:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v10, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$8:Ljava/lang/Object;

    check-cast v10, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v11, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$7:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v12, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$6:Ljava/lang/Object;

    check-cast v12, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v13, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$5:Ljava/lang/Object;

    check-cast v13, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v14, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$4:Ljava/lang/Object;

    check-cast v14, Lokhttp3/Call;

    iget-object v15, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$3:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    iget-object v7, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/util/Map;

    move/from16 p1, v0

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    move-object/from16 p2, v0

    iget-object v0, v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$0:Ljava/lang/Object;

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/String;

    :try_start_0
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v12

    move-object/from16 v16, v15

    move-object v15, v4

    move-object v12, v9

    move-object/from16 v9, v17

    move-object/from16 v21, v2

    move/from16 v22, v8

    move-object v8, v1

    move-object/from16 v1, v21

    move-wide/from16 v23, v5

    move-object v5, v3

    move-wide/from16 v3, v23

    move-object v6, v13

    move-object v13, v10

    move/from16 v10, v22

    :goto_1
    move/from16 v2, p1

    move-object/from16 p1, p2

    goto/16 :goto_6

    :catch_0
    move-exception v0

    move-wide v3, v5

    move-object/from16 v2, v17

    goto/16 :goto_d

    :cond_4
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1412
    move-object v3, v8

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, ".m3u8"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_6

    .line 1413
    const-string v5, "extension=m3u8"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    move v7, v3

    goto :goto_3

    :cond_6
    :goto_2
    move v7, v9

    :goto_3
    if-nez v7, :cond_9

    .line 1415
    invoke-virtual {v1, v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->looksLikeWebPageOrIframeUrl$app_release(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_4

    :cond_7
    if-eqz p4, :cond_8

    .line 1416
    const-string v3, "bytes=0-262143"

    goto :goto_5

    .line 1417
    :cond_8
    const-string v3, "bytes=0-1023"

    goto :goto_5

    :cond_9
    :goto_4
    const/4 v3, 0x0

    .line 1420
    :goto_5
    invoke-direct {v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->getProbeClient()Lokhttp3/OkHttpClient;

    move-result-object v5

    invoke-direct {v1, v8, v0, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildRequest(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lokhttp3/Request;

    move-result-object v6

    invoke-virtual {v5, v6}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v14

    .line 1422
    new-instance v11, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v11}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 1423
    new-instance v12, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v12}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iput-object v8, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 1424
    new-instance v13, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v13}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 1425
    new-instance v5, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const/16 v6, 0xc8

    iput v6, v5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1426
    new-instance v6, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    move-object v10, v2

    .line 1429
    :try_start_1
    new-instance v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    const/4 v15, 0x0

    move-object/from16 v9, p1

    move-object/from16 v16, v3

    move-object/from16 v18, v4

    move-object v1, v10

    move/from16 v10, p4

    move-wide/from16 v3, p5

    :try_start_2
    invoke-direct/range {v2 .. v15}, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$stage1Outcome$1;-><init>(JLkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$LongRef;ZLjava/lang/String;Ljava/lang/String;ZLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$BooleanRef;Lokhttp3/Call;Lkotlin/coroutines/Continuation;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    check-cast v2, Lkotlin/jvm/functions/Function2;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    move-object/from16 v9, p1

    :try_start_4
    iput-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p2 .. p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$1:Ljava/lang/Object;

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$3:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$4:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$5:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$6:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$7:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$8:Ljava/lang/Object;

    iput-object v6, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$9:Ljava/lang/Object;

    iput-boolean v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->Z$0:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-wide/from16 v3, p5

    :try_start_5
    iput-wide v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->J$0:J

    iput v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->I$0:I

    const/4 v8, 0x1

    iput v8, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    move-object/from16 v8, p0

    invoke-direct {v8, v14, v2, v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->executeCancelable(Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v15, v18

    if-ne v2, v15, :cond_a

    goto/16 :goto_8

    :cond_a
    move/from16 p1, v7

    move-object v7, v0

    move-object v0, v12

    move-object v12, v6

    move-object v6, v11

    move-object v11, v13

    move-object v13, v5

    move-object v5, v2

    goto/16 :goto_1

    :goto_6
    check-cast v5, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    move-object/from16 p2, v14

    .line 1658
    instance-of v14, v5, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    if-nez v14, :cond_b

    goto/16 :goto_a

    .line 1661
    :cond_b
    move-object v14, v5

    check-cast v14, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-virtual {v14}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v14

    move-object/from16 p3, v14

    if-nez v2, :cond_c

    .line 1663
    iget-boolean v14, v11, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v14, :cond_12

    :cond_c
    if-eqz v10, :cond_12

    .line 1665
    invoke-virtual/range {p3 .. p3}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v14

    move-object/from16 v17, v11

    sget-object v11, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v14, v11, :cond_d

    goto/16 :goto_a

    .line 1670
    :cond_d
    iget-object v11, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    if-nez v11, :cond_e

    goto/16 :goto_a

    .line 1671
    :cond_e
    iget-object v14, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    iput-object v9, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$0:Ljava/lang/Object;

    move-object/from16 v18, v0

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$1:Ljava/lang/Object;

    iput-object v7, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$3:Ljava/lang/Object;

    invoke-static/range {p2 .. p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$4:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$7:Ljava/lang/Object;

    iput-object v13, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$8:Ljava/lang/Object;

    iput-object v12, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$9:Ljava/lang/Object;

    iput-object v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$10:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$11:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$12:Ljava/lang/Object;

    iput-boolean v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->Z$0:Z

    iput-wide v3, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->J$0:J

    iput v2, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->I$0:I

    const/4 v0, 0x2

    iput v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    invoke-direct {v8, v11, v14, v7, v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveHlsSegmentUrlForSpeedProbe(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v15, :cond_f

    goto/16 :goto_8

    :cond_f
    move-object v14, v5

    move v5, v2

    move-object v2, v13

    move-object/from16 v13, p3

    move-wide/from16 v21, v3

    move-object/from16 v3, p2

    move-object v4, v7

    move-object/from16 p2, v9

    move-object v9, v11

    move-object v7, v6

    move-object v6, v0

    move-object v0, v12

    move-wide/from16 v11, v21

    :goto_7
    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_10

    return-object v14

    :cond_10
    move-object/from16 p3, v3

    .line 1679
    iget v3, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    move/from16 v19, v3

    move-object v3, v6

    move-object/from16 v20, v7

    .line 1680
    iget-wide v6, v0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    move-object/from16 p4, v0

    .line 1675
    invoke-static/range {p2 .. p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$3:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$7:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$8:Ljava/lang/Object;

    invoke-static/range {p4 .. p4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$9:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$10:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$11:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$12:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->L$13:Ljava/lang/Object;

    iput-boolean v10, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->Z$0:Z

    iput-wide v11, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->J$0:J

    iput v5, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->I$0:I

    const/4 v0, 0x3

    iput v0, v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeDirectMediaUrl$1;->label:I

    move-object v2, v8

    move-object v8, v1

    move-object v1, v2

    move-object/from16 v2, p2

    move/from16 v5, v19

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->measureSegmentDownloadRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;IJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v15, :cond_11

    :goto_8
    return-object v15

    .line 1405
    :cond_11
    :goto_9
    check-cast v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 1674
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-direct {v0, v3}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v0

    :cond_12
    :goto_a
    return-object v5

    :catch_1
    move-exception v0

    :goto_b
    move-object v2, v9

    goto :goto_d

    :catch_2
    move-exception v0

    goto :goto_c

    :catch_3
    move-exception v0

    move-object/from16 v9, p1

    :goto_c
    move-wide/from16 v3, p5

    goto :goto_b

    .line 1646
    :goto_d
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v5

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x1

    invoke-static {v5, v6, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    .line 1647
    new-instance v14, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    .line 1648
    new-instance v1, Lcom/gunes/tv/StreamHealthRecord;

    .line 1650
    sget-object v3, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 1653
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    const/16 v12, 0xd0

    const/4 v13, 0x0

    const/4 v4, -0x1

    const-wide/16 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 1648
    invoke-direct/range {v1 .. v13}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1647
    invoke-direct {v14, v1}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;-><init>(Lcom/gunes/tv/StreamHealthRecord;)V

    return-object v14
.end method

.method private final probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZ",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p4

    move/from16 v2, p5

    move/from16 v3, p7

    move-object/from16 v4, p8

    instance-of v5, v4, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;

    if-eqz v5, :cond_0

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;

    iget v6, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_0

    iget v4, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;

    invoke-direct {v5, v1, v4}, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v4, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 1049
    iget v7, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v7, :cond_3

    if-eq v7, v9, :cond_2

    if-ne v7, v8, :cond_1

    iget v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->I$1:I

    iget v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->I$0:I

    iget-boolean v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$2:Z

    iget-boolean v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$1:Z

    iget-boolean v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$0:Z

    iget-object v2, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$6:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/sync/Semaphore;

    iget-object v3, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$5:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v3, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$4:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v6, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$3:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v6, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    iget-object v6, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$1:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/Channel;

    iget-object v5, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/ChannelStreamSource;

    :try_start_0
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_7

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->I$0:I

    iget-boolean v2, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$2:Z

    iget-boolean v3, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$1:Z

    iget-boolean v7, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$0:Z

    iget-object v9, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$6:Ljava/lang/Object;

    check-cast v9, Lkotlinx/coroutines/sync/Semaphore;

    iget-object v11, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$5:Ljava/lang/Object;

    check-cast v11, Lcom/gunes/tv/StreamHealthRecord;

    iget-object v12, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$4:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$3:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v14, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$2:Ljava/lang/Object;

    check-cast v14, Ljava/util/Map;

    iget-object v15, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$1:Ljava/lang/Object;

    check-cast v15, Lcom/gunes/tv/Channel;

    iget-object v8, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/ChannelStreamSource;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v4, v3

    move v3, v2

    move v2, v4

    move-object v4, v14

    move-object v14, v13

    move-object v13, v4

    move-object v4, v11

    move-object v11, v15

    goto/16 :goto_5

    :cond_3
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1058
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    if-nez v0, :cond_a

    .line 1060
    invoke-virtual {v1, v12}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v4

    if-eqz v4, :cond_a

    if-eqz v2, :cond_5

    .line 1061
    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v7

    if-lez v7, :cond_4

    goto :goto_1

    :cond_4
    move v7, v10

    goto :goto_2

    :cond_5
    :goto_1
    move v7, v9

    .line 1062
    :goto_2
    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v8

    sget-object v11, Lcom/gunes/tv/StreamHealthStatus;->WEB_IFRAME:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v8, v11, :cond_7

    if-eqz v3, :cond_6

    .line 1063
    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getErrorDetail()Ljava/lang/String;

    move-result-object v8

    const-string v11, "Web/Iframe"

    invoke-static {v8, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    :cond_6
    move v8, v9

    goto :goto_3

    :cond_7
    move v8, v10

    .line 1064
    :goto_3
    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v11

    sget-object v13, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v11, v13, :cond_8

    if-nez v7, :cond_9

    :cond_8
    if-nez v8, :cond_9

    .line 1066
    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v7

    sget-object v8, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v7, v8, :cond_9

    .line 1067
    invoke-virtual {v4}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v7

    sget-object v8, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v7, v8, :cond_a

    :cond_9
    return-object v4

    .line 1074
    :cond_a
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gunes/tv/StreamHealthRecord;

    .line 1075
    check-cast v4, Ljava/util/Map;

    new-instance v11, Lcom/gunes/tv/StreamHealthRecord;

    .line 1077
    sget-object v13, Lcom/gunes/tv/StreamHealthStatus;->PROBING:Lcom/gunes/tv/StreamHealthStatus;

    if-eqz v7, :cond_b

    .line 1078
    invoke-virtual {v7}, Lcom/gunes/tv/StreamHealthRecord;->getRebufferPenalty()I

    move-result v8

    move/from16 v21, v8

    goto :goto_4

    :cond_b
    move/from16 v21, v10

    :goto_4
    const/16 v22, 0x7c

    const/16 v23, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    .line 1075
    invoke-direct/range {v11 .. v23}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v4, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1081
    sget-object v4, Lcom/gunes/tv/ChannelStreamHealthManager;->probeSemaphore:Lkotlinx/coroutines/sync/Semaphore;

    move-object/from16 v8, p1

    .line 1976
    iput-object v8, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$0:Ljava/lang/Object;

    move-object/from16 v11, p2

    iput-object v11, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$1:Ljava/lang/Object;

    move-object/from16 v13, p3

    iput-object v13, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$2:Ljava/lang/Object;

    move-object/from16 v14, p6

    iput-object v14, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$3:Ljava/lang/Object;

    iput-object v12, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$4:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iput-object v15, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$5:Ljava/lang/Object;

    iput-object v4, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$6:Ljava/lang/Object;

    iput-boolean v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$0:Z

    iput-boolean v2, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$1:Z

    iput-boolean v3, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$2:Z

    iput v10, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->I$0:I

    iput v9, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    invoke-interface {v4, v5}, Lkotlinx/coroutines/sync/Semaphore;->acquire(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v6, :cond_c

    goto :goto_6

    :cond_c
    move-object v9, v4

    move-object v4, v7

    move v7, v0

    move v0, v10

    .line 1082
    :goto_5
    :try_start_1
    sget-object v15, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$0:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$1:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$2:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$3:Ljava/lang/Object;

    iput-object v12, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$4:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$5:Ljava/lang/Object;

    iput-object v9, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->L$6:Ljava/lang/Object;

    iput-boolean v7, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$0:Z

    iput-boolean v2, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$1:Z

    iput-boolean v3, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->Z$2:Z

    iput v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->I$0:I

    const/4 v0, 0x0

    iput v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->I$1:I

    const/4 v0, 0x2

    iput v0, v5, Lcom/gunes/tv/ChannelStreamHealthManager$probeSourceWithPermit$1;->label:I

    move/from16 p5, v2

    move/from16 p7, v3

    move-object/from16 p8, v5

    move-object/from16 p2, v8

    move-object/from16 p3, v11

    move-object/from16 p4, v13

    move-object/from16 p6, v14

    move-object/from16 p1, v15

    invoke-virtual/range {p1 .. p8}, Lcom/gunes/tv/ChannelStreamHealthManager;->performHttpProbe$app_release(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v4, v6, :cond_d

    :goto_6
    return-object v6

    :cond_d
    move v0, v7

    move-object v2, v9

    move-object v3, v12

    .line 1049
    :goto_7
    :try_start_2
    check-cast v4, Lcom/gunes/tv/StreamHealthRecord;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1980
    invoke-interface {v2}, Lkotlinx/coroutines/sync/Semaphore;->release()V

    .line 1099
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v2, v3, v4, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->storeProbeResult$app_release(Ljava/lang/String;Lcom/gunes/tv/StreamHealthRecord;Z)V

    return-object v4

    :catchall_1
    move-exception v0

    move-object v2, v9

    .line 1980
    :goto_8
    invoke-interface {v2}, Lkotlinx/coroutines/sync/Semaphore;->release()V

    throw v0
.end method

.method static synthetic probeSourceWithPermit$default(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    and-int/lit8 p10, p9, 0x8

    const/4 v0, 0x0

    if-eqz p10, :cond_0

    move p4, v0

    :cond_0
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_1

    move p5, v0

    :cond_1
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_2

    const/4 p6, 0x0

    :cond_2
    and-int/lit8 p9, p9, 0x40

    if-eqz p9, :cond_3

    move p7, v0

    .line 1049
    :cond_3
    invoke-direct/range {p0 .. p8}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeSourceWithPermit(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final readBoundedBytes(Ljava/io/InputStream;I)[B
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-gtz p2, :cond_0

    goto :goto_1

    .line 1831
    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x4000

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v2, 0x2000

    .line 1832
    new-array v3, v2, [B

    move v4, v0

    :goto_0
    if-ge v4, p2, :cond_1

    sub-int v5, p2, v4

    .line 1835
    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {p1, v3, v0, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_1

    .line 1837
    invoke-virtual {v1, v3, v0, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v4, v5

    goto :goto_0

    .line 1840
    :cond_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string/jumbo p2, "toByteArray(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 1830
    :cond_2
    :goto_1
    new-array p1, v0, [B

    return-object p1
.end method

.method private final readBoundedBytesWithTimeBudget(Ljava/io/InputStream;IJ)[B
    .locals 10

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-gtz p2, :cond_0

    goto :goto_1

    .line 1849
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v1

    .line 1850
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/high16 v4, 0x10000

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v4, 0x4000

    .line 1851
    new-array v5, v4, [B

    const/4 v6, 0x0

    move v7, v6

    :cond_1
    :goto_0
    if-ge v7, p2, :cond_3

    .line 1854
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v8

    sub-long/2addr v8, v1

    cmp-long v8, v8, p3

    if-ltz v8, :cond_2

    return-object v0

    :cond_2
    sub-int v8, p2, v7

    .line 1857
    invoke-static {v4, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual {p1, v5, v6, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8

    if-ltz v8, :cond_3

    if-lez v8, :cond_1

    .line 1860
    invoke-virtual {v3, v5, v6, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v7, v8

    goto :goto_0

    :cond_3
    if-lt v7, p2, :cond_4

    return-object v0

    .line 1864
    :cond_4
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    :cond_5
    :goto_1
    return-object v0
.end method

.method private final resolveAndProbeHtmlIframe(Ljava/lang/String;Ljava/util/Map;ZJIJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZJIJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p9

    instance-of v4, v3, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;

    iget v5, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_0

    iget v3, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    sub-int/2addr v3, v6

    iput v3, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;

    invoke-direct {v4, v1, v3}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v3, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 1337
    iget v6, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v6, :cond_3

    if-eq v6, v8, :cond_2

    if-ne v6, v7, :cond_1

    iget-wide v5, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$1:J

    iget v0, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->I$0:I

    iget-wide v5, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$0:J

    iget-boolean v0, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->Z$0:Z

    iget-object v0, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    iget-object v2, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    iget-object v2, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-wide v8, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$1:J

    iget v0, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->I$0:I

    iget-wide v10, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$0:J

    iget-boolean v2, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->Z$0:Z

    iget-object v6, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    iget-object v12, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$0:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide/from16 v21, v8

    move-object v9, v12

    move-wide/from16 v12, v21

    goto :goto_1

    :cond_3
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1345
    new-instance v3, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0, v2}, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$0:Ljava/lang/Object;

    iput-object v2, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$1:Ljava/lang/Object;

    move/from16 v6, p3

    iput-boolean v6, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->Z$0:Z

    move-wide/from16 v9, p4

    iput-wide v9, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$0:J

    move/from16 v11, p6

    iput v11, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->I$0:I

    move-wide/from16 v12, p7

    iput-wide v12, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$1:J

    iput v8, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    const-wide/16 v14, 0x1770

    invoke-direct {v1, v14, v15, v3, v4}, Lcom/gunes/tv/ChannelStreamHealthManager;->runBlockingWithTimeout(JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_4

    goto :goto_2

    :cond_4
    move-wide/from16 v21, v9

    move-object v9, v0

    move v0, v11

    move-wide/from16 v10, v21

    move/from16 v21, v6

    move-object v6, v2

    move/from16 v2, v21

    .line 1337
    :goto_1
    check-cast v3, Lcom/gunes/tv/ResolvedStreamCandidate;

    if-eqz v3, :cond_b

    .line 1348
    invoke-virtual {v3}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto/16 :goto_7

    .line 1362
    :cond_5
    invoke-virtual {v3}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v8

    .line 1365
    invoke-virtual {v3}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v14

    .line 1363
    iput-object v9, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$0:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$1:Ljava/lang/Object;

    iput-object v3, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$2:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->L$3:Ljava/lang/Object;

    iput-boolean v2, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->Z$0:Z

    iput-wide v10, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$0:J

    iput v0, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->I$0:I

    iput-wide v12, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->J$1:J

    iput v7, v4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveAndProbeHtmlIframe$1;->label:I

    move-object/from16 p1, v1

    move/from16 p5, v2

    move-object/from16 p8, v4

    move-object/from16 p4, v8

    move-object/from16 p2, v9

    move-wide/from16 p6, v10

    move-object/from16 p3, v14

    invoke-direct/range {p1 .. p8}, Lcom/gunes/tv/ChannelStreamHealthManager;->probeDirectMediaUrl(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_6

    :goto_2
    return-object v5

    :cond_6
    move-object v2, v3

    move-object v3, v0

    move-object v0, v2

    move-object v2, v9

    move-wide v5, v10

    .line 1337
    :goto_3
    check-cast v3, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome;

    .line 1371
    instance-of v1, v3, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    if-eqz v1, :cond_7

    new-instance v1, Lcom/gunes/tv/StreamHealthRecord;

    move-object v4, v3

    .line 1373
    sget-object v3, Lcom/gunes/tv/StreamHealthStatus;->WEB_IFRAME:Lcom/gunes/tv/StreamHealthStatus;

    .line 1374
    move-object v0, v4

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getHttpCode()I

    move-result v4

    .line 1375
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$HtmlPageDetected;->getLatencyMs()J

    move-result-wide v5

    const/16 v12, 0xd0

    const/4 v13, 0x0

    const-wide/16 v7, 0x0

    .line 1371
    const-string v9, "Oynat\u0131nca \u00e7\u00f6z\u00fcl\u00fcr"

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v1 .. v13}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1

    :cond_7
    move-object v4, v3

    .line 1378
    instance-of v1, v4, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    if-eqz v1, :cond_a

    .line 1379
    move-object v3, v4

    check-cast v3, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelStreamHealthManager$DirectProbeOutcome$Record;->getRecord()Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v1

    .line 1380
    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v3

    sget-object v4, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq v3, v4, :cond_9

    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v3

    sget-object v4, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v3, v4, :cond_8

    goto :goto_4

    .line 1398
    :cond_8
    sget-object v3, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Lcom/gunes/tv/IframeResolverPipeline;->invalidateCachedStream(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 1381
    :cond_9
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v3

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1

    invoke-static {v3, v4, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    .line 1382
    :try_start_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v5, p0

    check-cast v5, Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1383
    sget-object v5, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    .line 1384
    sget-object v6, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v6}, Lcom/gunes/tv/GunesTvApp$Companion;->getAppContext()Landroid/content/Context;

    move-result-object v6

    .line 1386
    new-instance v7, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    .line 1387
    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v8

    .line 1388
    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v9

    .line 1389
    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getDetectedReferer()Ljava/lang/String;

    move-result-object v10

    .line 1390
    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getDetectedFormat()Lcom/gunes/tv/MediaSourceType;

    move-result-object v11

    .line 1391
    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object v12

    move-object/from16 p1, v7

    move-object/from16 p2, v8

    move-object/from16 p3, v9

    move-object/from16 p4, v10

    move-object/from16 p5, v11

    move-object/from16 p6, v12

    .line 1386
    invoke-direct/range {p1 .. p6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;)V

    move-object/from16 v7, p1

    .line 1393
    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v0

    move-object/from16 p5, v0

    move-object/from16 p3, v2

    move-wide/from16 p6, v3

    move-object/from16 p1, v5

    move-object/from16 p2, v6

    move-object/from16 p4, v7

    .line 1383
    invoke-virtual/range {p1 .. p7}, Lcom/gunes/tv/IframeResolverPipeline;->recordExtractionSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;J)V

    .line 1396
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1382
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_5
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    :goto_6
    return-object v1

    .line 1370
    :cond_a
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 1349
    :cond_b
    :goto_7
    new-instance v8, Lcom/gunes/tv/StreamHealthRecord;

    .line 1351
    sget-object v10, Lcom/gunes/tv/StreamHealthStatus;->WEB_IFRAME:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v1, 0x193

    if-ne v0, v1, :cond_c

    .line 1355
    const-string v1, "Taray\u0131c\u0131 do\u011frulamas\u0131 (403)"

    goto :goto_8

    .line 1357
    :cond_c
    const-string v1, "Oynat\u0131nca \u00e7\u00f6z\u00fcl\u00fcr"

    :goto_8
    move-object/from16 v16, v1

    const/16 v19, 0xd0

    const/16 v20, 0x0

    const-wide/16 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move v11, v0

    .line 1349
    invoke-direct/range {v8 .. v20}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v8
.end method

.method private static final resolveAndProbeHtmlIframe$lambda$0(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 1

    .line 1346
    sget-object v0, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v0, p0, p1}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic resolveFastestSourcePreFlight$default(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    and-int/lit8 p8, p7, 0x2

    const/4 v0, 0x0

    if-eqz p8, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_1

    const-wide/16 p3, 0x1c2

    :cond_1
    and-int/lit8 p7, p7, 0x8

    if-eqz p7, :cond_2

    move-object p5, v0

    .line 586
    :cond_2
    invoke-virtual/range {p0 .. p6}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveFastestSourcePreFlight(Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final resolveHlsSegmentUrlForSpeedProbe(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p4, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;

    iget v1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->label:I

    sub-int/2addr p4, v2

    iput p4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;

    invoke-direct {v0, p0, p4}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1697
    iget v2, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$6:Ljava/lang/Object;

    check-cast p1, Lokhttp3/Call;

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$5:Ljava/lang/Object;

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager;

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/util/Map;

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    :try_start_0
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v5, p0

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v5, p0

    goto/16 :goto_3

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1702
    move-object p4, p1

    check-cast p4, Ljava/lang/CharSequence;

    const-string v2, "#EXT-X-STREAM-INF"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p4, v2, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p4

    if-nez p4, :cond_3

    .line 1703
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractLastMediaSegmentUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1706
    :cond_3
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractFirstPlaylistCandidate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_4

    return-object v3

    .line 1707
    :cond_4
    invoke-direct {p0, p2, p4}, Lcom/gunes/tv/ChannelStreamHealthManager;->resolveRelativeUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1708
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1709
    invoke-direct {p0}, Lcom/gunes/tv/ChannelStreamHealthManager;->getProbeClient()Lokhttp3/OkHttpClient;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object v5, p0

    move-object v7, p3

    :try_start_2
    invoke-static/range {v5 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildRequest$default(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/Object;)Lokhttp3/Request;

    move-result-object p3

    invoke-virtual {v2, p3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p3

    .line 1710
    new-instance v2, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1;

    invoke-direct {v2, p0, v3}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$1:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$2:Ljava/lang/Object;

    invoke-static {p4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$3:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$4:Ljava/lang/Object;

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$5:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->L$6:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->I$0:I

    iput v4, v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$1;->label:I

    invoke-direct {p0, p3, v2, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->executeCancelable(Lokhttp3/Call;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_5

    return-object v1

    .line 1697
    :cond_5
    :goto_1
    check-cast p4, Ljava/lang/String;

    .line 1708
    invoke-static {p4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v5, p0

    :goto_2
    move-object p1, v0

    :goto_3
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1718
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_5

    :cond_6
    move-object v3, p1

    :goto_5
    return-object v3
.end method

.method private final resolveRelativeUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1895
    const-string v0, "http://"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "https://"

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 1898
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1899
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1898
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1900
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    :cond_1
    const/4 v0, 0x0

    .line 1901
    const-string v1, "/"

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p2, v1, v0, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1902
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move-object v0, v3

    :cond_2
    check-cast v0, Ljava/net/URI;

    if-eqz v0, :cond_6

    .line 1903
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_6

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_3

    .line 1904
    :cond_3
    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result p1

    const/16 v1, 0x50

    if-eq p1, v1, :cond_4

    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result p1

    const/16 v1, 0x1bb

    if-eq p1, v1, :cond_4

    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    const-string p1, ""

    .line 1905
    :goto_2
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    const-string v1, "https"

    :cond_5
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    .line 1907
    :cond_6
    :goto_3
    invoke-static {p1, v1, v3, v2, v3}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    .line 1910
    :cond_7
    invoke-static {p1, v1, v3, v2, v3}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    move-object v0, p1

    .line 1900
    :goto_5
    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_8
    :goto_6
    return-object p2
.end method

.method private final runBlockingWithTimeout(JLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J",
            "Lkotlin/jvm/functions/Function0<",
            "+TT;>;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-wide v0, p1

    move-object/from16 v2, p4

    instance-of v3, v2, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;

    iget v4, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    iget v2, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;

    invoke-direct {v3, p0, v2}, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;-><init>(Lcom/gunes/tv/ChannelStreamHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 542
    iget v5, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->label:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-wide v0, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->J$0:J

    iget-object v0, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->L$1:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/Deferred;

    iget-object v0, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    :try_start_0
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 546
    sget-object v8, Lcom/gunes/tv/ChannelStreamHealthManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$deferred$1;

    move-object/from16 v5, p3

    invoke-direct {v2, v5, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$deferred$1;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    move-object v11, v2

    check-cast v11, Lkotlin/jvm/functions/Function2;

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v2

    .line 550
    :try_start_1
    new-instance v8, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$2;

    invoke-direct {v8, v2, v7}, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$2;-><init>(Lkotlinx/coroutines/Deferred;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->L$1:Ljava/lang/Object;

    iput-wide v0, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->J$0:J

    iput v6, v3, Lcom/gunes/tv/ChannelStreamHealthManager$runBlockingWithTimeout$1;->label:I

    invoke-static {v0, v1, v8, v3}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v0, v4, :cond_3

    return-object v4

    :cond_3
    move-object v1, v2

    move-object v2, v0

    .line 552
    :goto_1
    check-cast v1, Lkotlinx/coroutines/Job;

    invoke-static {v1, v7, v6, v7}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v2

    :catchall_1
    move-exception v0

    move-object v1, v2

    :goto_2
    check-cast v1, Lkotlinx/coroutines/Job;

    invoke-static {v1, v7, v6, v7}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    throw v0
.end method

.method public static synthetic scheduleProviderHealthAudit$default(Lcom/gunes/tv/ChannelStreamHealthManager;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 380
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/ChannelStreamHealthManager;->scheduleProviderHealthAudit(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method private final statusRank(Lcom/gunes/tv/StreamHealthStatus;)I
    .locals 1

    .line 348
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthStatus;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :pswitch_0
    const/4 p1, 0x1

    return p1

    :pswitch_1
    const/4 p1, 0x4

    return p1

    :pswitch_2
    const/4 p1, 0x3

    return p1

    :pswitch_3
    const/4 p1, 0x2

    return p1

    :pswitch_4
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic storeProbeResult$app_release$default(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Lcom/gunes/tv/StreamHealthRecord;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 556
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->storeProbeResult$app_release(Ljava/lang/String;Lcom/gunes/tv/StreamHealthRecord;Z)V

    return-void
.end method


# virtual methods
.method public final cancelActiveRace(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final cancelAllActiveRaces()V
    .locals 0

    return-void
.end method

.method public final clearAllForTesting$app_release()V
    .locals 4

    .line 99
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 100
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 101
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->activeChannelProbeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 1954
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/Job;

    .line 101
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_0

    .line 102
    :cond_0
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->activeChannelProbeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public final computeHealthScore(Lcom/gunes/tv/StreamHealthRecord;)I
    .locals 9

    const/16 v0, 0x2d

    if-nez p1, :cond_0

    return v0

    .line 130
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v1

    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthStatus;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :pswitch_0
    return v0

    :pswitch_1
    return v3

    .line 134
    :pswitch_2
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getRebufferPenalty()I

    move-result p1

    mul-int/2addr p1, v2

    rsub-int/lit8 p1, p1, 0x1e

    const/4 v0, 0x5

    const/16 v1, 0x23

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    return p1

    :pswitch_3
    const/16 p1, 0x28

    return p1

    .line 137
    :pswitch_4
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    const/16 v1, 0xe

    const/16 v4, 0x14

    if-gez v0, :cond_2

    :cond_1
    move v2, v3

    goto :goto_0

    .line 138
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v5

    const-wide/16 v7, 0x96

    cmp-long v0, v5, v7

    if-gez v0, :cond_3

    move v2, v4

    goto :goto_0

    .line 139
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v5

    const-wide/16 v7, 0x15e

    cmp-long v0, v5, v7

    if-gez v0, :cond_4

    move v2, v1

    goto :goto_0

    .line 140
    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v5

    const-wide/16 v7, 0x2bc

    cmp-long v0, v5, v7

    if-gez v0, :cond_5

    goto :goto_0

    .line 141
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v5

    const-wide/16 v7, 0x5dc

    cmp-long v0, v5, v7

    if-gez v0, :cond_1

    const/4 v2, 0x3

    .line 145
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v0

    const/16 v5, 0x1f40

    const/4 v6, 0x1

    if-lt v0, v5, :cond_6

    move v3, v4

    goto :goto_1

    .line 146
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v0

    const/16 v4, 0xfa0

    if-lt v0, v4, :cond_7

    move v3, v1

    goto :goto_1

    .line 147
    :cond_7
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v0

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_8

    const/4 v3, 0x6

    goto :goto_1

    .line 148
    :cond_8
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v0

    if-gt v6, v0, :cond_9

    const/16 v1, 0x5dc

    if-ge v0, v1, :cond_9

    const/16 v3, -0xf

    :cond_9
    :goto_1
    add-int/lit8 v2, v2, 0x3c

    add-int/2addr v2, v3

    .line 151
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getRebufferPenalty()I

    move-result p1

    mul-int/lit8 p1, p1, 0xc

    sub-int/2addr v2, p1

    const/16 p1, 0x64

    invoke-static {v2, v6, p1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final currentElapsedRealtimeMs$app_release()J
    .locals 2

    .line 78
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->elapsedRealtimeProvider:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public final extractHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string/jumbo v0, "toLowerCase(...)"

    const-string/jumbo v1, "url"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 401
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 402
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-string v2, ""

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    const/4 v1, 0x0

    .line 404
    :try_start_0
    new-instance v3, Ljava/net/URI;

    invoke-direct {v3, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 405
    invoke-virtual {v3}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v3

    :cond_1
    if-nez v1, :cond_2

    return-object v2

    :cond_2
    return-object v1

    .line 407
    :catch_0
    const-string v3, "://"

    invoke-static {p1, v3, v2}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 408
    const-string v2, "/"

    const/4 v3, 0x2

    invoke-static {p1, v2, v1, v3, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v2, ":"

    invoke-static {p1, v2, v1, v3, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final findFirstHealthyBackupSource(Lcom/gunes/tv/Channel;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;ZJLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "ZJ",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 651
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;

    const/4 v10, 0x0

    move-object v1, p1

    move-object v6, p2

    move-object v7, p3

    move-object v2, p4

    move/from16 v8, p5

    move-wide/from16 v4, p6

    move-object/from16 v9, p8

    move/from16 v3, p9

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager$findFirstHealthyBackupSource$2;-><init>(Lcom/gunes/tv/Channel;Ljava/lang/String;ZJLjava/util/Set;Ljava/util/Map;ZLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    move-object/from16 p1, p10

    invoke-static {v0, p1}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final getBestAlreadyHealthySource(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;)Lcom/gunes/tv/ChannelStreamSource;
    .locals 1

    const-string v0, "channel"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 283
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->getOrderedSourcesForChannel(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamSource;

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return-object p2

    .line 284
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 285
    invoke-virtual {p3}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object p3

    goto :goto_0

    :cond_1
    move-object p3, p2

    :goto_0
    sget-object v0, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-ne p3, v0, :cond_2

    return-object p1

    :cond_2
    return-object p2
.end method

.method public final getElapsedRealtimeProvider$app_release()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 76
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->elapsedRealtimeProvider:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public final getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;
    .locals 2

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 123
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 124
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/StreamHealthRecord;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 125
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->isRecordFresh(Lcom/gunes/tv/StreamHealthRecord;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p1

    :cond_1
    return-object v0
.end method

.method public final getKnownPreferredSource(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;)Lcom/gunes/tv/ChannelStreamSource;
    .locals 12

    const-string v0, "channel"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 262
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 263
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 264
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->loadPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 265
    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, p1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    if-nez v1, :cond_1

    return-object v2

    .line 268
    :cond_1
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 269
    invoke-virtual {p0, v4}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 270
    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object p2

    sget-object v0, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    if-eq p2, v0, :cond_2

    invoke-virtual {p1}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object p1

    sget-object p2, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-ne p1, p2, :cond_3

    :cond_2
    return-object v2

    .line 274
    :cond_3
    invoke-static {p3}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1957
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object p3, p2

    check-cast p3, Lcom/gunes/tv/ChannelStreamSource;

    .line 274
    invoke-virtual {p3}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    move-object v2, p2

    :cond_5
    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    if-nez v2, :cond_6

    .line 275
    new-instance v3, Lcom/gunes/tv/ChannelStreamSource;

    const/16 v10, 0x3e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v11}, Lcom/gunes/tv/ChannelStreamSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    :cond_6
    return-object v2
.end method

.method public final getOrderedSourcesForChannel(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Channel;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;"
        }
    .end annotation

    const-string v0, "channel"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 301
    invoke-static {p3}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v0

    .line 302
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    return-object v0

    .line 304
    :cond_0
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 305
    sget-object p3, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p3, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_2

    .line 306
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->loadPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 307
    check-cast p3, Ljava/util/Map;

    invoke-interface {p3, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 310
    :cond_2
    :goto_0
    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->withIndex(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1

    new-instance p2, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda0;

    invoke-direct {p2, v1}, Lcom/gunes/tv/ChannelStreamHealthManager$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1959
    new-instance p2, Ljava/util/ArrayList;

    const/16 p3, 0xa

    invoke-static {p1, p3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 1960
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 1961
    check-cast p3, Lkotlin/collections/IndexedValue;

    .line 345
    invoke-virtual {p3}, Lkotlin/collections/IndexedValue;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/gunes/tv/ChannelStreamSource;

    .line 1961
    invoke-interface {p2, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1962
    :cond_3
    check-cast p2, Ljava/util/List;

    return-object p2
.end method

.method public final getOriginalSourceIndex(Lcom/gunes/tv/Channel;Ljava/lang/String;)I
    .locals 3

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 360
    check-cast p2, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 361
    :cond_0
    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 362
    invoke-static {p1}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object p1

    .line 1964
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1965
    check-cast v2, Lcom/gunes/tv/ChannelStreamSource;

    .line 362
    invoke-virtual {v2}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    :goto_1
    if-ltz v1, :cond_3

    return v1

    :cond_3
    :goto_2
    return v0
.end method

.method public final getPreferredOrBestSource(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;)Lcom/gunes/tv/ChannelStreamSource;
    .locals 1

    const-string v0, "channel"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelStreamHealthManager;->getOrderedSourcesForChannel(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object p1

    .line 250
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamSource;

    return-object p1
.end method

.method public final getSourceDisplayLabel(Lcom/gunes/tv/Channel;Lcom/gunes/tv/ChannelStreamSource;I)Ljava/lang/String;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "source"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 367
    invoke-virtual {p2}, Lcom/gunes/tv/ChannelStreamSource;->getLabel()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    move-object p2, p1

    :cond_0
    if-nez p3, :cond_1

    .line 369
    const-string p1, "Ana Kaynak (1)"

    goto :goto_0

    :cond_1
    add-int/lit8 p3, p3, 0x1

    .line 371
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Yedek Kaynak "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p2, :cond_2

    .line 373
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2022 "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    return-object p1
.end method

.method public final isHtmlResponsePayload$app_release(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const-string v0, "bodySnippet"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x5

    .line 483
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    invoke-static {p2, v0}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p2

    .line 484
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "#EXTM3U"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_6

    .line 485
    const-string v1, "#EXT-X-"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_6

    .line 486
    const-string v1, "<MPD"

    invoke-static {p2, v1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_6

    .line 487
    const-string v4, "<?xml"

    invoke-static {p2, v4, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 491
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v4, "toLowerCase(...)"

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_2

    const-string p1, ""

    .line 492
    :cond_2
    check-cast p1, Ljava/lang/CharSequence;

    const-string/jumbo v4, "text/html"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    invoke-static {p1, v4, v3, v5, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "application/xhtml"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p1, v4, v3, v5, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 495
    :cond_3
    const-string p1, "<!doctype html"

    invoke-static {p2, p1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_5

    .line 496
    const-string p1, "<html"

    invoke-static {p2, p1, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_5

    .line 497
    const-string v4, "<head"

    invoke-static {p2, v4, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_5

    .line 498
    const-string v4, "<body"

    invoke-static {p2, v4, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_5

    .line 499
    const-string v4, "<script"

    invoke-static {p2, v4, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_5

    .line 500
    const-string v4, "<!--"

    invoke-static {p2, v4, v3, v5, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    return v3

    :cond_5
    :goto_1
    return v2

    :cond_6
    :goto_2
    return v3

    nop

    :array_0
    .array-data 2
        -0x101s
        0x20s
        0x9s
        0xds
        0xas
    .end array-data
.end method

.method public final looksLikeWebPageOrIframeUrl$app_release(Ljava/lang/String;)Z
    .locals 5

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 504
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 505
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "http://"

    const/4 v2, 0x1

    invoke-static {p1, v0, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "https://"

    invoke-static {p1, v0, v2}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return v1

    .line 508
    :cond_1
    invoke-static {p1}, Lcom/gunes/tv/KoolResolverKt;->isMediaHubMxUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isWatchtivoOrStalkerLiveUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isXtreamLiveUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_2

    .line 511
    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 512
    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, ".m3u8"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 513
    const-string v3, ".mpd"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 514
    const-string v3, ".mp4"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 515
    const-string v3, ".mkv"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 516
    const-string v3, "extension=m3u8"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 517
    const-string v3, "extension=ts"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 518
    const-string v3, "master.txt"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 519
    const-string v3, "playlist.txt"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_7

    .line 520
    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "\\.ts(?:[?#]|$)"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_2

    .line 524
    :cond_3
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/gunes/tv/ChannelStreamHealthManager;

    sget-object v3, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v3, p1}, Lcom/gunes/tv/IframeResolverPipeline;->canHandleNative(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    move-object p1, v3

    :cond_4
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    return v2

    .line 527
    :cond_5
    const-string p1, "canli-yayin"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 528
    const-string p1, "canliyayin"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 529
    const-string p1, "canli-izle"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 530
    const-string p1, "/canli"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 531
    const-string p1, "/live-tv"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 532
    const-string p1, "/embed"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 533
    const-string p1, "?embed="

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 534
    const-string p1, "/iframe"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 535
    const-string p1, "iframe.php"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 536
    new-instance p1, Lkotlin/text/Regex;

    const-string v3, "\\.(?:html|htm)(?:[?#]|$)"

    invoke-direct {p1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    move v1, v2

    :cond_7
    :goto_2
    return v1
.end method

.method public final markPlaybackDegraded(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    const-string v3, "channel"

    move-object/from16 v4, p3

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "degradedUrl"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 190
    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 192
    :cond_0
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/StreamHealthRecord;

    if-eqz v3, :cond_1

    .line 193
    invoke-virtual {v3}, Lcom/gunes/tv/StreamHealthRecord;->getRebufferPenalty()I

    move-result v5

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    add-int/lit8 v15, v5, 0x1

    .line 194
    check-cast v2, Ljava/util/Map;

    .line 196
    sget-object v7, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    const/16 v16, 0x0

    if-eqz v3, :cond_3

    .line 197
    invoke-virtual {v3}, Lcom/gunes/tv/StreamHealthRecord;->getHttpCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v8, v5

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    if-lez v8, :cond_2

    goto :goto_1

    :cond_2
    move-object/from16 v5, v16

    :goto_1
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_2

    :cond_3
    const/16 v5, 0xc8

    :goto_2
    move v8, v5

    if-eqz v3, :cond_5

    .line 198
    invoke-virtual {v3}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-ltz v9, :cond_4

    goto :goto_3

    :cond_4
    move-object/from16 v5, v16

    :goto_3
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    goto :goto_4

    :cond_5
    const-wide/16 v9, -0x1

    .line 199
    :goto_4
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v11

    if-eqz v3, :cond_6

    .line 201
    invoke-virtual {v3}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v3

    goto :goto_5

    :cond_6
    const/4 v3, -0x1

    :goto_5
    move v14, v3

    .line 194
    new-instance v5, Lcom/gunes/tv/StreamHealthRecord;

    move-object/from16 v13, p5

    invoke-direct/range {v5 .. v15}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;II)V

    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-direct {v0, v3, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 206
    sget-object v3, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_7

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->loadPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_7
    if-eqz v5, :cond_8

    .line 207
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    :cond_8
    move-object/from16 v5, v16

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 208
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->clearPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 211
    :cond_9
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    if-nez p5, :cond_a

    const-string/jumbo v2, "stutter"

    goto :goto_6

    :cond_a
    move-object/from16 v2, p5

    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u26a0\ufe0f Kaynak karars\u0131z (DEGRADED) i\u015faretlendi ["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (ceza="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", neden="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "StreamHealthMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final markPlaybackFailure(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    const-string v3, "channel"

    move-object/from16 v4, p3

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "failedUrl"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 222
    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 224
    :cond_0
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/StreamHealthRecord;

    .line 225
    check-cast v2, Ljava/util/Map;

    new-instance v5, Lcom/gunes/tv/StreamHealthRecord;

    .line 227
    sget-object v7, Lcom/gunes/tv/StreamHealthStatus;->UNHEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    .line 230
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v11

    if-eqz v3, :cond_1

    .line 232
    invoke-virtual {v3}, Lcom/gunes/tv/StreamHealthRecord;->getRebufferPenalty()I

    move-result v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    add-int/lit8 v15, v3, 0x1

    const/16 v16, 0x40

    const/16 v17, 0x0

    const/4 v8, -0x1

    const-wide/16 v9, -0x1

    const/4 v14, 0x0

    move-object/from16 v13, p5

    .line 225
    invoke-direct/range {v5 .. v17}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-direct {v0, v3, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 236
    sget-object v3, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_2

    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->loadPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_2
    if-eqz v5, :cond_3

    .line 237
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    :goto_1
    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 238
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    invoke-direct {v0, v1, v2}, Lcom/gunes/tv/ChannelStreamHealthManager;->clearPersistedPreferredUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 241
    :cond_4
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    if-nez p5, :cond_5

    const-string v2, "playback_error"

    goto :goto_2

    :cond_5
    move-object/from16 v2, p5

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u274c Kaynak ba\u015far\u0131s\u0131z i\u015faretlendi ["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "StreamHealthMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final markPlaybackSuccess(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    const-string v2, "channel"

    move-object/from16 v3, p3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v2, "workingUrl"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 163
    move-object v1, v5

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 165
    :cond_0
    sget-object v1, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/StreamHealthRecord;

    .line 166
    check-cast v1, Ljava/util/Map;

    .line 168
    sget-object v6, Lcom/gunes/tv/StreamHealthStatus;->HEALTHY:Lcom/gunes/tv/StreamHealthStatus;

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 169
    invoke-virtual {v2}, Lcom/gunes/tv/StreamHealthRecord;->getHttpCode()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    if-lez v8, :cond_1

    goto :goto_0

    :cond_1
    move-object v7, v4

    :goto_0
    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_1

    :cond_2
    const/16 v7, 0xc8

    :goto_1
    if-eqz v2, :cond_3

    .line 170
    invoke-virtual {v2}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v8

    goto :goto_2

    :cond_3
    const-wide/16 v8, 0x0

    .line 171
    :goto_2
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->currentElapsedRealtimeMs$app_release()J

    move-result-wide v10

    if-eqz v2, :cond_5

    .line 172
    invoke-virtual {v2}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    if-lez v12, :cond_4

    move-object v4, v2

    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_3

    :cond_5
    const/4 v2, -0x1

    :goto_3
    move v13, v2

    .line 166
    new-instance v4, Lcom/gunes/tv/StreamHealthRecord;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x20

    const/16 v16, 0x0

    invoke-direct/range {v4 .. v16}, Lcom/gunes/tv/StreamHealthRecord;-><init>(Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p2

    invoke-direct {v0, v2, v1}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 177
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->preferredUrlMap:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    .line 178
    invoke-direct {v0, v2, v1, v5}, Lcom/gunes/tv/ChannelStreamHealthManager;->persistPreferredUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u2705 \u00c7al\u0131\u015fan kaynak kaydedildi ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "StreamHealthMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final needsDeepResolveBudget$app_release(Ljava/lang/String;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 540
    invoke-static {p1}, Lcom/gunes/tv/KoolResolverKt;->isMediaHubMxUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->looksLikeWebPageOrIframeUrl$app_release(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public final performHttpProbe$app_release(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1156
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;

    const/4 v8, 0x0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v7, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/ChannelStreamHealthManager$performHttpProbe$2;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;ZZLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object/from16 p1, p7

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final preWarmSourceForSeamlessSwitch(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 899
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;

    const/4 v8, 0x0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-wide v2, p4

    move-object v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2;-><init>(JLcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object/from16 p1, p7

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final probeAllSourcesForChannelAsync(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "channel"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 837
    invoke-static {p3}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v2

    .line 838
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 840
    :cond_0
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 841
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->activeChannelProbeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/Job;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const/4 v4, 0x1

    invoke-static {v1, v3, v4, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    if-eqz p1, :cond_2

    .line 842
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    :cond_2
    move-object v8, v3

    .line 844
    sget-object p1, Lcom/gunes/tv/ChannelStreamHealthManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;

    const/4 v10, 0x0

    move-object v6, p2

    move-object v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move-object/from16 v9, p6

    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/ChannelStreamHealthManager$probeAllSourcesForChannelAsync$job$1;-><init>(Ljava/util/List;Lcom/gunes/tv/Channel;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    const/4 p2, 0x3

    const/4 p3, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move/from16 p5, p2

    move-object/from16 p6, p3

    move-object p4, v1

    move-object p2, v2

    move-object p3, v3

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    .line 886
    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v7, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final probeBackupSourcesPostTune(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/util/Map;ZZLkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/StreamHealthRecord;",
            ">;",
            "Lkotlin/Unit;",
            ">;)",
            "Lkotlinx/coroutines/Job;"
        }
    .end annotation

    move-object/from16 v0, p4

    const-string v1, "channel"

    move-object/from16 v6, p3

    invoke-static {v6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "activeUrl"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 750
    invoke-static {v6}, Lcom/gunes/tv/MainActivityKt;->allStreamSources(Lcom/gunes/tv/Channel;)Ljava/util/List;

    move-result-object v1

    .line 751
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gt v2, v4, :cond_0

    return-object v3

    .line 753
    :cond_0
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 754
    check-cast v1, Ljava/lang/Iterable;

    .line 1973
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1974
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/gunes/tv/ChannelStreamSource;

    .line 755
    invoke-virtual {v7}, Lcom/gunes/tv/ChannelStreamSource;->getUrl()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 756
    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_1

    .line 757
    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 758
    sget-object v8, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v8, v0, v7}, Lcom/gunes/tv/ChannelStreamHealthManager;->sharesSingleSessionIdentity(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1974
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1975
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 760
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 761
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83d\udee1\ufe0f ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] Yedek kaynaklar aktif oturumla ayn\u0131 kimli\u011fi payla\u015f\u0131yor, post-tune probe atland\u0131."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "StreamHealthMgr"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 765
    :cond_3
    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->buildChannelKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 766
    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->activeChannelProbeJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_4

    invoke-static {v1, v3, v4, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_4
    if-eqz p1, :cond_5

    .line 767
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    :cond_5
    move-object v10, v3

    .line 769
    sget-object p1, Lcom/gunes/tv/ChannelStreamHealthManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    move-object v3, v2

    new-instance v2, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;

    const/4 v12, 0x0

    move-object v8, p2

    move-object/from16 v7, p5

    move/from16 v5, p6

    move/from16 v4, p7

    move-object/from16 v11, p8

    invoke-direct/range {v2 .. v12}, Lcom/gunes/tv/ChannelStreamHealthManager$probeBackupSourcesPostTune$job$1;-><init>(Ljava/util/List;ZZLcom/gunes/tv/Channel;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move/from16 p5, v1

    move-object/from16 p4, v2

    move-object/from16 p6, v3

    move-object p2, v4

    move-object/from16 p3, v5

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    .line 821
    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v9, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final resolveFastestSourcePreFlight(Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 591
    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;

    const/4 v6, 0x0

    move-object v1, p1

    move-object v4, p2

    move-wide v2, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/ChannelStreamHealthManager$resolveFastestSourcePreFlight$2;-><init>(Lcom/gunes/tv/Channel;JLjava/util/Map;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p6}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final scheduleProviderHealthAudit(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p4, "context"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "providerId"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "channels"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final setElapsedRealtimeProvider$app_release(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    sput-object p1, Lcom/gunes/tv/ChannelStreamHealthManager;->elapsedRealtimeProvider:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final sharesSingleSessionIdentity(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const-string/jumbo v0, "urlA"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "urlB"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 417
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 418
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 419
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return v1

    .line 421
    :cond_1
    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 422
    invoke-virtual {p0, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 423
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    :goto_1
    return v1

    .line 427
    :cond_4
    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isWatchtivoOrStalkerLiveUrl(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    invoke-static {p2}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isWatchtivoOrStalkerLiveUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 428
    const-string v0, "mac"

    invoke-direct {p0, p1, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 429
    invoke-direct {p0, p2, v0}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractQueryParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 430
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    .line 431
    :cond_6
    invoke-static {p1, p2, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_7
    :goto_2
    return v2

    .line 437
    :cond_8
    invoke-static {p1}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isXtreamLiveUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {p2}, Lcom/gunes/tv/PlayerFragmentSetupKt;->isXtreamLiveUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 438
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractXtreamCredentialKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 439
    invoke-direct {p0, p2}, Lcom/gunes/tv/ChannelStreamHealthManager;->extractXtreamCredentialKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_9

    if-eqz p2, :cond_9

    .line 441
    invoke-static {p1, p2, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_9
    return v1
.end method

.method public final storeProbeResult$app_release(Ljava/lang/String;Lcom/gunes/tv/StreamHealthRecord;Z)V
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "cleanUrl"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v2, "record"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 561
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 562
    :cond_0
    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v2

    sget-object v3, Lcom/gunes/tv/StreamHealthStatus;->UNKNOWN:Lcom/gunes/tv/StreamHealthStatus;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_3

    .line 563
    sget-object v1, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/StreamHealthRecord;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v4

    :cond_1
    sget-object v2, Lcom/gunes/tv/StreamHealthStatus;->PROBING:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v4, v2, :cond_2

    .line 564
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void

    .line 568
    :cond_3
    invoke-virtual/range {p0 .. p1}, Lcom/gunes/tv/ChannelStreamHealthManager;->getHealthRecord(Ljava/lang/String;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v5

    if-nez p3, :cond_a

    if-eqz v5, :cond_a

    .line 569
    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getStatus()Lcom/gunes/tv/StreamHealthStatus;

    move-result-object v2

    sget-object v3, Lcom/gunes/tv/StreamHealthStatus;->DEGRADED:Lcom/gunes/tv/StreamHealthStatus;

    if-ne v2, v3, :cond_a

    .line 570
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v2, Ljava/util/Map;

    .line 571
    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthRecord;->getHttpCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-lez v6, :cond_4

    goto :goto_0

    :cond_4
    move-object v3, v4

    :goto_0
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_1

    :cond_5
    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getHttpCode()I

    move-result v3

    :goto_1
    move v8, v3

    .line 572
    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    const-wide/16 v9, 0x0

    cmp-long v6, v6, v9

    if-ltz v6, :cond_6

    goto :goto_2

    :cond_6
    move-object v3, v4

    :goto_2
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_3

    :cond_7
    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getLatencyMs()J

    move-result-wide v6

    :goto_3
    move-wide v9, v6

    .line 573
    invoke-virtual {v1}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_8

    move-object v4, v1

    :cond_8
    if-eqz v4, :cond_9

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_4

    :cond_9
    invoke-virtual {v5}, Lcom/gunes/tv/StreamHealthRecord;->getEstimatedKbps()I

    move-result v1

    :goto_4
    move v14, v1

    const/16 v16, 0xb3

    const/16 v17, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    .line 570
    invoke-static/range {v5 .. v17}, Lcom/gunes/tv/StreamHealthRecord;->copy$default(Lcom/gunes/tv/StreamHealthRecord;Ljava/lang/String;Lcom/gunes/tv/StreamHealthStatus;IJJLjava/lang/String;IIILjava/lang/Object;)Lcom/gunes/tv/StreamHealthRecord;

    move-result-object v1

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 577
    :cond_a
    sget-object v2, Lcom/gunes/tv/ChannelStreamHealthManager;->healthMap:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
