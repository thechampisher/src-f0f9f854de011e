package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdya {
    public static final zzgvm zza;
    public static final zzgvm zzb;
    private final String zzc;
    private final zzdxz zzd;
    private final zzdxz zze;

    static {
        zzdxz zzdxzVar = zzdxz.PUBLIC_API_CALL;
        zzdxz zzdxzVar2 = zzdxz.PUBLIC_API_CALLBACK;
        zzdya zzdyaVar = new zzdya("tqgt", zzdxzVar, zzdxzVar2);
        zzdxz zzdxzVar3 = zzdxz.DYNAMITE_ENTER;
        zzdya zzdyaVar2 = new zzdya("l.dl", zzdxzVar, zzdxzVar3);
        zzdxz zzdxzVar4 = zzdxz.READ_FROM_DISK_START;
        zzdya zzdyaVar3 = new zzdya("l.rccde", zzdxzVar3, zzdxzVar4);
        zzdya zzdyaVar4 = new zzdya("l.rfd", zzdxzVar4, zzdxz.READ_FROM_DISK_END);
        zzdxz zzdxzVar5 = zzdxz.CLIENT_SIGNALS_START;
        zzdya zzdyaVar5 = new zzdya("l.rcc", zzdxzVar3, zzdxzVar5);
        zzdxz zzdxzVar6 = zzdxz.CLIENT_SIGNALS_END;
        zzdya zzdyaVar6 = new zzdya("l.cs", zzdxzVar5, zzdxzVar6);
        zzdya zzdyaVar7 = new zzdya("l.cts", zzdxzVar6, zzdxz.SERVICE_CONNECTED);
        zzdxz zzdxzVar7 = zzdxz.GMS_SIGNALS_START;
        zzdxz zzdxzVar8 = zzdxz.GMS_SIGNALS_END;
        zzdya zzdyaVar8 = new zzdya("l.gs", zzdxzVar7, zzdxzVar8);
        zzdxz zzdxzVar9 = zzdxz.GET_SIGNALS_SDKCORE_START;
        zzdya zzdyaVar9 = new zzdya("l.jse", zzdxzVar8, zzdxzVar9);
        zzdxz zzdxzVar10 = zzdxz.GET_SIGNALS_SDKCORE_END;
        zzdya zzdyaVar10 = new zzdya("l.gs-sdkcore", zzdxzVar9, zzdxzVar10);
        zzdya zzdyaVar11 = new zzdya("l.gs-pp", zzdxzVar10, zzdxzVar2);
        zzdxz zzdxzVar11 = zzdxz.RENDERING_START;
        zzdya zzdyaVar12 = new zzdya("l.render", zzdxzVar11, zzdxzVar2);
        zzdxz zzdxzVar12 = zzdxz.RENDERING_WEBVIEW_CREATION_START;
        zzdya zzdyaVar13 = new zzdya("l.render.pre", zzdxzVar11, zzdxzVar12);
        zzdxz zzdxzVar13 = zzdxz.RENDERING_WEBVIEW_CREATION_END;
        zzdya zzdyaVar14 = new zzdya("l.render.wvc", zzdxzVar12, zzdxzVar13);
        zzdya zzdyaVar15 = new zzdya("l.render.acc", zzdxzVar13, zzdxz.RENDERING_AD_COMPONENT_CREATION_END);
        zzdya zzdyaVar16 = new zzdya("l.render.cfg-wv", zzdxz.RENDERING_CONFIGURE_WEBVIEW_START, zzdxz.RENDERING_CONFIGURE_WEBVIEW_END);
        zzdxz zzdxzVar14 = zzdxz.RENDERING_WEBVIEW_LOAD_HTML_START;
        zzdxz zzdxzVar15 = zzdxz.RENDERING_WEBVIEW_LOAD_HTML_END;
        zza = zzgvm.zzo(zzdyaVar, zzdyaVar2, zzdyaVar3, zzdyaVar4, zzdyaVar5, zzdyaVar6, zzdyaVar7, zzdyaVar8, zzdyaVar9, zzdyaVar10, zzdyaVar11, zzdyaVar12, zzdyaVar13, zzdyaVar14, zzdyaVar15, zzdyaVar16, new zzdya("l.render.wvlh", zzdxzVar14, zzdxzVar15), new zzdya("l.render.post", zzdxzVar15, zzdxzVar2), new zzdya("l.sodv", zzdxz.SIGNAL_ON_DISK_VALIDATION_START, zzdxz.SIGNAL_ON_DISK_VALIDATION_END), new zzdya("l.sodck", zzdxz.SIGNAL_ON_DISK_CACHE_KEY_START, zzdxz.SIGNAL_ON_DISK_CACHE_KEY_END), new zzdya("l.sodrar", zzdxz.SIGNAL_ON_DISK_READ_AND_REMOVE_START, zzdxz.SIGNAL_ON_DISK_READ_AND_REMOVE_END), new zzdya("l.soddc", zzdxz.SIGNAL_ON_DISK_DECODE_START, zzdxz.SIGNAL_ON_DISK_DECODE_END));
        zzdxz zzdxzVar16 = zzdxz.PUBLIC_API_CALL;
        zzdxz zzdxzVar17 = zzdxz.PUBLIC_API_CALLBACK;
        zzdya zzdyaVar17 = new zzdya("l.al", zzdxzVar16, zzdxzVar17);
        zzdxz zzdxzVar18 = zzdxz.DYNAMITE_ENTER;
        zzdya zzdyaVar18 = new zzdya("l.al2", zzdxzVar18, zzdxzVar17);
        zzdya zzdyaVar19 = new zzdya("l.dl", zzdxzVar16, zzdxzVar18);
        zzdxz zzdxzVar19 = zzdxz.CLIENT_SIGNALS_START;
        zzdya zzdyaVar20 = new zzdya("l.rcc", zzdxzVar18, zzdxzVar19);
        zzdxz zzdxzVar20 = zzdxz.CLIENT_SIGNALS_END;
        zzdya zzdyaVar21 = new zzdya("l.cs", zzdxzVar19, zzdxzVar20);
        zzdya zzdyaVar22 = new zzdya("l.cts", zzdxzVar20, zzdxz.SERVICE_CONNECTED);
        zzdxz zzdxzVar21 = zzdxz.GMS_SIGNALS_START;
        zzdxz zzdxzVar22 = zzdxz.GMS_SIGNALS_END;
        zzdya zzdyaVar23 = new zzdya("l.gs", zzdxzVar21, zzdxzVar22);
        zzdxz zzdxzVar23 = zzdxz.GET_AD_DICTIONARY_SDKCORE_START;
        zzdya zzdyaVar24 = new zzdya("l.jse", zzdxzVar22, zzdxzVar23);
        zzdxz zzdxzVar24 = zzdxz.GET_AD_DICTIONARY_SDKCORE_END;
        zzdya zzdyaVar25 = new zzdya("l.gad-js", zzdxzVar23, zzdxzVar24);
        zzdxz zzdxzVar25 = zzdxz.HTTP_RESPONSE_READY;
        zzdya zzdyaVar26 = new zzdya("l.http", zzdxzVar24, zzdxzVar25);
        zzdxz zzdxzVar26 = zzdxz.SCAR_PRELOADER_READY;
        zzdya zzdyaVar27 = new zzdya("l.slas.pre", zzdxzVar16, zzdxzVar26);
        zzdxz zzdxzVar27 = zzdxz.SCAR_PRELOADER_PROCESSING_DONE;
        zzdya zzdyaVar28 = new zzdya("l.slas.prel.p", zzdxzVar26, zzdxzVar27);
        zzdxz zzdxzVar28 = zzdxz.NORMALIZATION_AD_RESPONSE_START;
        zzdya zzdyaVar29 = new zzdya("l.jse-nml", zzdxzVar25, zzdxzVar28);
        zzdya zzdyaVar30 = new zzdya("l.jse-nml", zzdxzVar27, zzdxzVar28);
        zzdxz zzdxzVar29 = zzdxz.NORMALIZATION_AD_RESPONSE_END;
        zzdya zzdyaVar31 = new zzdya("l.nml-js", zzdxzVar28, zzdxzVar29);
        zzdxz zzdxzVar30 = zzdxz.BINDER_CALL_START;
        zzdya zzdyaVar32 = new zzdya("l.nml-gmsg", zzdxzVar29, zzdxzVar30);
        zzdxz zzdxzVar31 = zzdxz.SERVER_RESPONSE_PARSE_START;
        zzdya zzdyaVar33 = new zzdya("l.nml-gmsg.s2s", zzdxzVar29, zzdxzVar31);
        zzdya zzdyaVar34 = new zzdya("l.binder", zzdxzVar30, zzdxzVar31);
        zzdxz zzdxzVar32 = zzdxz.RENDERING_START;
        zzdya zzdyaVar35 = new zzdya("l.sr", zzdxzVar31, zzdxzVar32);
        zzdya zzdyaVar36 = new zzdya("l.render", zzdxzVar32, zzdxzVar17);
        zzdya zzdyaVar37 = new zzdya("l.t2", zzdxz.RENDERING_ADSTRING_TYPE2_FETCH_START, zzdxz.RENDERING_ADSTRING_TYPE2_FETCH_END);
        zzdxz zzdxzVar33 = zzdxz.RENDERING_NATIVE_ADS_NATIVE_JS_WEBVIEW_START;
        zzdxz zzdxzVar34 = zzdxz.RENDERING_NATIVE_ADS_PREPROCESS_START;
        zzdya zzdyaVar38 = new zzdya("l.render.na.js", zzdxzVar33, zzdxzVar34);
        zzdya zzdyaVar39 = new zzdya("l.render.na.prep", zzdxzVar34, zzdxz.RENDERING_NATIVE_ADS_PREPROCESS_END);
        zzdya zzdyaVar40 = new zzdya("l.render.na.lna", zzdxz.RENDERING_NATIVE_ASSETS_LOADING_START, zzdxz.RENDERING_NATIVE_ASSETS_LOADING_END);
        zzdxz zzdxzVar35 = zzdxz.RENDERING_WEBVIEW_CREATION_START;
        zzdxz zzdxzVar36 = zzdxz.RENDERING_WEBVIEW_CREATION_END;
        zzdya zzdyaVar41 = new zzdya("l.render.wvc", zzdxzVar35, zzdxzVar36);
        zzdya zzdyaVar42 = new zzdya("l.render.acc", zzdxzVar36, zzdxz.RENDERING_AD_COMPONENT_CREATION_END);
        zzdxz zzdxzVar37 = zzdxz.RENDERING_CONFIGURE_WEBVIEW_START;
        zzdxz zzdxzVar38 = zzdxz.RENDERING_CONFIGURE_WEBVIEW_END;
        zzdya zzdyaVar43 = new zzdya("l.render.cfg-wv", zzdxzVar37, zzdxzVar38);
        zzdya zzdyaVar44 = new zzdya("l.render.pre", zzdxzVar32, zzdxzVar35);
        zzdxz zzdxzVar39 = zzdxz.RENDERING_WEBVIEW_LOAD_HTML_END;
        zzdya zzdyaVar45 = new zzdya("l.render.post", zzdxzVar39, zzdxzVar17);
        zzdya zzdyaVar46 = new zzdya("l.render.na.post", zzdxzVar38, zzdxzVar17);
        zzdya zzdyaVar47 = new zzdya("l.render.wvlh", zzdxz.RENDERING_WEBVIEW_LOAD_HTML_START, zzdxzVar39);
        zzdya zzdyaVar48 = new zzdya("l.na.b", zzdxz.NATIVE_ASSETS_LOADING_BASIC_START, zzdxz.NATIVE_ASSETS_LOADING_BASIC_END);
        zzdya zzdyaVar49 = new zzdya("l.na.im", zzdxz.NATIVE_ASSETS_LOADING_IMAGE_START, zzdxz.NATIVE_ASSETS_LOADING_IMAGE_END);
        zzdya zzdyaVar50 = new zzdya("l.na.imc", zzdxz.NATIVE_ASSETS_LOADING_IMAGE_COMPOSITION_START, zzdxz.NATIVE_ASSETS_LOADING_IMAGE_COMPOSITION_END);
        zzdya zzdyaVar51 = new zzdya("l.na.l", zzdxz.NATIVE_ASSETS_LOADING_LOGO_START, zzdxz.NATIVE_ASSETS_LOADING_LOGO_END);
        zzdya zzdyaVar52 = new zzdya("l.na.ic", zzdxz.NATIVE_ASSETS_LOADING_ICON_START, zzdxz.NATIVE_ASSETS_LOADING_ICON_END);
        zzdya zzdyaVar53 = new zzdya("l.na.a", zzdxz.NATIVE_ASSETS_LOADING_ATTRIBUTION_START, zzdxz.NATIVE_ASSETS_LOADING_ATTRIBUTION_END);
        zzdxz zzdxzVar40 = zzdxz.NATIVE_ASSETS_LOADING_VIDEO_START;
        zzdxz zzdxzVar41 = zzdxz.NATIVE_ASSETS_LOADING_VIDEO_END;
        zzb = zzgvm.zzo(zzdyaVar17, zzdyaVar18, zzdyaVar19, zzdyaVar20, zzdyaVar21, zzdyaVar22, zzdyaVar23, zzdyaVar24, zzdyaVar25, zzdyaVar26, zzdyaVar27, zzdyaVar28, zzdyaVar29, zzdyaVar30, zzdyaVar31, zzdyaVar32, zzdyaVar33, zzdyaVar34, zzdyaVar35, zzdyaVar36, zzdyaVar37, zzdyaVar38, zzdyaVar39, zzdyaVar40, zzdyaVar41, zzdyaVar42, zzdyaVar43, zzdyaVar44, zzdyaVar45, zzdyaVar46, zzdyaVar47, zzdyaVar48, zzdyaVar49, zzdyaVar50, zzdyaVar51, zzdyaVar52, zzdyaVar53, new zzdya("l.na.v", zzdxzVar40, zzdxzVar41), new zzdya("l.na.vc", zzdxz.NATIVE_ASSETS_LOADING_VIDEO_COMPOSITION_START, zzdxzVar41), new zzdya("l.na.m", zzdxz.NATIVE_ASSETS_LOADING_MEDIA_START, zzdxz.NATIVE_ASSETS_LOADING_MEDIA_END), new zzdya("l.na.c", zzdxz.NATIVE_ASSETS_LOADING_CUSTOM_START, zzdxz.NATIVE_ASSETS_LOADING_CUSTOM_END), new zzdya("l.na.o", zzdxz.NATIVE_ASSETS_LOADING_OMID_START, zzdxz.NATIVE_ASSETS_LOADING_OMID_END));
    }

    public zzdya(String str, zzdxz zzdxzVar, zzdxz zzdxzVar2) {
        this.zzc = str;
        this.zzd = zzdxzVar;
        this.zze = zzdxzVar2;
    }

    public final String zza() {
        return this.zzc;
    }

    public final zzdxz zzb() {
        return this.zzd;
    }

    public final zzdxz zzc() {
        return this.zze;
    }
}
