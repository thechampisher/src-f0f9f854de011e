package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ProviderModels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b7\u0018\u00002\u00020\u0001:\u0006\u0012\u0013\u0014\u0015\u0016\u0017BA\b\u0004\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\f\u0082\u0001\u0006\u0018\u0019\u001a\u001b\u001c\u001d¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/Provider;", "", "name", "", "id", "source", "stableId", "posterUrl", "epgSource", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getId", "getSource", "getStableId", "getPosterUrl", "getEpgSource", "Service", "M3u8", "Html", "Xtream", "Mac", "MediaHub", "Lcom/gunes/tv/Provider$Html;", "Lcom/gunes/tv/Provider$M3u8;", "Lcom/gunes/tv/Provider$Mac;", "Lcom/gunes/tv/Provider$MediaHub;", "Lcom/gunes/tv/Provider$Service;", "Lcom/gunes/tv/Provider$Xtream;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public abstract class Provider {
    public static final int $stable = 0;
    private final String epgSource;
    private final String id;
    private final String name;
    private final String posterUrl;
    private final String source;
    private final String stableId;

    public /* synthetic */ Provider(String str, String str2, String str3, String str4, String str5, String str6, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, str5, str6);
    }

    private Provider(String str, String str2, String str3, String str4, String str5, String str6) {
        this.name = str;
        this.id = str2;
        this.source = str3;
        this.stableId = str4;
        this.posterUrl = str5;
        this.epgSource = str6;
    }

    public /* synthetic */ Provider(String str, String str2, String str3, String str4, String str5, String str6, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, (i & 16) != 0 ? null : str5, (i & 32) != 0 ? null : str6, null);
    }

    public final String getName() {
        return this.name;
    }

    public final String getId() {
        return this.id;
    }

    public final String getSource() {
        return this.source;
    }

    public final String getStableId() {
        return this.stableId;
    }

    public final String getPosterUrl() {
        return this.posterUrl;
    }

    public final String getEpgSource() {
        return this.epgSource;
    }

    /* JADX INFO: compiled from: ProviderModels.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/Provider$Service;", "Lcom/gunes/tv/Provider;", "serviceProvider", "Lcom/gunes/tv/ServiceProvider;", "src", "", "<init>", "(Lcom/gunes/tv/ServiceProvider;Ljava/lang/String;)V", "getServiceProvider", "()Lcom/gunes/tv/ServiceProvider;", "getSrc", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Service extends Provider {
        public static final int $stable = 0;
        private final ServiceProvider serviceProvider;
        private final String src;

        public static /* synthetic */ Service copy$default(Service service, ServiceProvider serviceProvider, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                serviceProvider = service.serviceProvider;
            }
            if ((i & 2) != 0) {
                str = service.src;
            }
            return service.copy(serviceProvider, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final ServiceProvider getServiceProvider() {
            return this.serviceProvider;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSrc() {
            return this.src;
        }

        public final Service copy(ServiceProvider serviceProvider, String src) {
            Intrinsics.checkNotNullParameter(serviceProvider, "serviceProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            return new Service(serviceProvider, src);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Service)) {
                return false;
            }
            Service service = (Service) other;
            return Intrinsics.areEqual(this.serviceProvider, service.serviceProvider) && Intrinsics.areEqual(this.src, service.src);
        }

        public int hashCode() {
            return (this.serviceProvider.hashCode() * 31) + this.src.hashCode();
        }

        public String toString() {
            return "Service(serviceProvider=" + this.serviceProvider + ", src=" + this.src + ")";
        }

        public final ServiceProvider getServiceProvider() {
            return this.serviceProvider;
        }

        public final String getSrc() {
            return this.src;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Service(ServiceProvider serviceProvider, String src) {
            super(serviceProvider.getName(), String.valueOf(serviceProvider.getUrl().hashCode()), src, serviceProvider.getStableId(), serviceProvider.getPosterUrl(), serviceProvider.getEpgSource(), null);
            Intrinsics.checkNotNullParameter(serviceProvider, "serviceProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            this.serviceProvider = serviceProvider;
            this.src = src;
        }
    }

    /* JADX INFO: compiled from: ProviderModels.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/Provider$M3u8;", "Lcom/gunes/tv/Provider;", "m3u8Provider", "Lcom/gunes/tv/M3u8Provider;", "src", "", "<init>", "(Lcom/gunes/tv/M3u8Provider;Ljava/lang/String;)V", "getM3u8Provider", "()Lcom/gunes/tv/M3u8Provider;", "getSrc", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class M3u8 extends Provider {
        public static final int $stable = 0;
        private final M3u8Provider m3u8Provider;
        private final String src;

        public static /* synthetic */ M3u8 copy$default(M3u8 m3u8, M3u8Provider m3u8Provider, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                m3u8Provider = m3u8.m3u8Provider;
            }
            if ((i & 2) != 0) {
                str = m3u8.src;
            }
            return m3u8.copy(m3u8Provider, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final M3u8Provider getM3u8Provider() {
            return this.m3u8Provider;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSrc() {
            return this.src;
        }

        public final M3u8 copy(M3u8Provider m3u8Provider, String src) {
            Intrinsics.checkNotNullParameter(m3u8Provider, "m3u8Provider");
            Intrinsics.checkNotNullParameter(src, "src");
            return new M3u8(m3u8Provider, src);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof M3u8)) {
                return false;
            }
            M3u8 m3u8 = (M3u8) other;
            return Intrinsics.areEqual(this.m3u8Provider, m3u8.m3u8Provider) && Intrinsics.areEqual(this.src, m3u8.src);
        }

        public int hashCode() {
            return (this.m3u8Provider.hashCode() * 31) + this.src.hashCode();
        }

        public String toString() {
            return "M3u8(m3u8Provider=" + this.m3u8Provider + ", src=" + this.src + ")";
        }

        public final M3u8Provider getM3u8Provider() {
            return this.m3u8Provider;
        }

        public final String getSrc() {
            return this.src;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public M3u8(M3u8Provider m3u8Provider, String src) {
            super(m3u8Provider.getName(), String.valueOf(m3u8Provider.getSource().hashCode()), src, m3u8Provider.getStableId(), m3u8Provider.getPosterUrl(), m3u8Provider.getEpgSource(), null);
            Intrinsics.checkNotNullParameter(m3u8Provider, "m3u8Provider");
            Intrinsics.checkNotNullParameter(src, "src");
            this.m3u8Provider = m3u8Provider;
            this.src = src;
        }
    }

    /* JADX INFO: compiled from: ProviderModels.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/Provider$Html;", "Lcom/gunes/tv/Provider;", "htmlProvider", "Lcom/gunes/tv/HtmlProvider;", "src", "", "<init>", "(Lcom/gunes/tv/HtmlProvider;Ljava/lang/String;)V", "getHtmlProvider", "()Lcom/gunes/tv/HtmlProvider;", "getSrc", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Html extends Provider {
        public static final int $stable = 0;
        private final HtmlProvider htmlProvider;
        private final String src;

        public static /* synthetic */ Html copy$default(Html html, HtmlProvider htmlProvider, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                htmlProvider = html.htmlProvider;
            }
            if ((i & 2) != 0) {
                str = html.src;
            }
            return html.copy(htmlProvider, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final HtmlProvider getHtmlProvider() {
            return this.htmlProvider;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSrc() {
            return this.src;
        }

        public final Html copy(HtmlProvider htmlProvider, String src) {
            Intrinsics.checkNotNullParameter(htmlProvider, "htmlProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            return new Html(htmlProvider, src);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Html)) {
                return false;
            }
            Html html = (Html) other;
            return Intrinsics.areEqual(this.htmlProvider, html.htmlProvider) && Intrinsics.areEqual(this.src, html.src);
        }

        public int hashCode() {
            return (this.htmlProvider.hashCode() * 31) + this.src.hashCode();
        }

        public String toString() {
            return "Html(htmlProvider=" + this.htmlProvider + ", src=" + this.src + ")";
        }

        public final HtmlProvider getHtmlProvider() {
            return this.htmlProvider;
        }

        public final String getSrc() {
            return this.src;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Html(HtmlProvider htmlProvider, String src) {
            super(htmlProvider.getName(), String.valueOf(htmlProvider.getSource().hashCode()), src, htmlProvider.getStableId(), htmlProvider.getPosterUrl(), htmlProvider.getEpgSource(), null);
            Intrinsics.checkNotNullParameter(htmlProvider, "htmlProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            this.htmlProvider = htmlProvider;
            this.src = src;
        }
    }

    /* JADX INFO: compiled from: ProviderModels.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/Provider$Xtream;", "Lcom/gunes/tv/Provider;", "xtreamProvider", "Lcom/gunes/tv/XtreamProvider;", "src", "", "<init>", "(Lcom/gunes/tv/XtreamProvider;Ljava/lang/String;)V", "getXtreamProvider", "()Lcom/gunes/tv/XtreamProvider;", "getSrc", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Xtream extends Provider {
        public static final int $stable = 0;
        private final String src;
        private final XtreamProvider xtreamProvider;

        public static /* synthetic */ Xtream copy$default(Xtream xtream, XtreamProvider xtreamProvider, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                xtreamProvider = xtream.xtreamProvider;
            }
            if ((i & 2) != 0) {
                str = xtream.src;
            }
            return xtream.copy(xtreamProvider, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final XtreamProvider getXtreamProvider() {
            return this.xtreamProvider;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSrc() {
            return this.src;
        }

        public final Xtream copy(XtreamProvider xtreamProvider, String src) {
            Intrinsics.checkNotNullParameter(xtreamProvider, "xtreamProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            return new Xtream(xtreamProvider, src);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Xtream)) {
                return false;
            }
            Xtream xtream = (Xtream) other;
            return Intrinsics.areEqual(this.xtreamProvider, xtream.xtreamProvider) && Intrinsics.areEqual(this.src, xtream.src);
        }

        public int hashCode() {
            return (this.xtreamProvider.hashCode() * 31) + this.src.hashCode();
        }

        public String toString() {
            return "Xtream(xtreamProvider=" + this.xtreamProvider + ", src=" + this.src + ")";
        }

        public final String getSrc() {
            return this.src;
        }

        public final XtreamProvider getXtreamProvider() {
            return this.xtreamProvider;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Xtream(XtreamProvider xtreamProvider, String src) {
            super(xtreamProvider.getName(), String.valueOf((xtreamProvider.getServerUrl() + xtreamProvider.getUsername()).hashCode()), src, xtreamProvider.getStableId(), xtreamProvider.getPosterUrl(), xtreamProvider.getEpgSource(), null);
            Intrinsics.checkNotNullParameter(xtreamProvider, "xtreamProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            this.xtreamProvider = xtreamProvider;
            this.src = src;
        }
    }

    /* JADX INFO: compiled from: ProviderModels.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/Provider$Mac;", "Lcom/gunes/tv/Provider;", "macProvider", "Lcom/gunes/tv/MacProvider;", "src", "", "<init>", "(Lcom/gunes/tv/MacProvider;Ljava/lang/String;)V", "getMacProvider", "()Lcom/gunes/tv/MacProvider;", "getSrc", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Mac extends Provider {
        public static final int $stable = 0;
        private final MacProvider macProvider;
        private final String src;

        public static /* synthetic */ Mac copy$default(Mac mac, MacProvider macProvider, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                macProvider = mac.macProvider;
            }
            if ((i & 2) != 0) {
                str = mac.src;
            }
            return mac.copy(macProvider, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final MacProvider getMacProvider() {
            return this.macProvider;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSrc() {
            return this.src;
        }

        public final Mac copy(MacProvider macProvider, String src) {
            Intrinsics.checkNotNullParameter(macProvider, "macProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            return new Mac(macProvider, src);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Mac)) {
                return false;
            }
            Mac mac = (Mac) other;
            return Intrinsics.areEqual(this.macProvider, mac.macProvider) && Intrinsics.areEqual(this.src, mac.src);
        }

        public int hashCode() {
            return (this.macProvider.hashCode() * 31) + this.src.hashCode();
        }

        public String toString() {
            return "Mac(macProvider=" + this.macProvider + ", src=" + this.src + ")";
        }

        public final MacProvider getMacProvider() {
            return this.macProvider;
        }

        public final String getSrc() {
            return this.src;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Mac(MacProvider macProvider, String src) {
            super(macProvider.getName(), String.valueOf((macProvider.getPortalUrl() + macProvider.getMacAddress()).hashCode()), src, macProvider.getStableId(), macProvider.getPosterUrl(), macProvider.getEpgSource(), null);
            Intrinsics.checkNotNullParameter(macProvider, "macProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            this.macProvider = macProvider;
            this.src = src;
        }
    }

    /* JADX INFO: compiled from: ProviderModels.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/Provider$MediaHub;", "Lcom/gunes/tv/Provider;", "mediaHubProvider", "Lcom/gunes/tv/MediaHubProvider;", "src", "", "<init>", "(Lcom/gunes/tv/MediaHubProvider;Ljava/lang/String;)V", "getMediaHubProvider", "()Lcom/gunes/tv/MediaHubProvider;", "getSrc", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MediaHub extends Provider {
        public static final int $stable = 0;
        private final MediaHubProvider mediaHubProvider;
        private final String src;

        public static /* synthetic */ MediaHub copy$default(MediaHub mediaHub, MediaHubProvider mediaHubProvider, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                mediaHubProvider = mediaHub.mediaHubProvider;
            }
            if ((i & 2) != 0) {
                str = mediaHub.src;
            }
            return mediaHub.copy(mediaHubProvider, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final MediaHubProvider getMediaHubProvider() {
            return this.mediaHubProvider;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSrc() {
            return this.src;
        }

        public final MediaHub copy(MediaHubProvider mediaHubProvider, String src) {
            Intrinsics.checkNotNullParameter(mediaHubProvider, "mediaHubProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            return new MediaHub(mediaHubProvider, src);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MediaHub)) {
                return false;
            }
            MediaHub mediaHub = (MediaHub) other;
            return Intrinsics.areEqual(this.mediaHubProvider, mediaHub.mediaHubProvider) && Intrinsics.areEqual(this.src, mediaHub.src);
        }

        public int hashCode() {
            return (this.mediaHubProvider.hashCode() * 31) + this.src.hashCode();
        }

        public String toString() {
            return "MediaHub(mediaHubProvider=" + this.mediaHubProvider + ", src=" + this.src + ")";
        }

        public final MediaHubProvider getMediaHubProvider() {
            return this.mediaHubProvider;
        }

        public final String getSrc() {
            return this.src;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public MediaHub(MediaHubProvider mediaHubProvider, String src) {
            super(mediaHubProvider.getName(), String.valueOf(mediaHubProvider.getServerUrl().hashCode()), src, mediaHubProvider.getStableId(), mediaHubProvider.getPosterUrl(), mediaHubProvider.getEpgSource(), null);
            Intrinsics.checkNotNullParameter(mediaHubProvider, "mediaHubProvider");
            Intrinsics.checkNotNullParameter(src, "src");
            this.mediaHubProvider = mediaHubProvider;
            this.src = src;
        }
    }
}
