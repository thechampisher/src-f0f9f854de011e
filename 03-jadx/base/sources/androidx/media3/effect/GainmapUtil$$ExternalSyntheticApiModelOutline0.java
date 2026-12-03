package androidx.media3.effect;

import android.graphics.Gainmap;
import android.hardware.HardwareBuffer;
import android.media.ImageWriter;
import android.media.MediaRoute2Info;
import android.media.MediaRouter2;
import android.media.MediaRouter2$ControllerCallback;
import android.media.MediaRouter2$RouteCallback;
import android.media.RouteDiscoveryPreference;
import android.media.metrics.NetworkEvent;
import android.media.metrics.PlaybackMetrics;
import android.net.http.HttpEngine;
import android.net.http.NetworkException;
import android.net.http.UrlResponseInfo;
import android.view.Surface;
import java.util.List;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes6.dex */
public final /* synthetic */ class GainmapUtil$$ExternalSyntheticApiModelOutline0 {
    public static /* bridge */ /* synthetic */ Gainmap m(Object obj) {
        return (Gainmap) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ HardwareBuffer m9527m(Object obj) {
        return (HardwareBuffer) obj;
    }

    public static /* synthetic */ ImageWriter.Builder m(Surface surface) {
        return new ImageWriter.Builder(surface);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ MediaRoute2Info m9528m(Object obj) {
        return (MediaRoute2Info) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ MediaRouter2$ControllerCallback m9529m(Object obj) {
        return (MediaRouter2$ControllerCallback) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ MediaRouter2$RouteCallback m9530m(Object obj) {
        return (MediaRouter2$RouteCallback) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ MediaRouter2 m9531m(Object obj) {
        return (MediaRouter2) obj;
    }

    public static /* synthetic */ RouteDiscoveryPreference.Builder m(List list, boolean z) {
        return new RouteDiscoveryPreference.Builder(list, z);
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ NetworkEvent.Builder m9532m() {
        return new NetworkEvent.Builder();
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ PlaybackMetrics.Builder m9533m() {
        return new PlaybackMetrics.Builder();
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ PlaybackMetrics.Builder m9534m(Object obj) {
        return (PlaybackMetrics.Builder) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ HttpEngine m9536m(Object obj) {
        return (HttpEngine) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ NetworkException m9537m(Object obj) {
        return (NetworkException) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ UrlResponseInfo m9538m(Object obj) {
        return (UrlResponseInfo) obj;
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* synthetic */ void m9543m() {
    }

    /* JADX INFO: renamed from: m, reason: collision with other method in class */
    public static /* bridge */ /* synthetic */ boolean m9548m(Object obj) {
        return obj instanceof NetworkException;
    }

    public static /* synthetic */ void m$1() {
    }
}
