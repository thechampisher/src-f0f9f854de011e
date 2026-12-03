.class public final Lcom/gunes/tv/SubtitleManager;
.super Ljava/lang/Object;
.source "SubtitleManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SubtitleManager$Companion;,
        Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;,
        Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;,
        Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;,
        Lcom/gunes/tv/SubtitleManager$OsAttributes;,
        Lcom/gunes/tv/SubtitleManager$OsData;,
        Lcom/gunes/tv/SubtitleManager$OsDownloadResponse;,
        Lcom/gunes/tv/SubtitleManager$OsFile;,
        Lcom/gunes/tv/SubtitleManager$OsLoginResponse;,
        Lcom/gunes/tv/SubtitleManager$OsSearchResponse;,
        Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;,
        Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;,
        Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;,
        Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;,
        Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;,
        Lcom/gunes/tv/SubtitleManager$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSubtitleManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 5 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 6 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 7 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,4385:1\n1#2:4386\n1878#3,3:4387\n827#3:4390\n855#3,2:4391\n1761#3,2:4393\n1761#3,3:4395\n1763#3:4398\n774#3:4399\n865#3,2:4400\n1999#3,14:4402\n295#3,2:4416\n774#3:4418\n865#3,2:4419\n774#3:4421\n865#3,2:4422\n774#3:4424\n865#3,2:4425\n774#3:4427\n865#3,2:4428\n1669#3,8:4430\n774#3:4438\n865#3,2:4439\n1761#3,2:4441\n1761#3,3:4443\n1763#3:4446\n1878#3,2:4447\n1880#3:4456\n774#3:4457\n865#3,2:4458\n1878#3,2:4460\n1880#3:4469\n1869#3:4470\n295#3,2:4471\n1870#3:4473\n1869#3,2:4474\n774#3:4476\n865#3,2:4477\n1878#3,3:4479\n1563#3:4484\n1634#3,3:4485\n774#3:4488\n865#3,2:4489\n1563#3:4491\n1634#3,3:4492\n1878#3,3:4495\n1999#3,14:4498\n1056#3:4524\n1869#3,2:4525\n1563#3:4527\n1634#3,3:4528\n1563#3:4531\n1634#3,3:4532\n1761#3,3:4535\n1563#3:4544\n1634#3,3:4545\n1563#3:4548\n1634#3,3:4549\n360#3,7:4552\n1563#3:4559\n1634#3,3:4560\n1563#3:4563\n1634#3,3:4564\n360#3,7:4567\n1563#3:4574\n1634#3,3:4575\n360#3,7:4578\n1563#3:4585\n1634#3,3:4586\n1563#3:4589\n1634#3,3:4590\n360#3,7:4593\n1563#3:4600\n1634#3,3:4601\n1563#3:4604\n1634#3,3:4605\n360#3,7:4608\n360#3,7:4615\n382#4,7:4449\n382#4,7:4462\n37#5,2:4482\n37#5,2:4542\n434#6:4512\n507#6,5:4513\n434#6:4518\n507#6,5:4519\n11561#7:4538\n11896#7,3:4539\n4002#7:4622\n4101#7:4623\n13870#7,2:4624\n4102#7,2:4626\n13872#7:4628\n4104#7:4629\n*S KotlinDebug\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager\n*L\n479#1:4387,3\n623#1:4390\n623#1:4391,2\n639#1:4393,2\n640#1:4395,3\n639#1:4398\n938#1:4399\n938#1:4400,2\n944#1:4402,14\n986#1:4416,2\n1031#1:4418\n1031#1:4419,2\n1037#1:4421\n1037#1:4422,2\n1042#1:4424\n1042#1:4425,2\n1043#1:4427\n1043#1:4428,2\n1044#1:4430,8\n1097#1:4438\n1097#1:4439,2\n1098#1:4441,2\n1099#1:4443,3\n1098#1:4446\n1202#1:4447,2\n1202#1:4456\n1236#1:4457\n1236#1:4458,2\n1237#1:4460,2\n1237#1:4469\n1292#1:4470\n1294#1:4471,2\n1292#1:4473\n1422#1:4474,2\n1477#1:4476\n1477#1:4477,2\n1481#1:4479,3\n1564#1:4484\n1564#1:4485,3\n1844#1:4488\n1844#1:4489,2\n1931#1:4491\n1931#1:4492,3\n1935#1:4495,3\n1944#1:4498,14\n3033#1:4524\n3080#1:4525,2\n3130#1:4527\n3130#1:4528,3\n3222#1:4531\n3222#1:4532,3\n3234#1:4535,3\n3554#1:4544\n3554#1:4545,3\n3555#1:4548\n3555#1:4549,3\n3642#1:4552,7\n3768#1:4559\n3768#1:4560,3\n3769#1:4563\n3769#1:4564,3\n3849#1:4567,7\n4134#1:4574\n4134#1:4575,3\n4135#1:4578,7\n4145#1:4585\n4145#1:4586,3\n4156#1:4589\n4156#1:4590,3\n4157#1:4593,7\n4167#1:4600\n4167#1:4601,3\n4197#1:4604\n4197#1:4605,3\n1397#1:4608,7\n1464#1:4615,7\n1231#1:4449,7\n1274#1:4462,7\n1497#1:4482,2\n3501#1:4542,2\n2213#1:4512\n2213#1:4513,5\n2227#1:4518\n2227#1:4519,5\n3501#1:4538\n3501#1:4539,3\n3512#1:4622\n3512#1:4623\n3512#1:4624,2\n3512#1:4626,2\n3512#1:4628\n3512#1:4629\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00c1\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000e\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0008\u001e\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u00084*\u0001S\u0008\u0007\u0018\u0000 \u0089\u00022\u00020\u0001:\u001e\u0089\u0002\u008a\u0002\u008b\u0002\u008c\u0002\u008d\u0002\u008e\u0002\u008f\u0002\u0090\u0002\u0091\u0002\u0092\u0002\u0093\u0002\u0094\u0002\u0095\u0002\u0096\u0002\u0097\u0002B]\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u001e\u0010\n\u001a\u001a\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u000b\u0012\u0014\u0008\u0002\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000e0\u0010\u00a2\u0006\u0004\u0008\u0012\u0010\u0013J\u0010\u00105\u001a\u00020\u000e2\u0008\u00106\u001a\u0004\u0018\u000100J\u0006\u0010C\u001a\u00020DJ<\u0010E\u001a\u00020\u000e2\u0006\u0010F\u001a\u00020D2\u0008\u0010G\u001a\u0004\u0018\u00010\r2\u0006\u0010H\u001a\u00020I2\u0012\u0010J\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,2\u0006\u0010K\u001a\u00020\rJ\u001e\u0010L\u001a\u00020\u000e2\u000c\u0010M\u001a\u0008\u0012\u0004\u0012\u0002080)2\u0006\u0010N\u001a\u00020\rH\u0002J\u0006\u0010O\u001a\u00020DJ\u000e\u0010P\u001a\u00020\u000e2\u0006\u0010Q\u001a\u00020\rJ\u0008\u0010U\u001a\u00020\u000eH\u0002J\u0006\u0010V\u001a\u00020\u000eJ\u0006\u0010W\u001a\u00020\u000eJ\u0006\u0010X\u001a\u00020\u000eJ\u0006\u0010Y\u001a\u00020\u000eJ\u0014\u0010Z\u001a\u0004\u0018\u00010\r2\u0008\u0008\u0002\u0010[\u001a\u00020DH\u0002J\n\u0010\\\u001a\u0004\u0018\u00010\rH\u0002J\u0010\u0010]\u001a\u00020\u000e2\u0006\u0010^\u001a\u00020\rH\u0002J\u0008\u0010_\u001a\u00020\u000eH\u0002J\u0010\u0010`\u001a\u00020\u000e2\u0006\u0010a\u001a\u00020DH\u0002J\u0006\u0010b\u001a\u00020\u000eJ\u0006\u0010c\u001a\u00020\u000eJG\u0010d\u001a\u00020\u000e2\u0006\u0010e\u001a\u00020\u000c2\u0008\u0008\u0002\u0010f\u001a\u00020D2\u0008\u0008\u0002\u0010g\u001a\u00020\r2\u0008\u0008\u0002\u0010h\u001a\u00020\r2\u0008\u0008\u0002\u0010[\u001a\u00020D2\n\u0008\u0002\u0010i\u001a\u0004\u0018\u00010<\u00a2\u0006\u0002\u0010jJ\u000c\u0010k\u001a\u0008\u0012\u0004\u0012\u00020*0)J*\u0010l\u001a\u00020\u000e2\u000c\u0010m\u001a\u0008\u0012\u0004\u0012\u00020*0)2\u0014\u0008\u0002\u0010J\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,JB\u0010n\u001a\u00020\u000e2\u0006\u0010o\u001a\u00020*2\u0008\u0008\u0002\u0010[\u001a\u00020D2\u0010\u0008\u0002\u0010p\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010q2\u0016\u0008\u0002\u0010r\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u0010J\u0006\u0010s\u001a\u00020\u000eJ\u0018\u0010t\u001a\u00020\u000e2\u0006\u0010u\u001a\u00020v2\u0008\u0008\u0002\u0010w\u001a\u00020\u001aJ\u0006\u0010x\u001a\u00020\u000eJ\u000e\u0010y\u001a\u00020D2\u0006\u0010z\u001a\u00020\rJ\u000e\u0010{\u001a\u00020D2\u0006\u0010K\u001a\u00020\rJ\u0006\u0010|\u001a\u00020DJ\u001e\u0010}\u001a\u00020\u000e2\u000c\u0010~\u001a\u0008\u0012\u0004\u0012\u00020*0)2\u0006\u0010\u007f\u001a\u00020\u001aH\u0002J/\u0010\u0080\u0001\u001a\u00020\u000e2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u000e0qJ1\u0010\u0083\u0001\u001a\u00020\u000e2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u000e0qH\u0002JJ\u0010\u0084\u0001\u001a\u00020\u000e2\u0007\u0010\u0085\u0001\u001a\u00020\r2\u000e\u0010\u0086\u0001\u001a\t\u0012\u0005\u0012\u00030\u0087\u00010)2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u000e0qH\u0002J%\u0010\u0088\u0001\u001a\u00020\u000e2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\r\u0010\u0082\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u000e0qH\u0002J\u0007\u0010\u0089\u0001\u001a\u00020\u000eJ\u0017\u0010\u008a\u0001\u001a\u00020\u000e2\u000c\u0010M\u001a\u0008\u0012\u0004\u0012\u00020.0)H\u0002J\t\u0010\u008b\u0001\u001a\u00020\u000eH\u0002J\u0012\u0010\u008c\u0001\u001a\u00020.2\u0007\u0010\u008d\u0001\u001a\u00020.H\u0002J\u0015\u0010\u008e\u0001\u001a\u0005\u0018\u00010\u008f\u00012\u0007\u0010\u0090\u0001\u001a\u00020\u001aH\u0002J\u0011\u0010\u0091\u0001\u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\u001aH\u0002J\u0015\u0010\u0092\u0001\u001a\u00030\u0093\u00012\t\u0008\u0002\u0010\u0094\u0001\u001a\u00020DH\u0002J\u0012\u0010\u0095\u0001\u001a\u00020\u001a2\u0007\u0010\u0096\u0001\u001a\u00020\u001aH\u0002J\u0012\u0010\u0097\u0001\u001a\u00020\u001a2\u0007\u0010\u0096\u0001\u001a\u00020\u001aH\u0002J\u001f\u0010\u0098\u0001\u001a\t\u0012\u0004\u0012\u00020\r0\u0099\u00012\r\u0010\u009a\u0001\u001a\u0008\u0012\u0004\u0012\u00020\r0)H\u0002J\n\u0010\u009b\u0001\u001a\u00030\u009c\u0001H\u0002J\u0013\u0010\u009d\u0001\u001a\u00020\u000e2\u0008\u0010\u009e\u0001\u001a\u00030\u009f\u0001H\u0002J\u001e\u0010\u00a0\u0001\u001a\u00020\u000e2\u0008\u0010\u00a1\u0001\u001a\u00030\u00a2\u00012\t\u0008\u0002\u0010\u00a3\u0001\u001a\u00020DH\u0002J\u001e\u0010\u00a4\u0001\u001a\u00030\u0093\u00012\u0007\u0010\u00a5\u0001\u001a\u00020D2\t\u0008\u0002\u0010\u0094\u0001\u001a\u00020DH\u0002J\'\u0010\u00a6\u0001\u001a\u00020\u000e2\u0008\u0010\u00a7\u0001\u001a\u00030\u00a8\u00012\u0007\u0010\u00a5\u0001\u001a\u00020D2\t\u0008\u0002\u0010\u00a9\u0001\u001a\u00020DH\u0002J\u001b\u0010\u00aa\u0001\u001a\u00020\u001a2\u0007\u0010\u00a5\u0001\u001a\u00020D2\u0007\u0010\u0094\u0001\u001a\u00020DH\u0002J\u001b\u0010\u00ab\u0001\u001a\u00020\u001a2\u0007\u0010\u00a5\u0001\u001a\u00020D2\u0007\u0010\u0094\u0001\u001a\u00020DH\u0002J\u0012\u0010\u00ac\u0001\u001a\u00020\r2\u0007\u0010\u00ad\u0001\u001a\u00020\rH\u0002J\u0014\u0010\u00ae\u0001\u001a\u0004\u0018\u00010\r2\u0007\u0010\u00ad\u0001\u001a\u00020\rH\u0002J\n\u0010\u00af\u0001\u001a\u00030\u00b0\u0001H\u0002J\u0010\u0010\u00b1\u0001\u001a\t\u0012\u0005\u0012\u00030\u00b2\u00010)H\u0002J\u001a\u0010\u00b3\u0001\u001a\u00020\r2\u0007\u0010H\u001a\u00030\u00b4\u00012\u0006\u0010\u007f\u001a\u00020\u001aH\u0002J\u0014\u0010\u00b5\u0001\u001a\u00020D2\t\u0010\u00b6\u0001\u001a\u0004\u0018\u00010\rH\u0002J\u0014\u0010\u00b7\u0001\u001a\u00020D2\t\u0010\u00b8\u0001\u001a\u0004\u0018\u00010\rH\u0002J\u0012\u0010\u00b9\u0001\u001a\u00020\u001a2\u0007\u0010H\u001a\u00030\u00b4\u0001H\u0002J\u001c\u0010\u00ba\u0001\u001a\u0005\u0018\u00010\u00b2\u00012\u000e\u0010\u00bb\u0001\u001a\t\u0012\u0005\u0012\u00030\u00b2\u00010)H\u0002J\u0011\u0010\u00bc\u0001\u001a\u00020\r2\u0006\u0010\u007f\u001a\u00020\u001aH\u0002J\u0012\u0010\u00bd\u0001\u001a\u00020\r2\u0007\u0010\u00ad\u0001\u001a\u00020\rH\u0002J4\u0010\u00be\u0001\u001a\u00020\u000e2\u0008\u0010\u00bf\u0001\u001a\u00030\u00c0\u00012\t\u0008\u0002\u0010\u00c1\u0001\u001a\u00020D2\t\u0008\u0002\u0010\u00c2\u0001\u001a\u00020D2\t\u0008\u0002\u0010\u00c3\u0001\u001a\u00020DH\u0002J\u0013\u0010\u00c4\u0001\u001a\u00020\u000e2\u0008\u0010\u00bf\u0001\u001a\u00030\u00c0\u0001H\u0002J\n\u0010\u00c5\u0001\u001a\u00030\u0093\u0001H\u0002J\u0015\u0010\u00c6\u0001\u001a\u00030\u00c7\u00012\t\u0008\u0002\u0010\u00c8\u0001\u001a\u00020\u001aH\u0002J\u0013\u0010\u00c9\u0001\u001a\u00030\u00ca\u00012\u0007\u0010\u00cb\u0001\u001a\u00020\rH\u0002J\u0013\u0010\u00cc\u0001\u001a\u00030\u00ca\u00012\u0007\u0010\u00cb\u0001\u001a\u00020\rH\u0002J*\u0010\u00cd\u0001\u001a\u00030\u0093\u00012\u0008\u0010\u00ce\u0001\u001a\u00030\u00cf\u00012\t\u0008\u0002\u0010\u0094\u0001\u001a\u00020D2\t\u0008\u0002\u0010\u00d0\u0001\u001a\u00020DH\u0002J\u001c\u0010\u00d1\u0001\u001a\u00020\u001a2\u0008\u0010\u00ce\u0001\u001a\u00030\u00cf\u00012\u0007\u0010\u00d0\u0001\u001a\u00020DH\u0002J\u001c\u0010\u00d2\u0001\u001a\u00020\u001a2\u0008\u0010\u00ce\u0001\u001a\u00030\u00cf\u00012\u0007\u0010\u00d0\u0001\u001a\u00020DH\u0002J\u001d\u0010\u00d3\u0001\u001a\u00030\u0093\u00012\u0008\u0010\u00ce\u0001\u001a\u00030\u00cf\u00012\u0007\u0010\u00d0\u0001\u001a\u00020DH\u0002J\u0010\u0010\u00d4\u0001\u001a\u0005\u0018\u00010\u00d5\u0001\u00a2\u0006\u0003\u0010\u00d6\u0001J\u0012\u0010\u00d7\u0001\u001a\u00020\r2\u0007\u0010\u00d8\u0001\u001a\u00020\rH\u0002J\u0012\u0010\u00d9\u0001\u001a\u00020\r2\u0007\u0010\u0081\u0001\u001a\u00020\rH\u0002J \u0010\u00da\u0001\u001a\u00020\u000e2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u00106\u001a\u0004\u0018\u000100J\u0098\u0001\u0010\u00db\u0001\u001a\u00020\u000e2\t\u0010\u00dc\u0001\u001a\u0004\u0018\u00010\r2\t\u0010\u00d8\u0001\u001a\u0004\u0018\u00010\r2\t\u0010\u00dd\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010\u00de\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010\u00df\u0001\u001a\u00020D2\u0008\u0010^\u001a\u0004\u0018\u00010\r2\u0007\u0010\u00e0\u0001\u001a\u00020\r2\n\u0010\u00e1\u0001\u001a\u0005\u0018\u00010\u00d5\u00012\u0017\u0008\u0002\u0010\u00e2\u0001\u001a\u0010\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u00102\u001a\u0010\u00e3\u0001\u001a\u0015\u0012\u000b\u0012\t\u0012\u0005\u0012\u00030\u00e4\u00010)\u0012\u0004\u0012\u00020\u000e0\u0010H\u0002\u00a2\u0006\u0003\u0010\u00e5\u0001JJ\u0010\u00e6\u0001\u001a\t\u0012\u0005\u0012\u00030\u00e4\u00010)2\u0013\u0010\u00e7\u0001\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,2\u0007\u0010\u00e8\u0001\u001a\u00020\r2\u0008\u0010^\u001a\u0004\u0018\u00010\r2\n\u0010\u00e1\u0001\u001a\u0005\u0018\u00010\u00d5\u0001H\u0002\u00a2\u0006\u0003\u0010\u00e9\u0001J>\u0010\u00ea\u0001\u001a\t\u0012\u0005\u0012\u00030\u00e4\u00010)2\u0007\u0010\u00eb\u0001\u001a\u00020\r2\t\u0010\u00ec\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010\u00ed\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010\u00e0\u0001\u001a\u00020\rH\u0002\u00a2\u0006\u0003\u0010\u00ee\u0001J>\u0010\u00ef\u0001\u001a\t\u0012\u0005\u0012\u00030\u00e4\u00010)2\u0007\u0010\u00f0\u0001\u001a\u00020\r2\t\u0010\u00ec\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010\u00ed\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010\u00e0\u0001\u001a\u00020\rH\u0002\u00a2\u0006\u0003\u0010\u00ee\u0001J>\u0010\u00f1\u0001\u001a\t\u0012\u0005\u0012\u00030\u00e4\u00010)2\u0007\u0010\u00dc\u0001\u001a\u00020\r2\t\u0010\u00ec\u0001\u001a\u0004\u0018\u00010\u001a2\t\u0010\u00ed\u0001\u001a\u0004\u0018\u00010\u001a2\u0007\u0010\u00e0\u0001\u001a\u00020\rH\u0002\u00a2\u0006\u0003\u0010\u00ee\u0001J\"\u0010\u00f2\u0001\u001a\t\u0012\u0005\u0012\u00030\u00e4\u00010)2\u0007\u0010\u00f3\u0001\u001a\u00020\r2\u0007\u0010\u00e0\u0001\u001a\u00020\rH\u0002J\u001d\u0010\u00f4\u0001\u001a\u00020\u000e2\u0008\u0010\u00f5\u0001\u001a\u00030\u00e4\u00012\u0008\u0010^\u001a\u0004\u0018\u00010\rH\u0002J,\u0010\u00f6\u0001\u001a\u00020\u000e2\u0007\u0010\u00f7\u0001\u001a\u00020\r2\u0008\u0010^\u001a\u0004\u0018\u00010\r2\u0006\u0010g\u001a\u00020\r2\u0006\u0010h\u001a\u00020\rH\u0002J\u0016\u0010\u00f8\u0001\u001a\u00020\u000e2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\rH\u0002J(\u0010\u00f9\u0001\u001a\u00020\u000e2\u0007\u0010\u00fa\u0001\u001a\u00020\r2\u0007\u0010\u00fb\u0001\u001a\u00020\r2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\rH\u0002J\'\u0010\u00fc\u0001\u001a\u00020\u000e2\u0007\u0010\u00fd\u0001\u001a\u00020\r2\u0013\u0010\u00fe\u0001\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u0010H\u0002J\t\u0010\u00ff\u0001\u001a\u00020\u000eH\u0002J\t\u0010\u0080\u0002\u001a\u00020\u000eH\u0002J\u0010\u0010\u0081\u0002\u001a\u00020\u000e2\u0007\u0010\u0082\u0002\u001a\u00020<J\u0012\u0010\u0083\u0002\u001a\u00020\u000e2\u0007\u0010\u0082\u0002\u001a\u00020<H\u0002J\u0012\u0010\u0084\u0002\u001a\u00020<2\u0007\u0010\u0085\u0002\u001a\u00020\rH\u0002J\u0012\u0010\u0086\u0002\u001a\u00020\r2\u0007\u0010\u0087\u0002\u001a\u00020<H\u0002J1\u0010\u0088\u0002\u001a\u00020\u000e2\u000b\u0008\u0002\u0010\u0081\u0001\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u00106\u001a\u0004\u0018\u0001002\r\u0010\u0082\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u000e0qH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\n\u001a\u001a\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000e0\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0019\u001a\u00020\u001a8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001b\u0010\u001cR\u0014\u0010\u001d\u001a\u00020\u001a8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u001cR\u0014\u0010\u001f\u001a\u00020\u001a8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008 \u0010\u001cR\"\u0010\"\u001a\u0004\u0018\u00010\u000c2\u0008\u0010!\u001a\u0004\u0018\u00010\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010$R\u0010\u0010%\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010(\u001a\u0008\u0012\u0004\u0012\u00020*0)X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010-\u001a\u0008\u0012\u0004\u0012\u00020.0)X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010/\u001a\u0004\u0018\u000100X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00081\u00102\"\u0004\u00083\u00104R\u0016\u00107\u001a\n\u0012\u0004\u0012\u000208\u0018\u00010)X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u00010:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020?X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010@\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020BX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010R\u001a\u00020SX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010T\u00a8\u0006\u0098\u0002"
    }
    d2 = {
        "Lcom/gunes/tv/SubtitleManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "player",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "playerView",
        "Landroidx/media3/ui/PlayerView;",
        "lifecycleScope",
        "Landroidx/lifecycle/LifecycleCoroutineScope;",
        "onSubtitleLoaded",
        "Lkotlin/Function3;",
        "Landroid/net/Uri;",
        "",
        "",
        "onTrackSelectionParametersChanged",
        "Lkotlin/Function1;",
        "Landroidx/media3/common/TrackSelectionParameters;",
        "<init>",
        "(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V",
        "subtitlePrefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "securePrefs",
        "Lcom/gunes/tv/SecurePreferenceStore;",
        "accentColor",
        "",
        "getAccentColor",
        "()I",
        "focusColor",
        "getFocusColor",
        "focusAccentLight",
        "getFocusAccentLight",
        "value",
        "currentSubtitleUri",
        "getCurrentSubtitleUri",
        "()Landroid/net/Uri;",
        "originalSubtitleUri",
        "currentSubtitleLanguageCode",
        "currentSubtitleLanguageName",
        "availableExternalSubtitles",
        "",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
        "externalSubtitleRequestHeaders",
        "",
        "lastPlayerCues",
        "Landroidx/media3/common/text/Cue;",
        "currentMediaMetadata",
        "Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;",
        "getCurrentMediaMetadata",
        "()Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;",
        "setCurrentMediaMetadata",
        "(Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V",
        "setMediaMetadata",
        "metadata",
        "activeExternalCues",
        "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
        "externalCueTickerJob",
        "Lkotlinx/coroutines/Job;",
        "currentExternalDelayMs",
        "",
        "currentContentKey",
        "externalSubtitleLoadGen",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        "inFlightOrLoadedExternalSubUrl",
        "aiSubtitleEngine",
        "Lcom/gunes/tv/VodLookAheadSubtitleEngine;",
        "isAiSubtitleActive",
        "",
        "configureVodAiContext",
        "isVodMode",
        "mediaUrl",
        "format",
        "Lcom/gunes/tv/MediaSourceType;",
        "headers",
        "contentKey",
        "applyLiveAiSubtitleCues",
        "cues",
        "label",
        "isExternalSubtitleActive",
        "setContentKey",
        "key",
        "subtitleCueListener",
        "com/gunes/tv/SubtitleManager$subtitleCueListener$1",
        "Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;",
        "startExternalCueTicker",
        "notifyPlaybackSpeedChanged",
        "updateExternalCuesAtCurrentPosition",
        "release",
        "resetForNewPlayback",
        "getOpenSubtitlesApiKey",
        "showToast",
        "getSavedOpenSubtitlesToken",
        "saveOpenSubtitlesToken",
        "token",
        "clearOpenSubtitlesSession",
        "setSubtitleEnabledPreference",
        "enabled",
        "applySubtitleEnabledPreference",
        "forceEnableSubtitles",
        "loadExternalSubtitle",
        "uri",
        "isDelayAdjustment",
        "languageCode",
        "languageName",
        "expectedGeneration",
        "(Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;)V",
        "getAvailableExternalSubtitles",
        "setAvailableExternalSubtitles",
        "subtitles",
        "downloadAndApplyExternalSubtitle",
        "subtitle",
        "onComplete",
        "Lkotlin/Function0;",
        "onError",
        "disableSubtitles",
        "enableSubtitle",
        "trackGroup",
        "Landroidx/media3/common/TrackGroup;",
        "trackIndex",
        "applyDisabledStateSilent",
        "selectPreferredEmbeddedSubtitle",
        "preferredLang",
        "restoreContentSubtitle",
        "maybeAutoSelectExternalSubtitle",
        "attemptDownloadChain",
        "candidates",
        "index",
        "showCustomSubtitleDialog",
        "channelName",
        "onSelectLocalSubtitle",
        "showStructuredSubtitleDialog",
        "showLanguageSubtitlesSubDialog",
        "languageDisplayName",
        "entries",
        "Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;",
        "showCustomSubtitleDialogLegacy",
        "applySubtitleSettings",
        "handlePlayerCues",
        "applySubtitleCueOverrides",
        "applyVerticalPositionOverride",
        "cue",
        "subtitleLineOverrideForPosition",
        "Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;",
        "positionIndex",
        "dp",
        "buildFieldBackground",
        "Landroid/graphics/drawable/GradientDrawable;",
        "focused",
        "readableTextColor",
        "backgroundColor",
        "readableMutedTextColor",
        "createSpinnerAdapter",
        "Landroid/widget/ArrayAdapter;",
        "items",
        "buildSpinnerDropdownItemBackground",
        "Landroid/graphics/drawable/StateListDrawable;",
        "styleSpinner",
        "spinner",
        "Landroid/widget/Spinner;",
        "styleEditTextField",
        "editText",
        "Landroid/widget/EditText;",
        "hideKeyboardOnBlur",
        "buildActionButtonBackground",
        "primary",
        "styleActionButton",
        "button",
        "Landroid/widget/Button;",
        "compact",
        "resolveActionButtonFillColor",
        "resolveActionButtonStrokeColor",
        "subtitleLanguageName",
        "code",
        "normalizeSubtitleLanguageCode",
        "currentAppLocale",
        "Ljava/util/Locale;",
        "supportedTextGroups",
        "Landroidx/media3/common/Tracks$Group;",
        "subtitleTrackLabel",
        "Landroidx/media3/common/Format;",
        "isUndeterminedLanguage",
        "language",
        "isEmbeddedCaptionMimeType",
        "mimeType",
        "autoSelectionScore",
        "pickBestAutoTextGroup",
        "textGroups",
        "subtitleUnknownLanguageLabel",
        "subtitleLanguageOptionLabel",
        "styleDialogButtons",
        "dialog",
        "Landroid/app/AlertDialog;",
        "positivePrimary",
        "negativePrimary",
        "neutralPrimary",
        "styleAlertDialog",
        "buildSectionCardBackground",
        "createSectionCard",
        "Landroid/widget/LinearLayout;",
        "topMarginDp",
        "createSectionLabel",
        "Landroid/widget/TextView;",
        "text",
        "createFieldLabel",
        "buildOptionRowBackground",
        "kind",
        "Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;",
        "selected",
        "buildOptionRowTextColor",
        "buildOptionSupportingTextColor",
        "buildOptionBadgeBackground",
        "getVideoFps",
        "",
        "()Ljava/lang/Float;",
        "cleanMediaId",
        "rawId",
        "cleanMediaTitle",
        "showOnlineSubtitleSearchDialog",
        "searchOnlineSubtitles",
        "query",
        "seasonNumber",
        "episodeNumber",
        "isSeries",
        "languages",
        "videoFps",
        "onIdDiscovered",
        "callback",
        "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "searchOpenSubtitlesV1",
        "params",
        "apiKey",
        "(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;",
        "searchVdrkSubtitles",
        "tmdbId",
        "season",
        "episode",
        "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;",
        "searchOpenSubtitlesRest",
        "imdbId",
        "searchOpenSubtitlesRestByQuery",
        "executeOpenSubtitlesRestRequest",
        "urlString",
        "downloadOnlineSubtitle",
        "item",
        "downloadRealSubtitle",
        "fileId",
        "showOpenSubtitlesLoginDialog",
        "performLogin",
        "user",
        "pass",
        "showLanguageSelectorDialog",
        "currentSelection",
        "onSelected",
        "showSubtitleSettingsDialog",
        "showSubtitleSettingsDialogLegacy",
        "setSubtitleDelayMs",
        "delayMs",
        "applyDelayAndReload",
        "parseTimestamp",
        "timestamp",
        "formatTimestamp",
        "timeMs",
        "showAiSubtitleStudioDialog",
        "Companion",
        "SubtitleLineOverride",
        "OsSearchResponse",
        "OsData",
        "OsAttributes",
        "OsFile",
        "OsDownloadResponse",
        "OsLoginResponse",
        "MediaSubtitleMetadata",
        "OnlineSubtitle",
        "SubtitleOptionKind",
        "SubtitleOptionItem",
        "UnifiedSubtitleEntry",
        "SubtitleOptionAdapter",
        "OnlineSubtitleAdapter",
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

.field public static final Companion:Lcom/gunes/tv/SubtitleManager$Companion;

.field private static final KEY_OS_PASS:Ljava/lang/String; = "os_password"

.field private static final KEY_OS_SEARCH_LANGS:Ljava/lang/String; = "os_search_languages"

.field private static final KEY_OS_TOKEN:Ljava/lang/String; = "os_token"

.field private static final KEY_OS_USER:Ljava/lang/String; = "os_username"

.field private static final KEY_SUB_BG_COLOR:Ljava/lang/String; = "sub_bg_color"

.field private static final KEY_SUB_COLOR:Ljava/lang/String; = "sub_color"

.field private static final KEY_SUB_DELAY:Ljava/lang/String; = "sub_delay"

.field private static final KEY_SUB_ENABLED:Ljava/lang/String; = "sub_enabled"

.field private static final KEY_SUB_SIZE:Ljava/lang/String; = "sub_size_numeric"

.field private static final KEY_SUB_VERTICAL_POS:Ljava/lang/String; = "sub_vertical_pos"

.field private static final PREF_SUBTITLE:Ljava/lang/String; = "subtitle_prefs"

.field private static final TAG:Ljava/lang/String; = "SubtitleManager"

.field private static final USER_AGENT_GLOBAL:Ljava/lang/String; = "GunesTV"


# instance fields
.field private activeExternalCues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
            ">;"
        }
    .end annotation
.end field

.field private final aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

.field private availableExternalSubtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private currentContentKey:Ljava/lang/String;

.field private currentExternalDelayMs:J

.field private currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

.field private currentSubtitleLanguageCode:Ljava/lang/String;

.field private currentSubtitleLanguageName:Ljava/lang/String;

.field private currentSubtitleUri:Landroid/net/Uri;

.field private externalCueTickerJob:Lkotlinx/coroutines/Job;

