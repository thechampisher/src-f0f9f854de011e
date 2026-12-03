package com.gunes.tv;

import android.content.Context;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import androidx.core.app.NotificationCompat;
import androidx.media3.exoplayer.upstream.CmcdConfiguration;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.IOException;
import java.io.StringReader;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.MediaType;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: compiled from: DlnaController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0012\b\u0007\u0018\u0000 =2\u00020\u0001:\u0002=>B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u001e\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t2\b\b\u0002\u0010\u000b\u001a\u00020\fH\u0086@¢\u0006\u0002\u0010\rJ0\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0086@¢\u0006\u0004\b\u0015\u0010\u0016J\u001e\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0011\u001a\u00020\nH\u0086@¢\u0006\u0004\b\u0018\u0010\u0019J\b\u0010\u001a\u001a\u0004\u0018\u00010\u0013J\u000e\u0010\u001b\u001a\b\u0018\u00010\u001cR\u00020\u001dH\u0002J\u0010\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u0013H\u0002J\u0012\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010#\u001a\u00020\u0013H\u0002J\u0012\u0010$\u001a\u0004\u0018\u00010\n2\u0006\u0010%\u001a\u00020\"H\u0002J\"\u0010&\u001a\u0004\u0018\u00010\n2\u0006\u0010'\u001a\u00020\u00132\u0006\u0010(\u001a\u00020\u00132\u0006\u0010)\u001a\u00020\u0013H\u0002J \u0010*\u001a\u0012\u0012\u0006\u0012\u0004\u0018\u00010\u0013\u0012\u0006\u0012\u0004\u0018\u00010\u00130+2\u0006\u0010,\u001a\u00020-H\u0002J$\u0010.\u001a\u0004\u0018\u00010\u00132\u0006\u0010/\u001a\u00020\u00132\b\u00100\u001a\u0004\u0018\u00010\u00132\u0006\u0010(\u001a\u00020\u0013H\u0002J \u00101\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u00102\u001a\u00020\u0013H\u0002J\u0010\u00103\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\nH\u0002J\u0010\u00104\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\nH\u0002J(\u00105\u001a\u00020\u00102\u0006\u0010/\u001a\u00020\u00132\u0006\u00106\u001a\u00020\u00132\u0006\u00107\u001a\u00020\u00132\u0006\u00108\u001a\u00020\u0013H\u0002J\u0010\u00109\u001a\u00020\u00132\u0006\u00108\u001a\u00020\u0013H\u0002J\u0010\u0010:\u001a\u00020\u00132\u0006\u0010;\u001a\u00020\u0013H\u0002J\u001a\u0010<\u001a\u00020\u00132\u0006\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006?"}, d2 = {"Lcom/gunes/tv/DlnaController;", "", "appContext", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "xmlFactory", "Lorg/xmlpull/v1/XmlPullParserFactory;", "discoverDevices", "", "Lcom/gunes/tv/DlnaDevice;", "timeoutMs", "", "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "setMediaAndPlay", "Lkotlin/Result;", "", "device", "mediaUrl", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "setMediaAndPlay-BWLJW6A", "(Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "stopPlayback", "stopPlayback-gIAlu-s", "(Lcom/gunes/tv/DlnaDevice;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getLocalIpv4Address", "acquireMulticastLock", "Landroid/net/wifi/WifiManager$MulticastLock;", "Landroid/net/wifi/WifiManager;", "createSearchRequest", "", CmcdConfiguration.KEY_STREAM_TYPE, "parseSsdpResponse", "Lcom/gunes/tv/DlnaController$SsdpResponse;", "rawResponse", "fetchDlnaDevice", "response", "parseDeviceDescription", "xml", FirebaseAnalytics.Param.LOCATION, "usn", "parseService", "Lkotlin/Pair;", "parser", "Lorg/xmlpull/v1/XmlPullParser;", "resolveControlUrl", "controlUrl", "urlBase", "setAvTransportUri", "metadata", "play", "stop", "sendSoap", "serviceType", "action", "actionBody", "buildSoapEnvelope", "xmlEscape", "value", "buildDidlMetadata", "Companion", "SsdpResponse", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DlnaController {
    private static final String AV_TRANSPORT_SERVICE = "urn:schemas-upnp-org:service:AVTransport:1";
    private static final String CONTENT_TYPE_XML = "text/xml; charset=\"utf-8\"";
    private static final String SSDP_ADDRESS = "239.255.255.250";
    private static final int SSDP_MX = 2;
    private static final int SSDP_PORT = 1900;
    private static final String TAG = "DlnaController";
    private final Context appContext;
    private final XmlPullParserFactory xmlFactory;
    public static final int $stable = 8;

    public DlnaController(Context appContext) throws XmlPullParserException {
        Intrinsics.checkNotNullParameter(appContext, "appContext");
        this.appContext = appContext;
        XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
        xmlPullParserFactoryNewInstance.setNamespaceAware(true);
        Intrinsics.checkNotNullExpressionValue(xmlPullParserFactoryNewInstance, "apply(...)");
        this.xmlFactory = xmlPullParserFactoryNewInstance;
    }

    /* JADX INFO: compiled from: DlnaController.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/DlnaController$SsdpResponse;", "", FirebaseAnalytics.Param.LOCATION, "", "usn", "<init>", "(Ljava/lang/String;Ljava/lang/String;)V", "getLocation", "()Ljava/lang/String;", "getUsn", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class SsdpResponse {
        private final String location;
        private final String usn;

        public static /* synthetic */ SsdpResponse copy$default(SsdpResponse ssdpResponse, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = ssdpResponse.location;
            }
            if ((i & 2) != 0) {
                str2 = ssdpResponse.usn;
            }
            return ssdpResponse.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getLocation() {
            return this.location;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getUsn() {
            return this.usn;
        }

        public final SsdpResponse copy(String location, String usn) {
            Intrinsics.checkNotNullParameter(location, "location");
            Intrinsics.checkNotNullParameter(usn, "usn");
            return new SsdpResponse(location, usn);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SsdpResponse)) {
                return false;
            }
            SsdpResponse ssdpResponse = (SsdpResponse) other;
            return Intrinsics.areEqual(this.location, ssdpResponse.location) && Intrinsics.areEqual(this.usn, ssdpResponse.usn);
        }

        public int hashCode() {
            return (this.location.hashCode() * 31) + this.usn.hashCode();
        }

        public String toString() {
            return "SsdpResponse(location=" + this.location + ", usn=" + this.usn + ")";
        }

        public SsdpResponse(String location, String usn) {
            Intrinsics.checkNotNullParameter(location, "location");
            Intrinsics.checkNotNullParameter(usn, "usn");
            this.location = location;
            this.usn = usn;
        }

        public final String getLocation() {
            return this.location;
        }

        public final String getUsn() {
            return this.usn;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.DlnaController$discoverDevices$2, reason: invalid class name */
    /* JADX INFO: compiled from: DlnaController.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/DlnaDevice;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.DlnaController$discoverDevices$2", f = "DlnaController.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends DlnaDevice>>, Object> {
        final /* synthetic */ int $timeoutMs;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(int i, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$timeoutMs = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = DlnaController.this.new AnonymousClass2(this.$timeoutMs, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends DlnaDevice>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<DlnaDevice>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<DlnaDevice>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                WifiManager.MulticastLock multicastLockAcquireMulticastLock = DlnaController.this.acquireMulticastLock();
                Unit unit = null;
                try {
                    LinkedHashMap linkedHashMap = new LinkedHashMap();
                    InetAddress byName = InetAddress.getByName(DlnaController.SSDP_ADDRESS);
                    DatagramSocket datagramSocket = new DatagramSocket();
                    int i = this.$timeoutMs;
                    DlnaController dlnaController = DlnaController.this;
                    try {
                        DatagramSocket datagramSocket2 = datagramSocket;
                        datagramSocket2.setReuseAddress(true);
                        datagramSocket2.setBroadcast(true);
                        datagramSocket2.setSoTimeout(800);
                        List listListOf = CollectionsKt.listOf((Object[]) new String[]{"urn:schemas-upnp-org:device:MediaRenderer:1", DlnaController.AV_TRANSPORT_SERVICE});
                        for (int i2 = 0; i2 < 2; i2++) {
                            Iterator it = listListOf.iterator();
                            while (it.hasNext()) {
                                byte[] bArrCreateSearchRequest = dlnaController.createSearchRequest((String) it.next());
                                datagramSocket2.send(new DatagramPacket(bArrCreateSearchRequest, bArrCreateSearchRequest.length, byName, DlnaController.SSDP_PORT));
                            }
                        }
                        long jCurrentTimeMillis = System.currentTimeMillis() + ((long) i);
                        byte[] bArr = new byte[8192];
                        while (System.currentTimeMillis() < jCurrentTimeMillis) {
                            datagramSocket2.setSoTimeout(RangesKt.coerceIn((int) (jCurrentTimeMillis - System.currentTimeMillis()), 250, 900));
                            DatagramPacket datagramPacket = new DatagramPacket(bArr, 8192);
                            try {
                                datagramSocket2.receive(datagramPacket);
                                byte[] data = datagramPacket.getData();
                                Intrinsics.checkNotNullExpressionValue(data, "getData(...)");
                                SsdpResponse ssdpResponse = dlnaController.parseSsdpResponse(new String(data, datagramPacket.getOffset(), datagramPacket.getLength(), Charsets.UTF_8));
                                if (ssdpResponse != null && !linkedHashMap.containsKey(ssdpResponse.getLocation())) {
                                    linkedHashMap.put(ssdpResponse.getLocation(), ssdpResponse);
                                }
                            } catch (SocketTimeoutException unused) {
                            }
                        }
                        Unit unit2 = Unit.INSTANCE;
                        CloseableKt.closeFinally(datagramSocket, null);
                        Collection<SsdpResponse> collectionValues = linkedHashMap.values();
                        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
                        DlnaController dlnaController2 = DlnaController.this;
                        ArrayList arrayList = new ArrayList();
                        for (SsdpResponse ssdpResponse2 : collectionValues) {
                            Intrinsics.checkNotNull(ssdpResponse2);
                            DlnaDevice dlnaDeviceFetchDlnaDevice = dlnaController2.fetchDlnaDevice(ssdpResponse2);
                            if (dlnaDeviceFetchDlnaDevice != null) {
                                arrayList.add(dlnaDeviceFetchDlnaDevice);
                            }
                        }
                        HashSet hashSet = new HashSet();
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj2 : arrayList) {
                            if (hashSet.add(((DlnaDevice) obj2).getUsn())) {
                                arrayList2.add(obj2);
                            }
                        }
                        List listSortedWith = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.DlnaController$discoverDevices$2$invokeSuspend$$inlined$sortedBy$1
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                String friendlyName = ((DlnaDevice) t).getFriendlyName();
                                Locale US = Locale.US;
                                Intrinsics.checkNotNullExpressionValue(US, "US");
                                String lowerCase = friendlyName.toLowerCase(US);
                                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                String friendlyName2 = ((DlnaDevice) t2).getFriendlyName();
                                Locale US2 = Locale.US;
                                Intrinsics.checkNotNullExpressionValue(US2, "US");
                                String lowerCase2 = friendlyName2.toLowerCase(US2);
                                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                return ComparisonsKt.compareValues(lowerCase, lowerCase2);
                            }
                        });
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            if (multicastLockAcquireMulticastLock != null) {
                                multicastLockAcquireMulticastLock.release();
                                unit = Unit.INSTANCE;
                            }
                            Result.m11376constructorimpl(unit);
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                        return listSortedWith;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            CloseableKt.closeFinally(datagramSocket, th2);
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    try {
                        Result.Companion companion3 = Result.INSTANCE;
                        if (multicastLockAcquireMulticastLock != null) {
                            multicastLockAcquireMulticastLock.release();
                            unit = Unit.INSTANCE;
                        }
                        Result.m11376constructorimpl(unit);
                    } catch (Throwable th5) {
                        Result.Companion companion4 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th5));
                    }
                    throw th4;
                }
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    public static /* synthetic */ Object discoverDevices$default(DlnaController dlnaController, int i, Continuation continuation, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 3200;
        }
        return dlnaController.discoverDevices(i, continuation);
    }

    public final Object discoverDevices(int i, Continuation<? super List<DlnaDevice>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(i, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX INFO: renamed from: setMediaAndPlay-BWLJW6A, reason: not valid java name */
    public final Object m10803setMediaAndPlayBWLJW6A(DlnaDevice dlnaDevice, String str, String str2, Continuation<? super Result<Unit>> continuation) {
        DlnaController$setMediaAndPlay$1 dlnaController$setMediaAndPlay$1;
        if (continuation instanceof DlnaController$setMediaAndPlay$1) {
            dlnaController$setMediaAndPlay$1 = (DlnaController$setMediaAndPlay$1) continuation;
            if ((dlnaController$setMediaAndPlay$1.label & Integer.MIN_VALUE) != 0) {
                dlnaController$setMediaAndPlay$1.label -= Integer.MIN_VALUE;
            } else {
                dlnaController$setMediaAndPlay$1 = new DlnaController$setMediaAndPlay$1(this, continuation);
            }
        } else {
            dlnaController$setMediaAndPlay$1 = new DlnaController$setMediaAndPlay$1(this, continuation);
        }
        Object objWithContext = dlnaController$setMediaAndPlay$1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = dlnaController$setMediaAndPlay$1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objWithContext);
            CoroutineDispatcher io2 = Dispatchers.getIO();
            DlnaController$setMediaAndPlay$2 dlnaController$setMediaAndPlay$2 = new DlnaController$setMediaAndPlay$2(this, dlnaDevice, str, str2, null);
            dlnaController$setMediaAndPlay$1.L$0 = SpillingKt.nullOutSpilledVariable(dlnaDevice);
            dlnaController$setMediaAndPlay$1.L$1 = SpillingKt.nullOutSpilledVariable(str);
            dlnaController$setMediaAndPlay$1.L$2 = SpillingKt.nullOutSpilledVariable(str2);
            dlnaController$setMediaAndPlay$1.label = 1;
            objWithContext = BuildersKt.withContext(io2, dlnaController$setMediaAndPlay$2, dlnaController$setMediaAndPlay$1);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objWithContext);
        }
        return ((Result) objWithContext).getValue();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX INFO: renamed from: stopPlayback-gIAlu-s, reason: not valid java name */
    public final Object m10804stopPlaybackgIAlus(DlnaDevice dlnaDevice, Continuation<? super Result<Unit>> continuation) {
        DlnaController$stopPlayback$1 dlnaController$stopPlayback$1;
        if (continuation instanceof DlnaController$stopPlayback$1) {
            dlnaController$stopPlayback$1 = (DlnaController$stopPlayback$1) continuation;
            if ((dlnaController$stopPlayback$1.label & Integer.MIN_VALUE) != 0) {
                dlnaController$stopPlayback$1.label -= Integer.MIN_VALUE;
            } else {
                dlnaController$stopPlayback$1 = new DlnaController$stopPlayback$1(this, continuation);
            }
        } else {
            dlnaController$stopPlayback$1 = new DlnaController$stopPlayback$1(this, continuation);
        }
        Object objWithContext = dlnaController$stopPlayback$1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = dlnaController$stopPlayback$1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objWithContext);
            CoroutineDispatcher io2 = Dispatchers.getIO();
            DlnaController$stopPlayback$2 dlnaController$stopPlayback$2 = new DlnaController$stopPlayback$2(this, dlnaDevice, null);
            dlnaController$stopPlayback$1.L$0 = SpillingKt.nullOutSpilledVariable(dlnaDevice);
            dlnaController$stopPlayback$1.label = 1;
            objWithContext = BuildersKt.withContext(io2, dlnaController$stopPlayback$2, dlnaController$stopPlayback$1);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objWithContext);
        }
        return ((Result) objWithContext).getValue();
    }

    public final String getLocalIpv4Address() {
        Object objM11376constructorimpl;
        String hostAddress;
        WifiInfo connectionInfo;
        try {
            Object systemService = this.appContext.getApplicationContext().getSystemService("wifi");
            WifiManager wifiManager = systemService instanceof WifiManager ? (WifiManager) systemService : null;
            int ipAddress = (wifiManager == null || (connectionInfo = wifiManager.getConnectionInfo()) == null) ? 0 : connectionInfo.getIpAddress();
            if (ipAddress != 0) {
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                String str = String.format(Locale.US, "%d.%d.%d.%d", Arrays.copyOf(new Object[]{Integer.valueOf(ipAddress & 255), Integer.valueOf((ipAddress >> 8) & 255), Integer.valueOf((ipAddress >> 16) & 255), Integer.valueOf((ipAddress >> 24) & 255)}, 4));
                Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                return str;
            }
        } catch (Exception unused) {
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            DlnaController dlnaController = this;
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            if (networkInterfaces != null) {
                loop0: while (true) {
                    if (!networkInterfaces.hasMoreElements()) {
                        hostAddress = null;
                        break;
                    }
                    NetworkInterface networkInterfaceNextElement = networkInterfaces.nextElement();
                    if (networkInterfaceNextElement.isUp() && !networkInterfaceNextElement.isLoopback()) {
                        Enumeration<InetAddress> inetAddresses = networkInterfaceNextElement.getInetAddresses();
                        while (inetAddresses.hasMoreElements()) {
                            InetAddress inetAddressNextElement = inetAddresses.nextElement();
                            if ((inetAddressNextElement instanceof Inet4Address) && !((Inet4Address) inetAddressNextElement).isLoopbackAddress()) {
                                hostAddress = ((Inet4Address) inetAddressNextElement).getHostAddress();
                                break loop0;
                            }
                        }
                    }
                }
            } else {
                hostAddress = null;
                break;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(hostAddress);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final WifiManager.MulticastLock acquireMulticastLock() {
        Object objM11376constructorimpl;
        WifiManager.MulticastLock multicastLockCreateMulticastLock;
        try {
            Result.Companion companion = Result.INSTANCE;
            DlnaController dlnaController = this;
            Object systemService = this.appContext.getApplicationContext().getSystemService("wifi");
            WifiManager wifiManager = systemService instanceof WifiManager ? (WifiManager) systemService : null;
            if (wifiManager == null) {
                multicastLockCreateMulticastLock = null;
            } else {
                multicastLockCreateMulticastLock = wifiManager.createMulticastLock("gunes_tv_dlna_lock");
                multicastLockCreateMulticastLock.setReferenceCounted(false);
                multicastLockCreateMulticastLock.acquire();
            }
            objM11376constructorimpl = Result.m11376constructorimpl(multicastLockCreateMulticastLock);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (WifiManager.MulticastLock) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final byte[] createSearchRequest(String st) {
        StringBuilder sb = new StringBuilder("M-SEARCH * HTTP/1.1\r\nHOST: 239.255.255.250:1900\r\nMAN: \"ssdp:discover\"\r\nMX: 2\r\n");
        sb.append("ST: " + st + "\r\n");
        sb.append("\r\n");
        byte[] bytes = sb.toString().getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        return bytes;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SsdpResponse parseSsdpResponse(String rawResponse) {
        List listSplit$default = StringsKt.split$default((CharSequence) rawResponse, new String[]{"\r\n", "\n"}, false, 0, 6, (Object) null);
        if (listSplit$default.isEmpty() || !StringsKt.startsWith((String) CollectionsKt.first(listSplit$default), "HTTP/1.1 200", true)) {
            return null;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (String str : CollectionsKt.drop(listSplit$default, 1)) {
            int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str, AbstractJsonLexerKt.COLON, 0, false, 6, (Object) null);
            if (iIndexOf$default > 0) {
                String strSubstring = str.substring(0, iIndexOf$default);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                String string = StringsKt.trim((CharSequence) strSubstring).toString();
                Locale US = Locale.US;
                Intrinsics.checkNotNullExpressionValue(US, "US");
                String lowerCase = string.toLowerCase(US);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String strSubstring2 = str.substring(iIndexOf$default + 1);
                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                String string2 = StringsKt.trim((CharSequence) strSubstring2).toString();
                if (string2.length() > 0) {
                    linkedHashMap.put(lowerCase, string2);
                }
            }
        }
        String str2 = (String) linkedHashMap.get(FirebaseAnalytics.Param.LOCATION);
        if (str2 == null) {
            return null;
        }
        String str3 = (String) linkedHashMap.get("usn");
        if (str3 == null) {
            str3 = str2;
        }
        return new SsdpResponse(str2, str3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final DlnaDevice fetchDlnaDevice(SsdpResponse response) {
        Object objM11376constructorimpl;
        DlnaDevice deviceDescription;
        try {
            Result.Companion companion = Result.INSTANCE;
            DlnaController dlnaController = this;
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(response.getLocation()).get().header("Connection", "close").build()).execute();
            try {
                Response response2 = responseExecute;
                if (response2.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response2.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    deviceDescription = StringsKt.isBlank(strString) ? null : parseDeviceDescription(strString, response.getLocation(), response.getUsn());
                }
                CloseableKt.closeFinally(responseExecute, null);
                objM11376constructorimpl = Result.m11376constructorimpl(deviceDescription);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        return (DlnaDevice) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    private final DlnaDevice parseDeviceDescription(String xml, String location, String usn) throws XmlPullParserException, IOException {
        String str;
        String str2;
        XmlPullParser xmlPullParserNewPullParser = this.xmlFactory.newPullParser();
        xmlPullParserNewPullParser.setInput(new StringReader(xml));
        String string = "";
        String strResolveControlUrl = null;
        String str3 = AV_TRANSPORT_SERVICE;
        String string2 = null;
        for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
            if (eventType == 2) {
                String name = xmlPullParserNewPullParser.getName();
                Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                Locale US = Locale.US;
                Intrinsics.checkNotNullExpressionValue(US, "US");
                String lowerCase = name.toLowerCase(US);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                int iHashCode = lowerCase.hashCode();
                if (iHashCode != -169771840) {
                    if (iHashCode != 462886326) {
                        if (iHashCode == 1984153269 && lowerCase.equals(NotificationCompat.CATEGORY_SERVICE)) {
                            Intrinsics.checkNotNull(xmlPullParserNewPullParser);
                            Pair<String, String> service = parseService(xmlPullParserNewPullParser);
                            String strComponent1 = service.component1();
                            String strComponent2 = service.component2();
                            String str4 = strComponent1;
                            if (str4 != null && !StringsKt.isBlank(str4) && (str2 = strComponent2) != null && !StringsKt.isBlank(str2) && StringsKt.contains((CharSequence) str4, (CharSequence) "AVTransport", true)) {
                                strResolveControlUrl = resolveControlUrl(strComponent2, string2, location);
                                str3 = strComponent1;
                            }
                        }
                    } else if (lowerCase.equals("friendlyname") && StringsKt.isBlank(string)) {
                        String strNextText = xmlPullParserNewPullParser.nextText();
                        Intrinsics.checkNotNullExpressionValue(strNextText, "nextText(...)");
                        string = StringsKt.trim((CharSequence) strNextText).toString();
                    }
                } else if (lowerCase.equals("urlbase") && ((str = string2) == null || StringsKt.isBlank(str))) {
                    String strNextText2 = xmlPullParserNewPullParser.nextText();
                    Intrinsics.checkNotNullExpressionValue(strNextText2, "nextText(...)");
                    string2 = StringsKt.trim((CharSequence) strNextText2).toString();
                }
            }
        }
        if (strResolveControlUrl == null) {
            return null;
        }
        String str5 = string;
        if (StringsKt.isBlank(str5)) {
            String strSubstringBefore$default = StringsKt.substringBefore$default(usn, "::", (String) null, 2, (Object) null);
            if (StringsKt.isBlank(strSubstringBefore$default)) {
                strSubstringBefore$default = "DLNA Device";
            }
            str5 = strSubstringBefore$default;
        }
        return new DlnaDevice(str5, location, usn, strResolveControlUrl, str3);
    }

    private final Pair<String, String> parseService(XmlPullParser parser) throws XmlPullParserException, IOException {
        int depth = parser.getDepth();
        String string = null;
        String string2 = null;
        while (true) {
            int next = parser.next();
            if (next == 1 || (next == 3 && parser.getDepth() == depth && StringsKt.equals(parser.getName(), NotificationCompat.CATEGORY_SERVICE, true))) {
                break;
            }
            if (next == 2) {
                String name = parser.getName();
                Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                Locale US = Locale.US;
                Intrinsics.checkNotNullExpressionValue(US, "US");
                String lowerCase = name.toLowerCase(US);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (Intrinsics.areEqual(lowerCase, "servicetype")) {
                    String strNextText = parser.nextText();
                    Intrinsics.checkNotNullExpressionValue(strNextText, "nextText(...)");
                    string = StringsKt.trim((CharSequence) strNextText).toString();
                } else if (Intrinsics.areEqual(lowerCase, "controlurl")) {
                    String strNextText2 = parser.nextText();
                    Intrinsics.checkNotNullExpressionValue(strNextText2, "nextText(...)");
                    string2 = StringsKt.trim((CharSequence) strNextText2).toString();
                }
            }
        }
        return TuplesKt.to(string, string2);
    }

    private final String resolveControlUrl(String controlUrl, String urlBase, String location) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            DlnaController dlnaController = this;
            if (!StringsKt.startsWith(controlUrl, "http://", true) && !StringsKt.startsWith(controlUrl, "https://", true)) {
                String str = urlBase;
                if (str == null || StringsKt.isBlank(str)) {
                    controlUrl = new URL(new URL(location), controlUrl).toString();
                    Intrinsics.checkNotNullExpressionValue(controlUrl, "toString(...)");
                } else {
                    controlUrl = new URL(new URL(urlBase), controlUrl).toString();
                    Intrinsics.checkNotNullExpressionValue(controlUrl, "toString(...)");
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(controlUrl);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        return (String) objM11376constructorimpl;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setAvTransportUri(DlnaDevice device, String mediaUrl, String metadata) throws IOException {
        sendSoap(device.getAvTransportControlUrl(), device.getAvTransportServiceType(), "SetAVTransportURI", StringsKt.trimIndent("\n            <u:SetAVTransportURI xmlns:u=\"" + device.getAvTransportServiceType() + "\">\n              <InstanceID>0</InstanceID>\n              <CurrentURI>" + xmlEscape(mediaUrl) + "</CurrentURI>\n              <CurrentURIMetaData>" + metadata + "</CurrentURIMetaData>\n            </u:SetAVTransportURI>\n        "));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void play(DlnaDevice device) throws IOException {
        sendSoap(device.getAvTransportControlUrl(), device.getAvTransportServiceType(), "Play", StringsKt.trimIndent("\n            <u:Play xmlns:u=\"" + device.getAvTransportServiceType() + "\">\n              <InstanceID>0</InstanceID>\n              <Speed>1</Speed>\n            </u:Play>\n        "));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void stop(DlnaDevice device) throws IOException {
        sendSoap(device.getAvTransportControlUrl(), device.getAvTransportServiceType(), "Stop", StringsKt.trimIndent("\n            <u:Stop xmlns:u=\"" + device.getAvTransportServiceType() + "\">\n              <InstanceID>0</InstanceID>\n            </u:Stop>\n        "));
    }

    private final void sendSoap(String controlUrl, String serviceType, String action, String actionBody) throws IOException {
        Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(controlUrl).post(RequestBody.INSTANCE.create(buildSoapEnvelope(actionBody), MediaType.INSTANCE.get(CONTENT_TYPE_XML))).header("Content-Type", CONTENT_TYPE_XML).header("SOAPACTION", "\"" + serviceType + "#" + action + "\"").header("Connection", "close").build()).execute();
        try {
            Response response = responseExecute;
            if (!response.getIsSuccessful()) {
                ResponseBody responseBodyBody = response.body();
                String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                if (strString == null) {
                    strString = "";
                }
                throw new IllegalStateException("DLNA action " + action + " failed (" + response.code() + "): " + StringsKt.take(strString, 180));
            }
            Unit unit = Unit.INSTANCE;
            CloseableKt.closeFinally(responseExecute, null);
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(responseExecute, th);
                throw th2;
            }
        }
    }

    private final String buildSoapEnvelope(String actionBody) {
        return StringsKt.trimIndent("\n            <?xml version=\"1.0\" encoding=\"utf-8\"?>\n            <s:Envelope xmlns:s=\"http://schemas.xmlsoap.org/soap/envelope/\" s:encodingStyle=\"http://schemas.xmlsoap.org/soap/encoding/\">\n              <s:Body>\n                " + actionBody + "\n              </s:Body>\n            </s:Envelope>\n        ");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String xmlEscape(String value) {
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(value, "&", "&amp;", false, 4, (Object) null), "<", "&lt;", false, 4, (Object) null), ">", "&gt;", false, 4, (Object) null), "\"", "&quot;", false, 4, (Object) null), "'", "&apos;", false, 4, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:8:0x000f  */
    public final String buildDidlMetadata(String mediaUrl, String title) {
        if (title == null) {
            title = "Gunes TV";
        } else {
            if (StringsKt.isBlank(title)) {
                title = null;
            }
            if (title == null) {
                title = "Gunes TV";
            }
        }
        return StringsKt.trimIndent("\n            <DIDL-Lite xmlns:dc=\"http://purl.org/dc/elements/1.1/\" xmlns:upnp=\"urn:schemas-upnp-org:metadata-1-0/upnp/\" xmlns=\"urn:schemas-upnp-org:metadata-1-0/DIDL-Lite/\">\n              <item id=\"0\" parentID=\"-1\" restricted=\"1\">\n                <dc:title>" + title + "</dc:title>\n                <upnp:class>object.item.videoItem</upnp:class>\n                <res protocolInfo=\"http-get:*:*:*\">" + mediaUrl + "</res>\n              </item>\n            </DIDL-Lite>\n        ");
    }
}
