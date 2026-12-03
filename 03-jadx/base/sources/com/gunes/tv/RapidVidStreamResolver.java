package com.gunes.tv;

import android.net.Uri;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: IframeResolverPipeline.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u000f"}, d2 = {"Lcom/gunes/tv/RapidVidStreamResolver;", "Lcom/gunes/tv/NativeStreamResolver;", "<init>", "()V", "id", "", "getId", "()Ljava/lang/String;", "canHandle", "", ImagesContract.URL, "resolveSync", "Lcom/gunes/tv/ResolvedStreamCandidate;", "initialHeaders", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class RapidVidStreamResolver implements NativeStreamResolver {
    public static final int $stable = 0;
    public static final RapidVidStreamResolver INSTANCE = new RapidVidStreamResolver();
    private static final String id = "NATIVE_RAPIDVID";

    private RapidVidStreamResolver() {
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public String getId() {
        return id;
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public boolean canHandle(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return RapidVidResolver.INSTANCE.isRapidVidUrl(url) || RapidVidResolver.INSTANCE.isFullHdFilmIzleseneUrl(url);
    }

    @Override // com.gunes.tv.NativeStreamResolver
    public ResolvedStreamCandidate resolveSync(String url, Map<String, String> initialHeaders) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        String str;
        String strExtractScxIframeUrlFromHtml;
        Object objM11376constructorimpl3;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        if (RapidVidResolver.INSTANCE.isFullHdFilmIzleseneUrl(url)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                RapidVidStreamResolver rapidVidStreamResolver = this;
                Request.Builder builderUrl = new Request.Builder().url(url);
                String str2 = initialHeaders.get("User-Agent");
                if (str2 == null) {
                    str2 = IframeVideoExtractorConstantsKt.DESKTOP_CHROME_USER_AGENT;
                }
                Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderUrl.header("User-Agent", str2).header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8").header(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7").build()).execute();
                try {
                    Response response = responseExecute;
                    if (response.getIsSuccessful()) {
                        ResponseBody responseBodyBody = response.body();
                        String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                        if (strString == null) {
                            strString = "";
                        }
                        strExtractScxIframeUrlFromHtml = RapidVidResolver.INSTANCE.extractScxIframeUrlFromHtml(strString);
                    } else {
                        strExtractScxIframeUrlFromHtml = null;
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    objM11376constructorimpl = Result.m11376constructorimpl(strExtractScxIframeUrlFromHtml);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                        objM11376constructorimpl = null;
                    }
                    String str3 = (String) objM11376constructorimpl;
                    if (str3 == null) {
                        return null;
                    }
                    if (RapidVidResolver.INSTANCE.isRapidVidUrl(str3)) {
                        RapidVidResolver.ResolvedMedia resolvedMediaResolveSync = RapidVidResolver.INSTANCE.resolveSync(str3, url);
                        if (resolvedMediaResolveSync == null) {
                            return null;
                        }
                        try {
                            Result.Companion companion2 = Result.INSTANCE;
                            RapidVidStreamResolver rapidVidStreamResolver2 = this;
                            Uri uri = Uri.parse(str3);
                            objM11376constructorimpl2 = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
                        } catch (Throwable th) {
                            Result.Companion companion3 = Result.INSTANCE;
                            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                        String str4 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl2) ? null : objM11376constructorimpl2);
                        str = str4 != null ? str4 : "https://rapidvid.org";
                        return new ResolvedStreamCandidate(resolvedMediaResolveSync.getStreamUrl(), resolvedMediaResolveSync.getHeaders(), str + "/", MediaSourceType.HLS, resolvedMediaResolveSync.getSubtitles(), getId(), null, 64, null);
                    }
                    return new ResolvedStreamCandidate("", initialHeaders, url, null, null, getId(), str3, 24, null);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        CloseableKt.closeFinally(responseExecute, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th4));
            }
        } else {
            String str5 = initialHeaders.get(HttpHeaders.REFERER);
            if (str5 == null) {
                str5 = "https://www.fullhdfilmizlesene.now/";
            }
            RapidVidResolver.ResolvedMedia resolvedMediaResolveSync2 = RapidVidResolver.INSTANCE.resolveSync(url, str5);
            if (resolvedMediaResolveSync2 == null) {
                return null;
            }
            try {
                Result.Companion companion5 = Result.INSTANCE;
                RapidVidStreamResolver rapidVidStreamResolver3 = this;
                Uri uri2 = Uri.parse(url);
                objM11376constructorimpl3 = Result.m11376constructorimpl(uri2.getScheme() + "://" + uri2.getHost());
            } catch (Throwable th5) {
                Result.Companion companion6 = Result.INSTANCE;
                objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th5));
            }
            String str6 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl3) ? null : objM11376constructorimpl3);
            str = str6 != null ? str6 : "https://rapidvid.org";
            return new ResolvedStreamCandidate(resolvedMediaResolveSync2.getStreamUrl(), resolvedMediaResolveSync2.getHeaders(), str + "/", MediaSourceType.HLS, resolvedMediaResolveSync2.getSubtitles(), getId(), null, 64, null);
        }
    }
}