.field private final externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

.field private externalSubtitleRequestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

.field private lastPlayerCues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/text/Cue;",
            ">;"
        }
    .end annotation
.end field

.field private final lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

.field private final onSubtitleLoaded:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/media3/common/TrackSelectionParameters;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private originalSubtitleUri:Landroid/net/Uri;

.field private final player:Landroidx/media3/exoplayer/ExoPlayer;

.field private final playerView:Landroidx/media3/ui/PlayerView;

.field private final securePrefs:Lcom/gunes/tv/SecurePreferenceStore;

.field private final subtitleCueListener:Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;

.field private final subtitlePrefs:Landroid/content/SharedPreferences;


# direct methods
.method public static synthetic $r8$lambda$-S04WDg0S1sMGuS_Mnik-ObzFzE(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$2(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$-haUYJYkinYJRiMMVu1-2y_XytQ(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showOpenSubtitlesLoginDialog$lambda$5(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$1KU-dg10WiR-YoACH66bsLuR31g(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SubtitleManager;->showLanguageSubtitlesSubDialog$lambda$3(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2jXMn8jQ0pvOAlcBSgrT0X461IU(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$6(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3rz9m7ySMq0orlmA97-dFCdU6Lk(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showLanguageSubtitlesSubDialog$lambda$1(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4Anza42mt_v1vfRFIO_CkI2qdnw(Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/Button;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$lambda$16$1(Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/Button;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4QRLBWXwb8yU8YXXsNaPPqNQEVk(Lcom/gunes/tv/SubtitleManager;ZLandroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$lambda$0(Lcom/gunes/tv/SubtitleManager;ZLandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$50ZsmbOsQSTqzQNI_IC-s0GOH_k(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$12$0(Landroid/widget/EditText;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$5RaBQ7PhJ_P5KukVcPWLeKN_xVU(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$16$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$5zSCQkL50xEFFp-Xwqpo-ISvpU8(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->styleSpinner$lambda$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$6XbIaNWwOgNaECwC5SEoV_UKBvw(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$lambda$17(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6mIvoFSGXYggJcVKBin5bwUTjVs(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$13(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7u4hHd-2nrmZPWim2id5_Thz4pE(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/util/List;ILjava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->attemptDownloadChain$lambda$1(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/util/List;ILjava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$82eW0Uj97Oj7ZhZyVlkvSHkcN_c(Landroid/content/SharedPreferences;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Lkotlin/jvm/internal/Ref$LongRef;Lcom/gunes/tv/SubtitleManager;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p11}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$19(Landroid/content/SharedPreferences;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Lkotlin/jvm/internal/Ref$LongRef;Lcom/gunes/tv/SubtitleManager;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$9Y-G-Im9684-A5ag7JLjX75G_gU(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$8$1(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$AmLI-FXdPYKqVmi-ifj3s0BeBnY(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOpenSubtitlesLoginDialog$lambda$2$0(Landroid/widget/EditText;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$AxvCNbeg4MZrBR_ocWb3mA3csI0(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->attemptDownloadChain$lambda$0(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Br9MvfHt_v71ywvSiSrmTWvLXlQ(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p15}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$35(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$D7JiRdkARNpeawisUPkuhZO0ERI(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$9$0(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DZ_mePL4z2hI4Gqyz5b8S73JTJI(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOpenSubtitlesLoginDialog$lambda$1$0(Landroid/widget/EditText;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$DpTD3OhS27S4tB5oF89Vt7tzN6o(Landroid/widget/ScrollView;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$3$0(Landroid/widget/ScrollView;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$EkLdqzdb2RZzFqA6y1Sc6ZB_1Ec(Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$lambda$17$0(Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FwNuaW3ChlsOjiFwNa51qVgr8LE(Ljava/util/List;Lcom/gunes/tv/SubtitleManager;ILkotlin/jvm/functions/Function0;ILjava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p8}, Lcom/gunes/tv/SubtitleManager;->showCustomSubtitleDialogLegacy$lambda$2(Ljava/util/List;Lcom/gunes/tv/SubtitleManager;ILkotlin/jvm/functions/Function0;ILjava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$G-Yq3Eqd3c6729ad0d5ww_PloR4(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$12$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$GNu4Rh5yXhjw1kD2VSr12fRJvME(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p12}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$32(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GgF1dP9w5zldfMeJh4y1scne4jI(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p13}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$lambda$19(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IbZ6pkb32xLK__iB2TCrvPsVhvk(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$15(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$JJdmOKe-lP_n7ESRrdzdlHAs55Y(Landroid/widget/EditText;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->showOpenSubtitlesLoginDialog$lambda$6(Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LcG2OqnBqyZRJUHTG4-I4oECJ9Q(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p15}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$33(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Mdleww8ICr6_DwuPwqVU4dv5gaw(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$lambda$20(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$R-4LBFTGQimaTC_X4zNa9jxJToc(Landroid/app/AlertDialog;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$27(Landroid/app/AlertDialog;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RFQ0kDu4JOJj5E8kXqQqQnGdVM4(Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$3(Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SLEGmUPknLE2bsfPrXba-y_-d38(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$5$1(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$Uy6H3sRwEI3KSB-1kZZ3sDjpZz8(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchByName$lambda$28(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VJ6ekQl5rKPhAkq_qdxWherl2rE(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$16(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Vr-C0J5l8fSwp07cVWzaEiKRng4(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SubtitleManager;->showOpenSubtitlesLoginDialog$lambda$4(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$W6JM1l32iNI70-n_KkbiNzoS32M(Landroid/app/AlertDialog;ZLcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$36(Landroid/app/AlertDialog;ZLcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WKTh_nRKHFWtbZhbt9i34Tkl9uU(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showLanguageSubtitlesSubDialog$lambda$4$0(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y30eiOLnDNnQpS4z78yUj5-QO-Y(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$lambda$21(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZtP_OOaQHcA45LR8xbYHiJG6udI(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SubtitleManager;->showLanguageSubtitlesSubDialog$lambda$2(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$cAtgb3JM2fmJgzzuUBUor_jLxK4(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$10$2(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$cp03YlyHwOgHau0CHQMbKKF3tSo(Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$4(Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dgSQDr0Hy2jop5HLzzBEN3p3j3Y(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$5(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$e5WCtM92ogtSfsSqEg0lzsnUyjw(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchByName$lambda$29(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$elTugrtEEZCBZLLJo8CMwQJBtTE(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p14}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$34(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$emJMZirE-BArUsVy6qNkF3ScTO4(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->searchOpenSubtitlesV1$lambda$1(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fspMMue3G5VSovEQk2VRIfnBW9M(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/Tracks$Group;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$7$0(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/Tracks$Group;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gd_-ith_s2XnlH7XByqaH1SPUPE(Landroidx/media3/common/TrackSelectionParameters;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->_init_$lambda$0(Landroidx/media3/common/TrackSelectionParameters;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hfR6PmjvVJw8hXo8FLLzflCjKXA(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine$lambda$0(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$in0wws2BSJwbxeovpxKzcXHvgvI(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$16$1(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jTgq8Cez7YxfcG57jaK5uGq8R8w([Ljava/lang/String;Lkotlin/jvm/functions/Function1;[ZLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->showLanguageSelectorDialog$lambda$2([Ljava/lang/String;Lkotlin/jvm/functions/Function1;[ZLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$kJiBETPBcMOuJcOAqhaQvwLg8rQ(Landroid/content/SharedPreferences;Landroid/widget/Button;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p14}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$35$0(Landroid/content/SharedPreferences;Landroid/widget/Button;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kwFjtp0pRLApos1JYsSeEyPETZU([ZLandroid/content/DialogInterface;IZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showLanguageSelectorDialog$lambda$1([ZLandroid/content/DialogInterface;IZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$nOfvbF-Xxy-4SApatM2M_XP6JdE(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchById$lambda$30(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qEXgY4TcLhtypwPHbb5Km7vZ60U(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SubtitleManager;->showCustomSubtitleDialogLegacy$lambda$3(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$rOLEF3Tk_YtzoV60cGc1SQYPj04(Landroid/widget/EditText;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$39(Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rkB36CSfOI54F_oTtzrzF3FNQjM(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$8$0(Landroid/widget/EditText;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$sBe3WKvHdRmUuFih5ffWmZuaehk(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p13}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$lambda$18(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$tMAEmRq-qbnfg2ry_Xol8a45Nuk(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$12$2(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$twT2jj95FIc_Uk0YHoQd5ygU9vw(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p13}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$31(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uKRfxmbhjdBYbphLLuXK7H0wlRM(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$17$0(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uLx9lB2f699vh0GsqT9V0aRUIKc(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog$lambda$14(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uUv14SbEgD3Re_ESBTqidiR9g8Q(Landroid/widget/Button;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$37(Landroid/widget/Button;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uZLMUqH9KxAnDgRmLHPQOsF5q-A(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$17$1(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wBhC8bp1bJzQYNR4gdcmx7qaOfc(Lcom/gunes/tv/SubtitleManager;ZFFLandroid/view/View;Z)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/SubtitleManager;->styleActionButton$lambda$0(Lcom/gunes/tv/SubtitleManager;ZFFLandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$wXIFeIc8i4q52Q125CBzj6TT9dE(Landroid/widget/EditText;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$lambda$38(Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ywOdIMTCb3zAfWFMf-vnFGIalpY(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy$lambda$17$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/SubtitleManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/SubtitleManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/SubtitleManager;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            "Landroidx/media3/ui/PlayerView;",
            "Landroidx/lifecycle/LifecycleCoroutineScope;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroid/net/Uri;",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/media3/common/TrackSelectionParameters;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "player"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playerView"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycleScope"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSubtitleLoaded"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onTrackSelectionParametersChanged"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 85
    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 86
    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    .line 87
    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    .line 88
    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->onSubtitleLoaded:Lkotlin/jvm/functions/Function3;

    .line 89
    iput-object p6, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    .line 115
    const-string/jumbo p5, "subtitle_prefs"

    const/4 p6, 0x0

    invoke-virtual {p1, p5, p6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p5

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    .line 116
    new-instance p5, Lcom/gunes/tv/SecurePreferenceStore;

    .line 118
    const-string/jumbo p6, "subtitle_prefs_secure"

    .line 119
    const-string v0, "gunes_tv_subtitle_secure_v1"

    .line 116
    invoke-direct {p5, p1, p6, v0}, Lcom/gunes/tv/SecurePreferenceStore;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->securePrefs:Lcom/gunes/tv/SecurePreferenceStore;

    .line 135
    const-string/jumbo p5, "tr"

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageCode:Ljava/lang/String;

    .line 136
    const-string p5, "T\u00fcrk\u00e7e"

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageName:Ljava/lang/String;

    .line 137
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p5

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    .line 138
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p5

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleRequestHeaders:Ljava/util/Map;

    .line 140
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p5

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->lastPlayerCues:Ljava/util/List;

    .line 152
    const-string p5, "generic_playback"

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    .line 153
    new-instance p5, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, 0x0

    invoke-direct {p5, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    .line 157
    new-instance v2, Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 162
    new-instance v7, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 157
    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function2;)V

    iput-object v2, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 225
    new-instance p1, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;

    invoke-direct {p1, p0}, Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->subtitleCueListener:Lcom/gunes/tv/SubtitleManager$subtitleCueListener$1;

    .line 268
    check-cast p1, Landroidx/media3/common/Player$Listener;

    invoke-interface {v4, p1}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    .line 89
    new-instance p6, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda29;

    invoke-direct {p6}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda29;-><init>()V

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 83
    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0(Landroidx/media3/common/TrackSelectionParameters;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$buildOptionBadgeBackground(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->buildOptionBadgeBackground(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$buildOptionRowBackground(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;ZZ)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->buildOptionRowBackground(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;ZZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$buildOptionRowTextColor(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->buildOptionRowTextColor(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$buildOptionSupportingTextColor(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->buildOptionSupportingTextColor(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$buildSpinnerDropdownItemBackground(Lcom/gunes/tv/SubtitleManager;)Landroid/graphics/drawable/StateListDrawable;
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->buildSpinnerDropdownItemBackground()Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$cleanMediaId(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->cleanMediaId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$dp(Lcom/gunes/tv/SubtitleManager;I)I
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getAccentColor(Lcom/gunes/tv/SubtitleManager;)I
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/List;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getCurrentContentKey$p(Lcom/gunes/tv/SubtitleManager;)Ljava/lang/String;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getCurrentExternalDelayMs$p(Lcom/gunes/tv/SubtitleManager;)J
    .locals 2

    .line 83
    iget-wide v0, p0, Lcom/gunes/tv/SubtitleManager;->currentExternalDelayMs:J

    return-wide v0
.end method

.method public static final synthetic access$getExternalSubtitleLoadGen$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method public static final synthetic access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleRequestHeaders:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getFocusColor(Lcom/gunes/tv/SubtitleManager;)I
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusColor()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getInFlightOrLoadedExternalSubUrl$p(Lcom/gunes/tv/SubtitleManager;)Ljava/lang/String;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getOnSubtitleLoaded$p(Lcom/gunes/tv/SubtitleManager;)Lkotlin/jvm/functions/Function3;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->onSubtitleLoaded:Lkotlin/jvm/functions/Function3;

    return-object p0
.end method

.method public static final synthetic access$getOnTrackSelectionParametersChanged$p(Lcom/gunes/tv/SubtitleManager;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getPlayer$p(Lcom/gunes/tv/SubtitleManager;)Landroidx/media3/exoplayer/ExoPlayer;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    return-object p0
.end method

.method public static final synthetic access$getSubtitlePrefs$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/SharedPreferences;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public static final synthetic access$handlePlayerCues(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->handlePlayerCues(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$readableTextColor(Lcom/gunes/tv/SubtitleManager;I)I
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$saveOpenSubtitlesToken(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->saveOpenSubtitlesToken(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$searchOpenSubtitlesRest(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->searchOpenSubtitlesRest(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$searchOpenSubtitlesRestByQuery(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->searchOpenSubtitlesRestByQuery(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$searchOpenSubtitlesV1(Lcom/gunes/tv/SubtitleManager;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->searchOpenSubtitlesV1(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$searchVdrkSubtitles(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->searchVdrkSubtitles(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setActiveExternalCues$p(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setCurrentExternalDelayMs$p(Lcom/gunes/tv/SubtitleManager;J)V
    .locals 0

    .line 83
    iput-wide p1, p0, Lcom/gunes/tv/SubtitleManager;->currentExternalDelayMs:J

    return-void
.end method

.method public static final synthetic access$setInFlightOrLoadedExternalSubUrl$p(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$showAiSubtitleStudioDialog$syncProviderFields(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Spinner;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V
    .locals 0

    .line 83
    invoke-static/range {p0 .. p7}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$syncProviderFields(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Spinner;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    return-void
.end method

.method public static final synthetic access$startExternalCueTicker(Lcom/gunes/tv/SubtitleManager;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->startExternalCueTicker()V

    return-void
.end method

.method private static final aiSubtitleEngine$lambda$0(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "cues"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->applyLiveAiSubtitleCues(Ljava/util/List;Ljava/lang/String;)V

    .line 164
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final applyDelayAndReload(J)V
    .locals 0

    .line 3981
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->setSubtitleDelayMs(J)V

    return-void
.end method

.method private final applyLiveAiSubtitleCues(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 193
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ai://lookahead/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 194
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageCode:Ljava/lang/String;

    .line 195
    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageName:Ljava/lang/String;

    const/4 p2, 0x1

    .line 196
    invoke-direct {p0, p2}, Lcom/gunes/tv/SubtitleManager;->setSubtitleEnabledPreference(Z)V

    .line 198
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    .line 199
    invoke-virtual {v1}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    const/4 v2, 0x3

    .line 200
    invoke-virtual {v1, v2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    .line 201
    invoke-virtual {v1, v2, p2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object p2

    .line 202
    invoke-virtual {p2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object p2

    .line 198
    invoke-interface {v0, p2}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 203
    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v0

    const-string v1, "getTrackSelectionParameters(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    .line 206
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleSettings()V

    .line 207
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 208
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->startExternalCueTicker()V

    return-void

    .line 210
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager;->updateExternalCuesAtCurrentPosition()V

    return-void
.end method

.method private final applySubtitleCueOverrides()V
    .locals 4

    .line 1558
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getSubtitleView()Landroidx/media3/ui/SubtitleView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1559
    :cond_0
    sget-object v1, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1560
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    return-void

    .line 1564
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->lastPlayerCues:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 4484
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 4485
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 4486
    check-cast v3, Landroidx/media3/common/text/Cue;

    .line 1564
    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->applyVerticalPositionOverride(Landroidx/media3/common/text/Cue;)Landroidx/media3/common/text/Cue;

    move-result-object v3

    .line 4486
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4487
    :cond_2
    check-cast v2, Ljava/util/List;

    .line 1564
    invoke-virtual {v0, v2}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    return-void
.end method

.method private final applyVerticalPositionOverride(Landroidx/media3/common/text/Cue;)Landroidx/media3/common/text/Cue;
    .locals 3

    .line 1569
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    const-string/jumbo v1, "sub_vertical_pos"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1568
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->subtitleLineOverrideForPosition(I)Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p1

    .line 1572
    :cond_0
    invoke-virtual {p1}, Landroidx/media3/common/text/Cue;->buildUpon()Landroidx/media3/common/text/Cue$Builder;

    move-result-object p1

    .line 1573
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;->getLineFraction()F

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroidx/media3/common/text/Cue$Builder;->setLine(FI)Landroidx/media3/common/text/Cue$Builder;

    move-result-object p1

    .line 1574
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;->getLineAnchor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/media3/common/text/Cue$Builder;->setLineAnchor(I)Landroidx/media3/common/text/Cue$Builder;

    move-result-object p1

    .line 1575
    invoke-virtual {p1}, Landroidx/media3/common/text/Cue$Builder;->build()Landroidx/media3/common/text/Cue;

    move-result-object p1

    const-string v0, "build(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final attemptDownloadChain(Ljava/util/List;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;I)V"
        }
    .end annotation

    .line 1052
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, "SubtitleManager"

    if-lt p2, v0, :cond_0

    .line 1053
    const-string p1, "T\u00fcm harici altyaz\u0131 adaylar\u0131 denendi ancak hi\u00e7biri y\u00fcklenemedi."

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1056
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    add-int/lit8 v2, p2, 0x1

    .line 1057
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Harici altyaz\u0131 deneniyor ("

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") | URL: "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1058
    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda12;-><init>(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)V

    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;

    invoke-direct {v2, v0, p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda13;-><init>(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/util/List;I)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/gunes/tv/SubtitleManager;->downloadAndApplyExternalSubtitle(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final attemptDownloadChain$lambda$0(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Lkotlin/Unit;
    .locals 2

    .line 1062
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u2705 Harici altyaz\u0131 ba\u015far\u0131yla y\u00fcklendi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SubtitleManager"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1063
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final attemptDownloadChain$lambda$1(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/util/List;ILjava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "errMsg"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1065
    invoke-virtual {p0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u26a0\ufe0f Aday altyaz\u0131 indirilemedi ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "), s\u0131radaki adaya ge\u00e7iliyor: "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p4, "SubtitleManager"

    invoke-static {p4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 p3, p3, 0x1

    .line 1066
    invoke-direct {p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->attemptDownloadChain(Ljava/util/List;I)V

    .line 1067
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final autoSelectionScore(Landroidx/media3/common/Format;)I
    .locals 13

    .line 1884
    iget-object v0, p1, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    const-string v2, ""

    if-nez v0, :cond_1

    move-object v0, v2

    .line 1885
    :cond_1
    iget-object v3, p1, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    if-eqz v3, :cond_2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v1

    :goto_1
    if-nez v3, :cond_3

    move-object v3, v2

    .line 1886
    :cond_3
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "ROOT"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v6, "toLowerCase(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1887
    sget-object v7, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/MediaTrackMemoryManager;->getGlobalSubtitleLanguageOrNull(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 1888
    sget-object v8, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    invoke-virtual {v8, v0, v3}, Lcom/gunes/tv/MediaTrackMemoryManager;->normalizeLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_4

    .line 1889
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->normalizeSubtitleLanguageCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1890
    :cond_4
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->currentAppLocale()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v9

    const-string v10, "getLanguage(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v9}, Lcom/gunes/tv/SubtitleManager;->normalizeSubtitleLanguageCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v10, "tr"

    if-nez v9, :cond_5

    move-object v9, v10

    .line 1891
    :cond_5
    iget-object v11, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    if-eqz v11, :cond_6

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    move-object v5, v1

    :goto_2
    if-nez v5, :cond_7

    goto :goto_3

    :cond_7
    move-object v2, v5

    .line 1893
    :goto_3
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_8

    const/16 v5, 0x28

    goto :goto_4

    :cond_8
    move v5, v6

    :goto_4
    if-eqz v8, :cond_b

    .line 1895
    const-string/jumbo v11, "und"

    invoke-static {v8, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b

    add-int/lit8 v11, v5, 0x1e

    if-eqz v7, :cond_9

    .line 1897
    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    add-int/lit16 v11, v5, 0x82

    .line 1898
    :cond_9
    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    add-int/lit8 v11, v11, 0x19

    :cond_a
    move v5, v11

    .line 1899
    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    add-int/lit8 v5, v5, 0x14

    .line 1902
    :cond_b
    check-cast v4, Ljava/lang/CharSequence;

    const-string v7, "force"

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v8, 0x2

    invoke-static {v4, v7, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    add-int/lit8 v5, v5, -0x1e

    .line 1906
    :cond_c
    iget v7, p1, Landroidx/media3/common/Format;->selectionFlags:I

    and-int/lit8 v7, v7, 0x1

    if-eqz v7, :cond_d

    add-int/lit8 v5, v5, 0xf

    .line 1910
    :cond_d
    const-string/jumbo v7, "turk"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v4, v7, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    const-string/jumbo v7, "t\u00fcrk"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v4, v7, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f

    :cond_e
    add-int/lit8 v5, v5, 0x14

    .line 1911
    :cond_f
    const-string v7, "english"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v4, v7, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    const-string v7, "ingiliz"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v4, v7, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    :cond_10
    add-int/lit8 v5, v5, 0x5

    .line 1914
    :cond_11
    check-cast v2, Ljava/lang/CharSequence;

    const-string/jumbo v4, "vtt"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    .line 1915
    const-string/jumbo v4, "subrip"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    .line 1916
    const-string/jumbo v4, "ssa"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    .line 1917
    const-string/jumbo v4, "ttml"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    .line 1918
    const-string/jumbo v4, "tx3g"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4, v6, v8, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    :cond_12
    add-int/lit8 v5, v5, 0x14

    .line 1923
    :cond_13
    iget-object p1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->isEmbeddedCaptionMimeType(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1924
    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->isUndeterminedLanguage(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/16 p1, 0x64

    goto :goto_5

    :cond_14
    const/16 p1, 0xf

    :goto_5
    sub-int/2addr v5, p1

    :cond_15
    return v5
.end method

.method private final buildActionButtonBackground(ZZ)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1722
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->resolveActionButtonFillColor(ZZ)I

    move-result v0

    .line 1723
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->resolveActionButtonStrokeColor(ZZ)I

    move-result p1

    .line 1724
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x0

    .line 1725
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v2, 0xc

    .line 1726
    invoke-direct {p0, v2}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1727
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 1728
    :goto_0
    invoke-direct {p0, p2}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p2

    invoke-virtual {v1, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v1
.end method

.method static synthetic buildActionButtonBackground$default(Lcom/gunes/tv/SubtitleManager;ZZILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 1721
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->buildActionButtonBackground(ZZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private final buildFieldBackground(Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    if-eqz p1, :cond_0

    .line 1594
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p1

    goto :goto_0

    .line 1596
    :cond_0
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result p1

    const/16 v0, 0xb4

    invoke-static {p1, v0}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    .line 1598
    :goto_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 1599
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v1, 0xa

    .line 1600
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1601
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v1, 0x1

    .line 1602
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method static synthetic buildFieldBackground$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 1592
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->buildFieldBackground(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private final buildOptionBadgeBackground(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 6

    .line 2091
    sget-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_3

    if-eq v0, v2, :cond_1

    if-ne v0, v1, :cond_0

    .line 2094
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v0

    const/16 v5, 0x26

    invoke-static {v0, v5}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    goto :goto_0

    .line 2091
    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_1
    if-eqz p2, :cond_2

    .line 2093
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v0

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AppColors;->surfaceOverlay(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    :cond_3
    move v0, v3

    .line 2096
    :goto_0
    sget-object v5, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result p1

    aget p1, v5, p1

    if-eq p1, v4, :cond_7

    if-eq p1, v2, :cond_5

    if-ne p1, v1, :cond_4

    .line 2099
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p1

    const/16 p2, 0xc8

    invoke-static {p1, p2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    goto :goto_2

    .line 2096
    :cond_4
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_5
    if-eqz p2, :cond_6

    goto :goto_1

    .line 2098
    :cond_6
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->border(Landroid/content/Context;)I

    move-result p1

    const/16 p2, 0xb4

    invoke-static {p1, p2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    goto :goto_2

    :cond_7
    :goto_1
    move p1, v3

    .line 2101
    :goto_2
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2102
    invoke-virtual {p2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v1, 0x3e7

    .line 2103
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2104
    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p1, :cond_8

    .line 2106
    invoke-direct {p0, v4}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-virtual {p2, v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_8
    return-object p2
.end method

.method private final buildOptionRowBackground(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;ZZ)Landroid/graphics/drawable/GradientDrawable;
    .locals 7

    .line 2031
    sget-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v0, v4, :cond_6

    if-eq v0, v3, :cond_2

    if-ne v0, v2, :cond_1

    if-eqz p2, :cond_0

    .line 2040
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AppColors;->surfaceOverlay(Landroid/content/Context;)I

    move-result v0

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v5

    const v6, 0x3e4ccccd    # 0.2f

    invoke-static {v0, v5, v6}, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I

    move-result v0

    goto :goto_0

    .line 2041
    :cond_0
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AppColors;->surfaceOverlay(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 2031
    :cond_1
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_2
    if-eqz p3, :cond_3

    if-eqz p2, :cond_3

    .line 2034
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v0

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v5

    const v6, 0x3e8f5c29    # 0.28f

    invoke-static {v0, v5, v6}, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I

    move-result v0

    goto :goto_0

    :cond_3
    if-eqz p3, :cond_4

    .line 2035
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v0

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v5

    const v6, 0x3e3851ec    # 0.18f

    invoke-static {v0, v5, v6}, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I

    move-result v0

    goto :goto_0

    :cond_4
    if-eqz p2, :cond_5

    .line 2036
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AppColors;->surfaceOverlay(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    .line 2037
    :cond_5
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    :cond_6
    move v0, v1

    .line 2044
    :goto_0
    sget-object v5, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v6

    aget v5, v5, v6

    if-eq v5, v4, :cond_c

    if-eq v5, v3, :cond_9

    if-ne v5, v2, :cond_8

    if-eqz p2, :cond_7

    .line 2052
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p2

    goto :goto_1

    .line 2053
    :cond_7
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p2

    const/16 p3, 0xc8

    invoke-static {p2, p3}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p2

    goto :goto_1

    .line 2044
    :cond_8
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_9
    if-eqz p2, :cond_a

    .line 2047
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p2

    goto :goto_1

    :cond_a
    if-eqz p3, :cond_b

    .line 2048
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p2

    const/16 p3, 0xdc

    invoke-static {p2, p3}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p2

    goto :goto_1

    .line 2049
    :cond_b
    sget-object p2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p2, p3}, Lcom/gunes/tv/AppColors;->border(Landroid/content/Context;)I

    move-result p2

    const/16 p3, 0xb4

    invoke-static {p2, p3}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p2

    goto :goto_1

    :cond_c
    move p2, v1

    .line 2056
    :goto_1
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2057
    invoke-virtual {p3, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2058
    sget-object v1, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v5

    aget v1, v1, v5

    if-eq v1, v4, :cond_f

    if-eq v1, v3, :cond_e

    if-ne v1, v2, :cond_d

    const/16 v1, 0x12

    .line 2061
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    goto :goto_2

    .line 2058
    :cond_d
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_e
    const/16 v1, 0xe

    .line 2060
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    :goto_2
    int-to-float v1, v1

    goto :goto_3

    :cond_f
    const/4 v1, 0x0

    .line 2058
    :goto_3
    invoke-virtual {p3, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2063
    invoke-virtual {p3, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p2, :cond_11

    .line 2065
    sget-object v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne p1, v0, :cond_10

    goto :goto_4

    :cond_10
    move v3, v4

    :goto_4
    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p1

    invoke-virtual {p3, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_11
    return-object p3
.end method

.method static synthetic buildOptionRowBackground$default(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;ZZILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move p3, v0

    .line 2026
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->buildOptionRowBackground(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;ZZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private final buildOptionRowTextColor(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I
    .locals 1

    .line 2071
    sget-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_0

    .line 2074
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result p1

    return p1

    .line 2071
    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 2073
    :cond_1
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result p1

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p2

    const v0, 0x3e3851ec    # 0.18f

    invoke-static {p1, p2, v0}, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result p1

    return p1

    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result p1

    return p1

    .line 2072
    :cond_3
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method private final buildOptionSupportingTextColor(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I
    .locals 3

    .line 2079
    sget-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 p1, 0x3

    if-ne v0, p1, :cond_0

    .line 2086
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result p1

    const/16 p2, 0xbe

    invoke-static {p1, p2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    return p1

    .line 2079
    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_1
    if-eqz p2, :cond_2

    .line 2082
    invoke-direct {p0, p1, v1}, Lcom/gunes/tv/SubtitleManager;->buildOptionRowTextColor(Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I

    move-result p1

    const/16 p2, 0xd2

    invoke-static {p1, p2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    return p1

    .line 2084
    :cond_2
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result p1

    return p1

    .line 2080
    :cond_3
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method private final buildSectionCardBackground()Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    .line 1983
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 1984
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v1, 0x10

    .line 1985
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1986
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v1, 0x1

    .line 1987
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/AppColors;->border(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0xb4

    invoke-static {v2, v3}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private final buildSpinnerDropdownItemBackground()Landroid/graphics/drawable/StateListDrawable;
    .locals 7

    .line 1658
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v0

    .line 1659
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->border(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0xb4

    invoke-static {v1, v2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v1

    .line 1660
    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/AppColors;->surfaceOverlay(Landroid/content/Context;)I

    move-result v2

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v3

    const v4, 0x3e6147ae    # 0.22f

    invoke-static {v2, v3, v4}, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I

    move-result v2

    .line 1661
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result v3

    .line 1672
    new-instance v4, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v5, 0x10100a7

    .line 1673
    filled-new-array {v5}, [I

    move-result-object v5

    invoke-static {p0, v2, v3}, Lcom/gunes/tv/SubtitleManager;->buildSpinnerDropdownItemBackground$item(Lcom/gunes/tv/SubtitleManager;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v5, 0x10100a1

    .line 1674
    filled-new-array {v5}, [I

    move-result-object v5

    invoke-static {p0, v2, v3}, Lcom/gunes/tv/SubtitleManager;->buildSpinnerDropdownItemBackground$item(Lcom/gunes/tv/SubtitleManager;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v5, 0x10102fe

    .line 1675
    filled-new-array {v5}, [I

    move-result-object v5

    invoke-static {p0, v2, v3}, Lcom/gunes/tv/SubtitleManager;->buildSpinnerDropdownItemBackground$item(Lcom/gunes/tv/SubtitleManager;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v5, 0x101009c

    .line 1676
    filled-new-array {v5}, [I

    move-result-object v5

    invoke-static {p0, v2, v3}, Lcom/gunes/tv/SubtitleManager;->buildSpinnerDropdownItemBackground$item(Lcom/gunes/tv/SubtitleManager;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v5, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    .line 1677
    new-array v2, v2, [I

    invoke-static {p0, v0, v1}, Lcom/gunes/tv/SubtitleManager;->buildSpinnerDropdownItemBackground$item(Lcom/gunes/tv/SubtitleManager;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v2, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v4
.end method

.method private static final buildSpinnerDropdownItemBackground$item(Lcom/gunes/tv/SubtitleManager;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 1664
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 1665
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v1, 0xe

    .line 1666
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1667
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p1, 0x2

    .line 1668
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private final cleanMediaId(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2211
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2212
    const-string/jumbo v0, "tt"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x0

    const-string/jumbo v4, "substring(...)"

    if-eqz v2, :cond_3

    const/4 v1, 0x2

    .line 2213
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4512
    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v2, Ljava/lang/Appendable;

    .line 4513
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    :goto_0
    if-ge v3, v4, :cond_1

    .line 4514
    invoke-interface {v1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    .line 2213
    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 4515
    invoke-interface {v2, v5}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 4517
    :cond_1
    check-cast v2, Ljava/lang/StringBuilder;

    .line 4512
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2214
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    return-object p1

    .line 2217
    :cond_3
    const-string/jumbo v0, "tmdb_tv_"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/16 v2, 0x8

    if-eqz v0, :cond_4

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 2218
    :cond_4
    const-string/jumbo v0, "tmdb-tv-"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 2219
    :cond_5
    const-string/jumbo v0, "tmdb_movie_"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/16 v2, 0xb

    if-eqz v0, :cond_6

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 2220
    :cond_6
    const-string/jumbo v0, "tmdb-movie-"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 2221
    :cond_7
    const-string/jumbo v0, "tmdb_"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x5

    if-eqz v0, :cond_8

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 2222
    :cond_8
    const-string/jumbo v0, "tmdb-"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 2223
    :cond_9
    const-string v0, "mh_m_"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    .line 2224
    :cond_a
    const-string v0, "mh_s_"

    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_b
    move-object v0, p1

    .line 4518
    :goto_1
    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v1, Ljava/lang/Appendable;

    .line 4519
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    :goto_2
    if-ge v3, v2, :cond_d

    .line 4520
    invoke-interface {v0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    .line 2227
    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 4521
    invoke-interface {v1, v4}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 4523
    :cond_d
    check-cast v1, Ljava/lang/StringBuilder;

    .line 4518
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2228
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_e

    return-object v0

    :cond_e
    return-object p1
.end method

.method private final cleanMediaTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2232
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2233
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    return-object v1

    .line 2236
    :cond_0
    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "[-\u2013|]\\s*\\d+\\.\\s*[sS]ezon.*"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2237
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\b\\d+\\.\\s*[sS]ezon.*"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2238
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "[-\u2013|]\\s*[sS]\\d+[eE]\\d+.*"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2239
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\b[sS]\\d+[eE]\\d+.*"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2240
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "[-\u2013|]\\s*[sS]eason\\s*\\d+.*"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2243
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\b(t\u00fcrk\u00e7e dublaj|t\u00fcrk\u00e7e altyaz\u0131(l\u0131)?|tek par\u00e7a|full hd|izle)\\b"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2246
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\b(1080p|720p|2160p|4k|uhd|fhd|hd|hevc|x264|x265|web-dl|webrip|bluray|brrip|dvdrip|aac|ddp5\\.1)\\b"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2249
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\[.*?\\]"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2250
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\(.*?\\)"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2253
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[-\u2013|:_.]+"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2254
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\s+"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final clearOpenSubtitlesSession()V
    .locals 3

    .line 385
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->securePrefs:Lcom/gunes/tv/SecurePreferenceStore;

    const-string v1, "os_token"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/SecurePreferenceStore;->remove([Ljava/lang/String;)V

    .line 386
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 387
    const-string v2, "os_username"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 388
    const-string v2, "os_password"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 389
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 390
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final createFieldLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 2017
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2018
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 2019
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 2020
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2021
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x8

    .line 2022
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private final createSectionCard(I)Landroid/widget/LinearLayout;
    .locals 5

    .line 1992
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1993
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 1994
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1995
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->buildSectionCardBackground()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1996
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2000
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p1

    iput p1, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1999
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 1996
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static synthetic createSectionCard$default(Lcom/gunes/tv/SubtitleManager;IILjava/lang/Object;)Landroid/widget/LinearLayout;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/16 p1, 0x10

    .line 1991
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->createSectionCard(I)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method private final createSectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 2006
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2007
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 2008
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 2009
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2010
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0xc

    .line 2011
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    const p1, 0x3d23d70a    # 0.04f

    .line 2012
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object v0
.end method

.method private final createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1626
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v0

    .line 1627
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v1

    .line 1628
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result v4

    .line 1629
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result v6

    .line 1630
    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    new-instance v2, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;

    move-object v5, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;-><init>(Ljava/util/List;ILcom/gunes/tv/SubtitleManager;ILandroid/content/Context;)V

    const p1, 0x1090009

    .line 1653
    invoke-virtual {v2, p1}, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->setDropDownViewResource(I)V

    .line 1652
    check-cast v2, Landroid/widget/ArrayAdapter;

    return-object v2
.end method

.method private final currentAppLocale()Ljava/util/Locale;
    .locals 2

    .line 1834
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 1836
    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    :cond_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static synthetic downloadAndApplyExternalSubtitle$default(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/4 p2, 0x1

    :cond_0
    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_1

    move-object p3, v0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    move-object p4, v0

    .line 649
    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->downloadAndApplyExternalSubtitle(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private final downloadOnlineSubtitle(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Ljava/lang/String;)V
    .locals 11

    .line 3261
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v3

    .line 3262
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->subtitleLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3264
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3265
    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v0, Lcom/gunes/tv/R$string;->toast_file_downloading:I

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 3266
    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    check-cast p2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;

    const/4 v5, 0x0

    move-object v2, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager$downloadOnlineSubtitle$1;-><init>(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v7, 0x0

    move-object v5, p2

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    move-object v2, p0

    move-object v1, p1

    .line 3307
    invoke-virtual {v1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, v3, v4}, Lcom/gunes/tv/SubtitleManager;->downloadRealSubtitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final downloadRealSubtitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3312
    invoke-static {p0, v2, v0, v1}, Lcom/gunes/tv/SubtitleManager;->getOpenSubtitlesApiKey$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    return-void

    .line 3313
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->toast_download_link_fetching:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3315
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;

    const/4 v10, 0x0

    move-object v7, p0

    move-object v6, p1

    move-object v5, p2

    move-object v8, p3

    move-object v9, p4

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/SubtitleManager$downloadRealSubtitle$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x2

    const/4 v7, 0x0

    move-object v5, v0

    move-object v6, v1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 1590
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public static synthetic enableSubtitle$default(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/TrackGroup;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 884
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->enableSubtitle(Landroidx/media3/common/TrackGroup;I)V

    return-void
.end method

.method private final executeOpenSubtitlesRestRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;"
        }
    .end annotation

    .line 3209
    const-string v0, "VLSub 0.10.2"

    .line 3210
    :try_start_0
    new-instance v1, Ljava/net/URL;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/net/HttpURLConnection;

    .line 3211
    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 3212
    const-string v2, "User-Agent"

    invoke-virtual {v1, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3213
    const-string v2, "X-User-Agent"

    invoke-virtual {v1, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x1b58

    .line 3214
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x1f40

    .line 3215
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 3217
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_e

    .line 3218
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v2, Ljava/io/Reader;

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v0, Ljava/io/Reader;

    invoke-static {v0}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    .line 3219
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 3220
    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 3221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 3222
    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, ","

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 4531
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 4532
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v5, "toLowerCase(...)"

    const-string v6, "ROOT"

    if-eqz v4, :cond_1

    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 4533
    check-cast v4, Ljava/lang/String;

    .line 3222
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4533
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4534
    :cond_1
    check-cast v3, Ljava/util/List;

    .line 3224
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v4, 0x0

    move v7, v4

    :goto_1
    if-ge v7, v2, :cond_d

    .line 3225
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_2

    goto/16 :goto_5

    .line 3226
    :cond_2
    const-string v9, "SubDownloadLink"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 3227
    const-string v9, "LanguageName"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 3228
    const-string v11, "ISO639"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_3

    const-string v11, "SubLanguageID"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :cond_3
    check-cast v11, Ljava/lang/String;

    .line 3229
    const-string v12, "SubFileName"

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 3230
    const-string v12, "MovieFPS"

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    move-object v12, v8

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    const-wide/16 v14, 0x0

    cmpl-double v12, v12, v14

    const/4 v13, 0x0

    if-lez v12, :cond_4

    goto :goto_2

    :cond_4
    move-object v8, v13

    :goto_2
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v14

    double-to-float v8, v14

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    move-object/from16 v23, v8

    goto :goto_3

    :cond_5
    move-object/from16 v23, v13

    .line 3231
    :goto_3
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v10

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    .line 3233
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3234
    move-object v11, v3

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    const-string v11, "all"

    invoke-interface {v3, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8

    move-object v11, v3

    check-cast v11, Ljava/lang/Iterable;

    .line 4535
    instance-of v12, v11, Ljava/util/Collection;

    if-eqz v12, :cond_6

    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_6

    goto/16 :goto_5

    .line 4536
    :cond_6
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 3234
    move-object v14, v8

    check-cast v14, Ljava/lang/CharSequence;

    check-cast v12, Ljava/lang/CharSequence;

    const/4 v15, 0x2

    invoke-static {v14, v12, v4, v15, v13}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 3238
    :cond_8
    const-string v11, ".gz"

    const-string v12, ""

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    const-string v18, "download/"

    const-string v19, "download/subencoding-utf8/"

    const/16 v21, 0x4

    const/16 v22, 0x0

    const/16 v20, 0x0

    invoke-static/range {v17 .. v22}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    .line 3241
    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->hashCode()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "os_rest_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 3242
    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_a

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_9

    const-string v9, "OpenSubtitles"

    :cond_9
    move-object/from16 v16, v9

    check-cast v16, Ljava/lang/String;

    :cond_a
    move-object/from16 v9, v16

    const-string v10, "ifBlank(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v9

    check-cast v19, Ljava/lang/String;

    .line 3243
    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_b

    goto :goto_4

    :cond_b
    const-string/jumbo v8, "tr"

    :goto_4
    move-object/from16 v20, v8

    .line 3245
    const-string v22, "OpenSubtitles (REST)"

    .line 3240
    new-instance v17, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x80

    const/16 v27, 0x0

    invoke-direct/range {v17 .. v27}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;ZIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v8, v17

    .line 3239
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    :cond_d
    return-object v0

    .line 3253
    :cond_e
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 3256
    :catch_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final formatTimestamp(J)Ljava/lang/String;
    .locals 8

    const v0, 0x36ee80

    int-to-long v0, v0

    .line 3998
    div-long v2, p1, v0

    .line 3999
    rem-long v0, p1, v0

    const v4, 0xea60

    int-to-long v4, v4

    div-long/2addr v0, v4

    .line 4000
    rem-long v4, p1, v4

    const/16 v6, 0x3e8

    int-to-long v6, v6

    div-long/2addr v4, v6

    .line 4001
    rem-long/2addr p1, v6

    .line 4002
    sget-object v6, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {v2, v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x4

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%02d:%02d:%02d,%03d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "format(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final getAccentColor()I
    .locals 2

    .line 123
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method private final getFocusAccentLight()I
    .locals 2

    .line 129
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->warning(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method private final getFocusColor()I
    .locals 2

    .line 126
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v0

    const/16 v1, 0x50

    invoke-static {v0, v1}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    return v0
.end method

.method private final getOpenSubtitlesApiKey(Z)Ljava/lang/String;
    .locals 2

    .line 346
    const-string v0, "OWc9Q646zkf4ek2TiLmmrd2b4IUqTjIQ"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 347
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    return-object v0

    .line 349
    :cond_0
    const-string v0, "SubtitleManager"

    const-string v1, "OpenSubtitles API key is missing."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_1

    .line 352
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 353
    sget v0, Lcom/gunes/tv/R$string;->toast_opensubtitles_api_key_missing:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    .line 351
    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 355
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic getOpenSubtitlesApiKey$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    .line 345
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->getOpenSubtitlesApiKey(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getSavedOpenSubtitlesToken()Ljava/lang/String;
    .locals 4

    .line 361
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->securePrefs:Lcom/gunes/tv/SecurePreferenceStore;

    const-string v1, "os_token"

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SecurePreferenceStore;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 364
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_2

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 365
    :cond_1
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->securePrefs:Lcom/gunes/tv/SecurePreferenceStore;

    invoke-virtual {v2, v1, v0}, Lcom/gunes/tv/SecurePreferenceStore;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 366
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 367
    const-string v3, "os_username"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 368
    const-string v3, "os_password"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 369
    invoke-interface {v2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 370
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    :goto_0
    return-object v0
.end method

.method private final handlePlayerCues(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/text/Cue;",
            ">;)V"
        }
    .end annotation

    .line 1553
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->lastPlayerCues:Ljava/util/List;

    .line 1554
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleCueOverrides()V

    return-void
.end method

.method private final isEmbeddedCaptionMimeType(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1872
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 1873
    :cond_1
    check-cast p1, Ljava/lang/CharSequence;

    const-string v1, "cea-608"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {p1, v1, v2, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1874
    const-string v1, "cea608"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v2, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1875
    const-string v1, "cea-708"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v2, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1876
    const-string v1, "cea708"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v2, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1877
    const-string v1, "eia-608"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v2, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1878
    const-string v1, "closed-caption"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v2, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1879
    const-string v1, "closedcaption"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v2, v3, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    return v2

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method private final isUndeterminedLanguage(Ljava/lang/String;)Z
    .locals 2

    .line 1863
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->normalizeSubtitleLanguageCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, p1

    :goto_0
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "ROOT"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1864
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1865
    const-string/jumbo v0, "und"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1866
    const-string/jumbo v0, "unk"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1867
    const-string v0, "mul"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1868
    const-string/jumbo v0, "zxx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    return p1

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic loadExternalSubtitle$default(Lcom/gunes/tv/SubtitleManager;Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;ILjava/lang/Object;)V
    .locals 7

    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    const/4 p2, 0x0

    :cond_0
    move v2, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_1

    .line 526
    const-string/jumbo p3, "und"

    :cond_1
    move-object v3, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_2

    .line 527
    const-string p4, "Altyaz\u0131"

    :cond_2
    move-object v4, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_3

    const/4 p5, 0x1

    :cond_3
    move v5, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_4

    const/4 p6, 0x0

    :cond_4
    move-object v0, p0

    move-object v1, p1

    move-object v6, p6

    .line 523
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->loadExternalSubtitle(Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;)V

    return-void
.end method

.method private final normalizeSubtitleLanguageCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 21

    .line 1799
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x5f

    const/16 v3, 0x2d

    const/4 v4, 0x0

    .line 1800
    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2c

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 1801
    invoke-static {v0, v1, v2, v3, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    .line 1802
    invoke-static {v0, v1, v2, v3, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 1803
    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v2

    :cond_0
    check-cast v0, Ljava/lang/String;

    const/16 v1, 0x2d

    .line 1805
    invoke-static {v0, v1, v2, v3, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1806
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string/jumbo v2, "sv"

    const-string/jumbo v3, "ru"

    const-string/jumbo v4, "ro"

    const-string/jumbo v5, "pt"

    const-string v6, "pl"

    const-string v7, "nl"

    const-string v8, "ko"

    const-string v9, "ka"

    const-string v10, "ja"

    const-string v11, "it"

    const-string v12, "he"

    const-string v13, "fr"

    const-string v14, "es"

    const-string v15, "en"

    move/from16 p1, v1

    const-string v1, "el"

    move-object/from16 v16, v1

    const-string v1, "de"

    move-object/from16 v17, v1

    const-string v1, "cs"

    move-object/from16 v18, v1

    const-string v1, "bg"

    move-object/from16 v19, v1

    const-string v1, "az"

    move-object/from16 v20, v1

    const-string v1, "ar"

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_5

    :sswitch_0
    const-string/jumbo v1, "zho"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_5

    :sswitch_1
    const-string/jumbo v1, "tur"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_5

    :sswitch_2
    const-string/jumbo v1, "trk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_5

    :sswitch_3
    const-string/jumbo v1, "swe"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_5

    :sswitch_4
    const-string/jumbo v1, "spa"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_5

    :sswitch_5
    const-string/jumbo v1, "rus"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto/16 :goto_5

    :sswitch_6
    const-string/jumbo v1, "rum"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_5

    :sswitch_7
    const-string/jumbo v1, "ron"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_5

    :sswitch_8
    const-string v1, "por"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_5

    :sswitch_9
    const-string v1, "pol"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_5

    :sswitch_a
    const-string v1, "pob"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_5

    :sswitch_b
    const-string v1, "nld"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_5

    :sswitch_c
    const-string v1, "kor"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto/16 :goto_5

    :sswitch_d
    const-string v1, "kat"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_5

    :sswitch_e
    const-string v1, "jpn"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_5

    :sswitch_f
    const-string v1, "ita"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto/16 :goto_5

    :sswitch_10
    const-string v1, "heb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto/16 :goto_5

    :sswitch_11
    const-string v1, "gre"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    :sswitch_12
    const-string v1, "ger"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_5

    :sswitch_13
    const-string v1, "geo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_5

    :sswitch_14
    const-string v1, "fre"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto/16 :goto_5

    :sswitch_15
    const-string v1, "fra"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto/16 :goto_5

    :sswitch_16
    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto/16 :goto_5

    :sswitch_17
    const-string v1, "ell"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    :cond_1
    move-object/from16 v1, v16

    goto/16 :goto_0

    :sswitch_18
    const-string v1, "dut"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_5

    :sswitch_19
    const-string v1, "deu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_5

    :cond_2
    move-object/from16 v1, v17

    goto/16 :goto_1

    :sswitch_1a
    const-string v1, "cze"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_5

    :sswitch_1b
    const-string v1, "chi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_5

    :sswitch_1c
    const-string v1, "ces"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_5

    :cond_3
    move-object/from16 v1, v18

    goto/16 :goto_2

    :sswitch_1d
    const-string v1, "bul"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_5

    :cond_4
    move-object/from16 v1, v19

    goto/16 :goto_3

    :sswitch_1e
    const-string v1, "aze"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_5

    :cond_5
    move-object/from16 v1, v20

    goto/16 :goto_4

    :sswitch_1f
    const-string v2, "ara"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    goto/16 :goto_5

    :sswitch_20
    const-string/jumbo v1, "zh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_5

    .line 1828
    :cond_6
    const-string/jumbo v0, "zh"

    return-object v0

    .line 1806
    :sswitch_21
    const-string/jumbo v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 1807
    :cond_7
    const-string/jumbo v0, "tr"

    return-object v0

    .line 1806
    :sswitch_22
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_5

    :cond_8
    return-object v2

    :sswitch_23
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto/16 :goto_5

    :cond_9
    return-object v3

    :sswitch_24
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_5

    :cond_a
    return-object v4

    :sswitch_25
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_5

    :cond_b
    return-object v5

    :sswitch_26
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_5

    :cond_c
    return-object v6

    :sswitch_27
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_5

    :cond_d
    return-object v7

    :sswitch_28
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto/16 :goto_5

    :cond_e
    return-object v8

    :sswitch_29
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_5

    :cond_f
    return-object v9

    :sswitch_2a
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_5

    :cond_10
    return-object v10

    :sswitch_2b
    const-string v1, "iw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto/16 :goto_5

    :sswitch_2c
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto/16 :goto_5

    :cond_11
    return-object v11

    :sswitch_2d
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_5

    :cond_12
    return-object v12

    :sswitch_2e
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_5

    :cond_13
    return-object v13

    :sswitch_2f
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_5

    :cond_14
    return-object v14

    :sswitch_30
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_5

    :cond_15
    return-object v15

    :sswitch_31
    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_16

    goto :goto_5

    :cond_16
    :goto_0
    return-object v1

    :sswitch_32
    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    goto :goto_5

    :cond_17
    :goto_1
    return-object v1

    :sswitch_33
    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    goto :goto_5

    :cond_18
    :goto_2
    return-object v1

    :sswitch_34
    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    goto :goto_5

    :cond_19
    :goto_3
    return-object v1

    :sswitch_35
    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    goto :goto_5

    :cond_1a
    :goto_4
    return-object v1

    :sswitch_36
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    goto :goto_5

    :cond_1b
    return-object v1

    :cond_1c
    :goto_5
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xc31 -> :sswitch_36
        0xc39 -> :sswitch_35
        0xc45 -> :sswitch_34
        0xc70 -> :sswitch_33
        0xc81 -> :sswitch_32
        0xca7 -> :sswitch_31
        0xca9 -> :sswitch_30
        0xcae -> :sswitch_2f
        0xccc -> :sswitch_2e
        0xcfd -> :sswitch_2d
        0xd2b -> :sswitch_2c
        0xd2e -> :sswitch_2b
        0xd37 -> :sswitch_2a
        0xd56 -> :sswitch_29
        0xd64 -> :sswitch_28
        0xdbe -> :sswitch_27
        0xdfc -> :sswitch_26
        0xe04 -> :sswitch_25
        0xe3d -> :sswitch_24
        0xe43 -> :sswitch_23
        0xe63 -> :sswitch_22
        0xe7e -> :sswitch_21
        0xf2e -> :sswitch_20
        0x17a50 -> :sswitch_1f
        0x17b4c -> :sswitch_1e
        0x17e79 -> :sswitch_1d
        0x18051 -> :sswitch_1c
        0x180a4 -> :sswitch_1b
        0x182ce -> :sswitch_1a
        0x18414 -> :sswitch_19
        0x18603 -> :sswitch_18
        0x188a5 -> :sswitch_17
        0x188de -> :sswitch_16
        0x18d15 -> :sswitch_15
        0x18d19 -> :sswitch_14
        0x18f51 -> :sswitch_13
        0x18f54 -> :sswitch_12
        0x190da -> :sswitch_11
        0x19305 -> :sswitch_10
        0x19896 -> :sswitch_f
        0x19be8 -> :sswitch_e
        0x19dde -> :sswitch_d
        0x19f8e -> :sswitch_c
        0x1aa66 -> :sswitch_b
        0x1b243 -> :sswitch_a
        0x1b24d -> :sswitch_9
        0x1b253 -> :sswitch_8
        0x1b9d1 -> :sswitch_7
        0x1ba8a -> :sswitch_6
        0x1ba90 -> :sswitch_5
        0x1bda4 -> :sswitch_4
        0x1be81 -> :sswitch_3
        0x1c1ad -> :sswitch_2
        0x1c211 -> :sswitch_1
        0x1d701 -> :sswitch_0
    .end sparse-switch
.end method

.method private final parseTimestamp(Ljava/lang/String;)J
    .locals 8

    const-wide/16 v0, 0x0

    .line 3986
    :try_start_0
    const-string v3, ","

    const-string v4, ":"

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    const-string p1, ":"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 3987
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_0

    return-wide v0

    :cond_0
    const/4 v2, 0x0

    .line 3988
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const v4, 0x36ee80

    int-to-long v4, v4

    mul-long/2addr v2, v4

    const/4 v4, 0x1

    .line 3989
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const v6, 0xea60

    int-to-long v6, v6

    mul-long/2addr v4, v6

    add-long/2addr v2, v4

    const/4 v4, 0x2

    .line 3990
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const/16 v6, 0x3e8

    int-to-long v6, v6

    mul-long/2addr v4, v6

    add-long/2addr v2, v4

    const/4 v4, 0x3

    .line 3991
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-long/2addr v2, v0

    return-wide v2

    :catch_0
    return-wide v0
.end method

.method private final performLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3455
    invoke-static {p0, v2, v0, v1}, Lcom/gunes/tv/SubtitleManager;->getOpenSubtitlesApiKey$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    return-void

    .line 3456
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$performLogin$1;

    const/4 v9, 0x0

    move-object v7, p0

    move-object v5, p1

    move-object v6, p2

    move-object v8, p3

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/SubtitleManager$performLogin$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v6, v1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method static synthetic performLogin$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 3454
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->performLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final pickBestAutoTextGroup(Ljava/util/List;)Landroidx/media3/common/Tracks$Group;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/Tracks$Group;",
            ">;)",
            "Landroidx/media3/common/Tracks$Group;"
        }
    .end annotation

    .line 1931
    check-cast p1, Ljava/lang/Iterable;

    .line 4491
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 4492
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "getFormat(...)"

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 4493
    check-cast v1, Landroidx/media3/common/Tracks$Group;

    .line 1932
    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->autoSelectionScore(Landroidx/media3/common/Format;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 4493
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4494
    :cond_0
    check-cast v0, Ljava/util/List;

    .line 1935
    check-cast v0, Ljava/lang/Iterable;

    .line 4496
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v1, v3

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v1, 0x1

    if-gez v1, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    check-cast v4, Lkotlin/Pair;

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/common/Tracks$Group;

    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 1936
    invoke-virtual {v6}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1939
    iget-object v7, v6, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    iget-object v8, v6, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    iget-object v6, v6, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Auto-se\u00e7im aday\u0131 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": label="

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", language="

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mimeType="

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", score="

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1937
    const-string v4, "SubtitleManager"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v5

    goto :goto_1

    .line 4498
    :cond_2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 4499
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    move-object v0, v1

    goto :goto_2

    .line 4500
    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 4501
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    .line 4502
    :cond_4
    move-object v2, v0

    check-cast v2, Lkotlin/Pair;

    .line 1944
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 4504
    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 4505
    move-object v4, v3

    check-cast v4, Lkotlin/Pair;

    .line 1944
    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-ge v2, v4, :cond_6

    move-object v0, v3

    move v2, v4

    .line 4510
    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5

    .line 1944
    :goto_2
    check-cast v0, Lkotlin/Pair;

    if-eqz v0, :cond_8

    .line 1945
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-lez p1, :cond_7

    goto :goto_3

    :cond_7
    move-object v0, v1

    :goto_3
    if-eqz v0, :cond_8

    .line 1946
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/common/Tracks$Group;

    return-object p1

    :cond_8
    return-object v1
.end method

.method private final readableMutedTextColor(I)I
    .locals 1

    .line 1623
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result p1

    const/16 v0, 0xc8

    invoke-static {p1, v0}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    return p1
.end method

.method private final readableTextColor(I)I
    .locals 6

    .line 1607
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/16 v1, 0xff

    if-ge v0, v1, :cond_0

    .line 1608
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1, v0}, Landroidx/core/graphics/ColorUtils;->compositeColors(II)I

    move-result p1

    .line 1612
    :cond_0
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v0

    .line 1613
    invoke-static {v0, p1}, Landroidx/core/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide v1

    const-wide/high16 v3, 0x4012000000000000L    # 4.5

    cmpl-double v1, v1, v3

    if-ltz v1, :cond_1

    return v0

    :cond_1
    const/4 v0, -0x1

    .line 1617
    invoke-static {v0, p1}, Landroidx/core/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide v1

    const/high16 v3, -0x1000000

    .line 1618
    invoke-static {v3, p1}, Landroidx/core/graphics/ColorUtils;->calculateContrast(II)D

    move-result-wide v4

    cmpl-double p1, v1, v4

    if-ltz p1, :cond_2

    return v0

    :cond_2
    return v3
.end method

.method private final resolveActionButtonFillColor(ZZ)I
    .locals 1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1765
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p1

    return p1

    :cond_0
    if-eqz p1, :cond_1

    .line 1766
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p1

    return p1

    :cond_1
    if-eqz p2, :cond_2

    .line 1767
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result p1

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p2

    const v0, 0x3e3851ec    # 0.18f

    invoke-static {p1, p2, v0}, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I

    move-result p1

    return p1

    .line 1768
    :cond_2
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method private final resolveActionButtonStrokeColor(ZZ)I
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 p1, -0x1

    const/16 p2, 0xd2

    .line 1774
    invoke-static {p1, p2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    return p1

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    if-eqz p2, :cond_2

    .line 1776
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p1

    return p1

    .line 1777
    :cond_2
    sget-object p1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result p1

    const/16 p2, 0xb4

    invoke-static {p1, p2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    return p1
.end method

.method private final saveOpenSubtitlesToken(Ljava/lang/String;)V
    .locals 2

    .line 376
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->securePrefs:Lcom/gunes/tv/SecurePreferenceStore;

    const-string v1, "os_token"

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/SecurePreferenceStore;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 378
    const-string v0, "os_username"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 379
    const-string v0, "os_password"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 380
    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 381
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final searchOnlineSubtitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v2, p0

    const/4 v0, 0x0

    .line 2801
    invoke-direct {v2, v0}, Lcom/gunes/tv/SubtitleManager;->getOpenSubtitlesApiKey(Z)Ljava/lang/String;

    move-result-object v3

    .line 2802
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    move-object v14, v0

    check-cast v14, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;

    const/4 v13, 0x0

    move-object/from16 v10, p1

    move-object/from16 v1, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v9, p5

    move-object/from16 v7, p6

    move-object/from16 v4, p7

    move-object/from16 v8, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    invoke-direct/range {v0 .. v13}, Lcom/gunes/tv/SubtitleManager$searchOnlineSubtitles$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Float;ZLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 p4, v0

    move/from16 p5, v1

    move-object/from16 p6, v2

    move-object/from16 p3, v3

    move-object/from16 p1, v14

    move-object/from16 p2, v15

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method static synthetic searchOnlineSubtitles$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 12

    move/from16 v0, p11

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move-object v10, v0

    goto :goto_0

    :cond_0
    move-object/from16 v10, p9

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v11, p10

    .line 2789
    invoke-direct/range {v1 .. v11}, Lcom/gunes/tv/SubtitleManager;->searchOnlineSubtitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private final searchOpenSubtitlesRest(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;"
        }
    .end annotation

    const-string v0, "https://rest.opensubtitles.org/search/episode-"

    const-string v1, "https://rest.opensubtitles.org/search/imdbid-"

    .line 3175
    :try_start_0
    const-string/jumbo v2, "tt"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p1, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "TT"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p1, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    .line 3177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, "/imdbid-"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/season-"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 3179
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3181
    :goto_0
    invoke-direct {p0, p1, p4}, Lcom/gunes/tv/SubtitleManager;->executeOpenSubtitlesRestRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 3183
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "searchOpenSubtitlesRest error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SubtitleManager"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3184
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final searchOpenSubtitlesRestByQuery(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;"
        }
    .end annotation

    const-string v0, "https://rest.opensubtitles.org/search/episode-"

    const-string v1, "https://rest.opensubtitles.org/search/query-"

    .line 3195
    :try_start_0
    const-string v2, "UTF-8"

    invoke-static {p1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    .line 3197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, "/query-"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/season-"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 3199
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3201
    :goto_0
    invoke-direct {p0, p1, p4}, Lcom/gunes/tv/SubtitleManager;->executeOpenSubtitlesRestRequest(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 3203
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "searchOpenSubtitlesRestByQuery error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SubtitleManager"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3204
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final searchOpenSubtitlesV1(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p3

    const-string v1, "https://api.opensubtitles.com/api/v1/subtitles?"

    .line 3032
    :try_start_0
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 4524
    new-instance v3, Lcom/gunes/tv/SubtitleManager$searchOpenSubtitlesV1$$inlined$sortedBy$1;

    invoke-direct {v3}, Lcom/gunes/tv/SubtitleManager$searchOpenSubtitlesV1$$inlined$sortedBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .line 3034
    const-string v2, "&"

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v9, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda28;

    invoke-direct {v9}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda28;-><init>()V

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 3037
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    const/4 v5, 0x0

    if-ge v3, v4, :cond_6

    add-int/lit8 v3, v3, 0x1

    .line 3043
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    const-string v4, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/net/HttpURLConnection;

    .line 3044
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 3045
    const-string v4, "GET"

    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 3046
    const-string v4, "Api-Key"

    move-object/from16 v6, p2

    invoke-virtual {v1, v4, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3047
    const-string v4, "Content-Type"

    const-string v7, "application/json"

    invoke-virtual {v1, v4, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3048
    const-string v4, "User-Agent"

    const-string v7, "GunesTV"

    invoke-virtual {v1, v4, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 3050
    const-string v4, "Authorization"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Bearer "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v4, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/16 v4, 0x1f40

    .line 3052
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x2710

    .line 3053
    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 3055
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v7, 0x12d

    .line 3056
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0x12e

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0x12f

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0x133

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x134

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v7, v8, v9, v10, v11}, [Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v7, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 3057
    const-string v4, "Location"

    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3058
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 3059
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_5

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_2

    .line 3060
    :cond_1
    const-string v1, "http://"

    const/4 v7, 0x2

    invoke-static {v4, v1, v2, v7, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "https://"

    invoke-static {v4, v1, v2, v7, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 3062
    :cond_2
    const-string v1, "/"

    invoke-static {v4, v1, v2, v7, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 3063
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://api.opensubtitles.com"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_0

    .line 3065
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://api.opensubtitles.com/api/v1/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_0

    :cond_4
    :goto_1
    move-object v1, v4

    goto/16 :goto_0

    :cond_5
    :goto_2
    move-object v5, v1

    :cond_6
    if-eqz v5, :cond_c

    .line 3074
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v3, 0xc8

    if-ne v1, v3, :cond_c

    .line 3075
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 3076
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v4, Ljava/io/Reader;

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v3, Ljava/io/Reader;

    invoke-static {v3}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v3

    .line 3077
    const-class v4, Lcom/gunes/tv/SubtitleManager$OsSearchResponse;

    .line 3075
    invoke-virtual {v1, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/SubtitleManager$OsSearchResponse;

    .line 3079
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 3080
    invoke-virtual {v1}, Lcom/gunes/tv/SubtitleManager$OsSearchResponse;->getData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_b

    check-cast v1, Ljava/lang/Iterable;

    .line 4525
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/SubtitleManager$OsData;

    .line 3081
    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$OsData;->getAttributes()Lcom/gunes/tv/SubtitleManager$OsAttributes;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/SubtitleManager$OsAttributes;->getFiles()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gunes/tv/SubtitleManager$OsFile;

    if-eqz v5, :cond_7

    .line 3082
    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$OsData;->getAttributes()Lcom/gunes/tv/SubtitleManager$OsAttributes;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SubtitleManager$OsAttributes;->getFps()Ljava/lang/Float;

    move-result-object v13

    .line 3083
    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$OsData;->getAttributes()Lcom/gunes/tv/SubtitleManager$OsAttributes;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SubtitleManager$OsAttributes;->getHashMatch()Ljava/lang/Boolean;

    move-result-object v6

    if-eqz v6, :cond_8

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    move v14, v6

    goto :goto_4

    :cond_8
    move v14, v2

    .line 3085
    :goto_4
    new-instance v7, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    .line 3086
    invoke-virtual {v5}, Lcom/gunes/tv/SubtitleManager$OsFile;->getFileId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    .line 3087
    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$OsData;->getAttributes()Lcom/gunes/tv/SubtitleManager$OsAttributes;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SubtitleManager$OsAttributes;->getReleaseName()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_9

    invoke-virtual {v5}, Lcom/gunes/tv/SubtitleManager$OsFile;->getFileName()Ljava/lang/String;

    move-result-object v6

    :cond_9
    move-object v9, v6

    .line 3088
    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$OsData;->getAttributes()Lcom/gunes/tv/SubtitleManager$OsAttributes;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$OsAttributes;->getLanguage()Ljava/lang/String;

    move-result-object v10

    .line 3089
    const-string v11, ""

    if-eqz v0, :cond_a

    .line 3090
    const-string v4, "OpenSubtitles (VIP)"

    goto :goto_5

    :cond_a
    const-string v4, "OpenSubtitles"

    :goto_5
    move-object v12, v4

    const/16 v16, 0x80

    const/16 v17, 0x0

    const/4 v15, 0x0

    .line 3085
    invoke-direct/range {v7 .. v17}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;ZIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 3084
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_b
    return-object v3

    .line 3099
    :cond_c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 3102
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "searchOpenSubtitlesV1 error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SubtitleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3103
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static final searchOpenSubtitlesV1$lambda$1(Ljava/util/Map$Entry;)Ljava/lang/CharSequence;
    .locals 2

    const-string v0, "<destruct>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 3035
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private final searchVdrkSubtitles(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 3113
    const-string v3, ""

    const-string v4, "/"

    .line 0
    const-string v5, "https://sub.vdrk.site/v1/tv/"

    const-string v6, "https://sub.vdrk.site/v1/movie/"

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    .line 3115
    :try_start_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 3117
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3119
    :goto_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 3120
    const-string v1, "GET"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 3121
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 3122
    const-string v1, "Referer"

    const-string v2, "https://zstream.mov/"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x1b58

    .line 3123
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x1f40

    .line 3124
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 3126
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_a

    .line 3127
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v2, Ljava/io/Reader;

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    .line 3128
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 3129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 3130
    move-object/from16 v4, p4

    check-cast v4, Ljava/lang/CharSequence;

    const-string v2, ","

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 4527
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 4528
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 4529
    check-cast v5, Ljava/lang/String;

    .line 3130
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "ROOT"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "toLowerCase(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4529
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 4530
    :cond_1
    check-cast v4, Ljava/util/List;

    .line 3132
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v2, :cond_9

    .line 3133
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_2

    goto/16 :goto_6

    .line 3134
    :cond_2
    const-string v7, "file"

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 3135
    const-string v7, "label"

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3136
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v12

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_8

    .line 3139
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    const-string/jumbo v8, "turk"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    invoke-static {v7, v8, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v8, "tr"

    if-nez v7, :cond_5

    :try_start_1
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    const-string/jumbo v10, "t\u00fcrk"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v7, v10, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-static {v6, v8, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_3

    .line 3140
    :cond_3
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    const-string v10, "eng"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v7, v10, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v10, "en"

    if-nez v7, :cond_4

    :try_start_2
    invoke-static {v6, v10, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_5

    :cond_4
    move-object v11, v10

    goto :goto_4

    :cond_5
    :goto_3
    move-object v11, v8

    .line 3143
    :goto_4
    move-object v7, v4

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "all"

    invoke-interface {v4, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-interface {v4, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    goto :goto_6

    .line 3147
    :cond_6
    new-instance v8, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    .line 3148
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "vdrk_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 3149
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "VDRK - "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :cond_7
    const-string v6, "VDRK Altyaz\u0131"

    :goto_5
    move-object v10, v6

    .line 3152
    const-string v13, "VDRK (TMDb)"

    const/16 v17, 0x80

    const/16 v18, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    .line 3147
    invoke-direct/range {v8 .. v18}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;ZIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 3146
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    :cond_9
    return-object v0

    .line 3160
    :cond_a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 3163
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "searchVdrkSubtitles error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SubtitleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3164
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic setAvailableExternalSubtitles$default(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/util/Map;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 621
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    .line 619
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->setAvailableExternalSubtitles(Ljava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method private final setSubtitleEnabledPreference(Z)V
    .locals 3

    .line 454
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    const-string/jumbo v1, "subtitle_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 455
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 456
    const-string/jumbo v1, "sub_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 457
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final showAiSubtitleStudioDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p0

    .line 4082
    new-instance v9, Landroid/widget/ScrollView;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v9, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 4083
    invoke-virtual {v9, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 4085
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4086
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x16

    .line 4087
    invoke-direct {v1, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-direct {v1, v5}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v6

    invoke-direct {v1, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    invoke-direct {v1, v5}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4088
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 4090
    move-object v3, v2

    check-cast v3, Landroid/view/View;

    invoke-virtual {v9, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 4092
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v3

    invoke-direct {v1, v3}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result v3

    const/16 v4, 0xb9

    .line 4093
    invoke-static {v3, v4}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v4

    .line 4096
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4097
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0xe

    .line 4098
    invoke-direct {v1, v7}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v8

    const/16 v10, 0xc

    invoke-direct {v1, v10}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v11

    invoke-direct {v1, v7}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v7

    invoke-direct {v1, v10}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v12

    invoke-virtual {v6, v8, v11, v7, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4099
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v8, 0x0

    .line 4100
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 4101
    invoke-direct {v1, v10}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 4102
    sget-object v11, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 4103
    invoke-direct {v1, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v5

    invoke-direct {v1}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v11

    const/16 v12, 0x8c

    invoke-static {v11, v12}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v11

    invoke-virtual {v7, v5, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 4099
    check-cast v7, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4106
    new-instance v5, Landroid/widget/TextView;

    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4107
    iget-object v7, v1, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->getCurrentStatus()Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    move-result-object v7

    .line 4108
    invoke-virtual {v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 4109
    invoke-virtual {v7}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->getSummaryText()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    goto :goto_0

    .line 4111
    :cond_0
    const-string/jumbo v7, "\ud83d\udca1 \u00d6nden Okuma (Look-Ahead): Filmin sesini ileriden \u00e7\u00f6z\u00fcp \u00e7evirir; konu\u015fma ba\u015flad\u0131\u011f\u0131 salisede s\u0131f\u0131r gecikmeli altyaz\u0131 g\u00f6sterir."

    check-cast v7, Ljava/lang/CharSequence;

    .line 4108
    :goto_0
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41500000    # 13.0f

    .line 4113
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4114
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4116
    check-cast v5, Landroid/view/View;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4117
    check-cast v6, Landroid/view/View;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4130
    sget-object v5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {v5}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTARGET_LANGUAGES()Ljava/util/List;

    move-result-object v11

    .line 4131
    sget-object v5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 4132
    const-string/jumbo v6, "\ud83c\udf10 Hangi Dile \u00c7evrilsin? (Hedef Altyaz\u0131 Dili)"

    invoke-static {v2, v1, v6}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$addFieldHeader(Landroid/widget/LinearLayout;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    .line 4133
    new-instance v12, Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v12, v6}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 4134
    move-object v6, v11

    check-cast v6, Ljava/lang/Iterable;

    .line 4574
    new-instance v13, Ljava/util/ArrayList;

    const/16 v14, 0xa

    invoke-static {v6, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v13, v15}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v13, Ljava/util/Collection;

    .line 4575
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 4576
    check-cast v15, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 4134
    invoke-virtual {v15}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getDisplayLabel()Ljava/lang/String;

    move-result-object v15

    .line 4576
    invoke-interface {v13, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 4577
    :cond_1
    check-cast v13, Ljava/util/List;

    .line 4134
    invoke-direct {v1, v13}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v6

    check-cast v6, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v12, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4579
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v13, v8

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 4580
    check-cast v15, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 4135
    invoke-virtual {v15}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v13, v13, 0x1

    const/16 v10, 0xc

    goto :goto_2

    :cond_3
    const/4 v13, -0x1

    :goto_3
    invoke-static {v13, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-virtual {v12, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4137
    invoke-direct {v1, v12}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 4138
    move-object v5, v12

    check-cast v5, Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4141
    invoke-static {}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v13

    .line 4142
    sget-object v5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getDisplayMode(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    move-result-object v5

    .line 4143
    const-string/jumbo v6, "\ud83c\udf0d \u00c7ift Dil G\u00f6r\u00fcn\u00fcm\u00fc"

    invoke-static {v2, v1, v6}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$addFieldHeader(Landroid/widget/LinearLayout;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    .line 4144
    new-instance v15, Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v15, v6}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 4145
    move-object v6, v13

    check-cast v6, Ljava/lang/Iterable;

    .line 4585
    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v6, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v10, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .line 4586
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 4587
    check-cast v7, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 4145
    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getTitle()Ljava/lang/String;

    move-result-object v7

    .line 4587
    invoke-interface {v10, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 4588
    :cond_4
    check-cast v10, Ljava/util/List;

    .line 4145
    invoke-direct {v1, v10}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v6

    check-cast v6, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v15, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4146
    invoke-interface {v13, v5}, Lkotlin/enums/EnumEntries;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-virtual {v15, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4148
    invoke-direct {v1, v15}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 4149
    move-object v5, v15

    check-cast v5, Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4152
    sget-object v5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {v5}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getSOURCE_LANGUAGES()Ljava/util/List;

    move-result-object v10

    .line 4153
    sget-object v5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getSourceLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 4154
    const-string/jumbo v6, "\ud83c\udf99\ufe0f Filmde Konu\u015fulan Dil"

    invoke-static {v2, v1, v6}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$addFieldHeader(Landroid/widget/LinearLayout;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    move-object/from16 v19, v9

    .line 4155
    new-instance v9, Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v9, v6}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 4156
    move-object v6, v10

    check-cast v6, Ljava/lang/Iterable;

    .line 4589
    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v6, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 4590
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 4591
    check-cast v6, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 4156
    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getDisplayLabel()Ljava/lang/String;

    move-result-object v6

    .line 4591
    invoke-interface {v7, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 4592
    :cond_5
    check-cast v7, Ljava/util/List;

    .line 4156
    invoke-direct {v1, v7}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v0

    check-cast v0, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v9, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4594
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v6, v8

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 4595
    check-cast v7, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 4157
    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_7

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_7
    const/4 v6, -0x1

    :goto_7
    invoke-static {v6, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4159
    invoke-direct {v1, v9}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 4160
    move-object v0, v9

    check-cast v0, Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4163
    invoke-static {}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    .line 4164
    sget-object v5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getProvider(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object v7

    .line 4165
    const-string/jumbo v5, "\ud83e\udd16 Yapay Zeka Motoru"

    invoke-static {v2, v1, v5}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$addFieldHeader(Landroid/widget/LinearLayout;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    .line 4166
    new-instance v5, Landroid/widget/Spinner;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 4167
    move-object v6, v0

    check-cast v6, Ljava/lang/Iterable;

    .line 4600
    new-instance v8, Ljava/util/ArrayList;

    move-object/from16 v20, v9

    invoke-static {v6, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .line 4601
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 4602
    check-cast v9, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    .line 4167
    invoke-virtual {v9}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->getTitle()Ljava/lang/String;

    move-result-object v9

    .line 4602
    invoke-interface {v8, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 4603
    :cond_8
    check-cast v8, Ljava/util/List;

    .line 4167
    invoke-direct {v1, v8}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v6

    check-cast v6, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v5, v6}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4168
    invoke-interface {v0, v7}, Lkotlin/enums/EnumEntries;->indexOf(Ljava/lang/Object;)I

    move-result v6

    const/4 v8, 0x0

    invoke-static {v6, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4170
    invoke-direct {v1, v5}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 4171
    move-object v6, v5

    check-cast v6, Landroid/view/View;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v6, v0

    .line 4173
    new-instance v0, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v8, 0x41400000    # 12.0f

    .line 4174
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4175
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x2

    .line 4176
    invoke-direct {v1, v4}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v9

    const/4 v8, 0x6

    invoke-direct {v1, v8}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    invoke-direct {v1, v4}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v8

    const/4 v4, 0x0

    invoke-virtual {v0, v9, v14, v8, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 4177
    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->getDescription()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4179
    move-object v4, v0

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4182
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v4, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 4183
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4185
    move-object v8, v4

    check-cast v8, Landroid/view/View;

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v9, v10

    .line 4187
    invoke-static {}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v10

    .line 4188
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v8, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v2, v8}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiModel(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    move-result-object v2

    .line 4189
    new-instance v8, Landroid/widget/TextView;

    iget-object v14, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v8, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4190
    const-string/jumbo v14, "\u2728 Gemini Modeli"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, 0x0

    move-object/from16 v21, v0

    const/4 v0, 0x1

    .line 4191
    invoke-virtual {v8, v14, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v0, 0x41500000    # 13.0f

    .line 4192
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4193
    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v0, 0xc

    .line 4194
    invoke-direct {v1, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    move-object/from16 v22, v5

    const/4 v0, 0x6

    invoke-direct {v1, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v5

    const/4 v0, 0x0

    invoke-virtual {v8, v0, v14, v0, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 4196
    new-instance v5, Landroid/widget/Spinner;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v5, v0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 4197
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    .line 4604
    new-instance v14, Ljava/util/ArrayList;

    move-object/from16 v23, v6

    move-object/from16 v24, v7

    const/16 v6, 0xa

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v14, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v14, Ljava/util/Collection;

    .line 4605
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 4606
    check-cast v6, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    .line 4197
    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->getLabel()Ljava/lang/String;

    move-result-object v6

    .line 4606
    invoke-interface {v14, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 4607
    :cond_9
    check-cast v14, Ljava/util/List;

    .line 4197
    invoke-direct {v1, v14}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v0

    check-cast v0, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v5, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4198
    invoke-interface {v10, v2}, Lkotlin/enums/EnumEntries;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 4200
    invoke-direct {v1, v5}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 4202
    new-instance v6, Landroid/widget/TextView;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4203
    const-string/jumbo v0, "\ud83d\udd11 API Anahtar\u0131 (Cihazda AES-GCM \u015eifreli Saklan\u0131r)"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 4204
    invoke-virtual {v6, v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v0, 0x41500000    # 13.0f

    .line 4205
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4206
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v0, 0xc

    .line 4207
    invoke-direct {v1, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v0, v7, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v0, v6

    .line 4209
    new-instance v6, Landroid/widget/EditText;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v6, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x91

    .line 4210
    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 4211
    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    const/4 v2, 0x1

    .line 4212
    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 4214
    invoke-static {v1, v6, v7, v3, v2}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V

    .line 4216
    new-instance v14, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v14}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 4217
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 4218
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4219
    const-string v3, "#10B981"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x4

    .line 4220
    invoke-direct {v1, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v7

    move-object/from16 v16, v0

    const/4 v0, 0x6

    invoke-direct {v1, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-direct {v1, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    move-object/from16 v18, v5

    const/4 v5, 0x0

    invoke-virtual {v2, v7, v0, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v0, 0x8

    .line 4221
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4224
    new-instance v0, Landroid/widget/Button;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 4225
    const-string/jumbo v3, "\ud83d\udcf1 Telefondan Wi-Fi ile Kolay Anahtar G\u00f6nder"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 4226
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v7, -0x1

    invoke-direct {v3, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xa

    .line 4230
    invoke-direct {v1, v5}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4229
    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    .line 4226
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4232
    new-instance v3, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda0;

    invoke-direct {v3, v14, v0, v2}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/Button;Landroid/widget/TextView;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v3, 0x1

    const/4 v5, 0x0

    .line 4247
    invoke-direct {v1, v0, v5, v3}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    .line 4249
    move-object v3, v8

    check-cast v3, Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4250
    move-object/from16 v5, v18

    check-cast v5, Landroid/view/View;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4251
    move-object/from16 v3, v16

    check-cast v3, Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4252
    move-object v3, v6

    check-cast v3, Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4253
    check-cast v0, Landroid/view/View;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4254
    check-cast v2, Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v5, v1

    move-object v1, v4

    move-object v2, v8

    move-object/from16 v4, v16

    move-object/from16 v3, v18

    move-object/from16 v0, v21

    move-object/from16 v7, v24

    .line 4283
    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$syncProviderFields(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Spinner;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    .line 4284
    new-instance v3, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;

    move-object/from16 v7, p0

    move-object v4, v2

    move-object v8, v6

    move-object/from16 v17, v9

    move-object/from16 v6, v16

    move-object/from16 v5, v18

    move-object/from16 v9, v22

    move-object v2, v0

    move-object v0, v3

    move-object v3, v1

    move-object/from16 v1, v23

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;-><init>(Lkotlin/enums/EnumEntries;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Spinner;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)V

    move-object v6, v1

    move-object v1, v7

    move-object v3, v0

    check-cast v3, Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v9, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 4291
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;

    invoke-direct {v0, v1, v6, v9, v8}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;)V

    .line 4306
    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {v2, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->addApiKeyListener(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;)V

    .line 4346
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4347
    const-string/jumbo v3, "\ud83e\udd16 Yapay Zeka (AI) Sesli Altyaz\u0131 St\u00fcdyosu"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 4348
    move-object/from16 v3, v19

    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 4349
    const-string/jumbo v3, "\u25b6\ufe0f Kaydet & Ba\u015flat"

    check-cast v3, Ljava/lang/CharSequence;

    move-object v4, v0

    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda22;

    move-object/from16 v16, v4

    move-object v7, v9

    move-object v4, v13

    move-object v5, v15

    move-object/from16 v9, v20

    move-object v15, v2

    move-object v13, v3

    move-object v2, v11

    move-object v3, v12

    move-object/from16 v11, v18

    move-object v12, v8

    move-object/from16 v8, v17

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda22;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;)V

    move-object/from16 v22, v7

    invoke-virtual {v15, v13, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v13

    .line 4362
    const-string v0, "Sadece Kaydet"

    move-object v15, v0

    check-cast v15, Ljava/lang/CharSequence;

    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda33;

    move-object/from16 v1, p0

    move-object v8, v4

    move-object v9, v5

    move-object/from16 v7, v20

    move-object v4, v2

    move-object v5, v3

    move-object v2, v6

    move-object/from16 v6, v17

    move-object/from16 v3, v22

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda33;-><init>(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;)V

    invoke-virtual {v13, v15, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4370
    iget-object v2, v1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->subtitle_btn_back:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda44;

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    invoke-direct {v3, v1, v4, v5, v6}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda44;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4373
    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda55;

    move-object/from16 v4, v16

    invoke-direct {v2, v4, v14}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda55;-><init>(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4378
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 4380
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 4381
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v25, v1

    move-object v1, v0

    move-object/from16 v0, v25

    .line 4382
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    return-void
.end method

.method private static final showAiSubtitleStudioDialog$addFieldHeader(Landroid/widget/LinearLayout;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V
    .locals 2

    .line 4120
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4121
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    const/4 v1, 0x1

    .line 4122
    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 p2, 0x41580000    # 13.5f

    .line 4123
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4124
    invoke-direct {p1}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p2, 0xe

    .line 4125
    invoke-direct {p1, p2}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p2

    const/4 v1, 0x6

    invoke-direct {p1, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 4120
    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic showAiSubtitleStudioDialog$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    move-object p2, v0

    .line 4077
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final showAiSubtitleStudioDialog$lambda$16$1(Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/Button;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 3

    .line 4233
    iget-object p3, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez p3, :cond_2

    .line 4234
    new-instance p3, Lcom/gunes/tv/WifiTransferManager;

    invoke-virtual {p1}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, v0}, Lcom/gunes/tv/WifiTransferManager;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 4235
    invoke-static {p3, v2, v0, v1}, Lcom/gunes/tv/WifiTransferManager;->startReceiverMode$default(Lcom/gunes/tv/WifiTransferManager;IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4236
    iput-object p3, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 4237
    invoke-virtual {p3}, Lcom/gunes/tv/WifiTransferManager;->getLocalIpAddress()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "192.168.x.x"

    .line 4238
    :cond_0
    invoke-virtual {p3}, Lcom/gunes/tv/WifiTransferManager;->getPairingCode()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83c\udf10 Telefon taray\u0131c\u0131s\u0131ndan http://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":8888 adresine girip \'\ud83e\udd16 AI Anahtar\' sekmesinden yap\u0131\u015ft\u0131r\u0131n! (Kod: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4239
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4240
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u2705 Wi-Fi Al\u0131c\u0131 A\u00e7\u0131k (http://"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":8888)"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 4242
    :cond_1
    invoke-virtual {p1}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Wi-Fi sunucusu ba\u015flat\u0131lamad\u0131."

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    return-void
.end method

.method private static final showAiSubtitleStudioDialog$lambda$17(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V
    .locals 7

    const-string/jumbo v0, "updatedProvider"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4292
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda48;

    move-object v5, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object v4, p4

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda48;-><init>(Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)V

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final showAiSubtitleStudioDialog$lambda$17$0(Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)V
    .locals 0

    .line 4293
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p0, p1}, Lkotlin/enums/EnumEntries;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    if-ne p0, p2, :cond_2

    .line 4295
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    if-ne p2, p0, :cond_0

    .line 4296
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p1, p3, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 4298
    :cond_0
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p1, p3, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGroqApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 4300
    :goto_0
    check-cast p0, Ljava/lang/CharSequence;

    if-eqz p0, :cond_2

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    .line 4301
    :cond_1
    invoke-virtual {p4, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private static final showAiSubtitleStudioDialog$lambda$18(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1

    move-object v0, p10

    move-object p10, p0

    move-object p0, p5

    move-object p5, p8

    move-object p8, p9

    move-object p9, v0

    move-object v0, p2

    move-object p2, p1

    move-object p1, p6

    move-object p6, p3

    move-object p3, v0

    move-object v0, p7

    move-object p7, p4

    move-object p4, v0

    .line 4350
    invoke-static/range {p0 .. p11}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$persistSelections(Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 4351
    iget-object p0, p10, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->start()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 4352
    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p0

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 4353
    invoke-virtual {p7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p6, p1}, Lkotlin/enums/EnumEntries;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 4355
    iget-object p2, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 4356
    invoke-virtual {p0}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getFlag()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getShortBadge()Ljava/lang/String;

    move-result-object p1

    new-instance p4, Ljava/lang/StringBuilder;

    const-string/jumbo p5, "\ud83e\udd16 AI Altyaz\u0131 ba\u015flat\u0131ld\u0131: "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ("

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 p1, 0x0

    .line 4354
    invoke-static {p2, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 4358
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private static final showAiSubtitleStudioDialog$lambda$19(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1

    move-object v0, p10

    move-object p10, p0

    move-object p0, p1

    move-object p1, p2

    move-object p2, p3

    move-object p3, p4

    move-object p4, p5

    move-object p5, p6

    move-object p6, p7

    move-object p7, p8

    move-object p8, p9

    move-object p9, v0

    .line 4363
    invoke-static/range {p0 .. p11}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog$persistSelections(Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 4364
    iget-object p0, p10, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 4365
    iget-object p0, p10, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->start()Z

    .line 4367
    :cond_0
    iget-object p0, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    const-string/jumbo p1, "\u2705 AI Altyaz\u0131 ayarlar\u0131 kaydedildi"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method

.method private static final showAiSubtitleStudioDialog$lambda$20(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 4371
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final showAiSubtitleStudioDialog$lambda$21(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/DialogInterface;)V
    .locals 0

    .line 4374
    sget-object p2, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {p2, p0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->removeApiKeyListener(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;)V

    .line 4375
    iget-object p0, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/WifiTransferManager;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/WifiTransferManager;->stopAll()V

    :cond_0
    const/4 p0, 0x0

    .line 4376
    iput-object p0, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    return-void
.end method

.method private static final showAiSubtitleStudioDialog$persistSelections(Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;",
            ">;",
            "Landroid/widget/Spinner;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;",
            ">;",
            "Landroid/widget/Spinner;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;",
            ">;",
            "Landroid/widget/Spinner;",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;",
            ">;",
            "Landroid/widget/Spinner;",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;",
            ">;",
            "Landroid/widget/Spinner;",
            "Lcom/gunes/tv/SubtitleManager;",
            "Landroid/widget/EditText;",
            ")Z"
        }
    .end annotation

    .line 4309
    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p0, p1}, Lkotlin/enums/EnumEntries;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    .line 4310
    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 4311
    invoke-virtual {p5}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    .line 4312
    invoke-virtual {p7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p3

    invoke-interface {p6, p3}, Lkotlin/enums/EnumEntries;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 4313
    invoke-virtual {p9}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p4

    invoke-interface {p8, p4}, Lkotlin/enums/EnumEntries;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    .line 4315
    sget-object p5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p6, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p5, p6, p0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->setProvider(Landroid/content/Context;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    .line 4316
    sget-object p5, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p6, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p6, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->setTargetLanguage(Landroid/content/Context;Ljava/lang/String;)V

    .line 4317
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p5, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getCode()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p5, p2}, Lcom/gunes/tv/AiSubtitleSettingsManager;->setSourceLanguage(Landroid/content/Context;Ljava/lang/String;)V

    .line 4318
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p2, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2, p3}, Lcom/gunes/tv/AiSubtitleSettingsManager;->setDisplayMode(Landroid/content/Context;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)V

    .line 4319
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p2, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2, p4}, Lcom/gunes/tv/AiSubtitleSettingsManager;->setGeminiModel(Landroid/content/Context;Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;)V

    .line 4321
    invoke-virtual {p11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 4322
    :cond_1
    sget-object p2, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    const/4 p3, 0x0

    const/4 p4, 0x1

    if-ne p0, p2, :cond_2

    .line 4323
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p2, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0, p2, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->saveGeminiApiKey(Landroid/content/Context;Ljava/lang/String;)V

    .line 4324
    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-nez p0, :cond_3

    .line 4326
    iget-object p0, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 4327
    const-string p1, "L\u00fctfen Gemini API anahtar\u0131n\u0131z\u0131 girin veya \'\ud83c\udd93 \u00dccretsiz Yerle\u015fik AI\' motorunu se\u00e7in."

    check-cast p1, Ljava/lang/CharSequence;

    .line 4325
    invoke-static {p0, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 4329
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return p3

    .line 4332
    :cond_2
    sget-object p2, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    if-ne p0, p2, :cond_3

    .line 4333
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p2, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0, p2, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->saveGroqApiKey(Landroid/content/Context;Ljava/lang/String;)V

    .line 4334
    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-nez p0, :cond_3

    .line 4336
    iget-object p0, p10, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 4337
    const-string p1, "L\u00fctfen Groq API anahtar\u0131n\u0131z\u0131 girin veya \'\ud83c\udd93 \u00dccretsiz Yerle\u015fik AI\' motorunu se\u00e7in."

    check-cast p1, Ljava/lang/CharSequence;

    .line 4335
    invoke-static {p0, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 4339
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return p3

    :cond_3
    return p4
.end method

.method private static final showAiSubtitleStudioDialog$syncProviderFields(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Spinner;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V
    .locals 3

    .line 4257
    invoke-virtual {p7}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->getDescription()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4258
    sget-object p0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$3:[I

    invoke-virtual {p7}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->ordinal()I

    move-result p7

    aget p0, p0, p7

    const/4 p7, 0x1

    const/16 v0, 0x8

    if-eq p0, p7, :cond_4

    const/4 p7, 0x2

    const-string v1, ""

    const/4 v2, 0x0

    if-eq p0, p7, :cond_2

    const/4 p7, 0x3

    if-ne p0, p7, :cond_1

    .line 4272
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4273
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4274
    invoke-virtual {p3, v0}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 4275
    const-string/jumbo p0, "\ud83d\udd11 Groq Cloud API Anahtar\u0131 (\u00dccretsiz: console.groq.com/keys)"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p4, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4276
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p1, p5, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGroqApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p0

    .line 4277
    :goto_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p6, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4278
    const-string p0, "gsk_... anahtar\u0131n\u0131z\u0131 buraya yap\u0131\u015ft\u0131r\u0131n"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p6, p0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-void

    .line 4258
    :cond_1
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 4263
    :cond_2
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4264
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4265
    invoke-virtual {p3, v2}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 4266
    const-string/jumbo p0, "\ud83d\udd11 Google Gemini API Anahtar\u0131 (\u00dccretsiz: aistudio.google.com/apikey)"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p4, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4267
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object p1, p5, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, p0

    .line 4268
    :goto_1
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p6, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4269
    const-string p0, "AIzaSy... anahtar\u0131n\u0131z\u0131 buraya yap\u0131\u015ft\u0131r\u0131n"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p6, p0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-void

    .line 4260
    :cond_4
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public static synthetic showCustomSubtitleDialog$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    move-object p2, v0

    .line 1071
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showCustomSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private final showCustomSubtitleDialogLegacy(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 1476
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object v1

    const-string v2, "getCurrentTracks(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1477
    invoke-virtual {v1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    const-string v2, "getGroups(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 4476
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 4477
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Landroidx/media3/common/Tracks$Group;

    .line 1477
    invoke-virtual {v4}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_0

    invoke-virtual {v4}, Landroidx/media3/common/Tracks$Group;->isSupported()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 4477
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4478
    :cond_1
    move-object v1, v2

    check-cast v1, Ljava/util/List;

    .line 1478
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 1480
    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->common_off:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1481
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .line 4480
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v5, 0x0

    move v6, v5

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v8, v6, 0x1

    if-gez v6, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_2
    check-cast v7, Landroidx/media3/common/Tracks$Group;

    .line 1482
    invoke-virtual {v7}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v7

    const-string v9, "getFormat(...)"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1483
    invoke-direct {p0, v7, v6}, Lcom/gunes/tv/SubtitleManager;->subtitleTrackLabel(Landroidx/media3/common/Format;I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v6, v8

    goto :goto_1

    .line 1486
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 1487
    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v7, Lcom/gunes/tv/R$string;->subtitle_action_open_local:I

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1489
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    .line 1490
    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v8, Lcom/gunes/tv/R$string;->subtitle_action_search_online:I

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1492
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    .line 1493
    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v9, Lcom/gunes/tv/R$string;->subtitle_action_settings:I

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1495
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v4, v8}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1496
    sget v8, Lcom/gunes/tv/R$string;->dialog_subtitle_selection_title:I

    invoke-virtual {v4, v8}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v8

    .line 1497
    check-cast v2, Ljava/util/Collection;

    .line 4483
    new-array v4, v5, [Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, [Ljava/lang/CharSequence;

    .line 1497
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda53;

    move-object v2, p0

    move-object v4, p2

    move v5, v6

    move-object v6, p1

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda53;-><init>(Ljava/util/List;Lcom/gunes/tv/SubtitleManager;ILkotlin/jvm/functions/Function0;ILjava/lang/String;I)V

    move-object v1, v0

    invoke-virtual {v8, v9, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1507
    sget v2, Lcom/gunes/tv/R$string;->common_close:I

    new-instance v3, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda54;

    invoke-direct {v3}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda54;-><init>()V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1508
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 1510
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    const/4 v2, -0x2

    .line 1512
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 1513
    :cond_4
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    const/16 v5, 0xa

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    .line 1514
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    return-void
.end method

.method static synthetic showCustomSubtitleDialogLegacy$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    .line 1475
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showCustomSubtitleDialogLegacy(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final showCustomSubtitleDialogLegacy$lambda$2(Ljava/util/List;Lcom/gunes/tv/SubtitleManager;ILkotlin/jvm/functions/Function0;ILjava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 1498
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p7

    if-nez p8, :cond_0

    .line 1500
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager;->disableSubtitles()V

    return-void

    :cond_0
    if-gt p8, p7, :cond_1

    add-int/lit8 p8, p8, -0x1

    .line 1501
    invoke-interface {p0, p8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/media3/common/Tracks$Group;

    invoke-virtual {p0}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object p0

    const-string p2, "getMediaTrackGroup(...)"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, 0x2

    const/4 p3, 0x0

    const/4 p4, 0x0

    invoke-static {p1, p0, p4, p2, p3}, Lcom/gunes/tv/SubtitleManager;->enableSubtitle$default(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/TrackGroup;IILjava/lang/Object;)V

    return-void

    :cond_1
    if-ne p8, p2, :cond_2

    .line 1502
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    :cond_2
    if-ne p8, p4, :cond_3

    .line 1503
    iget-object p0, p1, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    invoke-virtual {p1, p5, p0}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V

    return-void

    :cond_3
    if-ne p8, p6, :cond_4

    .line 1504
    invoke-direct {p1}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialog()V

    :cond_4
    return-void
.end method

.method private static final showCustomSubtitleDialogLegacy$lambda$3(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1507
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private final showLanguageSelectorDialog(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 3500
    const-string/jumbo v6, "ru"

    const-string v7, "ar"

    const-string/jumbo v0, "tr"

    const-string v1, "en"

    const-string v2, "de"

    const-string v3, "fr"

    const-string v4, "es"

    const-string v5, "it"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 4538
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    .line 4539
    aget-object v5, v0, v4

    .line 3501
    invoke-direct {p0, v5}, Lcom/gunes/tv/SubtitleManager;->subtitleLanguageOptionLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 4540
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 4541
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 4538
    check-cast v1, Ljava/util/Collection;

    .line 4543
    new-array v2, v3, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 3501
    check-cast v1, [Ljava/lang/String;

    .line 3502
    array-length v2, v1

    new-array v4, v2, [Z

    :goto_1
    if-ge v3, v2, :cond_1

    .line 3503
    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, ","

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v5

    aget-object v6, v0, v3

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    aput-boolean v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 3506
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {p1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3507
    sget v2, Lcom/gunes/tv/R$string;->dialog_search_languages_title:I

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3508
    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda65;

    invoke-direct {v2, v4}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda65;-><init>([Z)V

    invoke-virtual {p1, v1, v4, v2}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3511
    sget v1, Lcom/gunes/tv/R$string;->common_ok:I

    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda66;

    invoke-direct {v2, v0, p2, v4}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda66;-><init>([Ljava/lang/String;Lkotlin/jvm/functions/Function1;[Z)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3515
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3516
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 3518
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 3519
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    const/4 p1, -0x1

    .line 3522
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    :cond_2
    const/4 p1, -0x2

    .line 3523
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    :cond_3
    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    .line 3524
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    return-void
.end method

.method private static final showLanguageSelectorDialog$lambda$1([ZLandroid/content/DialogInterface;IZ)V
    .locals 0

    .line 3509
    aput-boolean p3, p0, p2

    return-void
.end method

.method private static final showLanguageSelectorDialog$lambda$2([Ljava/lang/String;Lkotlin/jvm/functions/Function1;[ZLandroid/content/DialogInterface;I)V
    .locals 9

    .line 4622
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    check-cast p3, Ljava/util/Collection;

    .line 4625
    array-length p4, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v0, p4, :cond_1

    aget-object v2, p0, v0

    add-int/lit8 v3, v1, 0x1

    .line 3512
    aget-boolean v1, p2, v1

    if-eqz v1, :cond_0

    .line 4626
    invoke-interface {p3, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    move v1, v3

    goto :goto_0

    .line 4629
    :cond_1
    check-cast p3, Ljava/util/List;

    .line 4622
    move-object v0, p3

    check-cast v0, Ljava/lang/Iterable;

    .line 3512
    const-string p0, ","

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    const/16 v7, 0x3e

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v8}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 3513
    move-object p2, p0

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_2

    const-string/jumbo p0, "tr"

    :cond_2
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final showLanguageSubtitlesSubDialog(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 1415
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 1417
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    new-instance v2, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1418
    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->subtitle_subdialog_header_format:I

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {p1, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1419
    sget-object v4, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->HEADER:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    const/16 v9, 0x3c

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 1417
    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1422
    check-cast p2, Ljava/lang/Iterable;

    .line 4474
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;

    .line 1423
    new-instance v3, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1424
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 1425
    sget-object v5, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->TRACK:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1426
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->getSupportingText()Ljava/lang/String;

    move-result-object v6

    .line 1427
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->getBadgeText()Ljava/lang/String;

    move-result-object v7

    .line 1428
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->isSelected()Z

    move-result v8

    .line 1429
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object v9

    .line 1423
    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1433
    :cond_0
    new-instance p2, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;

    invoke-direct {p2, p0, v0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V

    .line 1435
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1436
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->subtitle_subdialog_title_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1437
    move-object v1, p2

    check-cast v1, Landroid/widget/ListAdapter;

    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda49;

    invoke-direct {v2, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda49;-><init>(Ljava/util/List;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1440
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v2, Lcom/gunes/tv/R$string;->subtitle_btn_back:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda50;

    move-object/from16 v4, p5

    invoke-direct {v2, p0, p3, p4, v4}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda50;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1443
    sget p3, Lcom/gunes/tv/R$string;->common_close:I

    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda51;

    invoke-direct {v1}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda51;-><init>()V

    invoke-virtual {p1, p3, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1444
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 1446
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 1447
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    .line 1448
    invoke-virtual {v2}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {p3, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast p3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p3}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 1449
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1451
    invoke-virtual {v2}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1452
    new-instance p3, Lcom/gunes/tv/SubtitleManager$showLanguageSubtitlesSubDialog$2$1;

    invoke-direct {p3, p2}, Lcom/gunes/tv/SubtitleManager$showLanguageSubtitlesSubDialog$2$1;-><init>(Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;)V

    check-cast p3, Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {p1, p3}, Landroid/widget/ListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 1463
    new-instance p3, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda52;

    invoke-direct {p3, v0, p2, p1}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda52;-><init>(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V

    invoke-virtual {p1, p3}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 1472
    invoke-static/range {v1 .. v7}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    return-void
.end method

.method static synthetic showLanguageSubtitlesSubDialog$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p7, p6, 0x4

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move-object p3, v0

    :cond_0
    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_1

    move-object p4, v0

    .line 1408
    :cond_1
    invoke-direct/range {p0 .. p5}, Lcom/gunes/tv/SubtitleManager;->showLanguageSubtitlesSubDialog(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final showLanguageSubtitlesSubDialog$lambda$1(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1438
    invoke-static {p0, p2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final showLanguageSubtitlesSubDialog$lambda$2(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1441
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final showLanguageSubtitlesSubDialog$lambda$3(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1443
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private static final showLanguageSubtitlesSubDialog$lambda$4$0(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V
    .locals 3

    .line 4616
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 4617
    check-cast v2, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1464
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    .line 1465
    invoke-virtual {p1, p0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->setSelectedPosition(I)V

    .line 1466
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->notifyDataSetChanged()V

    .line 1467
    invoke-virtual {p2, p0}, Landroid/widget/ListView;->setSelection(I)V

    .line 1468
    invoke-virtual {p2}, Landroid/widget/ListView;->requestFocus()Z

    return-void
.end method

.method public static synthetic showOnlineSubtitleSearchDialog$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    .line 2259
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$doSearchById(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V
    .locals 4

    .line 2663
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2664
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2665
    iget-object p0, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget p1, Lcom/gunes/tv/R$string;->subtitle_search_id_hint:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2668
    :cond_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 2669
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 2670
    const-string p2, "os_search_languages"

    const-string/jumbo p3, "tr"

    invoke-interface {p4, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    move-object v3, p3

    goto :goto_0

    :cond_1
    move-object v3, p2

    .line 2672
    :goto_0
    invoke-virtual {p5, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    const/16 p2, 0x8

    .line 2673
    invoke-virtual {p6, p2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 2674
    invoke-virtual {p7, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2675
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ID ("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ") ile altyaz\u0131 aran\u0131yor..."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p7, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p8, :cond_2

    if-nez v0, :cond_2

    if-eqz v2, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    move-object p2, p1

    .line 2677
    new-instance p1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda57;

    move-object p3, p5

    move-object p4, p6

    move-object p6, p7

    move-object p5, p11

    move-object p7, p0

    invoke-direct/range {p1 .. p7}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda57;-><init>(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;)V

    move-object p3, p7

    const/4 p0, 0x0

    move-object p7, p9

    move-object p9, p10

    const/4 p10, 0x0

    move-object p11, p1

    move-object p1, p2

    move-object p4, v0

    move p6, v1

    move-object p5, v2

    move-object p8, v3

    move-object p2, p0

    invoke-direct/range {p1 .. p11}, Lcom/gunes/tv/SubtitleManager;->searchOnlineSubtitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$doSearchById$lambda$30(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 11

    const-string/jumbo v0, "results"

    move-object/from16 v5, p6

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2688
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$doSearchById$1$1;

    const/4 v9, 0x0

    move-object v7, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p4

    move-object/from16 v8, p5

    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$doSearchById$1$1;-><init>(Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Ljava/util/List;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object p3, v1

    check-cast p3, Lkotlin/jvm/functions/Function2;

    const/4 p4, 0x2

    const/4 p0, 0x0

    const/4 p2, 0x0

    move-object/from16 p5, p0

    move-object p0, v0

    move-object p1, v10

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 2700
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showOnlineSubtitleSearchDialog$doSearchByName(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V
    .locals 11

    move-object/from16 v5, p7

    .line 2616
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2617
    move-object p0, v7

    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 2618
    iget-object p0, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget p1, Lcom/gunes/tv/R$string;->subtitle_search_hint:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 2621
    :cond_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    .line 2622
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    .line 2623
    const-string p3, "os_search_languages"

    const-string/jumbo v1, "tr"

    invoke-interface {p4, p3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_1

    move-object v6, v1

    goto :goto_0

    :cond_1
    move-object v6, p3

    :goto_0
    move-object/from16 v2, p5

    .line 2625
    invoke-virtual {v2, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    const/16 p3, 0x8

    move-object/from16 v3, p6

    .line 2626
    invoke-virtual {v3, p3}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 2627
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2628
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\" i\u00e7in altyaz\u0131 aran\u0131yor..."

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p8, :cond_2

    if-nez p0, :cond_2

    if-eqz p2, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    move p3, v0

    .line 2630
    new-instance v9, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda30;

    move-object/from16 v0, p11

    invoke-direct {v9, p1, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda30;-><init>(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)V

    new-instance v10, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda31;

    move-object v1, p1

    move-object/from16 v4, p12

    move-object v0, v10

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda31;-><init>(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    move-object v3, p0

    move-object v0, p1

    move-object v4, p2

    move v5, p3

    move-object/from16 v8, p10

    move-object v1, v7

    move-object v7, v6

    move-object/from16 v6, p9

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/SubtitleManager;->searchOnlineSubtitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$doSearchByName$lambda$28(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Ljava/lang/String;)Lkotlin/Unit;
    .locals 6

    const-string v0, "discoveredId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2640
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    move-object v0, p0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$1$1;

    const/4 v2, 0x0

    invoke-direct {p0, p1, p2, v2}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$1$1;-><init>(Landroid/widget/EditText;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v3, p0

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 2645
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showOnlineSubtitleSearchDialog$doSearchByName$lambda$29(Lcom/gunes/tv/SubtitleManager;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lkotlin/Unit;
    .locals 12

    const-string/jumbo v0, "results"

    move-object/from16 v5, p7

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2647
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1;

    const/4 v10, 0x0

    move-object v7, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v6, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v1 .. v10}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$doSearchByName$2$1;-><init>(Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Ljava/util/List;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object p3, v1

    check-cast p3, Lkotlin/jvm/functions/Function2;

    const/4 p0, 0x2

    const/4 p1, 0x0

    const/4 p2, 0x0

    move/from16 p4, p0

    move-object/from16 p5, p1

    move-object p0, v0

    move-object p1, v11

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 2659
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$12$0(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 2405
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "input_method"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p2, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 2406
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$27(Landroid/app/AlertDialog;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;)Lkotlin/Unit;
    .locals 1

    const-string v0, "item"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2568
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    .line 2569
    invoke-direct {p1, p3, p2}, Lcom/gunes/tv/SubtitleManager;->downloadOnlineSubtitle(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Ljava/lang/String;)V

    .line 2570
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$3$0(Landroid/widget/ScrollView;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 2291
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_2

    .line 2292
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 2293
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object p0

    instance-of v0, p0, Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    .line 2294
    :cond_1
    instance-of p0, v1, Landroid/widget/EditText;

    if-eqz p0, :cond_2

    .line 2295
    check-cast v1, Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 2296
    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V

    :cond_2
    return p2
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$31(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V
    .locals 0

    .line 2703
    invoke-static/range {p0 .. p12}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchByName(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$32(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V
    .locals 0

    .line 2704
    invoke-static/range {p0 .. p11}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchById(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$33(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x3

    if-eq p14, v0, :cond_0

    const/4 v0, 0x6

    if-eq p14, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 2708
    :cond_0
    invoke-static/range {p0 .. p12}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchByName(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$34(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p12, 0x3

    if-eq p13, p12, :cond_0

    const/4 p12, 0x6

    if-eq p13, p12, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    move-object p12, p11

    move-object p11, p10

    move-object p10, p9

    move p9, p8

    move-object p8, p7

    move-object p7, p6

    move-object p6, p5

    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 2715
    invoke-static/range {p1 .. p12}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchById(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$35(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V
    .locals 15

    .line 2721
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda64;

    move-object v3, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    invoke-direct/range {v0 .. v14}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda64;-><init>(Landroid/content/SharedPreferences;Landroid/widget/Button;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    move-object v1, v0

    move-object/from16 v0, p1

    invoke-direct {p0, v0, v1}, Lcom/gunes/tv/SubtitleManager;->showLanguageSelectorDialog(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$35$0(Landroid/content/SharedPreferences;Landroid/widget/Button;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Ljava/lang/String;)Lkotlin/Unit;
    .locals 13

    move-object/from16 v0, p14

    const-string v2, "newLangs"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2722
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "os_search_languages"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2723
    iget-object v2, p2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->subtitle_search_languages_button_format:I

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2724
    iget-object v2, p2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->toast_languages_saved_format:I

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2725
    invoke-virtual/range {p3 .. p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const-string v12, "getText(...)"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    move-object v4, p0

    move-object v1, p2

    move-object/from16 v0, p3

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move/from16 v8, p10

    move-object/from16 v9, p11

    move-object/from16 v10, p12

    move-object/from16 v11, p13

    .line 2726
    invoke-static/range {v0 .. v11}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchById(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    goto :goto_0

    .line 2727
    :cond_0
    invoke-virtual/range {p4 .. p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    move-object v4, p0

    move-object v1, p2

    move-object/from16 v11, p3

    move-object/from16 v0, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move/from16 v8, p10

    move-object/from16 v9, p11

    move-object/from16 v10, p12

    move-object/from16 v12, p13

    .line 2728
    invoke-static/range {v0 .. v12}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchByName(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    .line 2730
    :cond_1
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$36(Landroid/app/AlertDialog;ZLcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Landroid/view/View;)V
    .locals 0

    .line 2734
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    if-eqz p1, :cond_0

    .line 2736
    invoke-direct {p2}, Lcom/gunes/tv/SubtitleManager;->clearOpenSubtitlesSession()V

    .line 2737
    iget-object p0, p2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget p1, Lcom/gunes/tv/R$string;->toast_logged_out:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p5, 0x0

    invoke-static {p0, p1, p5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 2738
    invoke-virtual {p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V

    return-void

    .line 2740
    :cond_0
    invoke-direct {p2, p3}, Lcom/gunes/tv/SubtitleManager;->showOpenSubtitlesLoginDialog(Ljava/lang/String;)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$37(Landroid/widget/Button;)V
    .locals 0

    .line 2759
    invoke-virtual {p0}, Landroid/widget/Button;->requestFocus()Z

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$38(Landroid/widget/EditText;)V
    .locals 1

    .line 2764
    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    .line 2765
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$39(Landroid/widget/EditText;)V
    .locals 0

    .line 2784
    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method private static final showOnlineSubtitleSearchDialog$lambda$8$0(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 2354
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "input_method"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p2, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 2355
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private final showOpenSubtitlesLoginDialog(Ljava/lang/String;)V
    .locals 12

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 3377
    invoke-static {p0, v0, v1, v2}, Lcom/gunes/tv/SubtitleManager;->getOpenSubtitlesApiKey$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    return-void

    .line 3379
    :cond_0
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3380
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x32

    .line 3381
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3382
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "getContext(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 3385
    new-instance v4, Landroid/widget/EditText;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 3386
    invoke-virtual {v4}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v7, Lcom/gunes/tv/R$string;->subtitle_login_username_hint:I

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 3387
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    const v5, -0x333334

    .line 3388
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 3389
    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 3390
    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 3391
    new-instance v7, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda58;

    invoke-direct {v7, v4}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda58;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3399
    new-instance v7, Landroid/widget/EditText;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 3400
    invoke-virtual {v7}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v8

    sget v9, Lcom/gunes/tv/R$string;->subtitle_login_password_hint:I

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v8, 0x81

    .line 3401
    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setInputType(I)V

    .line 3402
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setTextColor(I)V

    .line 3403
    invoke-virtual {v7, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 3404
    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 3405
    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 3406
    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda59;

    invoke-direct {v1, v7}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda59;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3414
    new-instance v1, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3415
    invoke-virtual {v1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v8, Lcom/gunes/tv/R$string;->subtitle_login_description:I

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 3416
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3417
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0x1e

    .line 3418
    invoke-virtual {v1, v0, v0, v0, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3414
    check-cast v1, Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v1, 0x2

    .line 3420
    invoke-static {p0, v4, v0, v1, v2}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V

    .line 3421
    invoke-static {p0, v7, v0, v1, v2}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V

    .line 3422
    move-object v0, v4

    check-cast v0, Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3423
    move-object v0, v7

    check-cast v0, Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3425
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3426
    sget v1, Lcom/gunes/tv/R$string;->dialog_opensubtitles_login_title:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3427
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3428
    sget v1, Lcom/gunes/tv/R$string;->common_login:I

    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;

    invoke-direct {v2, v4, v7, p0, p1}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda60;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3435
    sget v1, Lcom/gunes/tv/R$string;->common_cancel:I

    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda61;

    invoke-direct {v2, p0, p1}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda61;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3438
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    .line 3440
    invoke-virtual {v6}, Landroid/app/AlertDialog;->show()V

    .line 3441
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v6}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    const/4 p1, -0x1

    .line 3444
    invoke-virtual {v6, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    :cond_1
    const/4 p1, -0x2

    .line 3445
    invoke-virtual {v6, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    :cond_2
    const/16 v10, 0x8

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, p0

    .line 3446
    invoke-static/range {v5 .. v11}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    .line 3449
    new-instance p1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda62;

    invoke-direct {p1, v4}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda62;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v4, p1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic showOpenSubtitlesLoginDialog$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 3376
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->showOpenSubtitlesLoginDialog(Ljava/lang/String;)V

    return-void
.end method

.method private static final showOpenSubtitlesLoginDialog$lambda$1$0(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 3393
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "input_method"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p2, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 3394
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private static final showOpenSubtitlesLoginDialog$lambda$2$0(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 3408
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "input_method"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p2, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 3409
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private static final showOpenSubtitlesLoginDialog$lambda$4(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3429
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3430
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3431
    move-object p4, p0

    check-cast p4, Ljava/lang/CharSequence;

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-lez p4, :cond_0

    move-object p4, p1

    check-cast p4, Ljava/lang/CharSequence;

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-lez p4, :cond_0

    .line 3432
    invoke-direct {p2, p0, p1, p3}, Lcom/gunes/tv/SubtitleManager;->performLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static final showOpenSubtitlesLoginDialog$lambda$5(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x0

    const/4 p3, 0x2

    .line 3436
    invoke-static {p0, p1, p2, p3, p2}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;ILjava/lang/Object;)V

    return-void
.end method

.method private static final showOpenSubtitlesLoginDialog$lambda$6(Landroid/widget/EditText;)V
    .locals 0

    .line 3450
    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method private final showStructuredSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v2, p0

    .line 1096
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object v0

    const-string v1, "getCurrentTracks(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1097
    invoke-virtual {v0}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    const-string v1, "getGroups(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 4438
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 4439
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Landroidx/media3/common/Tracks$Group;

    .line 1097
    invoke-virtual {v4}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_0

    invoke-virtual {v4}, Landroidx/media3/common/Tracks$Group;->isSupported()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 4439
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4440
    :cond_1
    check-cast v1, Ljava/util/List;

    .line 1098
    move-object v8, v1

    check-cast v8, Ljava/lang/Iterable;

    .line 4441
    instance-of v0, v8, Ljava/util/Collection;

    const/4 v10, 0x0

    if-eqz v0, :cond_3

    move-object v0, v8

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    move v0, v10

    goto :goto_2

    .line 4442
    :cond_3
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/Tracks$Group;

    .line 1099
    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v3

    iget v3, v3, Landroidx/media3/common/TrackGroup;->length:I

    invoke-static {v10, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 4443
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_5

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    .line 4444
    :cond_5
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    move-object v4, v3

    check-cast v4, Lkotlin/collections/IntIterator;

    invoke-virtual {v4}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v4

    .line 1099
    invoke-virtual {v1, v4}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v4

    if-eqz v4, :cond_6

    const/4 v0, 0x1

    .line 1101
    :goto_2
    sget-object v1, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    iget-object v3, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result v1

    .line 1102
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager;->isExternalSubtitleActive()Z

    move-result v11

    if-eqz v1, :cond_8

    if-nez v0, :cond_7

    if-eqz v11, :cond_8

    :cond_7
    const/4 v12, 0x1

    goto :goto_3

    :cond_8
    move v12, v10

    .line 1105
    :goto_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v0

    check-cast v13, Ljava/util/List;

    .line 1107
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isEligibleForCurrentPlayback()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1108
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->getCurrentStatus()Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;

    move-result-object v0

    .line 1109
    sget-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v3, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getProvider(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object v1

    .line 1110
    sget-object v3, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v4, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getTargetLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 1111
    sget-object v4, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/AiSubtitleSettingsManager;->findTargetLanguageOption(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;

    move-result-object v6

    .line 1112
    sget-object v3, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v4, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getDisplayMode(Landroid/content/Context;)Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    move-result-object v7

    .line 1114
    move-object v14, v13

    check-cast v14, Ljava/util/Collection;

    new-instance v15, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1116
    sget-object v17, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->HEADER:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    const/16 v22, 0x3c

    const/16 v23, 0x0

    .line 1114
    const-string/jumbo v16, "\ud83e\udd16 YAPAY ZEKA (AI) SESL\u0130 ALTYAZI & \u00c7EV\u0130R\u0130"

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v15 .. v23}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v14, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1119
    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->isActive()Z

    move-result v3

    const-string v15, " "

    if-eqz v3, :cond_9

    .line 1120
    new-instance v16, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1122
    sget-object v18, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->TRACK:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1123
    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;->getSummaryText()Ljava/lang/String;

    move-result-object v19

    .line 1120
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda34;

    invoke-direct {v0, v2}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda34;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    const-string/jumbo v17, "\u23f9\ufe0f AI Sesli Altyaz\u0131y\u0131 Durdur"

    const-string v20, "AI AKT\u0130F"

    const/16 v21, 0x1

    move-object/from16 v22, v0

    invoke-direct/range {v16 .. v22}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    move-object/from16 v0, v16

    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v1, v7

    const/16 v23, 0x1

    goto :goto_4

    .line 1132
    :cond_9
    new-instance v16, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1134
    sget-object v18, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1135
    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getFlag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getShortBadge()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->getTitle()Ljava/lang/String;

    move-result-object v5

    const/16 v23, 0x1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2022 "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    .line 1136
    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->getBadge()Ljava/lang/String;

    move-result-object v20

    .line 1132
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda38;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda38;-><init>(Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)V

    move-object v1, v7

    const-string/jumbo v17, "\u25b6\ufe0f Sesi Dinleyip Otomatik Altyaz\u0131 \u00dcret"

    const/16 v21, 0x0

    move-object/from16 v22, v0

    invoke-direct/range {v16 .. v22}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    move-object/from16 v0, v16

    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1156
    :goto_4
    new-instance v24, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1157
    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getShortBadge()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83c\udf0d \u00c7ift Dil G\u00f6r\u00fcn\u00fcm\u00fc: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    .line 1158
    sget-object v26, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1159
    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getTitle()Ljava/lang/String;

    move-result-object v27

    .line 1156
    new-instance v30, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda39;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v0, v30

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda39;-><init>(Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    const/16 v31, 0x10

    const/16 v32, 0x0

    const-string v28, "DE\u011e\u0130\u015eT\u0130R"

    const/16 v29, 0x0

    invoke-direct/range {v24 .. v32}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v24

    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1174
    new-instance v24, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1176
    sget-object v26, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1177
    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getFlag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Hedef: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2022 \u00dccretsiz AI / Gemini / Groq"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    .line 1174
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda40;

    move-object/from16 v5, p3

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda40;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    const-string/jumbo v25, "\u2699\ufe0f AI \u00c7eviri Dili, Motor & API Ayarlar\u0131"

    const-string v28, "ST\u00dcDYO"

    move-object/from16 v30, v0

    invoke-direct/range {v24 .. v32}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v24

    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_a
    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    const/16 v23, 0x1

    .line 1185
    :goto_5
    move-object v7, v13

    check-cast v7, Ljava/util/Collection;

    new-instance v14, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1186
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->subtitle_section_existing:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    const-string v9, "getString(...)"

    invoke-static {v15, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1187
    sget-object v16, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->HEADER:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    const/16 v21, 0x3c

    const/16 v22, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    .line 1185
    invoke-direct/range {v14 .. v22}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v7, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1189
    new-instance v15, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1190
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->common_off:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1191
    sget-object v17, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->TRACK:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1192
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v6, Lcom/gunes/tv/R$string;->subtitle_track_off_desc:I

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v18

    if-nez v12, :cond_b

    .line 1193
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v6, Lcom/gunes/tv/R$string;->subtitle_badge_current:I

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v19, v1

    goto :goto_6

    :cond_b
    const/16 v19, 0x0

    :goto_6
    xor-int/lit8 v20, v12, 0x1

    .line 1189
    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda41;

    invoke-direct {v1, v2}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda41;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    move-object/from16 v16, v0

    move-object/from16 v21, v1

    invoke-direct/range {v15 .. v21}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    invoke-interface {v7, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1198
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 1199
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v12, v1

    check-cast v12, Ljava/util/Map;

    .line 4448
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v6, v10

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v15, "T\u00fcrk\u00e7e"

    const-string/jumbo v14, "toLowerCase(...)"

    const-string v17, "English"

    const-string v10, "en"

    move-object/from16 v19, v1

    const-string/jumbo v1, "tr"

    const-string v20, ""

    const-string/jumbo v3, "und"

    if-eqz v8, :cond_1f

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v21, v6, 0x1

    if-gez v6, :cond_c

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_c
    check-cast v8, Landroidx/media3/common/Tracks$Group;

    .line 1203
    invoke-virtual {v8}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v4

    move/from16 v22, v11

    const-string v11, "getFormat(...)"

    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1204
    invoke-virtual {v8, v5}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v11

    if-eqz v11, :cond_d

    if-nez v22, :cond_d

    move/from16 v28, v23

    goto :goto_8

    :cond_d
    const/16 v28, 0x0

    .line 1205
    :goto_8
    iget-object v5, v4, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    if-eqz v5, :cond_e

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_9

    :cond_e
    const/4 v5, 0x0

    :goto_9
    if-nez v5, :cond_f

    move-object/from16 v5, v20

    .line 1206
    :cond_f
    iget-object v11, v4, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    if-eqz v11, :cond_10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_a

    :cond_10
    const/4 v11, 0x0

    :goto_a
    if-nez v11, :cond_11

    goto :goto_b

    :cond_11
    move-object/from16 v20, v11

    .line 1208
    :goto_b
    invoke-direct {v2, v5}, Lcom/gunes/tv/SubtitleManager;->normalizeSubtitleLanguageCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_17

    .line 1209
    move-object/from16 v11, v20

    check-cast v11, Ljava/lang/CharSequence;

    const-string v24, "T\u00fcrk"

    move-object/from16 v25, v15

    move-object/from16 v15, v24

    check-cast v15, Ljava/lang/CharSequence;

    move-object/from16 v33, v13

    move/from16 v13, v23

    invoke-static {v11, v15, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v15

    if-nez v15, :cond_16

    const-string/jumbo v15, "turk"

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v11, v15, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v15

    if-eqz v15, :cond_12

    goto :goto_d

    .line 1210
    :cond_12
    move-object/from16 v15, v17

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v11, v15, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v15

    if-nez v15, :cond_15

    const-string v15, "ingiliz"

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v11, v15, v13}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    if-eqz v11, :cond_13

    goto :goto_c

    .line 1211
    :cond_13
    invoke-direct {v2, v5}, Lcom/gunes/tv/SubtitleManager;->isUndeterminedLanguage(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_14

    move-object v11, v3

    goto :goto_e

    .line 1212
    :cond_14
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v13, "ROOT"

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_e

    :cond_15
    :goto_c
    move-object v11, v10

    goto :goto_e

    :cond_16
    :goto_d
    move-object v11, v1

    goto :goto_e

    :cond_17
    move-object/from16 v33, v13

    move-object/from16 v25, v15

    .line 1215
    :goto_e
    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    move-object/from16 v15, v25

    goto :goto_f

    .line 1216
    :cond_18
    invoke-static {v11, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    move-object/from16 v15, v17

    goto :goto_f

    .line 1217
    :cond_19
    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-direct {v2, v11}, Lcom/gunes/tv/SubtitleManager;->subtitleLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    goto :goto_f

    .line 1218
    :cond_1a
    move-object/from16 v1, v20

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1b

    invoke-static/range {v20 .. v20}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b

    move-object/from16 v15, v20

    goto :goto_f

    .line 1219
    :cond_1b
    invoke-direct {v2, v6}, Lcom/gunes/tv/SubtitleManager;->subtitleUnknownLanguageLabel(I)Ljava/lang/String;

    move-result-object v15

    .line 1222
    :goto_f
    invoke-direct {v2, v4, v6}, Lcom/gunes/tv/SubtitleManager;->subtitleTrackLabel(Landroidx/media3/common/Format;I)Ljava/lang/String;

    move-result-object v25

    .line 1223
    new-instance v24, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;

    .line 1225
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    if-eqz v28, :cond_1c

    sget v3, Lcom/gunes/tv/R$string;->subtitle_track_embedded_active:I

    goto :goto_10

    :cond_1c
    sget v3, Lcom/gunes/tv/R$string;->subtitle_track_embedded_desc:I

    :goto_10
    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v26, v1

    invoke-static/range {v26 .. v26}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    if-eqz v28, :cond_1d

    .line 1226
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->subtitle_badge_current:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v27, v1

    goto :goto_11

    :cond_1d
    const/16 v27, 0x0

    .line 1223
    :goto_11
    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda42;

    invoke-direct {v1, v2, v8}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda42;-><init>(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/Tracks$Group;)V

    move-object/from16 v29, v1

    invoke-direct/range {v24 .. v29}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    move-object/from16 v1, v24

    .line 4449
    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1e

    .line 1231
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 4452
    invoke-interface {v0, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4450
    :cond_1e
    check-cast v3, Ljava/util/List;

    .line 1231
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1232
    invoke-interface {v12, v11, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v1, v19

    move/from16 v6, v21

    move/from16 v11, v22

    move-object/from16 v13, v33

    const/4 v10, 0x0

    const/16 v23, 0x1

    goto/16 :goto_7

    :cond_1f
    move/from16 v22, v11

    move-object/from16 v33, v13

    move-object/from16 v25, v15

    .line 1236
    iget-object v4, v2, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    .line 4457
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 4458
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_21

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 1236
    invoke-virtual {v8}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v8

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/CharSequence;

    const-string v11, ".m3u8"

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v13, 0x2

    move-object/from16 v16, v4

    const/4 v4, 0x0

    const/4 v15, 0x0

    invoke-static {v8, v11, v4, v13, v15}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_20

    .line 4458
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_20
    move-object/from16 v4, v16

    goto :goto_12

    :cond_21
    const/4 v15, 0x0

    .line 4459
    check-cast v5, Ljava/util/List;

    .line 1237
    check-cast v5, Ljava/lang/Iterable;

    .line 4461
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :goto_13
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_31

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v8, v5, 0x1

    if-gez v5, :cond_22

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_22
    check-cast v6, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    if-eqz v22, :cond_25

    .line 1239
    iget-object v11, v2, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    if-eqz v11, :cond_23

    invoke-virtual {v11}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_14

    :cond_23
    move-object v11, v15

    :goto_14
    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_24

    .line 1240
    iget-object v11, v2, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageName:Ljava/lang/String;

    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_25

    :cond_24
    const/16 v30, 0x1

    goto :goto_15

    :cond_25
    const/16 v30, 0x0

    .line 1242
    :goto_15
    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1243
    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1245
    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v13, v11}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->guessSubtitleLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v11

    invoke-virtual {v11}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v11}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1246
    invoke-direct {v2, v14}, Lcom/gunes/tv/SubtitleManager;->normalizeSubtitleLanguageCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_27

    .line 1247
    move-object v11, v14

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_26

    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_26

    goto :goto_16

    :cond_26
    move-object v14, v3

    goto :goto_16

    :cond_27
    move-object v14, v11

    .line 1251
    :goto_16
    invoke-static {v14, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_28

    move-object/from16 v11, v25

    goto :goto_17

    .line 1252
    :cond_28
    invoke-static {v14, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_29

    move-object/from16 v11, v17

    goto :goto_17

    .line 1253
    :cond_29
    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2a

    invoke-direct {v2, v14}, Lcom/gunes/tv/SubtitleManager;->subtitleLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_17

    .line 1254
    :cond_2a
    move-object v11, v13

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_2b

    invoke-static {v13}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_2b

    move-object v11, v13

    goto :goto_17

    .line 1255
    :cond_2b
    invoke-direct {v2, v5}, Lcom/gunes/tv/SubtitleManager;->subtitleUnknownLanguageLabel(I)Ljava/lang/String;

    move-result-object v11

    .line 1258
    :goto_17
    move-object/from16 v16, v13

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_2c

    invoke-static {v13}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_2c

    goto :goto_18

    .line 1260
    :cond_2c
    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2d

    .line 1261
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " #"

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_18

    .line 1263
    :cond_2d
    invoke-direct {v2, v5}, Lcom/gunes/tv/SubtitleManager;->subtitleUnknownLanguageLabel(I)Ljava/lang/String;

    move-result-object v13

    :goto_18
    move-object/from16 v27, v13

    .line 1266
    new-instance v26, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;

    .line 1268
    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    if-eqz v30, :cond_2e

    sget v13, Lcom/gunes/tv/R$string;->subtitle_track_online_active:I

    goto :goto_19

    :cond_2e
    sget v13, Lcom/gunes/tv/R$string;->subtitle_track_online_desc:I

    :goto_19
    invoke-virtual {v5, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v28, v5

    invoke-static/range {v28 .. v28}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    if-eqz v30, :cond_2f

    .line 1269
    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v13, Lcom/gunes/tv/R$string;->subtitle_badge_current:I

    invoke-virtual {v5, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v29, v5

    goto :goto_1a

    :cond_2f
    move-object/from16 v29, v15

    .line 1266
    :goto_1a
    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda43;

    invoke-direct {v5, v2, v6}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda43;-><init>(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)V

    move-object/from16 v31, v5

    invoke-direct/range {v26 .. v31}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    move-object/from16 v5, v26

    .line 4462
    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_30

    .line 1274
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    .line 4465
    invoke-interface {v0, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4463
    :cond_30
    check-cast v6, Ljava/util/List;

    .line 1274
    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1275
    invoke-interface {v12, v14, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v5, v8

    goto/16 :goto_13

    .line 1279
    :cond_31
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1280
    new-instance v1, Lcom/gunes/tv/SubtitleManager$showStructuredSubtitleDialog$$inlined$compareBy$1;

    invoke-direct {v1}, Lcom/gunes/tv/SubtitleManager$showStructuredSubtitleDialog$$inlined$compareBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    .line 1287
    new-instance v3, Lcom/gunes/tv/SubtitleManager$showStructuredSubtitleDialog$$inlined$thenBy$1;

    invoke-direct {v3, v1, v12}, Lcom/gunes/tv/SubtitleManager$showStructuredSubtitleDialog$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;Ljava/util/Map;)V

    check-cast v3, Ljava/util/Comparator;

    .line 1279
    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 1292
    check-cast v0, Ljava/lang/Iterable;

    .line 4470
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    .line 1293
    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_32

    goto :goto_1c

    :cond_32
    move-object v1, v0

    .line 1294
    :goto_1c
    move-object v0, v3

    check-cast v0, Ljava/lang/Iterable;

    .line 4471
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;

    .line 1294
    invoke-virtual {v5}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_33

    goto :goto_1d

    :cond_34
    move-object v4, v15

    :goto_1d
    check-cast v4, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;

    if-eqz v4, :cond_35

    const/16 v29, 0x1

    goto :goto_1e

    :cond_35
    const/16 v29, 0x0

    .line 1297
    :goto_1e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v13, 0x1

    if-ne v0, v13, :cond_3a

    const/4 v5, 0x0

    .line 1298
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;

    .line 1301
    sget-object v26, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->TRACK:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1302
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_37

    .line 1303
    iget-object v3, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->subtitle_track_selected_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    :cond_36
    :goto_1f
    move-object/from16 v27, v3

    goto :goto_21

    .line 1305
    :cond_37
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_38

    goto :goto_20

    :cond_38
    move-object v3, v15

    :goto_20
    if-nez v3, :cond_36

    iget-object v3, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->subtitle_track_available_desc:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1f

    .line 1307
    :goto_21
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_39

    iget-object v3, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->subtitle_badge_current:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v28, v3

    goto :goto_22

    :cond_39
    move-object/from16 v28, v15

    .line 1308
    :goto_22
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->isSelected()Z

    move-result v29

    .line 1309
    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object v30

    .line 1299
    new-instance v24, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    move-object/from16 v25, v1

    invoke-direct/range {v24 .. v30}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    move-object/from16 v0, v24

    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    goto/16 :goto_1b

    :cond_3a
    move-object v0, v1

    .line 1312
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    if-eqz v29, :cond_3d

    .line 1314
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->subtitle_category_active_format:I

    if-eqz v4, :cond_3b

    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$UnifiedSubtitleEntry;->getTitle()Ljava/lang/String;

    move-result-object v4

    goto :goto_23

    :cond_3b
    move-object v4, v15

    :goto_23
    if-nez v4, :cond_3c

    move-object/from16 v4, v20

    :cond_3c
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_24

    .line 1316
    :cond_3d
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->subtitle_category_count_format:I

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_24
    move-object/from16 v27, v1

    .line 1314
    invoke-static/range {v27 .. v27}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    if-eqz v29, :cond_3e

    .line 1319
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->subtitle_badge_current:I

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_25

    .line 1321
    :cond_3e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " >"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_25
    move-object/from16 v28, v1

    .line 1318
    invoke-static/range {v28 .. v28}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1324
    new-instance v24, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1326
    sget-object v26, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->TRACK:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1324
    new-instance v30, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda45;

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object v1, v2

    move-object v2, v0

    move-object/from16 v0, v30

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda45;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    move-object v2, v1

    move-object v3, v4

    move-object v4, v5

    invoke-direct/range {v24 .. v30}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V

    move-object/from16 v0, v24

    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1b

    :cond_3f
    move-object/from16 v3, p1

    move-object/from16 v4, p2

    .line 1343
    new-instance v21, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1344
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->subtitle_section_tools:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1345
    sget-object v23, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->HEADER:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    const/16 v28, 0x3c

    const/16 v29, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v22, v0

    .line 1343
    invoke-direct/range {v21 .. v29}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v21

    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1347
    new-instance v24, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1348
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->subtitle_action_open_local:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1349
    sget-object v26, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1350
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->subtitle_action_open_local_desc:I

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v27

    .line 1351
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->subtitle_action_badge_device:I

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v28

    const/16 v31, 0x10

    const/16 v32, 0x0

    const/16 v29, 0x0

    move-object/from16 v30, p3

    move-object/from16 v25, v0

    .line 1347
    invoke-direct/range {v24 .. v32}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v24

    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1354
    new-instance v19, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1355
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->subtitle_action_search_online:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1356
    sget-object v21, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1357
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->subtitle_action_search_online_desc:I

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v22

    .line 1358
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->subtitle_action_badge_online:I

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v23

    .line 1354
    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda46;

    invoke-direct {v1, v2, v3, v4}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda46;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V

    const/16 v26, 0x10

    const/16 v27, 0x0

    const/16 v24, 0x0

    move-object/from16 v20, v0

    move-object/from16 v25, v1

    invoke-direct/range {v19 .. v27}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v19

    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1361
    new-instance v19, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1362
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->subtitle_action_settings:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1363
    sget-object v21, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    .line 1364
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->subtitle_action_settings_desc:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v22

    .line 1365
    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v3, Lcom/gunes/tv/R$string;->subtitle_action_badge_style:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v23

    .line 1361
    new-instance v1, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda47;

    invoke-direct {v1, v2}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda47;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    move-object/from16 v20, v0

    move-object/from16 v25, v1

    invoke-direct/range {v19 .. v27}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;-><init>(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v19

    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1369
    new-instance v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;

    move-object/from16 v1, v33

    invoke-direct {v0, v2, v1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V

    .line 1371
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1372
    sget v4, Lcom/gunes/tv/R$string;->dialog_subtitle_selection_title:I

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 1373
    move-object v4, v0

    check-cast v4, Landroid/widget/ListAdapter;

    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda35;

    invoke-direct {v5, v1}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda35;-><init>(Ljava/util/List;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 1376
    sget v4, Lcom/gunes/tv/R$string;->common_close:I

    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda36;

    invoke-direct {v5}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda36;-><init>()V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 1377
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    .line 1379
    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    .line 1380
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v2, v3}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    .line 1381
    invoke-virtual {v3}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v4

    if-eqz v4, :cond_40

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v5, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1382
    :cond_40
    iget-object v4, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-static {v4}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 1384
    invoke-virtual {v3}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v4

    if-eqz v4, :cond_41

    .line 1385
    new-instance v5, Lcom/gunes/tv/SubtitleManager$showStructuredSubtitleDialog$11$1;

    invoke-direct {v5, v0}, Lcom/gunes/tv/SubtitleManager$showStructuredSubtitleDialog$11$1;-><init>(Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;)V

    check-cast v5, Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 1396
    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;

    invoke-direct {v5, v1, v0, v4}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;-><init>(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    :cond_41
    const/16 v5, 0xa

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v1, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    .line 1405
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    return-void
.end method

.method static synthetic showStructuredSubtitleDialog$default(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    move-object p2, v0

    .line 1091
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final showStructuredSubtitleDialog$lambda$12$2(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 6

    if-nez p4, :cond_0

    .line 1335
    iget-object p4, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1331
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager;->showLanguageSubtitlesSubDialog(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    .line 1338
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$13(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)Lkotlin/Unit;
    .locals 0

    if-nez p2, :cond_0

    .line 1359
    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$14(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;
    .locals 0

    .line 1366
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialog()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$15(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1374
    invoke-static {p0, p2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final showStructuredSubtitleDialog$lambda$16(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1376
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private static final showStructuredSubtitleDialog$lambda$17$0(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V
    .locals 3

    .line 4609
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 4610
    check-cast v2, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 1397
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p0

    .line 1398
    invoke-virtual {p1, p0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->setSelectedPosition(I)V

    .line 1399
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->notifyDataSetChanged()V

    .line 1400
    invoke-virtual {p2, p0}, Landroid/widget/ListView;->setSelection(I)V

    .line 1401
    invoke-virtual {p2}, Landroid/widget/ListView;->requestFocus()Z

    return-void
.end method

.method private static final showStructuredSubtitleDialog$lambda$2(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;
    .locals 2

    .line 1127
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager;->disableSubtitles()V

    .line 1128
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    const-string/jumbo v0, "\u23f9\ufe0f AI Sesli Altyaz\u0131 durduruldu"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1129
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$3(Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)Lkotlin/Unit;
    .locals 2

    .line 1139
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    if-ne p0, v0, :cond_0

    .line 1140
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v1, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGeminiApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1141
    :cond_0
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    if-ne p0, v0, :cond_3

    .line 1142
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v0, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->getGroqApiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    if-eqz p0, :cond_1

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_1
    :goto_0
    if-nez p3, :cond_2

    .line 1144
    iget-object p3, p1, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_2
    invoke-direct {p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 1145
    :cond_3
    iget-object p0, p1, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {p0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->start()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 1147
    iget-object p0, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 1148
    invoke-virtual {p5}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getFlag()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5}, Lcom/gunes/tv/AiSubtitleSettingsManager$LanguageOption;->getNativeName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p6}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getShortBadge()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string/jumbo p5, "\ud83e\udd16 AI Sesli Altyaz\u0131 ba\u015flat\u0131ld\u0131 ("

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2022 "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 1146
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1150
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1152
    :cond_4
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$4(Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 3

    .line 1162
    sget-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p0}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    .line 1165
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->DUAL_ORIG_TOP:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    goto :goto_0

    .line 1162
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 1164
    :cond_1
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ORIGINAL_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    goto :goto_0

    .line 1163
    :cond_2
    sget-object p0, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->TRANSLATED_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    .line 1167
    :goto_0
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager;->INSTANCE:Lcom/gunes/tv/AiSubtitleSettingsManager;

    iget-object v1, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p0}, Lcom/gunes/tv/AiSubtitleSettingsManager;->setDisplayMode(Landroid/content/Context;Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;)V

    .line 1168
    iget-object v0, p1, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->refreshDisplayModeImmediately()V

    .line 1169
    iget-object v0, p1, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->getTitle()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83c\udf0d "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    if-nez p3, :cond_3

    .line 1170
    iget-object p3, p1, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_3
    invoke-direct {p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    .line 1171
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$5(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    if-nez p2, :cond_0

    .line 1180
    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    .line 1181
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$6(Lcom/gunes/tv/SubtitleManager;)Lkotlin/Unit;
    .locals 0

    .line 1195
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager;->disableSubtitles()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$7$0(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/Tracks$Group;)Lkotlin/Unit;
    .locals 3

    .line 1228
    invoke-virtual {p1}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object p1

    const-string v0, "getMediaTrackGroup(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/gunes/tv/SubtitleManager;->enableSubtitle$default(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/TrackGroup;IILjava/lang/Object;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final showStructuredSubtitleDialog$lambda$9$0(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;)Lkotlin/Unit;
    .locals 7

    const/16 v5, 0xe

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 1271
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->downloadAndApplyExternalSubtitle$default(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final showSubtitleSettingsDialog()V
    .locals 0

    .line 3528
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->showSubtitleSettingsDialogLegacy()V

    return-void
.end method

.method private static final showSubtitleSettingsDialog$lambda$15$0(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 3684
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const/16 p2, 0x64

    int-to-long v2, p2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 3685
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "ms"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static final showSubtitleSettingsDialog$lambda$16$0(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 3694
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const/16 p2, 0x64

    int-to-long v2, p2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 3695
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "ms"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static final showSubtitleSettingsDialog$lambda$19(Landroid/content/SharedPreferences;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Lkotlin/jvm/internal/Ref$LongRef;Lcom/gunes/tv/SubtitleManager;Landroid/content/DialogInterface;I)V
    .locals 4

    .line 3718
    const-string/jumbo p10, "sub_delay"

    const-wide/16 v0, 0x0

    invoke-interface {p0, p10, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 3719
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3720
    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string/jumbo p2, "sub_color"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3721
    invoke-virtual {p4}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string/jumbo p2, "sub_bg_color"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3722
    invoke-virtual {p6}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const-string/jumbo p2, "sub_size_numeric"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3723
    const-string/jumbo p1, "sub_vertical_pos"

    invoke-virtual {p7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3724
    iget-wide p1, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-interface {p0, p10, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3725
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3727
    invoke-virtual {p9}, Lcom/gunes/tv/SubtitleManager;->applySubtitleSettings()V

    .line 3729
    iget-wide p0, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    cmp-long p0, p0, v2

    if-eqz p0, :cond_0

    iget-wide p0, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    .line 3730
    iget-wide p0, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-direct {p9, p0, p1}, Lcom/gunes/tv/SubtitleManager;->applyDelayAndReload(J)V

    return-void

    .line 3732
    :cond_0
    iget-object p0, p9, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget p1, Lcom/gunes/tv/R$string;->toast_settings_saved:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final showSubtitleSettingsDialogLegacy()V
    .locals 24

    move-object/from16 v0, p0

    .line 3744
    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    const-string/jumbo v2, "subtitle_prefs"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 3747
    iget-object v2, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v4, Lcom/gunes/tv/R$string;->subtitle_color_white:I

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 3748
    iget-object v4, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v5, Lcom/gunes/tv/R$string;->subtitle_color_yellow:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 3749
    iget-object v5, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v6, Lcom/gunes/tv/R$string;->subtitle_color_green:I

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 3750
    iget-object v6, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v7, Lcom/gunes/tv/R$string;->subtitle_color_blue:I

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 3751
    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v8, Lcom/gunes/tv/R$string;->subtitle_color_red:I

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v2, v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v2

    .line 3746
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const/4 v11, -0x1

    .line 3753
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, -0x100

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const v6, -0xff0100

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const v7, -0xff0001

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/high16 v8, -0x10000

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 3756
    iget-object v5, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v6, Lcom/gunes/tv/R$string;->subtitle_background_none_transparent:I

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 3757
    iget-object v6, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v7, Lcom/gunes/tv/R$string;->subtitle_background_black_opaque:I

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 3758
    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v8, Lcom/gunes/tv/R$string;->subtitle_background_black_semitransparent:I

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 3759
    iget-object v8, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v9, Lcom/gunes/tv/R$string;->subtitle_background_gray_semitransparent:I

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v5

    .line 3755
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 3762
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/high16 v7, -0x1000000

    .line 3763
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 3764
    const-string v8, "#80000000"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 3765
    const-string v9, "#80808080"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v6, v7, v8, v9}, [Ljava/lang/Integer;

    move-result-object v6

    .line 3761
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 3768
    new-instance v7, Lkotlin/ranges/IntRange;

    const/16 v8, 0xa

    const/16 v9, 0x28

    invoke-direct {v7, v8, v9}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v7, Lkotlin/ranges/IntProgression;

    const/4 v10, 0x2

    invoke-static {v7, v10}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 4559
    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .line 4560
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_0

    move-object v12, v7

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    int-to-float v12, v12

    .line 3768
    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    .line 4561
    invoke-interface {v10, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4562
    :cond_0
    check-cast v10, Ljava/util/List;

    .line 3769
    move-object v7, v10

    check-cast v7, Ljava/lang/Iterable;

    .line 4563
    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .line 4564
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 4565
    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->floatValue()F

    move-result v13

    .line 3769
    iget-object v14, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v15, Lcom/gunes/tv/R$string;->subtitle_size_sp_format:I

    float-to-int v13, v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v14, v15, v13}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    .line 4565
    invoke-interface {v12, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 4566
    :cond_1
    check-cast v12, Ljava/util/List;

    .line 3772
    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v13, Lcom/gunes/tv/R$string;->subtitle_position_bottom:I

    invoke-virtual {v7, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 3773
    iget-object v13, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v14, Lcom/gunes/tv/R$string;->subtitle_position_normal_bottom:I

    invoke-virtual {v13, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 3774
    iget-object v14, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v15, Lcom/gunes/tv/R$string;->subtitle_position_slightly_up:I

    invoke-virtual {v14, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 3775
    iget-object v15, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v8, Lcom/gunes/tv/R$string;->subtitle_position_middle:I

    invoke-virtual {v15, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 3776
    iget-object v15, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v11, Lcom/gunes/tv/R$string;->subtitle_position_top:I

    invoke-virtual {v15, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v7, v13, v14, v8, v11}, [Ljava/lang/String;

    move-result-object v7

    .line 3771
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 3779
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v11, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v8, v11}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v8

    const-string/jumbo v11, "sub_color"

    invoke-interface {v1, v11, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 3780
    const-string/jumbo v11, "sub_bg_color"

    invoke-interface {v1, v11, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 3781
    const-string/jumbo v13, "sub_size_numeric"

    const/high16 v14, 0x41a00000    # 20.0f

    invoke-interface {v1, v13, v14}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v13

    .line 3782
    new-instance v14, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v14}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    const-string/jumbo v15, "sub_delay"

    move-object/from16 v16, v4

    const-wide/16 v3, 0x0

    invoke-interface {v1, v15, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 3783
    const-string/jumbo v3, "sub_vertical_pos"

    const/4 v4, 0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 3785
    new-instance v15, Landroid/widget/ScrollView;

    iget-object v9, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v15, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 3786
    new-instance v9, Landroid/widget/LinearLayout;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3787
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x14

    const/16 v4, 0x28

    .line 3788
    invoke-virtual {v9, v4, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3789
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    move/from16 v17, v8

    const-string v8, "getContext(...)"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 3791
    move-object v1, v9

    check-cast v1, Landroid/view/View;

    invoke-virtual {v15, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 3793
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 3794
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x40000000    # 2.0f

    .line 3795
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 3798
    new-instance v4, Landroid/widget/LinearLayout;

    move-object/from16 v19, v10

    iget-object v10, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v4, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 3799
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3800
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v20, v11

    const/4 v11, -0x2

    move/from16 v21, v13

    const/high16 v13, 0x3f800000    # 1.0f

    move-object/from16 v22, v15

    const/4 v15, 0x0

    invoke-direct {v10, v15, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3802
    new-instance v10, Landroid/widget/Spinner;

    iget-object v15, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v10, v15}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 3803
    invoke-direct {v0, v2}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v2

    check-cast v2, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v10, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 3804
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v15, v16

    invoke-interface {v15, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v11

    const/4 v13, -0x1

    if-eq v11, v13, :cond_2

    const/4 v11, 0x1

    goto :goto_2

    :cond_2
    const/4 v11, 0x0

    :goto_2
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v11, :cond_3

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    :goto_4
    invoke-virtual {v10, v2}, Landroid/widget/Spinner;->setSelection(I)V

    const v2, -0x333334

    .line 3805
    invoke-virtual {v10, v2}, Landroid/widget/Spinner;->setBackgroundColor(I)V

    const/4 v11, 0x1

    .line 3806
    invoke-virtual {v10, v11}, Landroid/widget/Spinner;->setFocusable(Z)V

    .line 3807
    new-instance v11, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda2;

    invoke-direct {v11, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {v10, v11}, Landroid/widget/Spinner;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3811
    invoke-direct {v0, v10}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 3812
    new-instance v11, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v11, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3813
    invoke-virtual {v11}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v13, Lcom/gunes/tv/R$string;->subtitle_field_color:I

    invoke-virtual {v2, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    const/4 v13, 0x1

    .line 3814
    invoke-virtual {v11, v2, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 3815
    invoke-direct {v0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v2

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3812
    check-cast v11, Landroid/view/View;

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3817
    move-object v2, v10

    check-cast v2, Landroid/view/View;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3819
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v2, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3820
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3821
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v16, v4

    move-object/from16 v23, v10

    const/4 v4, -0x2

    const/4 v10, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v10, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3823
    new-instance v4, Landroid/widget/Spinner;

    iget-object v10, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v4, v10}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 3824
    invoke-direct {v0, v5}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v5

    check-cast v5, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 3825
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    const/4 v13, -0x1

    if-eq v10, v13, :cond_5

    const/4 v10, 0x1

    goto :goto_5

    :cond_5
    const/4 v10, 0x0

    :goto_5
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v10, :cond_6

    goto :goto_6

    :cond_6
    const/4 v5, 0x0

    :goto_6
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_7

    :cond_7
    const/4 v5, 0x0

    :goto_7
    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setSelection(I)V

    const v5, -0x333334

    .line 3826
    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setBackgroundColor(I)V

    const/4 v10, 0x1

    .line 3827
    invoke-virtual {v4, v10}, Landroid/widget/Spinner;->setFocusable(Z)V

    .line 3828
    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda3;

    invoke-direct {v5, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3832
    invoke-direct {v0, v4}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 3833
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3834
    invoke-virtual {v5}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v10

    sget v11, Lcom/gunes/tv/R$string;->subtitle_field_background:I

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x0

    const/4 v11, 0x1

    .line 3835
    invoke-virtual {v5, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 3836
    invoke-direct {v0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3833
    check-cast v5, Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3838
    move-object v5, v4

    check-cast v5, Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3840
    move-object/from16 v5, v16

    check-cast v5, Landroid/view/View;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3841
    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v10, 0x0

    .line 3842
    invoke-direct {v0, v10}, Lcom/gunes/tv/SubtitleManager;->createSectionCard(I)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 3843
    iget-object v5, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v10, Lcom/gunes/tv/R$string;->subtitle_section_color_background:I

    invoke-virtual {v5, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v10, "getString(...)"

    invoke-static {v5, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v5}, Lcom/gunes/tv/SubtitleManager;->createSectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3844
    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3845
    check-cast v2, Landroid/view/View;

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3847
    new-instance v1, Landroid/widget/Spinner;

    iget-object v2, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 3848
    invoke-direct {v0, v12}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v2

    check-cast v2, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 4568
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 4569
    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v10

    cmpg-float v10, v10, v21

    if-nez v10, :cond_8

    goto :goto_9

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_9
    const/4 v5, -0x1

    .line 3849
    :goto_9
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    const/4 v13, -0x1

    if-eq v5, v13, :cond_a

    const/4 v5, 0x1

    goto :goto_a

    :cond_a
    const/4 v5, 0x0

    :goto_a
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v5, :cond_b

    goto :goto_b

    :cond_b
    const/4 v2, 0x0

    :goto_b
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_c

    :cond_c
    const/4 v2, 0x5

    :goto_c
    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    const v5, -0x333334

    .line 3850
    invoke-virtual {v1, v5}, Landroid/widget/Spinner;->setBackgroundColor(I)V

    const/4 v10, 0x1

    .line 3851
    invoke-virtual {v1, v10}, Landroid/widget/Spinner;->setFocusable(Z)V

    .line 3852
    new-instance v2, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3856
    invoke-direct {v0, v1}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 3857
    new-instance v2, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v2, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3858
    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v10, Lcom/gunes/tv/R$string;->subtitle_field_text_size:I

    invoke-virtual {v5, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x0

    const/4 v11, 0x1

    .line 3859
    invoke-virtual {v2, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v5, 0x1e

    const/4 v10, 0x0

    const/16 v11, 0xa

    .line 3860
    invoke-virtual {v2, v10, v5, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3861
    sget-object v10, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3857
    check-cast v2, Landroid/view/View;

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3863
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3865
    new-instance v2, Landroid/widget/Spinner;

    iget-object v10, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v2, v10}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 3866
    invoke-direct {v0, v7}, Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;

    move-result-object v7

    check-cast v7, Landroid/widget/SpinnerAdapter;

    invoke-virtual {v2, v7}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 3867
    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setSelection(I)V

    const v3, -0x333334

    .line 3868
    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setBackgroundColor(I)V

    const/4 v10, 0x1

    .line 3869
    invoke-virtual {v2, v10}, Landroid/widget/Spinner;->setFocusable(Z)V

    .line 3870
    new-instance v3, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3874
    invoke-direct {v0, v2}, Lcom/gunes/tv/SubtitleManager;->styleSpinner(Landroid/widget/Spinner;)V

    .line 3875
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3876
    invoke-virtual {v3}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v7

    sget v10, Lcom/gunes/tv/R$string;->subtitle_section_position:I

    invoke-virtual {v7, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x0

    const/4 v11, 0x1

    .line 3877
    invoke-virtual {v3, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v10, 0x0

    const/16 v11, 0xa

    .line 3878
    invoke-virtual {v3, v10, v5, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3879
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3875
    check-cast v3, Landroid/view/View;

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3881
    move-object v3, v2

    check-cast v3, Landroid/view/View;

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3883
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 3884
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 3885
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v11, 0xa

    .line 3886
    invoke-virtual {v3, v10, v11, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3889
    new-instance v7, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v7, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3890
    iget-wide v10, v14, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, "ms"

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41800000    # 16.0f

    .line 3891
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v10, 0x11

    .line 3892
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 3893
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0xc8

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3894
    sget-object v10, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    .line 3895
    invoke-static {v0, v12, v11, v10}, Lcom/gunes/tv/SubtitleManager;->buildFieldBackground$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    check-cast v13, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0xc

    .line 3896
    invoke-direct {v0, v10}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v11

    const/16 v12, 0x8

    invoke-direct {v0, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v13

    invoke-direct {v0, v10}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v10

    invoke-direct {v0, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v12

    invoke-virtual {v7, v11, v13, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3899
    new-instance v10, Landroid/widget/Button;

    iget-object v11, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 3900
    const-string v11, "- 100ms"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 3901
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v11, 0x1

    .line 3902
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setFocusable(Z)V

    .line 3903
    new-instance v12, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda6;

    invoke-direct {v12, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3906
    new-instance v12, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda7;

    invoke-direct {v12, v14, v7}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda7;-><init>(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;)V

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v12, 0x0

    .line 3911
    invoke-direct {v0, v10, v12, v11}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    .line 3913
    new-instance v12, Landroid/widget/Button;

    iget-object v13, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v12, v13}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 3914
    const-string v13, "+ 100ms"

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 3915
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v13, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v13, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3916
    invoke-virtual {v12, v11}, Landroid/widget/Button;->setFocusable(Z)V

    .line 3917
    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda8;

    invoke-direct {v5, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda8;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {v12, v5}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 3920
    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda9;

    invoke-direct {v5, v14, v7}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda9;-><init>(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;)V

    invoke-virtual {v12, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v5, 0x0

    .line 3925
    invoke-direct {v0, v12, v5, v11}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    .line 3927
    check-cast v10, Landroid/view/View;

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3928
    check-cast v7, Landroid/view/View;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3929
    check-cast v12, Landroid/view/View;

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3931
    new-instance v5, Landroid/widget/TextView;

    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3932
    invoke-virtual {v5}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v7

    sget v10, Lcom/gunes/tv/R$string;->subtitle_section_sync_delay:I

    invoke-virtual {v7, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x0

    const/4 v11, 0x1

    .line 3933
    invoke-virtual {v5, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v7, 0x1e

    const/4 v10, 0x0

    const/16 v11, 0xa

    .line 3934
    invoke-virtual {v5, v10, v7, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3935
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v5}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3931
    check-cast v5, Landroid/view/View;

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3937
    check-cast v3, Landroid/view/View;

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3939
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v5, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3940
    sget v5, Lcom/gunes/tv/R$string;->dialog_subtitle_settings_title:I

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 3941
    move-object/from16 v5, v22

    check-cast v5, Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v11

    .line 3942
    sget v12, Lcom/gunes/tv/R$string;->common_save:I

    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda10;

    move-object/from16 v10, p0

    move-object v7, v1

    move-object v8, v2

    move-object v5, v4

    move-object v4, v6

    move-object v9, v14

    move-object v2, v15

    move-object/from16 v1, v18

    move-object/from16 v6, v19

    move-object/from16 v3, v23

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda10;-><init>(Landroid/content/SharedPreferences;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Lkotlin/jvm/internal/Ref$LongRef;Lcom/gunes/tv/SubtitleManager;)V

    move-object v1, v0

    move-object v0, v10

    invoke-virtual {v11, v12, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 3960
    sget v2, Lcom/gunes/tv/R$string;->common_cancel:I

    const/4 v10, 0x0

    invoke-virtual {v1, v2, v10}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 3961
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 3963
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 3964
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    const/4 v13, -0x1

    .line 3967
    invoke-virtual {v1, v13}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    if-eqz v2, :cond_d

    invoke-direct {v0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_d
    const/4 v12, -0x2

    .line 3968
    invoke-virtual {v1, v12}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-direct {v0}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_e
    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 3969
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$10$2(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 3853
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x333334

    :goto_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$12$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 3871
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x333334

    :goto_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$16$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 1

    .line 3904
    const-string v0, "null cannot be cast to non-null type android.widget.Button"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/Button;

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusColor()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setBackgroundColor(I)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$16$1(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 3907
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const/16 p2, 0x64

    int-to-long v2, p2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 3908
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "ms"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$17$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 1

    .line 3918
    const-string v0, "null cannot be cast to non-null type android.widget.Button"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/Button;

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusColor()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setBackgroundColor(I)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$17$1(Lkotlin/jvm/internal/Ref$LongRef;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 3921
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    const/16 p2, 0x64

    int-to-long v2, p2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 3922
    iget-wide v0, p0, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "ms"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$19(Landroid/content/SharedPreferences;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Lkotlin/jvm/internal/Ref$LongRef;Lcom/gunes/tv/SubtitleManager;Landroid/content/DialogInterface;I)V
    .locals 4

    .line 3943
    const-string/jumbo p10, "sub_delay"

    const-wide/16 v0, 0x0

    invoke-interface {p0, p10, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 3944
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3945
    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string/jumbo p2, "sub_color"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3946
    invoke-virtual {p4}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string/jumbo p2, "sub_bg_color"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3947
    invoke-virtual {p6}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const-string/jumbo p2, "sub_size_numeric"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3948
    const-string/jumbo p1, "sub_vertical_pos"

    invoke-virtual {p7}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3949
    iget-wide p1, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-interface {p0, p10, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 3950
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3952
    invoke-virtual {p9}, Lcom/gunes/tv/SubtitleManager;->applySubtitleSettings()V

    .line 3954
    iget-wide p0, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    cmp-long p0, p0, v2

    if-eqz p0, :cond_0

    iget-wide p0, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    .line 3955
    iget-wide p0, p8, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    invoke-direct {p9, p0, p1}, Lcom/gunes/tv/SubtitleManager;->applyDelayAndReload(J)V

    return-void

    .line 3957
    :cond_0
    iget-object p0, p9, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget p1, Lcom/gunes/tv/R$string;->toast_settings_saved:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$5$1(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 3808
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x333334

    :goto_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private static final showSubtitleSettingsDialogLegacy$lambda$8$1(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 3829
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->getFocusAccentLight()I

    move-result p0

    goto :goto_0

    :cond_0
    const p0, -0x333334

    :goto_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private final startExternalCueTicker()V
    .locals 8

    .line 272
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    if-nez v0, :cond_1

    return-void

    .line 275
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SubtitleManager$startExternalCueTicker$1;

    invoke-direct {v0, p0, v1}, Lcom/gunes/tv/SubtitleManager$startExternalCueTicker$1;-><init>(Lcom/gunes/tv/SubtitleManager;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final styleActionButton(Landroid/widget/Button;ZZ)V
    .locals 6

    const/16 v0, 0xa

    if-eqz p3, :cond_0

    const/16 v1, 0x8

    .line 1733
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    :goto_0
    if-eqz p3, :cond_1

    const v2, 0x3f8ccccd    # 1.1f

    goto :goto_1

    :cond_1
    const v2, 0x3f87ae14    # 1.06f

    :goto_1
    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x6

    .line 1735
    :goto_2
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    int-to-float v0, v0

    .line 1736
    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-static {v3}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v3

    const/4 v4, 0x0

    .line 1737
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    const/4 v5, 0x1

    .line 1738
    invoke-virtual {p1, v5}, Landroid/widget/Button;->setFocusable(Z)V

    .line 1739
    invoke-virtual {p1, v3}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    const/16 v3, 0x10

    .line 1740
    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    invoke-virtual {p1, v5, v1, v3, v1}, Landroid/widget/Button;->setPadding(IIII)V

    if-eqz p3, :cond_3

    const/16 p3, 0x28

    goto :goto_3

    :cond_3
    const/16 p3, 0x2c

    .line 1741
    :goto_3
    invoke-direct {p0, p3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setMinHeight(I)V

    .line 1742
    invoke-virtual {p1}, Landroid/widget/Button;->getMinHeight()I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 1743
    new-instance p3, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;

    invoke-direct {p3, p0, p2, v2, v0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda56;-><init>(Lcom/gunes/tv/SubtitleManager;ZFF)V

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const/4 p3, 0x2

    const/4 v0, 0x0

    .line 1755
    invoke-static {p0, p2, v4, p3, v0}, Lcom/gunes/tv/SubtitleManager;->buildActionButtonBackground$default(Lcom/gunes/tv/SubtitleManager;ZZILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    check-cast p3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1756
    invoke-direct {p0, p2, v4}, Lcom/gunes/tv/SubtitleManager;->resolveActionButtonFillColor(ZZ)I

    move-result p2

    invoke-direct {p0, p2}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 1757
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setScaleX(F)V

    .line 1758
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setScaleY(F)V

    const/4 p2, 0x0

    .line 1759
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTranslationZ(F)V

    .line 1760
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setElevation(F)V

    return-void
.end method

.method static synthetic styleActionButton$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/Button;ZZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 1732
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    return-void
.end method

.method private static final styleActionButton$lambda$0(Lcom/gunes/tv/SubtitleManager;ZFFLandroid/view/View;Z)V
    .locals 2

    .line 1744
    const-string v0, "null cannot be cast to non-null type android.widget.Button"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p4, Landroid/widget/Button;

    .line 1745
    invoke-direct {p0, p1, p5}, Lcom/gunes/tv/SubtitleManager;->buildActionButtonBackground(ZZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1746
    invoke-direct {p0, p1, p5}, Lcom/gunes/tv/SubtitleManager;->resolveActionButtonFillColor(ZZ)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result p0

    invoke-virtual {p4, p0}, Landroid/widget/Button;->setTextColor(I)V

    .line 1747
    invoke-virtual {p4}, Landroid/widget/Button;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz p5, :cond_0

    move v0, p2

    goto :goto_0

    :cond_0
    move v0, p1

    .line 1748
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    if-eqz p5, :cond_1

    goto :goto_1

    :cond_1
    move p2, p1

    .line 1749
    :goto_1
    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p5, :cond_2

    move p2, p3

    goto :goto_2

    :cond_2
    move p2, p1

    .line 1750
    :goto_2
    invoke-virtual {p0, p2}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x8c

    .line 1751
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1752
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    if-eqz p5, :cond_3

    goto :goto_3

    :cond_3
    move p3, p1

    .line 1753
    :goto_3
    invoke-virtual {p4, p3}, Landroid/widget/Button;->setElevation(F)V

    return-void
.end method

.method private final styleAlertDialog(Landroid/app/AlertDialog;)V
    .locals 4

    .line 1973
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    sget-object v2, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1974
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1975
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {p1}, Landroid/widget/ListView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 1976
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x6

    .line 1977
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDividerHeight(I)V

    const/16 v0, 0xc

    .line 1978
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/ListView;->setPadding(IIII)V

    :cond_1
    return-void
.end method

.method private final styleDialogButtons(Landroid/app/AlertDialog;ZZZ)V
    .locals 2

    const/4 v0, -0x1

    .line 1967
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0, v0, p2, v1}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    :cond_0
    const/4 p2, -0x2

    .line 1968
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-direct {p0, p2, p3, v1}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    :cond_1
    const/4 p2, -0x3

    .line 1969
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0, p1, p4, v1}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    :cond_2
    return-void
.end method

.method static synthetic styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V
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

    move p4, v0

    .line 1961
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons(Landroid/app/AlertDialog;ZZZ)V

    return-void
.end method

.method private final styleEditTextField(Landroid/widget/EditText;Z)V
    .locals 5

    .line 1705
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v0

    .line 1706
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->readableTextColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1707
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->readableMutedTextColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1708
    invoke-static {p0, v1, v2, v0}, Lcom/gunes/tv/SubtitleManager;->buildFieldBackground$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0xe

    .line 1709
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    invoke-virtual {p1, v1, v4, v0, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1710
    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 1711
    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 1712
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda63;

    invoke-direct {v0, p0, p2}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda63;-><init>(Lcom/gunes/tv/SubtitleManager;Z)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method static synthetic styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    .line 1704
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField(Landroid/widget/EditText;Z)V

    return-void
.end method

.method private static final styleEditTextField$lambda$0(Lcom/gunes/tv/SubtitleManager;ZLandroid/view/View;Z)V
    .locals 1

    .line 1713
    invoke-direct {p0, p3}, Lcom/gunes/tv/SubtitleManager;->buildFieldBackground(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-nez p3, :cond_0

    if-eqz p1, :cond_0

    .line 1715
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    const-string p1, "input_method"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 1716
    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private final styleSpinner(Landroid/widget/Spinner;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 1682
    invoke-static {p0, v1, v2, v0}, Lcom/gunes/tv/SubtitleManager;->buildFieldBackground$default(Lcom/gunes/tv/SubtitleManager;ZILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0xc

    .line 1683
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    invoke-virtual {p1, v1, v4, v0, v3}, Landroid/widget/Spinner;->setPadding(IIII)V

    .line 1685
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setPopupBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1687
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/gunes/tv/VpnHelperKt;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    .line 1688
    invoke-virtual {p1, v2}, Landroid/widget/Spinner;->setFocusable(Z)V

    .line 1689
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setFocusableInTouchMode(Z)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1690
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setScaleX(F)V

    .line 1691
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setScaleY(F)V

    const/4 v0, 0x0

    .line 1692
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setTranslationZ(F)V

    .line 1693
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda32;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method private static final styleSpinner$lambda$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 3

    .line 1694
    invoke-direct {p0, p2}, Lcom/gunes/tv/SubtitleManager;->buildFieldBackground(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1695
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const v0, 0x3f83d70a    # 1.03f

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 1696
    :goto_0
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 1697
    :goto_1
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p2, :cond_2

    const/16 p2, 0xa

    .line 1698
    invoke-direct {p0, p2}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result p0

    int-to-float p0, p0

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    invoke-virtual {p1, p0}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0x78

    .line 1699
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1700
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private final subtitleLanguageName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1782
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->normalizeSubtitleLanguageCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "toUpperCase(...)"

    const-string v2, "ROOT"

    if-nez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 1783
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->currentAppLocale()Ljava/util/Locale;

    move-result-object p1

    .line 1784
    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v3

    .line 1785
    invoke-virtual {v3, p1}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    .line 1786
    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    :cond_1
    check-cast v4, Ljava/lang/CharSequence;

    .line 1787
    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    check-cast v4, Ljava/lang/String;

    .line 1789
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1790
    invoke-static {v1}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1791
    invoke-static {v1, p1}, Lkotlin/text/CharsKt;->titlecase(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1793
    :cond_3
    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    :goto_0
    check-cast p1, Ljava/lang/CharSequence;

    .line 1789
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    invoke-virtual {v4, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "substring(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    return-object v4
.end method

.method private final subtitleLanguageOptionLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1954
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 1955
    sget v1, Lcom/gunes/tv/R$string;->subtitle_language_option_format:I

    .line 1956
    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->subtitleLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1957
    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 1954
    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "getString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final subtitleLineOverrideForPosition(I)Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;
    .locals 3

    const/4 v0, 0x2

    if-eqz p1, :cond_4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    return-object v1

    .line 1584
    :cond_0
    new-instance p1, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;

    const v0, 0x3da3d70a    # 0.08f

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;-><init>(FI)V

    return-object p1

    .line 1583
    :cond_1
    new-instance p1, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-direct {p1, v0, v2}, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;-><init>(FI)V

    return-object p1

    .line 1582
    :cond_2
    new-instance p1, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;

    const v1, 0x3f4ccccd    # 0.8f

    invoke-direct {p1, v1, v0}, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;-><init>(FI)V

    return-object p1

    :cond_3
    return-object v1

    .line 1580
    :cond_4
    new-instance p1, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p1, v1, v0}, Lcom/gunes/tv/SubtitleManager$SubtitleLineOverride;-><init>(FI)V

    return-object p1
.end method

.method private final subtitleTrackLabel(Landroidx/media3/common/Format;I)Ljava/lang/String;
    .locals 3

    .line 1848
    iget-object v0, p1, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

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

    return-object v0

    .line 1850
    :cond_1
    iget-object v0, p1, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    if-eqz v0, :cond_2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_2
    if-nez v1, :cond_3

    const-string v1, ""

    .line 1851
    :cond_3
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->isUndeterminedLanguage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1852
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->subtitleLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1855
    :cond_4
    iget-object p1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/gunes/tv/SubtitleManager;->isEmbeddedCaptionMimeType(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1856
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v0, Lcom/gunes/tv/R$string;->subtitle_track_embedded_cc_format:I

    add-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1855
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    .line 1858
    :cond_5
    invoke-direct {p0, p2}, Lcom/gunes/tv/SubtitleManager;->subtitleUnknownLanguageLabel(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final subtitleUnknownLanguageLabel(I)Ljava/lang/String;
    .locals 2

    .line 1950
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->subtitle_unknown_language_format:I

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "getString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final supportedTextGroups()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/media3/common/Tracks$Group;",
            ">;"
        }
    .end annotation

    .line 1844
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    const-string v1, "getGroups(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 4488
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 4489
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroidx/media3/common/Tracks$Group;

    .line 1844
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_0

    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->isSupported()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 4489
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4490
    :cond_1
    check-cast v1, Ljava/util/List;

    return-object v1
.end method


# virtual methods
.method public final applyDisabledStateSilent()V
    .locals 4

    .line 916
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    .line 917
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x0

    .line 918
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 919
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 920
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    .line 921
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    .line 922
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 924
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    .line 925
    invoke-virtual {v1}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    const/4 v3, 0x3

    .line 926
    invoke-virtual {v1, v3}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    .line 927
    invoke-virtual {v1, v3, v2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    .line 928
    invoke-virtual {v1}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    .line 924
    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 929
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    const-string v2, "getTrackSelectionParameters(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 930
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleCueOverrides()V

    return-void
.end method

.method public final applySubtitleEnabledPreference()V
    .locals 4

    .line 461
    sget-object v0, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result v0

    .line 462
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 463
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    xor-int/lit8 v0, v0, 0x1

    const/4 v3, 0x3

    .line 464
    invoke-virtual {v2, v3, v0}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v0

    .line 465
    invoke-virtual {v0}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v0

    .line 462
    invoke-interface {v1, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 466
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    const-string v2, "getTrackSelectionParameters(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleCueOverrides()V

    return-void
.end method

.method public final applySubtitleSettings()V
    .locals 10

    .line 1519
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    const-string/jumbo v1, "subtitle_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1520
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v1}, Landroidx/media3/ui/PlayerView;->getSubtitleView()Landroidx/media3/ui/SubtitleView;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 1523
    :cond_0
    new-instance v3, Landroidx/media3/ui/CaptionStyleCompat;

    .line 1524
    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v4

    const-string/jumbo v5, "sub_color"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 1525
    const-string/jumbo v5, "sub_bg_color"

    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    const/high16 v8, -0x1000000

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 1523
    invoke-direct/range {v3 .. v9}, Landroidx/media3/ui/CaptionStyleCompat;-><init>(IIIIILandroid/graphics/Typeface;)V

    .line 1522
    invoke-virtual {v1, v3}, Landroidx/media3/ui/SubtitleView;->setStyle(Landroidx/media3/ui/CaptionStyleCompat;)V

    .line 1535
    const-string/jumbo v2, "sub_size_numeric"

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    const/4 v3, 0x2

    .line 1533
    invoke-virtual {v1, v3, v2}, Landroidx/media3/ui/SubtitleView;->setFixedTextSize(IF)V

    .line 1539
    const-string/jumbo v2, "sub_vertical_pos"

    const/4 v4, 0x1

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_4

    const v2, 0x3da3d70a    # 0.08f

    if-eq v0, v4, :cond_5

    if-eq v0, v3, :cond_3

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    const/4 v3, 0x4

    if-eq v0, v3, :cond_1

    goto :goto_0

    :cond_1
    const v2, 0x3f59999a    # 0.85f

    goto :goto_0

    :cond_2
    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_3
    const v2, 0x3e4ccccd    # 0.2f

    goto :goto_0

    :cond_4
    const v2, 0x3ca3d70a    # 0.02f

    .line 1538
    :cond_5
    :goto_0
    invoke-virtual {v1, v2}, Landroidx/media3/ui/SubtitleView;->setBottomPaddingFraction(F)V

    .line 1549
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleCueOverrides()V

    return-void
.end method

.method public final configureVodAiContext(ZLjava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MediaSourceType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "format"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentKey"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 176
    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    .line 177
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->configureMediaContext(ZLjava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public final disableSubtitles()V
    .locals 15

    .line 859
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    .line 860
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x0

    .line 861
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 862
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-static {v2, v0, v3, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 863
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    .line 864
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    .line 865
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 866
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getSubtitleView()Landroidx/media3/ui/SubtitleView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    .line 868
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 869
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    const/4 v4, 0x3

    .line 870
    invoke-virtual {v2, v4}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 871
    invoke-virtual {v2, v4, v3}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 872
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 868
    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 873
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    const-string v3, "getTrackSelectionParameters(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 874
    invoke-direct {p0, v1}, Lcom/gunes/tv/SubtitleManager;->setSubtitleEnabledPreference(Z)V

    .line 875
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleCueOverrides()V

    .line 877
    sget-object v4, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    .line 878
    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 879
    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    .line 880
    sget-object v7, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->OFF:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    const/16 v13, 0x78

    const/4 v14, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    .line 877
    invoke-static/range {v4 .. v14}, Lcom/gunes/tv/MediaTrackMemoryManager;->saveContentSubtitle$default(Lcom/gunes/tv/MediaTrackMemoryManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILjava/lang/Object;)V

    return-void
.end method

.method public final downloadAndApplyExternalSubtitle(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string/jumbo v1, "subtitle"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 655
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 656
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    const-string v4, ".m3u8"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v1, v4, v5, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 657
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HLS alt ak\u0131\u015f\u0131 (.m3u8) harici cue olarak indirilemez, ExoPlayer bunu yerle\u015fik oynatmal\u0131d\u0131r: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SubtitleManager"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    if-nez p2, :cond_1

    .line 661
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v4, v0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    const/4 v8, 0x1

    invoke-static {v1, v4, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_3

    .line 664
    :cond_1
    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 665
    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v8

    .line 668
    const-string v1, "content://"

    invoke-static {v3, v1, v5, v6, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "file://"

    invoke-static {v3, v1, v5, v6, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    .line 685
    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " y\u00fckleniyor..."

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 687
    :cond_3
    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    move-object v10, v1

    check-cast v10, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;

    move-wide v4, v8

    const/4 v9, 0x0

    move-object/from16 v1, p0

    move/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;-><init>(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Ljava/lang/String;JZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    move-object v13, v0

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_4
    :goto_0
    move-wide v4, v8

    .line 669
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->guessSubtitleLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0

    .line 670
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "und"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_5
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_1
    move-object v3, v1

    .line 671
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 673
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "parse(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 678
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    move/from16 v5, p2

    move-object v4, v0

    move-object/from16 v0, p0

    .line 672
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->loadExternalSubtitle(Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;)V

    if-eqz p3, :cond_7

    .line 680
    invoke-interface/range {p3 .. p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_7
    :goto_3
    return-void
.end method

.method public final enableSubtitle(Landroidx/media3/common/TrackGroup;I)V
    .locals 11

    const-string/jumbo v0, "trackGroup"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 885
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    .line 886
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x0

    .line 887
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 888
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-static {v2, v0, v3, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 889
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    .line 890
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    .line 891
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 893
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 894
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    const/4 v4, 0x3

    .line 895
    invoke-virtual {v2, v4, v1}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    .line 896
    invoke-virtual {v1, v4}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    .line 897
    new-instance v2, Landroidx/media3/common/TrackSelectionOverride;

    invoke-direct {v2, p1, p2}, Landroidx/media3/common/TrackSelectionOverride;-><init>(Landroidx/media3/common/TrackGroup;I)V

    invoke-virtual {v1, v2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setOverrideForType(Landroidx/media3/common/TrackSelectionOverride;)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v1

    .line 898
    invoke-virtual {v1}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    .line 893
    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 899
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v1

    const-string v2, "getTrackSelectionParameters(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 900
    invoke-direct {p0, v3}, Lcom/gunes/tv/SubtitleManager;->setSubtitleEnabledPreference(Z)V

    .line 901
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleCueOverrides()V

    .line 903
    invoke-virtual {p1, p2}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object p1

    const-string p2, "getFormat(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 904
    iget-object p2, p1, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    if-nez p2, :cond_1

    const-string/jumbo p2, "und"

    :cond_1
    move-object v4, p2

    .line 905
    iget-object p1, p1, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    if-nez p1, :cond_2

    move-object v5, v4

    goto :goto_0

    :cond_2
    move-object v5, p1

    .line 906
    :goto_0
    sget-object v0, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    .line 907
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    .line 908
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    .line 909
    sget-object v3, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->EMBEDDED:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    const/16 v9, 0x60

    const/4 v10, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    .line 906
    invoke-static/range {v0 .. v10}, Lcom/gunes/tv/MediaTrackMemoryManager;->saveContentSubtitle$default(Lcom/gunes/tv/MediaTrackMemoryManager;Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILjava/lang/Object;)V

    return-void
.end method

.method public final forceEnableSubtitles()V
    .locals 14

    .line 472
    const-string v0, "=== forceEnableSubtitles() \u00c7a\u011fr\u0131ld\u0131 ==="

    const-string v1, "SubtitleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 473
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->setSubtitleEnabledPreference(Z)V

    .line 475
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->supportedTextGroups()Ljava/util/List;

    move-result-object v0

    .line 476
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Text track say\u0131s\u0131: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const-string v3, "getTrackSelectionParameters(...)"

    const/4 v4, 0x3

    const/4 v5, 0x0

    if-nez v2, :cond_3

    .line 479
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .line 4388
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v6, v5

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "getFormat(...)"

    if-eqz v7, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v9, v6, 0x1

    if-gez v6, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    check-cast v7, Landroidx/media3/common/Tracks$Group;

    .line 480
    invoke-virtual {v7}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v7

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 483
    iget-object v8, v7, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    iget-object v10, v7, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    iget-object v11, v7, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-direct {p0, v7}, Lcom/gunes/tv/SubtitleManager;->autoSelectionScore(Landroidx/media3/common/Format;)I

    move-result v7

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Track "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ": label="

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", language="

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", mimeType="

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", autoScore="

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 481
    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v6, v9

    goto :goto_0

    .line 487
    :cond_1
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->pickBestAutoTextGroup(Ljava/util/List;)Landroidx/media3/common/Tracks$Group;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 489
    invoke-virtual {v2}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v6

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 490
    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v7}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v8

    .line 491
    invoke-virtual {v8}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v8

    .line 492
    invoke-virtual {v8, v4, v5}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v8

    .line 493
    invoke-virtual {v8, v4}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v4

    .line 494
    new-instance v8, Landroidx/media3/common/TrackSelectionOverride;

    invoke-virtual {v2}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v9

    invoke-direct {v8, v9, v5}, Landroidx/media3/common/TrackSelectionOverride;-><init>(Landroidx/media3/common/TrackGroup;I)V

    invoke-virtual {v4, v8}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setOverrideForType(Landroidx/media3/common/TrackSelectionOverride;)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v4

    .line 495
    invoke-virtual {v4}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v4

    .line 490
    invoke-interface {v7, v4}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 496
    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v5}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    invoke-interface {v0, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-direct {p0, v6, v0}, Lcom/gunes/tv/SubtitleManager;->subtitleTrackLabel(Landroidx/media3/common/Format;I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u2705 En uygun altyaz\u0131 track\'i otomatik se\u00e7ildi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 498
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 503
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 504
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 505
    invoke-virtual {v2, v4, v5}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 506
    invoke-virtual {v2, v4}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 507
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 503
    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 508
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    const-string/jumbo v0, "\u26a0\ufe0f Sadece yerle\u015fik/undetermined caption track\'leri bulundu, otomatik se\u00e7im yap\u0131lmad\u0131"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 513
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 514
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 515
    invoke-virtual {v2, v4, v5}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 516
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 513
    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 517
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    const-string/jumbo v0, "\u26a0\ufe0f Altyaz\u0131 track\'i bulunamad\u0131, sadece enable edildi"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final getAvailableExternalSubtitles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation

    .line 616
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    return-object v0
.end method

.method public final getCurrentMediaMetadata()Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    return-object v0
.end method

.method public final getCurrentSubtitleUri()Landroid/net/Uri;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    return-object v0
.end method

.method public final getVideoFps()Ljava/lang/Float;
    .locals 4

    const/4 v0, 0x0

    .line 2202
    :try_start_0
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getVideoFormat()Landroidx/media3/common/Format;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 2203
    :cond_0
    iget v1, v1, Landroidx/media3/common/Format;->frameRate:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 2205
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "FPS al\u0131namad\u0131: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SubtitleManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public final isAiSubtitleActive()Z
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    return v0
.end method

.method public final isExternalSubtitleActive()Z
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final loadExternalSubtitle(Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;)V
    .locals 12

    move-object/from16 v7, p4

    const-string/jumbo v0, "uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "languageCode"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "languageName"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p6, :cond_0

    .line 531
    invoke-virtual/range {p6 .. p6}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    :goto_0
    move-wide v3, v0

    if-nez p2, :cond_1

    .line 532
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 533
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    .line 535
    :cond_1
    const-string v0, "=== loadExternalSubtitle() \u00c7a\u011fr\u0131ld\u0131 ==="

    const-string v1, "SubtitleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "URI: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " | lang="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") | isDelayAdjustment="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " | showToast="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p5

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_2

    .line 539
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->originalSubtitleUri:Landroid/net/Uri;

    .line 541
    :cond_2
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 542
    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageCode:Ljava/lang/String;

    .line 543
    iput-object v7, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageName:Ljava/lang/String;

    const/4 v0, 0x1

    .line 544
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->setSubtitleEnabledPreference(Z)V

    .line 546
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    move-object v10, v0

    check-cast v10, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;

    const/4 v9, 0x0

    move-object v2, p0

    move-object v1, p1

    move v5, p2

    move-object v8, p3

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;-><init>(Landroid/net/Uri;Lcom/gunes/tv/SubtitleManager;JZZLjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/4 p1, 0x2

    const/4 p2, 0x0

    const/4 p3, 0x0

    move/from16 p5, p1

    move-object/from16 p6, p2

    move-object/from16 p4, v0

    move-object p1, v10

    move-object p2, v11

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final maybeAutoSelectExternalSubtitle()Z
    .locals 9

    .line 1026
    sget-object v0, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1027
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 1028
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 1031
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 4418
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 4419
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 1031
    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "toLowerCase(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, ".m3u8"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v5, v6, v1, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 4419
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4420
    :cond_4
    check-cast v3, Ljava/util/List;

    .line 1032
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    return v1

    .line 1034
    :cond_5
    sget-object v0, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v4}, Lcom/gunes/tv/MediaTrackMemoryManager;->getGlobalSubtitleLanguageOrNull(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    return v1

    .line 1037
    :cond_6
    check-cast v3, Ljava/lang/Iterable;

    .line 4421
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 4422
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 1038
    sget-object v7, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Lcom/gunes/tv/MediaTrackMemoryManager;->normalizeLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 4422
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 4423
    :cond_8
    check-cast v4, Ljava/util/List;

    .line 4421
    check-cast v4, Ljava/lang/Iterable;

    .line 1039
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 1040
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    return v1

    .line 1042
    :cond_9
    check-cast v0, Ljava/lang/Iterable;

    .line 4424
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 4425
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_a
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "force"

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 1042
    invoke-virtual {v7}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v7, v6, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-nez v6, :cond_a

    .line 4425
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 4426
    :cond_b
    check-cast v3, Ljava/util/List;

    .line 4427
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 4428
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 1043
    invoke-virtual {v7}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v7, v8, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 4428
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 4429
    :cond_d
    check-cast v4, Ljava/util/List;

    .line 1044
    check-cast v3, Ljava/util/Collection;

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 4430
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 4431
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 4432
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 4433
    move-object v6, v5

    check-cast v6, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 1044
    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v6

    .line 4434
    invoke-virtual {v3, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    .line 4435
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 4437
    :cond_f
    check-cast v4, Ljava/util/List;

    .line 1045
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    return v1

    .line 1047
    :cond_10
    invoke-direct {p0, v4, v1}, Lcom/gunes/tv/SubtitleManager;->attemptDownloadChain(Ljava/util/List;I)V

    return v2
.end method

.method public final notifyPlaybackSpeedChanged()V
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 288
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager;->updateExternalCuesAtCurrentPosition()V

    .line 289
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->startExternalCueTicker()V

    :cond_0
    return-void
.end method

.method public final release()V
    .locals 3

    .line 307
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->release()V

    .line 308
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x0

    .line 309
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 310
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 311
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    .line 312
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    .line 313
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 314
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->originalSubtitleUri:Landroid/net/Uri;

    .line 315
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    .line 316
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleRequestHeaders:Ljava/util/Map;

    .line 317
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->lastPlayerCues:Ljava/util/List;

    .line 318
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    .line 319
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/SubtitleManager;

    .line 320
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v1}, Landroidx/media3/ui/PlayerView;->getSubtitleView()Landroidx/media3/ui/SubtitleView;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 319
    :cond_1
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final resetForNewPlayback()V
    .locals 3

    .line 325
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->aiSubtitleEngine:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->stop(Z)V

    .line 326
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v0, 0x0

    .line 327
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 328
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_0

    invoke-static {v2, v0, v1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 329
    :cond_0
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    .line 330
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    .line 331
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 332
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->originalSubtitleUri:Landroid/net/Uri;

    .line 333
    const-string/jumbo v1, "tr"

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageCode:Ljava/lang/String;

    .line 334
    const-string v1, "T\u00fcrk\u00e7e"

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleLanguageName:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 335
    iput-wide v1, p0, Lcom/gunes/tv/SubtitleManager;->currentExternalDelayMs:J

    .line 336
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    .line 337
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleRequestHeaders:Ljava/util/Map;

    .line 338
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/SubtitleManager;->lastPlayerCues:Ljava/util/List;

    .line 339
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    .line 340
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/SubtitleManager;

    .line 341
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v1}, Landroidx/media3/ui/PlayerView;->getSubtitleView()Landroidx/media3/ui/SubtitleView;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 340
    :cond_1
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final restoreContentSubtitle(Ljava/lang/String;)Z
    .locals 14

    const-string v0, "contentKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 966
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    .line 967
    sget-object v0, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 968
    :cond_0
    sget-object v0, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v2, p1}, Lcom/gunes/tv/MediaTrackMemoryManager;->getContentSubtitle(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;

    move-result-object p1

    if-nez p1, :cond_1

    return v1

    .line 969
    :cond_1
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getType()Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    move-result-object v0

    sget-object v2, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->OFF:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    if-ne v0, v2, :cond_2

    return v1

    .line 971
    :cond_2
    sget-object v0, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/MediaTrackMemoryManager;->getGlobalSubtitleLanguageOrNull(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 972
    sget-object v2, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getLanguageCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/gunes/tv/MediaTrackMemoryManager;->normalizeLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 973
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getUriOrUrl()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    .line 974
    const-string v5, "content://"

    invoke-static {v3, v5, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "file://"

    invoke-static {v3, v5, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    if-eqz v2, :cond_4

    .line 978
    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v1

    .line 982
    :cond_4
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getType()Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    move-result-object v3

    sget-object v5, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->ordinal()I

    move-result v3

    aget v3, v5, v3

    if-eq v3, v4, :cond_14

    const/4 v5, 0x2

    if-eq v3, v5, :cond_e

    const/4 v2, 0x3

    if-ne v3, v2, :cond_d

    .line 999
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getUriOrUrl()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_c

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_3

    .line 1000
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getUriOrUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 1001
    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    if-eqz v2, :cond_6

    .line 1002
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getDelayMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gunes/tv/SubtitleManager;->currentExternalDelayMs:J

    return v4

    .line 1005
    :cond_6
    invoke-virtual {v6}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, "file"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1006
    new-instance v2, Ljava/io/File;

    invoke-virtual {v6}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7

    const-string v3, ""

    :cond_7
    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    goto :goto_1

    :cond_8
    move v2, v4

    :goto_1
    if-eqz v2, :cond_c

    .line 1009
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getDelayMs()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/gunes/tv/SubtitleManager;->currentExternalDelayMs:J

    .line 1011
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1013
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getLanguageCode()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_a

    if-nez v0, :cond_9

    const-string/jumbo v0, "tr"

    :cond_9
    move-object v8, v0

    goto :goto_2

    :cond_a
    move-object v8, v1

    .line 1014
    :goto_2
    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b

    const-string p1, "Altyaz\u0131"

    :cond_b
    move-object v9, p1

    const/16 v12, 0x20

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v5, p0

    .line 1010
    invoke-static/range {v5 .. v13}, Lcom/gunes/tv/SubtitleManager;->loadExternalSubtitle$default(Lcom/gunes/tv/SubtitleManager;Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;ILjava/lang/Object;)V

    move-object v0, v5

    return v4

    :cond_c
    :goto_3
    move-object v0, p0

    goto :goto_5

    :cond_d
    move-object v0, p0

    .line 982
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_e
    move-object v0, p0

    .line 985
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->supportedTextGroups()Ljava/util/List;

    move-result-object v3

    .line 986
    check-cast v3, Ljava/lang/Iterable;

    .line 4416
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Landroidx/media3/common/Tracks$Group;

    .line 987
    invoke-virtual {v8}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v8

    invoke-virtual {v8, v1}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v8

    const-string v9, "getFormat(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 988
    sget-object v9, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v10, v8, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    iget-object v11, v8, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    invoke-virtual {v9, v10, v11}, Lcom/gunes/tv/MediaTrackMemoryManager;->normalizeLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v2, :cond_10

    .line 989
    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_12

    .line 990
    :cond_10
    iget-object v9, v8, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getLanguageCode()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_12

    .line 991
    iget-object v8, v8, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/MediaTrackMemoryManager$SavedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    goto :goto_4

    :cond_11
    move-object v6, v7

    .line 986
    :cond_12
    :goto_4
    check-cast v6, Landroidx/media3/common/Tracks$Group;

    if-eqz v6, :cond_13

    .line 994
    invoke-virtual {v6}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object p1

    const-string v2, "getMediaTrackGroup(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, v1, v5, v7}, Lcom/gunes/tv/SubtitleManager;->enableSubtitle$default(Lcom/gunes/tv/SubtitleManager;Landroidx/media3/common/TrackGroup;IILjava/lang/Object;)V

    return v4

    :cond_13
    :goto_5
    return v1

    :cond_14
    move-object v0, p0

    return v1
.end method

.method public final selectPreferredEmbeddedSubtitle(Ljava/lang/String;)Z
    .locals 8

    const-string v0, "preferredLang"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 934
    sget-object v0, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v0, p1, v2, v1, v2}, Lcom/gunes/tv/MediaTrackMemoryManager;->normalizeLanguageCode$default(Lcom/gunes/tv/MediaTrackMemoryManager;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 935
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->supportedTextGroups()Ljava/util/List;

    move-result-object v1

    .line 936
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    return v0

    .line 938
    :cond_1
    check-cast v1, Ljava/lang/Iterable;

    .line 4399
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 4400
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "getFormat(...)"

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Landroidx/media3/common/Tracks$Group;

    .line 939
    invoke-virtual {v6}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 940
    sget-object v5, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v7, v6, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    iget-object v6, v6, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    invoke-virtual {v5, v7, v6}, Lcom/gunes/tv/MediaTrackMemoryManager;->normalizeLanguageCode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 4400
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4401
    :cond_3
    check-cast v3, Ljava/util/List;

    .line 942
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    return v0

    .line 944
    :cond_4
    move-object p1, v3

    check-cast p1, Ljava/lang/Iterable;

    .line 4402
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 4403
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5

    move-object v1, v2

    goto :goto_1

    .line 4404
    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 4405
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_1

    .line 4406
    :cond_6
    move-object v4, v1

    check-cast v4, Landroidx/media3/common/Tracks$Group;

    .line 944
    invoke-virtual {v4}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/gunes/tv/SubtitleManager;->autoSelectionScore(Landroidx/media3/common/Format;)I

    move-result v4

    .line 4408
    :cond_7
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 4409
    move-object v7, v6

    check-cast v7, Landroidx/media3/common/Tracks$Group;

    .line 944
    invoke-virtual {v7}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v7

    invoke-virtual {v7, v0}, Landroidx/media3/common/TrackGroup;->getFormat(I)Landroidx/media3/common/Format;

    move-result-object v7

    invoke-static {v7, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v7}, Lcom/gunes/tv/SubtitleManager;->autoSelectionScore(Landroidx/media3/common/Format;)I

    move-result v7

    if-ge v4, v7, :cond_8

    move-object v1, v6

    move v4, v7

    .line 4414
    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_7

    .line 944
    :goto_1
    check-cast v1, Landroidx/media3/common/Tracks$Group;

    if-nez v1, :cond_9

    .line 945
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroidx/media3/common/Tracks$Group;

    .line 947
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleLoadGen:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 948
    iput-object v2, p0, Lcom/gunes/tv/SubtitleManager;->inFlightOrLoadedExternalSubUrl:Ljava/lang/String;

    .line 949
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    const/4 v3, 0x1

    if-eqz p1, :cond_a

    invoke-static {p1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 950
    :cond_a
    iput-object v2, p0, Lcom/gunes/tv/SubtitleManager;->externalCueTickerJob:Lkotlinx/coroutines/Job;

    .line 951
    iput-object v2, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    .line 952
    iput-object v2, p0, Lcom/gunes/tv/SubtitleManager;->currentSubtitleUri:Landroid/net/Uri;

    .line 954
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v2

    .line 955
    invoke-virtual {v2}, Landroidx/media3/common/TrackSelectionParameters;->buildUpon()Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    const/4 v4, 0x3

    .line 956
    invoke-virtual {v2, v4, v0}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setTrackTypeDisabled(IZ)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 957
    invoke-virtual {v2, v4}, Landroidx/media3/common/TrackSelectionParameters$Builder;->clearOverridesOfType(I)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v2

    .line 958
    new-instance v4, Landroidx/media3/common/TrackSelectionOverride;

    invoke-virtual {v1}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v1

    invoke-direct {v4, v1, v0}, Landroidx/media3/common/TrackSelectionOverride;-><init>(Landroidx/media3/common/TrackGroup;I)V

    invoke-virtual {v2, v4}, Landroidx/media3/common/TrackSelectionParameters$Builder;->setOverrideForType(Landroidx/media3/common/TrackSelectionOverride;)Landroidx/media3/common/TrackSelectionParameters$Builder;

    move-result-object v0

    .line 959
    invoke-virtual {v0}, Landroidx/media3/common/TrackSelectionParameters$Builder;->build()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v0

    .line 954
    invoke-interface {p1, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setTrackSelectionParameters(Landroidx/media3/common/TrackSelectionParameters;)V

    .line 960
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->onTrackSelectionParametersChanged:Lkotlin/jvm/functions/Function1;

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelectionParameters()Landroidx/media3/common/TrackSelectionParameters;

    move-result-object v0

    const-string v1, "getTrackSelectionParameters(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 961
    invoke-direct {p0}, Lcom/gunes/tv/SubtitleManager;->applySubtitleCueOverrides()V

    return v3
.end method

.method public final setAvailableExternalSubtitles(Ljava/util/List;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "subtitles"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 623
    check-cast p1, Ljava/lang/Iterable;

    .line 4390
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 4391
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 624
    invoke-virtual {v3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "toLowerCase(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 625
    invoke-virtual {v3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 626
    invoke-virtual {v3}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v3

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 627
    const-string/jumbo v5, "thumbnails"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 628
    check-cast v4, Ljava/lang/CharSequence;

    const-string v3, ".vtt"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v4, v3, v2, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string/jumbo v3, "thumb"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v4, v3, v2, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string/jumbo v3, "sprite"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v4, v3, v2, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string/jumbo v3, "storyboard"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v4, v3, v2, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 4391
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4392
    :cond_2
    check-cast v0, Ljava/util/List;

    .line 623
    iput-object v0, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    .line 630
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 631
    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager;->externalSubtitleRequestHeaders:Ljava/util/Map;

    .line 633
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Harici altyaz\u0131lar SubtitleManager\'a kaydedildi: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " adet"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SubtitleManager"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    if-nez p1, :cond_a

    sget-object p1, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->availableExternalSubtitles:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    .line 638
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, p0

    check-cast p1, Lcom/gunes/tv/SubtitleManager;

    .line 639
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    const-string p2, "getGroups(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 4393
    instance-of p2, p1, Ljava/util/Collection;

    if-eqz p2, :cond_5

    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    :cond_4
    move p1, v2

    goto :goto_2

    .line 4394
    :cond_5
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/common/Tracks$Group;

    .line 640
    invoke-virtual {p2}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    invoke-virtual {p2}, Landroidx/media3/common/Tracks$Group;->getMediaTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v0

    iget v0, v0, Landroidx/media3/common/TrackGroup;->length:I

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 4395
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_7

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_1

    .line 4396
    :cond_7
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    move-object v1, v0

    check-cast v1, Lkotlin/collections/IntIterator;

    invoke-virtual {v1}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v1

    .line 640
    invoke-virtual {p2, v1}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 p1, 0x1

    .line 641
    :goto_2
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 638
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 642
    :goto_3
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    move-object p1, p2

    :cond_9
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_a

    .line 644
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager;->maybeAutoSelectExternalSubtitle()Z

    :cond_a
    return-void
.end method

.method public final setContentKey(Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 217
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    return-void
.end method

.method public final setCurrentMediaMetadata(Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    return-void
.end method

.method public final setMediaMetadata(Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    return-void
.end method

.method public final setSubtitleDelayMs(J)V
    .locals 3

    .line 3973
    iput-wide p1, p0, Lcom/gunes/tv/SubtitleManager;->currentExternalDelayMs:J

    .line 3974
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "sub_delay"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3975
    sget-object v0, Lcom/gunes/tv/MediaTrackMemoryManager;->INSTANCE:Lcom/gunes/tv/MediaTrackMemoryManager;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->currentContentKey:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/gunes/tv/MediaTrackMemoryManager;->saveContentSubtitleDelay(Landroid/content/Context;Ljava/lang/String;J)V

    .line 3976
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager;->updateExternalCuesAtCurrentPosition()V

    .line 3977
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    sget v1, Lcom/gunes/tv/R$string;->toast_delay_applied_ms_format:I

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public final showCustomSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "onSelectLocalSubtitle"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1077
    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_0
    if-nez p2, :cond_1

    .line 1079
    iget-object p2, p0, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/SubtitleManager;->showStructuredSubtitleDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public final showOnlineSubtitleSearchDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V
    .locals 38

    move-object/from16 v2, p0

    move-object/from16 v0, p2

    if-eqz v0, :cond_0

    .line 2264
    iput-object v0, v2, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_0
    if-nez v0, :cond_1

    .line 2266
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->currentMediaMetadata:Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;

    :cond_1
    move-object/from16 v16, v0

    .line 2267
    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->subtitlePrefs:Landroid/content/SharedPreferences;

    .line 2268
    invoke-direct {v2}, Lcom/gunes/tv/SubtitleManager;->getSavedOpenSubtitlesToken()Ljava/lang/String;

    move-result-object v10

    const/4 v0, 0x1

    if-eqz v10, :cond_2

    move/from16 v17, v0

    goto :goto_0

    :cond_2
    const/16 v17, 0x0

    .line 2270
    :goto_0
    const-string v3, "os_search_languages"

    const-string/jumbo v4, "tr"

    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3

    move-object v14, v4

    goto :goto_1

    :cond_3
    move-object v14, v3

    .line 2272
    :goto_1
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager;->getVideoFps()Ljava/lang/Float;

    move-result-object v11

    .line 2273
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Video FPS: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SubtitleManager"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2275
    const-string v3, ""

    if-eqz v16, :cond_5

    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;->getTitle()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_7

    :cond_5
    if-nez p1, :cond_6

    move-object v4, v3

    goto :goto_3

    :cond_6
    move-object/from16 v4, p1

    .line 2276
    :goto_3
    invoke-direct {v2, v4}, Lcom/gunes/tv/SubtitleManager;->cleanMediaTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_7
    if-eqz v16, :cond_9

    .line 2277
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;->getTmdbId()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_8

    goto :goto_4

    :cond_8
    const/4 v6, 0x0

    :goto_4
    if-nez v6, :cond_b

    :cond_9
    if-eqz v16, :cond_a

    .line 2278
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;->getImdbId()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_a

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_a

    goto :goto_5

    :cond_a
    const/4 v6, 0x0

    :goto_5
    if-nez v6, :cond_b

    move-object v6, v3

    :cond_b
    if-eqz v16, :cond_c

    .line 2280
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;->getSeasonNumber()Ljava/lang/Integer;

    move-result-object v7

    goto :goto_6

    :cond_c
    const/4 v7, 0x0

    :goto_6
    if-eqz v16, :cond_d

    .line 2281
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;->getEpisodeNumber()Ljava/lang/Integer;

    move-result-object v8

    goto :goto_7

    :cond_d
    const/4 v8, 0x0

    :goto_7
    if-eqz v16, :cond_e

    .line 2282
    invoke-virtual/range {v16 .. v16}, Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;->isSeries()Z

    move-result v9

    if-ne v9, v0, :cond_e

    goto :goto_8

    :cond_e
    if-nez v7, :cond_10

    if-eqz v8, :cond_f

    goto :goto_8

    :cond_f
    const/4 v9, 0x0

    goto :goto_9

    :cond_10
    :goto_8
    move v9, v0

    .line 2284
    :goto_9
    new-instance v12, Landroid/widget/ScrollView;

    iget-object v13, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v12, v13}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2285
    new-instance v13, Landroid/view/ViewGroup$LayoutParams;

    const/4 v15, -0x1

    const/4 v1, -0x2

    invoke-direct {v13, v15, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2289
    invoke-virtual {v12, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 2290
    new-instance v13, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda14;

    invoke-direct {v13, v12}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda14;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2303
    new-instance v13, Landroid/widget/LinearLayout;

    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2304
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 2305
    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v15

    move-object/from16 v22, v3

    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v3

    move-object/from16 v23, v4

    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v4

    invoke-virtual {v13, v0, v15, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2306
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2310
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/gunes/tv/AppColors;->surface(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 2312
    move-object v0, v13

    check-cast v0, Landroid/view/View;

    invoke-virtual {v12, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    if-eqz v11, :cond_11

    .line 2315
    new-instance v15, Landroid/widget/TextView;

    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v15, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2316
    invoke-virtual {v15}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 2317
    sget v3, Lcom/gunes/tv/R$string;->subtitle_video_fps_format:I

    .line 2318
    sget-object v24, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object/from16 v25, v5

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v26, v6

    const/4 v6, 0x1

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%.3f"

    invoke-static {v0, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "format(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 2316
    invoke-virtual {v1, v3, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41500000    # 13.0f

    .line 2320
    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const v0, -0xff0100

    .line 2321
    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x6

    .line 2322
    invoke-direct {v2, v0}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    const/4 v0, 0x0

    invoke-virtual {v15, v0, v0, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v0, 0x0

    const/4 v6, 0x1

    .line 2323
    invoke-virtual {v15, v0, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2315
    check-cast v15, Landroid/view/View;

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_a

    :cond_11
    move-object/from16 v25, v5

    move-object/from16 v26, v6

    .line 2328
    :goto_a
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2329
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v3, Lcom/gunes/tv/R$string;->subtitle_search_label_name:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 2330
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2331
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x2

    .line 2332
    invoke-direct {v2, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v5

    invoke-direct {v2, v3}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v6

    const/4 v15, 0x0

    invoke-virtual {v0, v15, v5, v15, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2328
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2335
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2336
    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 2337
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    .line 2338
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 2339
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v15, -0x1

    invoke-direct {v6, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2342
    new-instance v6, Landroid/widget/EditText;

    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v6, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2343
    invoke-virtual {v6}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v15, Lcom/gunes/tv/R$string;->subtitle_search_hint:I

    invoke-virtual {v5, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2344
    move-object/from16 v15, v23

    check-cast v15, Ljava/lang/CharSequence;

    invoke-virtual {v6, v15}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2345
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3f266666    # 0.65f

    move-object/from16 v28, v7

    const/4 v3, -0x2

    const/4 v7, 0x0

    invoke-direct {v5, v7, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2346
    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v6}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setTextColor(I)V

    const v3, -0x333334

    .line 2347
    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v5, 0x1

    .line 2348
    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v7, 0x3

    .line 2349
    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2350
    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 2351
    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 2352
    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda18;

    invoke-direct {v5, v6}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda18;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const/4 v3, 0x0

    const/4 v5, 0x2

    const/4 v7, 0x0

    .line 2359
    invoke-static {v2, v6, v3, v5, v7}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V

    .line 2361
    new-instance v3, Landroid/widget/Button;

    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2362
    invoke-virtual {v3}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v7, Lcom/gunes/tv/R$string;->subtitle_search_by_name:I

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 2363
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextSize(F)V

    .line 2364
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3eb33333    # 0.35f

    move-object/from16 v30, v8

    const/4 v1, -0x2

    const/4 v8, 0x0

    invoke-direct {v5, v8, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0x8

    .line 2368
    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    .line 2364
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2369
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v5, 0x1

    .line 2370
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setFocusable(Z)V

    const/4 v8, 0x0

    .line 2372
    invoke-direct {v2, v3, v8, v5}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    .line 2374
    move-object v5, v6

    check-cast v5, Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2375
    move-object v5, v3

    check-cast v5, Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2376
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2379
    new-instance v0, Landroid/widget/TextView;

    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2380
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v8, Lcom/gunes/tv/R$string;->subtitle_search_label_id:I

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 2381
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2382
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2383
    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v5

    const/4 v8, 0x2

    invoke-direct {v2, v8}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v1

    const/4 v8, 0x0

    invoke-virtual {v0, v8, v5, v8, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2379
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2386
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2387
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 2388
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 2389
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 2390
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v8, -0x2

    invoke-direct {v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2393
    new-instance v1, Landroid/widget/EditText;

    iget-object v5, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2394
    invoke-virtual {v1}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v8, Lcom/gunes/tv/R$string;->subtitle_search_id_hint:I

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2395
    move-object/from16 v5, v26

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2396
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v27, v5

    move/from16 v29, v9

    const/4 v5, -0x2

    const v7, 0x3f266666    # 0.65f

    const/4 v9, 0x0

    invoke-direct {v8, v9, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v8}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2397
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setTextColor(I)V

    const v5, -0x333334

    .line 2398
    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v5, 0x1

    .line 2399
    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v7, 0x3

    .line 2400
    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2401
    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 2402
    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 2403
    new-instance v5, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda19;

    invoke-direct {v5, v1}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda19;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const/4 v5, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 2410
    invoke-static {v2, v1, v8, v5, v7}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V

    .line 2412
    new-instance v5, Landroid/widget/Button;

    iget-object v7, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2413
    invoke-virtual {v5}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v7

    sget v9, Lcom/gunes/tv/R$string;->subtitle_search_by_id:I

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 2414
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setTextSize(F)V

    .line 2415
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v26, v12

    const v9, 0x3eb33333    # 0.35f

    const/4 v12, -0x2

    invoke-direct {v7, v8, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v8, 0x8

    .line 2419
    invoke-direct {v2, v8}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    check-cast v7, Landroid/view/ViewGroup$LayoutParams;

    .line 2415
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2420
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v5}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v7, 0x1

    .line 2421
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setFocusable(Z)V

    .line 2423
    invoke-direct {v2, v5, v7, v7}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    .line 2425
    move-object v7, v1

    check-cast v7, Landroid/view/View;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2426
    move-object v7, v5

    check-cast v7, Landroid/view/View;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2427
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2430
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v7, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 2431
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 2432
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v7, 0x6

    .line 2433
    invoke-direct {v2, v7}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v9

    const/4 v7, 0x4

    invoke-direct {v2, v7}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v12

    invoke-virtual {v0, v8, v9, v8, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2436
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2437
    invoke-virtual {v8}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v12, Lcom/gunes/tv/R$string;->subtitle_search_season_hint:I

    invoke-virtual {v9, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": "

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 2438
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2439
    sget-object v12, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v8}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v7}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2441
    new-instance v7, Landroid/widget/EditText;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v7, v12}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2442
    const-string v12, "1"

    move-object/from16 v31, v8

    move-object v8, v12

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v8, 0x2

    .line 2443
    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setInputType(I)V

    if-eqz v28, :cond_12

    .line 2444
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_13

    :cond_12
    move-object/from16 v8, v22

    :cond_13
    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2445
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v28, v12

    const/16 v12, 0x32

    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v12

    move-object/from16 v32, v14

    const/4 v14, -0x2

    invoke-direct {v8, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2446
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setTextColor(I)V

    const v8, -0x333334

    .line 2447
    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v8, 0x1

    .line 2448
    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2449
    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 2450
    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    const/4 v8, 0x2

    const/4 v12, 0x0

    const/4 v14, 0x0

    .line 2452
    invoke-static {v2, v7, v14, v8, v12}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V

    .line 2454
    new-instance v8, Landroid/widget/TextView;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v8, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2455
    invoke-virtual {v8}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v12

    sget v14, Lcom/gunes/tv/R$string;->subtitle_search_episode_hint:I

    invoke-virtual {v12, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v33, v15

    const-string v15, "  "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 2456
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2457
    sget-object v9, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v8}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v12}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2459
    new-instance v9, Landroid/widget/EditText;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v9, v12}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2460
    move-object/from16 v12, v28

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v12, 0x2

    .line 2461
    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setInputType(I)V

    if-eqz v30, :cond_14

    .line 2462
    invoke-virtual/range {v30 .. v30}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_15

    :cond_14
    move-object/from16 v12, v22

    :cond_15
    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2463
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x32

    invoke-direct {v2, v14}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v12, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2464
    sget-object v12, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v9}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v14}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v12

    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setTextColor(I)V

    const v12, -0x333334

    .line 2465
    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v12, 0x1

    .line 2466
    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2467
    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 2468
    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    const/4 v12, 0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 2470
    invoke-static {v2, v9, v15, v12, v14}, Lcom/gunes/tv/SubtitleManager;->styleEditTextField$default(Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;ZILjava/lang/Object;)V

    .line 2472
    new-instance v12, Landroid/widget/TextView;

    iget-object v14, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v12, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2473
    invoke-virtual {v12}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v14

    sget v15, Lcom/gunes/tv/R$string;->subtitle_search_series_hint:I

    invoke-virtual {v14, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v28, v8

    const-string v8, "  "

    invoke-direct {v15, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41300000    # 11.0f

    .line 2474
    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2475
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v12}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v14}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2478
    move-object/from16 v8, v31

    check-cast v8, Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2479
    move-object v8, v7

    check-cast v8, Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2480
    move-object/from16 v8, v28

    check-cast v8, Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2481
    move-object v8, v9

    check-cast v8, Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2482
    check-cast v12, Landroid/view/View;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2483
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2486
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v8, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 2487
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 2488
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v12, 0x6

    .line 2489
    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    const/4 v12, 0x4

    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v15

    invoke-virtual {v0, v8, v14, v8, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2492
    new-instance v14, Landroid/widget/Button;

    iget-object v8, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v14, v8}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 2493
    invoke-virtual {v14}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v8

    sget v12, Lcom/gunes/tv/R$string;->subtitle_search_languages_button_format:I

    filled-new-array/range {v32 .. v32}, [Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v8, v12, v15}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v14, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 2494
    invoke-virtual {v14, v12}, Landroid/widget/Button;->setTextSize(F)V

    const/4 v8, 0x1

    .line 2495
    invoke-virtual {v14, v8}, Landroid/widget/Button;->setFocusable(Z)V

    const/4 v15, 0x0

    .line 2497
    invoke-direct {v2, v14, v15, v8}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    if-eqz v17, :cond_16

    .line 2499
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v8, v12}, Lcom/gunes/tv/AppColors;->surfaceAlt(Landroid/content/Context;)I

    move-result v8

    goto :goto_b

    :cond_16
    invoke-direct {v2}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v8

    .line 2500
    :goto_b
    new-instance v15, Landroid/widget/Button;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v15, v12}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    if-eqz v17, :cond_17

    .line 2501
    invoke-virtual {v15}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v12

    move-object/from16 v28, v14

    sget v14, Lcom/gunes/tv/R$string;->common_logout:I

    goto :goto_c

    :cond_17
    move-object/from16 v28, v14

    invoke-virtual {v15}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v12

    sget v14, Lcom/gunes/tv/R$string;->common_login:I

    :goto_c
    invoke-virtual {v12, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v15, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 2502
    invoke-virtual {v15, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 2503
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0xa

    .line 2506
    invoke-direct {v2, v14}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    check-cast v12, Landroid/view/ViewGroup$LayoutParams;

    .line 2503
    invoke-virtual {v15, v12}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2507
    invoke-virtual {v15, v8}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 2508
    sget-object v8, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v15}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v15, v8}, Landroid/widget/Button;->setTextColor(I)V

    const/4 v8, 0x1

    .line 2509
    invoke-virtual {v15, v8}, Landroid/widget/Button;->setFocusable(Z)V

    xor-int/lit8 v12, v17, 0x1

    .line 2511
    invoke-direct {v2, v15, v12, v8}, Lcom/gunes/tv/SubtitleManager;->styleActionButton(Landroid/widget/Button;ZZ)V

    .line 2513
    move-object/from16 v14, v28

    check-cast v14, Landroid/view/View;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2514
    move-object v8, v15

    check-cast v8, Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2515
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2517
    new-instance v0, Landroid/widget/TextView;

    iget-object v8, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v17, :cond_18

    .line 2519
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v8

    sget v12, Lcom/gunes/tv/R$string;->subtitle_search_status_logged_in:I

    invoke-virtual {v8, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    goto :goto_d

    .line 2521
    :cond_18
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v8

    sget v12, Lcom/gunes/tv/R$string;->subtitle_search_status_logged_out:I

    invoke-virtual {v8, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    .line 2518
    :goto_d
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41300000    # 11.0f

    .line 2523
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz v17, :cond_19

    const v8, -0xff0100

    goto :goto_e

    :cond_19
    const v8, -0x777778

    .line 2524
    :goto_e
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x2

    .line 2525
    invoke-direct {v2, v8}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v8

    const/4 v12, 0x4

    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    const/4 v12, 0x0

    invoke-virtual {v0, v12, v8, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2527
    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2530
    new-instance v8, Landroid/widget/TextView;

    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2531
    move-object/from16 v0, v22

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41500000    # 13.0f

    .line 2532
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2533
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v8}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v12, 0x4

    .line 2534
    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v0

    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v4

    const/4 v14, 0x0

    invoke-virtual {v8, v14, v0, v14, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v0, 0x8

    .line 2535
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2537
    move-object v4, v8

    check-cast v4, Landroid/view/View;

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2539
    new-instance v4, Landroid/widget/ProgressBar;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v4, v12}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 2540
    invoke-virtual {v4, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2541
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v0, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v12, 0x11

    .line 2545
    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v12, 0x10

    .line 2546
    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    iput v14, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2547
    invoke-direct {v2, v12}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v12

    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2544
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    .line 2541
    invoke-virtual {v4, v0}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2550
    move-object v0, v4

    check-cast v0, Landroid/view/View;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2552
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v0, v12}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 2553
    new-instance v12, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v12, v14}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v12, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v12}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 2554
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0xdc

    .line 2556
    invoke-direct {v2, v14}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v14

    move-object/from16 v18, v4

    const/4 v4, -0x1

    .line 2554
    invoke-direct {v12, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x6

    .line 2557
    invoke-direct {v2, v4}, Lcom/gunes/tv/SubtitleManager;->dp(I)I

    move-result v4

    iput v4, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    check-cast v12, Landroid/view/ViewGroup$LayoutParams;

    .line 2554
    invoke-virtual {v0, v12}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2559
    move-object v4, v0

    check-cast v4, Landroid/view/View;

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2561
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v12, v2, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-direct {v4, v12}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2562
    sget v12, Lcom/gunes/tv/R$string;->dialog_online_subtitle_finder_title:I

    invoke-virtual {v4, v12}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 2563
    move-object/from16 v12, v26

    check-cast v12, Landroid/view/View;

    invoke-virtual {v4, v12}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 2564
    sget v12, Lcom/gunes/tv/R$string;->common_close:I

    const/4 v14, 0x0

    invoke-virtual {v4, v12, v14}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 2565
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 2567
    new-instance v12, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v13

    new-instance v14, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;

    invoke-direct {v14, v4, v2, v10}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;-><init>(Landroid/app/AlertDialog;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V

    invoke-direct {v12, v2, v13, v11, v14}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;)V

    .line 2571
    move-object v13, v12

    check-cast v13, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 2574
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v6, v13}, Landroid/widget/EditText;->setId(I)V

    .line 2575
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v3, v13}, Landroid/widget/Button;->setId(I)V

    .line 2576
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/widget/EditText;->setId(I)V

    .line 2577
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setId(I)V

    .line 2578
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setId(I)V

    .line 2579
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/widget/EditText;->setId(I)V

    .line 2580
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    move-object/from16 v14, v28

    invoke-virtual {v14, v13}, Landroid/widget/Button;->setId(I)V

    .line 2581
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v15, v13}, Landroid/widget/Button;->setId(I)V

    .line 2582
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v13

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/RecyclerView;->setId(I)V

    .line 2584
    invoke-virtual {v3}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v6, v13}, Landroid/widget/EditText;->setNextFocusRightId(I)V

    .line 2585
    invoke-virtual {v1}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v6, v13}, Landroid/widget/EditText;->setNextFocusDownId(I)V

    .line 2586
    invoke-virtual {v6}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v3, v13}, Landroid/widget/Button;->setNextFocusLeftId(I)V

    .line 2587
    invoke-virtual {v5}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v3, v13}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 2589
    invoke-virtual {v6}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/widget/EditText;->setNextFocusUpId(I)V

    .line 2590
    invoke-virtual {v5}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/widget/EditText;->setNextFocusRightId(I)V

    .line 2591
    invoke-virtual {v7}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/widget/EditText;->setNextFocusDownId(I)V

    .line 2593
    invoke-virtual {v3}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setNextFocusUpId(I)V

    .line 2594
    invoke-virtual {v1}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setNextFocusLeftId(I)V

    .line 2595
    invoke-virtual {v9}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 2597
    invoke-virtual {v1}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setNextFocusUpId(I)V

    .line 2598
    invoke-virtual {v9}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setNextFocusRightId(I)V

    .line 2599
    invoke-virtual {v14}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setNextFocusDownId(I)V

    .line 2601
    invoke-virtual {v5}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/widget/EditText;->setNextFocusUpId(I)V

    .line 2602
    invoke-virtual {v7}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/widget/EditText;->setNextFocusLeftId(I)V

    .line 2603
    invoke-virtual {v14}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/widget/EditText;->setNextFocusDownId(I)V

    .line 2605
    invoke-virtual {v7}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v14, v13}, Landroid/widget/Button;->setNextFocusUpId(I)V

    .line 2606
    invoke-virtual {v15}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v14, v13}, Landroid/widget/Button;->setNextFocusRightId(I)V

    .line 2607
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getId()I

    move-result v13

    invoke-virtual {v14, v13}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 2609
    invoke-virtual {v9}, Landroid/widget/EditText;->getId()I

    move-result v13

    invoke-virtual {v15, v13}, Landroid/widget/Button;->setNextFocusUpId(I)V

    .line 2610
    invoke-virtual {v14}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v15, v13}, Landroid/widget/Button;->setNextFocusLeftId(I)V

    .line 2611
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getId()I

    move-result v13

    invoke-virtual {v15, v13}, Landroid/widget/Button;->setNextFocusDownId(I)V

    .line 2613
    invoke-virtual {v14}, Landroid/widget/Button;->getId()I

    move-result v13

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/RecyclerView;->setNextFocusUpId(I)V

    move-object v13, v3

    move-object v3, v7

    move-object v7, v0

    .line 2703
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda21;

    move-object/from16 v19, v4

    move-object v4, v9

    move-object/from16 v34, v23

    move/from16 v9, v29

    move-object v14, v13

    move-object v13, v12

    move-object v12, v1

    move-object v1, v6

    move-object/from16 v6, v18

    move-object/from16 v18, v15

    move-object v15, v5

    move-object/from16 v5, v25

    invoke-direct/range {v0 .. v13}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda21;-><init>(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    move-object/from16 v37, v13

    move-object v13, v1

    move-object v1, v12

    move-object/from16 v12, v37

    invoke-virtual {v14, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2704
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda23;

    move-object/from16 v2, p0

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda23;-><init>(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    invoke-virtual {v15, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2706
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;

    move-object v2, v12

    move-object v12, v1

    move-object v1, v13

    move-object v13, v2

    move-object/from16 v2, p0

    invoke-direct/range {v0 .. v13}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;-><init>(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    move-object/from16 v37, v13

    move-object v13, v1

    move-object v1, v12

    move-object/from16 v12, v37

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2713
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda25;

    invoke-direct/range {v0 .. v12}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda25;-><init>(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2720
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;

    move-object v14, v11

    move-object/from16 v35, v15

    move-object/from16 v36, v18

    move-object/from16 v2, v32

    move-object v11, v8

    move-object v15, v12

    move-object v8, v4

    move v12, v9

    move-object/from16 v4, v28

    move-object v9, v6

    move-object v6, v13

    move-object v13, v10

    move-object v10, v7

    move-object v7, v3

    move-object v3, v5

    move-object v5, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v15}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;-><init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    move-object/from16 v25, v3

    move-object/from16 v18, v9

    move-object/from16 v20, v10

    move v9, v12

    move-object v10, v13

    move-object/from16 v21, v15

    move-object v12, v5

    move-object v13, v6

    move-object v15, v11

    move-object v11, v14

    move-object v14, v4

    invoke-virtual {v14, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2733
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, v16

    move/from16 v2, v17

    move-object/from16 v1, v19

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda27;-><init>(Landroid/app/AlertDialog;ZLcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V

    move-object v2, v3

    move-object v3, v0

    move-object/from16 v0, v36

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2744
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 2745
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager;->styleAlertDialog(Landroid/app/AlertDialog;)V

    .line 2747
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1a

    const/16 v3, 0x12

    invoke-virtual {v0, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_1a
    const/4 v14, -0x2

    .line 2752
    invoke-virtual {v1, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-direct {v2}, Lcom/gunes/tv/SubtitleManager;->getAccentColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_1b
    const/16 v5, 0xa

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    .line 2753
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/SubtitleManager;->styleDialogButtons$default(Lcom/gunes/tv/SubtitleManager;Landroid/app/AlertDialog;ZZZILjava/lang/Object;)V

    .line 2757
    invoke-static/range {v27 .. v27}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 2758
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda15;

    move-object/from16 v1, v35

    invoke-direct {v0, v1}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda15;-><init>(Landroid/widget/Button;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->post(Ljava/lang/Runnable;)Z

    move-object/from16 v1, p0

    move-object v2, v7

    move-object v3, v8

    move v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v0, v12

    move-object v7, v15

    move-object/from16 v5, v18

    move-object/from16 v6, v20

    move-object/from16 v11, v21

    move-object/from16 v4, v25

    .line 2761
    invoke-static/range {v0 .. v11}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchById(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    move-object v2, v1

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void

    :cond_1c
    move-object/from16 v2, p0

    move-object v3, v7

    move-object v4, v8

    move-object v1, v12

    move-object v8, v15

    move-object/from16 v6, v18

    move-object/from16 v7, v20

    move-object/from16 v12, v21

    move-object/from16 v5, v25

    .line 2762
    invoke-static/range {v33 .. v33}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 2763
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda16;

    invoke-direct {v0, v13}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda16;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    .line 2768
    iget-object v0, v2, Lcom/gunes/tv/SubtitleManager;->lifecycleScope:Landroidx/lifecycle/LifecycleCoroutineScope;

    move-object v14, v0

    check-cast v14, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;

    move-object/from16 p1, v3

    move-object/from16 v2, v34

    const/4 v3, 0x0

    invoke-direct {v0, v2, v9, v1, v3}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;-><init>(Ljava/lang/String;ZLandroid/widget/EditText;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v17, v0

    check-cast v17, Lkotlin/jvm/functions/Function2;

    const/16 v18, 0x2

    const/16 v19, 0x0

    const/16 v16, 0x0

    invoke-static/range {v14 .. v19}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object/from16 v2, p1

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v0, v13

    move-object v11, v1

    move-object/from16 v1, p0

    .line 2781
    invoke-static/range {v0 .. v12}, Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog$doSearchByName(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void

    .line 2783
    :cond_1d
    new-instance v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda17;

    invoke-direct {v0, v13}, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda17;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    return-void
.end method

.method public final updateExternalCuesAtCurrentPosition()V
    .locals 5

    .line 296
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->activeExternalCues:Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_0

    .line 297
    :cond_0
    sget-object v1, Lcom/gunes/tv/SubtitleManager;->Companion:Lcom/gunes/tv/SubtitleManager$Companion;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SubtitleManager$Companion;->isSubtitleEnabledPreference$app_release(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 298
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getSubtitleView()Landroidx/media3/ui/SubtitleView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    :cond_1
    :goto_0
    return-void

    .line 301
    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/gunes/tv/SubtitleManager;->currentExternalDelayMs:J

    add-long/2addr v1, v3

    const-wide/16 v3, 0x0

    invoke-static {v1, v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v1

    .line 302
    sget-object v3, Lcom/gunes/tv/SubtitleParserHelper;->INSTANCE:Lcom/gunes/tv/SubtitleParserHelper;

    invoke-virtual {v3, v0, v1, v2}, Lcom/gunes/tv/SubtitleParserHelper;->findActiveCues(Ljava/util/List;J)Ljava/util/List;

    move-result-object v0

    .line 303
    invoke-direct {p0, v0}, Lcom/gunes/tv/SubtitleManager;->handlePlayerCues(Ljava/util/List;)V

    return-void
.end method
