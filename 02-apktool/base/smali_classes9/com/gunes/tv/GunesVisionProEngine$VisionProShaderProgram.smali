.class final Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;
.super Landroidx/media3/effect/BaseGlShaderProgram;
.source "GunesVisionProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesVisionProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VisionProShaderProgram"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGunesVisionProEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GunesVisionProEngine.kt\ncom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1587:1\n1#2:1588\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\u0008\u0002\u0018\u0000 \u001a2\u00020\u0001:\u0001\u001aB\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0016J\u0018\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u0018H\u0016J\u0008\u0010\u0019\u001a\u00020\u0015H\u0016R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;",
        "Landroidx/media3/effect/BaseGlShaderProgram;",
        "useHdr",
        "",
        "preferLiteShader",
        "poolCapacity",
        "",
        "<init>",
        "(ZZI)V",
        "glProgram",
        "Landroidx/media3/common/util/GlProgram;",
        "compiledLiteMode",
        "inputWidth",
        "inputHeight",
        "halfDiagBuf",
        "",
        "widePanBuf",
        "warmthShiftBuf",
        "configure",
        "Landroidx/media3/common/util/Size;",
        "drawFrame",
        "",
        "inputTexId",
        "presentationTimeUs",
        "",
        "release",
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
.field public static final Companion:Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram$Companion;

.field private static final FRAGMENT_SHADER:Ljava/lang/String; = "\n                precision mediump float;\n                uniform sampler2D uTexSampler;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform highp vec2 uWidePanTexel;\n                uniform float uSharpness;\n                uniform float uTurfClarity;\n                uniform float uDenoiseDeband;\n                uniform float uContrastHdr;\n                uniform float uShadowLift;\n                uniform float uHighlightGuard;\n                uniform float uVibrance;\n                uniform float uWarmth;\n                uniform float uBokehProtect;\n                uniform float uMotionDeblur;\n                uniform float uHdrPop;\n                uniform float uCrystalHd;\n                uniform int uUseWideBand;\n                uniform highp float uWipePos;\n                uniform int uSplitActive;\n                uniform int uZoomLoupe;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                varying highp vec4 vTapWide;\n\n                float luma(vec3 c) {\n                    return dot(c, vec3(0.299, 0.587, 0.114));\n                }\n\n                vec3 applyColorPipeline(\n                    vec3 orig,\n                    vec3 tapA,\n                    vec3 tapB,\n                    highp vec2 wCoordA,\n                    highp vec2 wCoordB\n                ) {\n                    vec3 avg = 0.5 * (tapA + tapB);\n                    float lOrig = luma(orig);\n                    float lA = luma(tapA);\n                    float lB = luma(tapB);\n                    float lAvg = 0.5 * (lA + lB);\n                    float lDiff = lOrig - lAvg;\n                    float absDiff = abs(lDiff);\n\n                    float lMin = min(lOrig, min(lA, lB));\n                    float lMax = max(lOrig, max(lA, lB));\n                    float edgeSpan = lMax - lMin;\n\n                    // Uzak \u00e7ekim beyaz saha \u00e7izgisi koruyucu & siyah-kalem/titreme \u00f6nleyici (\u00b10.50px 3-tap kalibreli)\n                    float highStep = smoothstep(0.11, 0.24, edgeSpan);\n                    float brightLine = smoothstep(0.46, 0.65, lMax);\n                    float lineProtectMask = highStep * brightLine;\n                    float sharpEdgeGuard = 1.0 - lineProtectMask * 0.96;\n\n                    // 1. D\u00fcz Gradyan Yumu\u015fatma + \u0130nce Beyaz \u00c7izgi K\u0131r\u0131kl\u0131k/Titreme Birle\u015ftirici (Sub-pixel AA)\n                    float flatMask = clamp(1.0 - absDiff * 55.0, 0.0, 1.0) * uDenoiseDeband * (1.0 - lineProtectMask);\n                    vec3 color = mix(orig, avg, max(flatMask * 0.50, lineProtectMask * 0.30));\n\n                    // 2. Siyah-Kalem A\u015f\u0131m\u0131 Korumal\u0131 (Undershoot-Damped) H\u0131zl\u0131 S\u00fcper Netlik\n                    vec3 diffVec = orig - avg;\n                    float darkHaloDamp = (lDiff < 0.0) ? 0.45 : 1.0;\n                    float bokehGate = mix(1.0, clamp(absDiff * 48.0, 0.0, 1.0), uBokehProtect * 0.75);\n                    vec3 softDetail = diffVec / (vec3(1.0) + abs(diffVec) * 7.0);\n                    color += softDetail * (2.25 * uSharpness * bokehGate * sharpEdgeGuard * darkHaloDamp);\n\n                    if (uUseWideBand == 1) {\n                        vec3 wideAvg = 0.5 * (texture2D(uTexSampler, wCoordA).rgb + texture2D(uTexSampler, wCoordB).rgb);\n                        vec3 wideDiff = orig - wideAvg;\n                        float absWide = abs(lOrig - luma(wideAvg));\n                        vec3 gentleMid = wideDiff / (vec3(1.0) + abs(wideDiff) * 8.0);\n                        float smearMask = clamp((absWide - absDiff * 0.75) * 24.0, 0.0, 1.0);\n                        color += gentleMid * ((0.60 * uMotionDeblur * (0.35 + 0.65 * smearMask) + 0.42 * uCrystalHd * bokehGate) * sharpEdgeGuard * darkHaloDamp);\n                    }\n\n                    // Kom\u015fuluk S\u0131n\u0131r Kilidi (S\u0131f\u0131r siyah kalem izi / s\u0131f\u0131r beyaz patlama!)\n                    vec3 minRgb = min(orig, min(tapA, tapB));\n                    vec3 maxRgb = max(orig, max(tapA, tapB));\n                    vec3 pad = vec3(0.035 * (1.0 - lineProtectMask));\n                    color = clamp(color, minRgb - pad, maxRgb + pad);\n\n                    // 3. Spektral Stadyum \u00c7im Mikro-Doku Motoru (Beyaz \u00e7izgi kenar\u0131nda kapal\u0131, saf \u00e7imde tam aktif!)\n                    float gDom = min(color.g - color.r * 1.02, color.g - color.b * 0.88);\n                    float greenMask = clamp((gDom - 0.010) * 16.0, 0.0, 1.0)\n                        * clamp((lOrig - 0.03) * 10.0, 0.0, 1.0)\n                        * clamp((0.88 - lOrig) * 6.0, 0.0, 1.0)\n                        * sharpEdgeGuard;\n\n                    float turfMicro = (lDiff / (absDiff + 0.024)) * (0.18 * uTurfClarity * greenMask * darkHaloDamp);\n                    color += vec3(turfMicro * 0.78, turfMicro * 1.18, turfMicro * 0.70);\n                    color.r -= 0.018 * uTurfClarity * greenMask;\n                    color.g += 0.022 * uTurfClarity * greenMask * (1.0 - color.g * 0.65);\n\n                    // 4. Gece G\u00f6lge A\u00e7\u0131c\u0131, Dallanmas\u0131z Parlama Koruyucu & OLED Siyah Kontrast\n                    float sMask = clamp((lOrig - 0.005) * 20.0, 0.0, 1.0) * clamp((0.42 - lOrig) * 3.2, 0.0, 1.0);\n                    color += (color * 1.05 + vec3(0.024)) * (uShadowLift * sMask);\n\n                    vec3 softHi = (color / (vec3(1.0) + color * (0.24 * uHighlightGuard))) * (1.0 + 0.20 * uHighlightGuard);\n                    float hiGate = clamp((lOrig - 0.70) * 3.8, 0.0, 1.0) * 0.65 * clamp(uHighlightGuard * 12.0, 0.0, 1.0);\n                    color = mix(color, softHi, hiGate);\n\n                    float blackToe = 0.026 * uContrastHdr;\n                    vec3 grounded = max(vec3(0.0), (color - vec3(blackToe)) / (1.0 - blackToe));\n                    vec3 sCurve = (grounded - 0.5) * (1.0 + 0.26 * uContrastHdr) + 0.5;\n                    color = mix(color, sCurve, 0.85 * clamp(uContrastHdr * 2.0, 0.0, 1.0));\n\n                    float lumC = luma(color);\n                    float specMask = clamp((lumC - 0.58) * 2.2, 0.0, 1.0);\n                    color += color * (0.12 * uHdrPop * specMask * (1.0 - lumC * 0.55));\n\n                    // 5. Ten Rengi Korumal\u0131 Canl\u0131l\u0131k & Gece S\u0131cakl\u0131\u011f\u0131\n                    float sat = max(color.r, max(color.g, color.b)) - min(color.r, min(color.g, color.b));\n                    float skinShield = 1.0 - 0.52 * clamp((color.r - color.g) * 2.8, 0.0, 1.0);\n                    color = mix(vec3(lumC), color, 1.0 + uVibrance * (1.0 - sat) * skinShield);\n\n                    color.r += uWarmth * 0.055;\n                    color.b -= uWarmth * 0.065;\n\n                    return clamp(color, 0.0, 1.0);\n                }\n\n                void main() {\n                    highp vec2 uv = vTexSamplingCoord;\n                    vec3 baseOrig = texture2D(uTexSampler, uv).rgb;\n\n                    if (uSplitActive == 1 && uv.x < uWipePos) {\n                        gl_FragColor = vec4(baseOrig, 1.0);\n                        return;\n                    }\n\n                    if (uZoomLoupe == 1) {\n                        highp vec2 d = abs(uv - vec2(0.5, 0.5));\n                        if (d.x < 0.334 && d.y < 0.294) {\n                            if (d.x >= 0.33 || d.y >= 0.29 || abs(uv.x - 0.5) < 0.0022) {\n                                gl_FragColor = vec4(0.96, 0.68, 0.12, 1.0);\n                                return;\n                            }\n                            highp vec2 zUv = clamp(vec2(0.5) + (uv - vec2(0.5)) / 2.5, vec2(0.01), vec2(0.99));\n                            vec3 zOrig = texture2D(uTexSampler, zUv).rgb;\n                            if (uv.x < 0.5) {\n                                gl_FragColor = vec4(zOrig, 1.0);\n                            } else {\n                                vec3 zA = texture2D(uTexSampler, zUv + uHalfDiagTexel).rgb;\n                                vec3 zB = texture2D(uTexSampler, zUv - uHalfDiagTexel).rgb;\n                                gl_FragColor = vec4(applyColorPipeline(zOrig, zA, zB, zUv + uWidePanTexel, zUv - uWidePanTexel), 1.0);\n                            }\n                            return;\n                        }\n                    }\n\n                    // Yaln\u0131zca 2 ek \u00f6n-y\u00fcklemeli donan\u0131m-bilinear okuma (toplam 3 tap -> tam 60 FPS ak\u0131c\u0131l\u0131k!)\n                    vec3 fineA = texture2D(uTexSampler, vTapFineA).rgb;\n                    vec3 fineB = texture2D(uTexSampler, vTapFineB).rgb;\n                    gl_FragColor = vec4(applyColorPipeline(baseOrig, fineA, fineB, vTapWide.xy, vTapWide.zw), 1.0);\n                }\n            "

.field private static final FRAGMENT_SHADER_TV_LITE:Ljava/lang/String; = "\n                precision mediump float;\n                uniform sampler2D uTexSampler;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform float uSharpness;\n                uniform float uTurfClarity;\n                uniform float uDenoiseDeband;\n                uniform float uBokehProtect;\n                uniform float uShadowLift;\n                uniform float uBlackToe;\n                uniform float uInvOneMinusToe;\n                uniform float uContrastGain;\n                uniform float uContrastMix;\n                uniform float uHiK;\n                uniform float uHiGain;\n                uniform float uHiGateScale;\n                uniform float uHdrPop;\n                uniform float uVibrance;\n                uniform vec2 uWarmthShift;\n                uniform highp float uWipePos;\n                uniform int uSplitActive;\n                uniform int uZoomLoupe;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n\n                float lumaLite(vec3 c) {\n                    return dot(c, vec3(0.299, 0.587, 0.114));\n                }\n\n                vec3 applyProQualityZeroDiv(vec3 orig, vec3 tapA, vec3 tapB) {\n                    vec3 avg = 0.5 * (tapA + tapB);\n                    float lOrig = lumaLite(orig);\n                    float lA = lumaLite(tapA);\n                    float lB = lumaLite(tapB);\n                    float lAvg = 0.5 * (lA + lB);\n                    float lDiff = lOrig - lAvg;\n                    float absDiff = abs(lDiff);\n\n                    float lMin = min(lOrig, min(lA, lB));\n                    float lMax = max(lOrig, max(lA, lB));\n                    float edgeSpan = lMax - lMin;\n\n                    // B\u00f6lmesiz birebir smoothstep(0.11, 0.24, edgeSpan) * smoothstep(0.46, 0.65, lMax)\n                    float tEdge = clamp((edgeSpan - 0.11) * 7.692, 0.0, 1.0);\n                    float highStep = tEdge * tEdge * (3.0 - 2.0 * tEdge);\n                    float tBright = clamp((lMax - 0.46) * 5.263, 0.0, 1.0);\n                    float brightLine = tBright * tBright * (3.0 - 2.0 * tBright);\n                    float lineProtectMask = highStep * brightLine;\n                    float sharpEdgeGuard = 1.0 - lineProtectMask * 0.96;\n\n                    // 1. Y\u00fcz/Ten P\u00fcr\u00fcz & MPEG Blok Yumu\u015fat\u0131c\u0131 (OLED Sinema\'da y\u00fczdeki piksellenmeyi ipek gibi temizler!)\n                    float flatMask = clamp(1.0 - absDiff * 55.0, 0.0, 1.0) * uDenoiseDeband * (1.0 - lineProtectMask);\n                    vec3 color = mix(orig, avg, max(flatMask * 0.50, lineProtectMask * 0.30));\n\n                    // 2. Bokeh/Y\u00fcz Korumal\u0131 (`bokehGate`) + Siyah A\u015f\u0131m Korumal\u0131 B\u00f6lmesiz S\u00fcper Netlik\n                    vec3 diffVec = orig - avg;\n                    float darkHaloDamp = (lDiff < 0.0) ? 0.45 : 1.0;\n                    float bokehGate = mix(1.0, clamp(absDiff * 48.0, 0.0, 1.0), uBokehProtect * 0.75);\n                    vec3 softDetail = diffVec * (vec3(1.0) - clamp(abs(diffVec) * 3.6, vec3(0.0), vec3(0.52)));\n                    softDetail = clamp(softDetail, vec3(-0.085), vec3(0.085));\n                    color += softDetail * (2.25 * uSharpness * bokehGate * sharpEdgeGuard * darkHaloDamp);\n\n                    // Kom\u015fuluk S\u0131n\u0131r Kilidi (S\u0131f\u0131r piksellenme / s\u0131f\u0131r hale!)\n                    vec3 minRgb = min(orig, min(tapA, tapB));\n                    vec3 maxRgb = max(orig, max(tapA, tapB));\n                    vec3 pad = vec3(0.035 * (1.0 - lineProtectMask));\n                    color = clamp(color, minRgb - pad, maxRgb + pad);\n\n                    // 3. Stadyum \u00c7im Spektral Doku Motoru (B\u00f6lmesiz)\n                    float gDom = min(color.g - color.r * 1.02, color.g - color.b * 0.88);\n                    float greenMask = clamp((gDom - 0.010) * 16.0, 0.0, 1.0)\n                        * clamp((lOrig - 0.03) * 10.0, 0.0, 1.0)\n                        * clamp((0.88 - lOrig) * 6.0, 0.0, 1.0)\n                        * sharpEdgeGuard;\n                    float turfMicro = clamp(lDiff * 24.0, -1.0, 1.0) * (0.14 * uTurfClarity * greenMask * darkHaloDamp);\n                    color += vec3(turfMicro * 0.78, turfMicro * 1.18, turfMicro * 0.70);\n                    color.r -= 0.018 * uTurfClarity * greenMask;\n                    color.g += 0.022 * uTurfClarity * greenMask * (1.0 - color.g * 0.65);\n\n                    // 4. Gece G\u00f6lge A\u00e7\u0131c\u0131 + Parlama Koruyucu + Ger\u00e7ek OLED M\u00fcrekkep Siyah\u0131 S-E\u011frisi (CPU \u00f6n-hesapl\u0131, 0 b\u00f6lme!)\n                    float sMask = clamp((lOrig - 0.005) * 20.0, 0.0, 1.0) * clamp((0.42 - lOrig) * 3.2, 0.0, 1.0);\n                    color += (color * 1.05 + vec3(0.024)) * (uShadowLift * sMask);\n\n                    vec3 softHi = color * (vec3(1.0) - color * uHiK) * uHiGain;\n                    float hiGate = clamp((lOrig - 0.70) * 3.8, 0.0, 1.0) * uHiGateScale;\n                    color = mix(color, softHi, hiGate);\n\n                    vec3 grounded = max(vec3(0.0), (color - vec3(uBlackToe)) * uInvOneMinusToe);\n                    vec3 sCurve = (grounded - vec3(0.5)) * uContrastGain + vec3(0.5);\n                    color = mix(color, sCurve, uContrastMix);\n\n                    float lumC = lumaLite(color);\n                    float specMask = clamp((lumC - 0.58) * 2.2, 0.0, 1.0);\n                    color += color * (0.12 * uHdrPop * specMask * (1.0 - lumC * 0.55));\n\n                    // 5. Ten Rengi Korumal\u0131 Canl\u0131l\u0131k & S\u0131cakl\u0131k (Y\u00fcz k\u0131zarmas\u0131n\u0131 \u00f6nler!)\n                    float sat = max(color.r, max(color.g, color.b)) - min(color.r, min(color.g, color.b));\n                    float skinShield = 1.0 - 0.52 * clamp((color.r - color.g) * 2.8, 0.0, 1.0);\n                    color = mix(vec3(lumC), color, 1.0 + uVibrance * (1.0 - sat) * skinShield);\n                    color.r += uWarmthShift.x;\n                    color.b += uWarmthShift.y;\n\n                    return clamp(color, 0.0, 1.0);\n                }\n\n                void main() {\n                    // KR\u0130T\u0130K MALI-450 HASSAS\u0130YET KURALI: Do\u011frudan varying \u00fczerinden oku, yerel FP16 de\u011fi\u015fkene kopyalama!\n                    vec3 baseOrig = texture2D(uTexSampler, vTexSamplingCoord).rgb;\n\n                    if (uSplitActive == 1 && vTexSamplingCoord.x < uWipePos) {\n                        gl_FragColor = vec4(baseOrig, 1.0);\n                        return;\n                    }\n\n                    if (uZoomLoupe == 1) {\n                        highp vec2 d = abs(vTexSamplingCoord - vec2(0.5, 0.5));\n                        if (d.x < 0.334 && d.y < 0.294) {\n                            if (d.x >= 0.33 || d.y >= 0.29 || abs(vTexSamplingCoord.x - 0.5) < 0.0022) {\n                                gl_FragColor = vec4(0.96, 0.68, 0.12, 1.0);\n                                return;\n                            }\n                            highp vec2 zUv = clamp(vec2(0.5) + (vTexSamplingCoord - vec2(0.5)) * 0.4, vec2(0.01), vec2(0.99));\n                            vec3 zOrig = texture2D(uTexSampler, zUv).rgb;\n                            if (vTexSamplingCoord.x < 0.5) {\n                                gl_FragColor = vec4(zOrig, 1.0);\n                            } else {\n                                vec3 zA = texture2D(uTexSampler, zUv + uHalfDiagTexel).rgb;\n                                vec3 zB = texture2D(uTexSampler, zUv - uHalfDiagTexel).rgb;\n                                gl_FragColor = vec4(applyProQualityZeroDiv(zOrig, zA, zB), 1.0);\n                            }\n                            return;\n                        }\n                    }\n\n                    vec3 fineA = texture2D(uTexSampler, vTapFineA).rgb;\n                    vec3 fineB = texture2D(uTexSampler, vTapFineB).rgb;\n                    gl_FragColor = vec4(applyProQualityZeroDiv(baseOrig, fineA, fineB), 1.0);\n                }\n            "

.field private static final VERTEX_SHADER:Ljava/lang/String; = "\n                attribute vec4 aFramePosition;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform highp vec2 uWidePanTexel;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                varying highp vec4 vTapWide;\n                void main() {\n                    gl_Position = aFramePosition;\n                    highp vec2 uv = vec2(aFramePosition.x * 0.5 + 0.5, aFramePosition.y * 0.5 + 0.5);\n                    vTexSamplingCoord = uv;\n                    vTapFineA = uv + uHalfDiagTexel;\n                    vTapFineB = uv - uHalfDiagTexel;\n                    vTapWide = vec4(uv + uWidePanTexel, uv - uWidePanTexel);\n                }\n            "

.field private static final VERTEX_SHADER_TV_LITE:Ljava/lang/String; = "\n                attribute vec4 aFramePosition;\n                uniform highp vec2 uHalfDiagTexel;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                void main() {\n                    gl_Position = aFramePosition;\n                    highp vec2 uv = vec2(aFramePosition.x * 0.5 + 0.5, aFramePosition.y * 0.5 + 0.5);\n                    vTexSamplingCoord = uv;\n                    vTapFineA = uv + uHalfDiagTexel;\n                    vTapFineB = uv - uHalfDiagTexel;\n                }\n            "


# instance fields
.field private compiledLiteMode:Z

.field private glProgram:Landroidx/media3/common/util/GlProgram;

.field private final halfDiagBuf:[F

.field private inputHeight:I

.field private inputWidth:I

.field private final preferLiteShader:Z

.field private final warmthShiftBuf:[F

.field private final widePanBuf:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->Companion:Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram$Companion;

    return-void
.end method

.method public constructor <init>(ZZI)V
    .locals 0

    .line 1066
    invoke-direct {p0, p1, p3}, Landroidx/media3/effect/BaseGlShaderProgram;-><init>(ZI)V

    .line 1068
    iput-boolean p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->preferLiteShader:Z

    .line 1073
    iput-boolean p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->compiledLiteMode:Z

    const/4 p1, 0x1

    .line 1074
    iput p1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputWidth:I

    .line 1075
    iput p1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputHeight:I

    const/4 p1, 0x2

    .line 1076
    new-array p2, p1, [F

    iput-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->halfDiagBuf:[F

    .line 1077
    new-array p2, p1, [F

    iput-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->widePanBuf:[F

    .line 1078
    new-array p1, p1, [F

    iput-object p1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->warmthShiftBuf:[F

    return-void
.end method


# virtual methods
.method public configure(II)Landroidx/media3/common/util/Size;
    .locals 7

    const/4 v0, 0x2

    .line 1435
    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputWidth:I

    .line 1436
    invoke-static {p2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    iput p1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputHeight:I

    .line 1438
    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine;->access$getGlRendererStringCache$p()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_2

    .line 1439
    :try_start_0
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, p0

    check-cast p1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;

    const/16 p1, 0x1f01

    invoke-static {p1}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1440
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object p1, p2

    :cond_0
    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 1441
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object p1, p2

    :goto_1
    if-eqz p1, :cond_2

    .line 1443
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-static {p1}, Lcom/gunes/tv/GunesVisionProEngine;->access$setGlRendererStringCache$p(Ljava/lang/String;)V

    .line 1444
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udd0d Alg\u0131lanan OpenGL GPU: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GunesVisionPro"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1447
    :cond_2
    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine;->access$getGlRendererStringCache$p()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "US"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "toLowerCase(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1448
    iget-boolean v1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->preferLiteShader:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_4

    .line 1449
    check-cast p1, Ljava/lang/CharSequence;

    const-string v1, "mali-400"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v3, v0, p2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1450
    const-string v1, "mali-450"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v3, v0, p2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1451
    const-string v1, "mali-g31"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v3, v0, p2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1452
    const-string/jumbo v1, "videocore"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v3, v0, p2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1453
    const-string/jumbo v1, "sgx"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v3, v0, p2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move p1, v3

    goto :goto_3

    :cond_4
    :goto_2
    move p1, v2

    .line 1456
    :goto_3
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->halfDiagBuf:[F

    iget v1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputWidth:I

    int-to-float v4, v1

    const/high16 v5, 0x3f000000    # 0.5f

    div-float v4, v5, v4

    aput v4, p2, v3

    .line 1457
    iget v4, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputHeight:I

    int-to-float v6, v4

    div-float/2addr v5, v6

    aput v5, p2, v2

    .line 1458
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->widePanBuf:[F

    const v5, 0x4009999a    # 2.15f

    int-to-float v1, v1

    div-float/2addr v5, v1

    aput v5, p2, v3

    const v1, -0x4079999a    # -1.05f

    int-to-float v3, v4

    div-float/2addr v1, v3

    .line 1459
    aput v1, p2, v2

    .line 1461
    sget-object p2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {p2}, Lcom/gunes/tv/GunesVisionProEngine;->getDetectedHardwareTier()Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    move-result-object p2

    if-eqz p1, :cond_5

    .line 1463
    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine;->access$getScreenPhysicalMaxLongPx$p()I

    move-result v1

    invoke-virtual {p2}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->getMaxProcessLongPx()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v3, 0x3c0

    const/16 v4, 0x780

    invoke-static {v1, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    goto :goto_4

    .line 1465
    :cond_5
    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine;->access$getScreenPhysicalMaxLongPx$p()I

    move-result v1

    const/16 v3, 0x500

    const/16 v4, 0xf00

    invoke-static {v1, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    :goto_4
    if-eqz p1, :cond_6

    .line 1468
    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine;->access$getScreenPhysicalMaxShortPx$p()I

    move-result v3

    invoke-virtual {p2}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->getMaxProcessShortPx()I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/16 v3, 0x21c

    const/16 v4, 0x438

    invoke-static {p2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    goto :goto_5

    .line 1470
    :cond_6
    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine;->access$getScreenPhysicalMaxShortPx$p()I

    move-result p2

    const/16 v3, 0x2d0

    const/16 v4, 0x870

    invoke-static {p2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    .line 1473
    :goto_5
    iget v3, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputWidth:I

    iget v4, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    .line 1474
    iget v4, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputWidth:I

    iget v5, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputHeight:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    int-to-float v1, v1

    div-float/2addr v1, v3

    int-to-float p2, p2

    div-float/2addr p2, v4

    .line 1475
    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const v1, 0x3f7ae148    # 0.98f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_7

    .line 1477
    iget v1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputWidth:I

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    add-int/2addr v1, v2

    and-int/lit8 v1, v1, -0x2

    .line 1478
    iget v3, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputHeight:I

    int-to-float v3, v3

    mul-float/2addr v3, p2

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p2

    invoke-static {p2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    add-int/2addr p2, v2

    and-int/lit8 p2, p2, -0x2

    .line 1479
    new-instance v0, Landroidx/media3/common/util/Size;

    invoke-direct {v0, v1, p2}, Landroidx/media3/common/util/Size;-><init>(II)V

    goto :goto_6

    .line 1481
    :cond_7
    new-instance v0, Landroidx/media3/common/util/Size;

    iget p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputWidth:I

    iget v1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->inputHeight:I

    invoke-direct {v0, p2, v1}, Landroidx/media3/common/util/Size;-><init>(II)V

    .line 1484
    :goto_6
    iget-object p2, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    if-eqz p2, :cond_8

    iget-boolean v1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->compiledLiteMode:Z

    if-eq v1, p1, :cond_c

    :cond_8
    if-eqz p2, :cond_9

    .line 1486
    :try_start_1
    invoke-virtual {p2}, Landroidx/media3/common/util/GlProgram;->delete()V

    goto :goto_7

    :catch_0
    move-exception p1

    goto :goto_a

    .line 1487
    :cond_9
    :goto_7
    iput-boolean p1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->compiledLiteMode:Z

    if-eqz p1, :cond_a

    .line 1488
    const-string p2, "\n                attribute vec4 aFramePosition;\n                uniform highp vec2 uHalfDiagTexel;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                void main() {\n                    gl_Position = aFramePosition;\n                    highp vec2 uv = vec2(aFramePosition.x * 0.5 + 0.5, aFramePosition.y * 0.5 + 0.5);\n                    vTexSamplingCoord = uv;\n                    vTapFineA = uv + uHalfDiagTexel;\n                    vTapFineB = uv - uHalfDiagTexel;\n                }\n            "

    goto :goto_8

    :cond_a
    const-string p2, "\n                attribute vec4 aFramePosition;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform highp vec2 uWidePanTexel;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                varying highp vec4 vTapWide;\n                void main() {\n                    gl_Position = aFramePosition;\n                    highp vec2 uv = vec2(aFramePosition.x * 0.5 + 0.5, aFramePosition.y * 0.5 + 0.5);\n                    vTexSamplingCoord = uv;\n                    vTapFineA = uv + uHalfDiagTexel;\n                    vTapFineB = uv - uHalfDiagTexel;\n                    vTapWide = vec4(uv + uWidePanTexel, uv - uWidePanTexel);\n                }\n            "

    :goto_8
    if-eqz p1, :cond_b

    .line 1489
    const-string p1, "\n                precision mediump float;\n                uniform sampler2D uTexSampler;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform float uSharpness;\n                uniform float uTurfClarity;\n                uniform float uDenoiseDeband;\n                uniform float uBokehProtect;\n                uniform float uShadowLift;\n                uniform float uBlackToe;\n                uniform float uInvOneMinusToe;\n                uniform float uContrastGain;\n                uniform float uContrastMix;\n                uniform float uHiK;\n                uniform float uHiGain;\n                uniform float uHiGateScale;\n                uniform float uHdrPop;\n                uniform float uVibrance;\n                uniform vec2 uWarmthShift;\n                uniform highp float uWipePos;\n                uniform int uSplitActive;\n                uniform int uZoomLoupe;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n\n                float lumaLite(vec3 c) {\n                    return dot(c, vec3(0.299, 0.587, 0.114));\n                }\n\n                vec3 applyProQualityZeroDiv(vec3 orig, vec3 tapA, vec3 tapB) {\n                    vec3 avg = 0.5 * (tapA + tapB);\n                    float lOrig = lumaLite(orig);\n                    float lA = lumaLite(tapA);\n                    float lB = lumaLite(tapB);\n                    float lAvg = 0.5 * (lA + lB);\n                    float lDiff = lOrig - lAvg;\n                    float absDiff = abs(lDiff);\n\n                    float lMin = min(lOrig, min(lA, lB));\n                    float lMax = max(lOrig, max(lA, lB));\n                    float edgeSpan = lMax - lMin;\n\n                    // B\u00f6lmesiz birebir smoothstep(0.11, 0.24, edgeSpan) * smoothstep(0.46, 0.65, lMax)\n                    float tEdge = clamp((edgeSpan - 0.11) * 7.692, 0.0, 1.0);\n                    float highStep = tEdge * tEdge * (3.0 - 2.0 * tEdge);\n                    float tBright = clamp((lMax - 0.46) * 5.263, 0.0, 1.0);\n                    float brightLine = tBright * tBright * (3.0 - 2.0 * tBright);\n                    float lineProtectMask = highStep * brightLine;\n                    float sharpEdgeGuard = 1.0 - lineProtectMask * 0.96;\n\n                    // 1. Y\u00fcz/Ten P\u00fcr\u00fcz & MPEG Blok Yumu\u015fat\u0131c\u0131 (OLED Sinema\'da y\u00fczdeki piksellenmeyi ipek gibi temizler!)\n                    float flatMask = clamp(1.0 - absDiff * 55.0, 0.0, 1.0) * uDenoiseDeband * (1.0 - lineProtectMask);\n                    vec3 color = mix(orig, avg, max(flatMask * 0.50, lineProtectMask * 0.30));\n\n                    // 2. Bokeh/Y\u00fcz Korumal\u0131 (`bokehGate`) + Siyah A\u015f\u0131m Korumal\u0131 B\u00f6lmesiz S\u00fcper Netlik\n                    vec3 diffVec = orig - avg;\n                    float darkHaloDamp = (lDiff < 0.0) ? 0.45 : 1.0;\n                    float bokehGate = mix(1.0, clamp(absDiff * 48.0, 0.0, 1.0), uBokehProtect * 0.75);\n                    vec3 softDetail = diffVec * (vec3(1.0) - clamp(abs(diffVec) * 3.6, vec3(0.0), vec3(0.52)));\n                    softDetail = clamp(softDetail, vec3(-0.085), vec3(0.085));\n                    color += softDetail * (2.25 * uSharpness * bokehGate * sharpEdgeGuard * darkHaloDamp);\n\n                    // Kom\u015fuluk S\u0131n\u0131r Kilidi (S\u0131f\u0131r piksellenme / s\u0131f\u0131r hale!)\n                    vec3 minRgb = min(orig, min(tapA, tapB));\n                    vec3 maxRgb = max(orig, max(tapA, tapB));\n                    vec3 pad = vec3(0.035 * (1.0 - lineProtectMask));\n                    color = clamp(color, minRgb - pad, maxRgb + pad);\n\n                    // 3. Stadyum \u00c7im Spektral Doku Motoru (B\u00f6lmesiz)\n                    float gDom = min(color.g - color.r * 1.02, color.g - color.b * 0.88);\n                    float greenMask = clamp((gDom - 0.010) * 16.0, 0.0, 1.0)\n                        * clamp((lOrig - 0.03) * 10.0, 0.0, 1.0)\n                        * clamp((0.88 - lOrig) * 6.0, 0.0, 1.0)\n                        * sharpEdgeGuard;\n                    float turfMicro = clamp(lDiff * 24.0, -1.0, 1.0) * (0.14 * uTurfClarity * greenMask * darkHaloDamp);\n                    color += vec3(turfMicro * 0.78, turfMicro * 1.18, turfMicro * 0.70);\n                    color.r -= 0.018 * uTurfClarity * greenMask;\n                    color.g += 0.022 * uTurfClarity * greenMask * (1.0 - color.g * 0.65);\n\n                    // 4. Gece G\u00f6lge A\u00e7\u0131c\u0131 + Parlama Koruyucu + Ger\u00e7ek OLED M\u00fcrekkep Siyah\u0131 S-E\u011frisi (CPU \u00f6n-hesapl\u0131, 0 b\u00f6lme!)\n                    float sMask = clamp((lOrig - 0.005) * 20.0, 0.0, 1.0) * clamp((0.42 - lOrig) * 3.2, 0.0, 1.0);\n                    color += (color * 1.05 + vec3(0.024)) * (uShadowLift * sMask);\n\n                    vec3 softHi = color * (vec3(1.0) - color * uHiK) * uHiGain;\n                    float hiGate = clamp((lOrig - 0.70) * 3.8, 0.0, 1.0) * uHiGateScale;\n                    color = mix(color, softHi, hiGate);\n\n                    vec3 grounded = max(vec3(0.0), (color - vec3(uBlackToe)) * uInvOneMinusToe);\n                    vec3 sCurve = (grounded - vec3(0.5)) * uContrastGain + vec3(0.5);\n                    color = mix(color, sCurve, uContrastMix);\n\n                    float lumC = lumaLite(color);\n                    float specMask = clamp((lumC - 0.58) * 2.2, 0.0, 1.0);\n                    color += color * (0.12 * uHdrPop * specMask * (1.0 - lumC * 0.55));\n\n                    // 5. Ten Rengi Korumal\u0131 Canl\u0131l\u0131k & S\u0131cakl\u0131k (Y\u00fcz k\u0131zarmas\u0131n\u0131 \u00f6nler!)\n                    float sat = max(color.r, max(color.g, color.b)) - min(color.r, min(color.g, color.b));\n                    float skinShield = 1.0 - 0.52 * clamp((color.r - color.g) * 2.8, 0.0, 1.0);\n                    color = mix(vec3(lumC), color, 1.0 + uVibrance * (1.0 - sat) * skinShield);\n                    color.r += uWarmthShift.x;\n                    color.b += uWarmthShift.y;\n\n                    return clamp(color, 0.0, 1.0);\n                }\n\n                void main() {\n                    // KR\u0130T\u0130K MALI-450 HASSAS\u0130YET KURALI: Do\u011frudan varying \u00fczerinden oku, yerel FP16 de\u011fi\u015fkene kopyalama!\n                    vec3 baseOrig = texture2D(uTexSampler, vTexSamplingCoord).rgb;\n\n                    if (uSplitActive == 1 && vTexSamplingCoord.x < uWipePos) {\n                        gl_FragColor = vec4(baseOrig, 1.0);\n                        return;\n                    }\n\n                    if (uZoomLoupe == 1) {\n                        highp vec2 d = abs(vTexSamplingCoord - vec2(0.5, 0.5));\n                        if (d.x < 0.334 && d.y < 0.294) {\n                            if (d.x >= 0.33 || d.y >= 0.29 || abs(vTexSamplingCoord.x - 0.5) < 0.0022) {\n                                gl_FragColor = vec4(0.96, 0.68, 0.12, 1.0);\n                                return;\n                            }\n                            highp vec2 zUv = clamp(vec2(0.5) + (vTexSamplingCoord - vec2(0.5)) * 0.4, vec2(0.01), vec2(0.99));\n                            vec3 zOrig = texture2D(uTexSampler, zUv).rgb;\n                            if (vTexSamplingCoord.x < 0.5) {\n                                gl_FragColor = vec4(zOrig, 1.0);\n                            } else {\n                                vec3 zA = texture2D(uTexSampler, zUv + uHalfDiagTexel).rgb;\n                                vec3 zB = texture2D(uTexSampler, zUv - uHalfDiagTexel).rgb;\n                                gl_FragColor = vec4(applyProQualityZeroDiv(zOrig, zA, zB), 1.0);\n                            }\n                            return;\n                        }\n                    }\n\n                    vec3 fineA = texture2D(uTexSampler, vTapFineA).rgb;\n                    vec3 fineB = texture2D(uTexSampler, vTapFineB).rgb;\n                    gl_FragColor = vec4(applyProQualityZeroDiv(baseOrig, fineA, fineB), 1.0);\n                }\n            "

    goto :goto_9

    :cond_b
    const-string p1, "\n                precision mediump float;\n                uniform sampler2D uTexSampler;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform highp vec2 uWidePanTexel;\n                uniform float uSharpness;\n                uniform float uTurfClarity;\n                uniform float uDenoiseDeband;\n                uniform float uContrastHdr;\n                uniform float uShadowLift;\n                uniform float uHighlightGuard;\n                uniform float uVibrance;\n                uniform float uWarmth;\n                uniform float uBokehProtect;\n                uniform float uMotionDeblur;\n                uniform float uHdrPop;\n                uniform float uCrystalHd;\n                uniform int uUseWideBand;\n                uniform highp float uWipePos;\n                uniform int uSplitActive;\n                uniform int uZoomLoupe;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                varying highp vec4 vTapWide;\n\n                float luma(vec3 c) {\n                    return dot(c, vec3(0.299, 0.587, 0.114));\n                }\n\n                vec3 applyColorPipeline(\n                    vec3 orig,\n                    vec3 tapA,\n                    vec3 tapB,\n                    highp vec2 wCoordA,\n                    highp vec2 wCoordB\n                ) {\n                    vec3 avg = 0.5 * (tapA + tapB);\n                    float lOrig = luma(orig);\n                    float lA = luma(tapA);\n                    float lB = luma(tapB);\n                    float lAvg = 0.5 * (lA + lB);\n                    float lDiff = lOrig - lAvg;\n                    float absDiff = abs(lDiff);\n\n                    float lMin = min(lOrig, min(lA, lB));\n                    float lMax = max(lOrig, max(lA, lB));\n                    float edgeSpan = lMax - lMin;\n\n                    // Uzak \u00e7ekim beyaz saha \u00e7izgisi koruyucu & siyah-kalem/titreme \u00f6nleyici (\u00b10.50px 3-tap kalibreli)\n                    float highStep = smoothstep(0.11, 0.24, edgeSpan);\n                    float brightLine = smoothstep(0.46, 0.65, lMax);\n                    float lineProtectMask = highStep * brightLine;\n                    float sharpEdgeGuard = 1.0 - lineProtectMask * 0.96;\n\n                    // 1. D\u00fcz Gradyan Yumu\u015fatma + \u0130nce Beyaz \u00c7izgi K\u0131r\u0131kl\u0131k/Titreme Birle\u015ftirici (Sub-pixel AA)\n                    float flatMask = clamp(1.0 - absDiff * 55.0, 0.0, 1.0) * uDenoiseDeband * (1.0 - lineProtectMask);\n                    vec3 color = mix(orig, avg, max(flatMask * 0.50, lineProtectMask * 0.30));\n\n                    // 2. Siyah-Kalem A\u015f\u0131m\u0131 Korumal\u0131 (Undershoot-Damped) H\u0131zl\u0131 S\u00fcper Netlik\n                    vec3 diffVec = orig - avg;\n                    float darkHaloDamp = (lDiff < 0.0) ? 0.45 : 1.0;\n                    float bokehGate = mix(1.0, clamp(absDiff * 48.0, 0.0, 1.0), uBokehProtect * 0.75);\n                    vec3 softDetail = diffVec / (vec3(1.0) + abs(diffVec) * 7.0);\n                    color += softDetail * (2.25 * uSharpness * bokehGate * sharpEdgeGuard * darkHaloDamp);\n\n                    if (uUseWideBand == 1) {\n                        vec3 wideAvg = 0.5 * (texture2D(uTexSampler, wCoordA).rgb + texture2D(uTexSampler, wCoordB).rgb);\n                        vec3 wideDiff = orig - wideAvg;\n                        float absWide = abs(lOrig - luma(wideAvg));\n                        vec3 gentleMid = wideDiff / (vec3(1.0) + abs(wideDiff) * 8.0);\n                        float smearMask = clamp((absWide - absDiff * 0.75) * 24.0, 0.0, 1.0);\n                        color += gentleMid * ((0.60 * uMotionDeblur * (0.35 + 0.65 * smearMask) + 0.42 * uCrystalHd * bokehGate) * sharpEdgeGuard * darkHaloDamp);\n                    }\n\n                    // Kom\u015fuluk S\u0131n\u0131r Kilidi (S\u0131f\u0131r siyah kalem izi / s\u0131f\u0131r beyaz patlama!)\n                    vec3 minRgb = min(orig, min(tapA, tapB));\n                    vec3 maxRgb = max(orig, max(tapA, tapB));\n                    vec3 pad = vec3(0.035 * (1.0 - lineProtectMask));\n                    color = clamp(color, minRgb - pad, maxRgb + pad);\n\n                    // 3. Spektral Stadyum \u00c7im Mikro-Doku Motoru (Beyaz \u00e7izgi kenar\u0131nda kapal\u0131, saf \u00e7imde tam aktif!)\n                    float gDom = min(color.g - color.r * 1.02, color.g - color.b * 0.88);\n                    float greenMask = clamp((gDom - 0.010) * 16.0, 0.0, 1.0)\n                        * clamp((lOrig - 0.03) * 10.0, 0.0, 1.0)\n                        * clamp((0.88 - lOrig) * 6.0, 0.0, 1.0)\n                        * sharpEdgeGuard;\n\n                    float turfMicro = (lDiff / (absDiff + 0.024)) * (0.18 * uTurfClarity * greenMask * darkHaloDamp);\n                    color += vec3(turfMicro * 0.78, turfMicro * 1.18, turfMicro * 0.70);\n                    color.r -= 0.018 * uTurfClarity * greenMask;\n                    color.g += 0.022 * uTurfClarity * greenMask * (1.0 - color.g * 0.65);\n\n                    // 4. Gece G\u00f6lge A\u00e7\u0131c\u0131, Dallanmas\u0131z Parlama Koruyucu & OLED Siyah Kontrast\n                    float sMask = clamp((lOrig - 0.005) * 20.0, 0.0, 1.0) * clamp((0.42 - lOrig) * 3.2, 0.0, 1.0);\n                    color += (color * 1.05 + vec3(0.024)) * (uShadowLift * sMask);\n\n                    vec3 softHi = (color / (vec3(1.0) + color * (0.24 * uHighlightGuard))) * (1.0 + 0.20 * uHighlightGuard);\n                    float hiGate = clamp((lOrig - 0.70) * 3.8, 0.0, 1.0) * 0.65 * clamp(uHighlightGuard * 12.0, 0.0, 1.0);\n                    color = mix(color, softHi, hiGate);\n\n                    float blackToe = 0.026 * uContrastHdr;\n                    vec3 grounded = max(vec3(0.0), (color - vec3(blackToe)) / (1.0 - blackToe));\n                    vec3 sCurve = (grounded - 0.5) * (1.0 + 0.26 * uContrastHdr) + 0.5;\n                    color = mix(color, sCurve, 0.85 * clamp(uContrastHdr * 2.0, 0.0, 1.0));\n\n                    float lumC = luma(color);\n                    float specMask = clamp((lumC - 0.58) * 2.2, 0.0, 1.0);\n                    color += color * (0.12 * uHdrPop * specMask * (1.0 - lumC * 0.55));\n\n                    // 5. Ten Rengi Korumal\u0131 Canl\u0131l\u0131k & Gece S\u0131cakl\u0131\u011f\u0131\n                    float sat = max(color.r, max(color.g, color.b)) - min(color.r, min(color.g, color.b));\n                    float skinShield = 1.0 - 0.52 * clamp((color.r - color.g) * 2.8, 0.0, 1.0);\n                    color = mix(vec3(lumC), color, 1.0 + uVibrance * (1.0 - sat) * skinShield);\n\n                    color.r += uWarmth * 0.055;\n                    color.b -= uWarmth * 0.065;\n\n                    return clamp(color, 0.0, 1.0);\n                }\n\n                void main() {\n                    highp vec2 uv = vTexSamplingCoord;\n                    vec3 baseOrig = texture2D(uTexSampler, uv).rgb;\n\n                    if (uSplitActive == 1 && uv.x < uWipePos) {\n                        gl_FragColor = vec4(baseOrig, 1.0);\n                        return;\n                    }\n\n                    if (uZoomLoupe == 1) {\n                        highp vec2 d = abs(uv - vec2(0.5, 0.5));\n                        if (d.x < 0.334 && d.y < 0.294) {\n                            if (d.x >= 0.33 || d.y >= 0.29 || abs(uv.x - 0.5) < 0.0022) {\n                                gl_FragColor = vec4(0.96, 0.68, 0.12, 1.0);\n                                return;\n                            }\n                            highp vec2 zUv = clamp(vec2(0.5) + (uv - vec2(0.5)) / 2.5, vec2(0.01), vec2(0.99));\n                            vec3 zOrig = texture2D(uTexSampler, zUv).rgb;\n                            if (uv.x < 0.5) {\n                                gl_FragColor = vec4(zOrig, 1.0);\n                            } else {\n                                vec3 zA = texture2D(uTexSampler, zUv + uHalfDiagTexel).rgb;\n                                vec3 zB = texture2D(uTexSampler, zUv - uHalfDiagTexel).rgb;\n                                gl_FragColor = vec4(applyColorPipeline(zOrig, zA, zB, zUv + uWidePanTexel, zUv - uWidePanTexel), 1.0);\n                            }\n                            return;\n                        }\n                    }\n\n                    // Yaln\u0131zca 2 ek \u00f6n-y\u00fcklemeli donan\u0131m-bilinear okuma (toplam 3 tap -> tam 60 FPS ak\u0131c\u0131l\u0131k!)\n                    vec3 fineA = texture2D(uTexSampler, vTapFineA).rgb;\n                    vec3 fineB = texture2D(uTexSampler, vTapFineB).rgb;\n                    gl_FragColor = vec4(applyColorPipeline(baseOrig, fineA, fineB, vTapWide.xy, vTapWide.zw), 1.0);\n                }\n            "

    .line 1490
    :goto_9
    new-instance v1, Landroidx/media3/common/util/GlProgram;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p2, p1}, Landroidx/media3/common/util/GlProgram;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1492
    const-string p1, "aFramePosition"

    .line 1493
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->getNormalizedCoordinateBounds()[F

    move-result-object p2

    const/4 v2, 0x4

    .line 1491
    invoke-virtual {v1, p1, p2, v2}, Landroidx/media3/common/util/GlProgram;->setBufferAttribute(Ljava/lang/String;[FI)V

    .line 1490
    iput-object v1, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->glProgram:Landroidx/media3/common/util/GlProgram;
    :try_end_1
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_c
    return-object v0

    .line 1498
    :goto_a
    new-instance p2, Landroidx/media3/common/VideoFrameProcessingException;

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {p2, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public drawFrame(IJ)V
    .locals 26

    move-object/from16 v1, p0

    .line 1505
    iget-object v0, v1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    if-nez v0, :cond_0

    return-void

    .line 1506
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    .line 1507
    sget-object v4, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine;->getActiveParams()Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move-result-object v4

    .line 1508
    sget-object v5, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v5}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipeEnabled()Z

    move-result v5

    .line 1509
    sget-object v6, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v6}, Lcom/gunes/tv/GunesVisionProEngine;->getZoomLoupeEnabled()Z

    move-result v6

    .line 1512
    :try_start_0
    invoke-virtual {v0}, Landroidx/media3/common/util/GlProgram;->use()V

    .line 1513
    const-string/jumbo v7, "uTexSampler"

    const/4 v8, 0x0

    move/from16 v9, p1

    invoke-virtual {v0, v7, v9, v8}, Landroidx/media3/common/util/GlProgram;->setSamplerTexIdUniform(Ljava/lang/String;II)V

    .line 1514
    const-string/jumbo v7, "uHalfDiagTexel"

    iget-object v9, v1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->halfDiagBuf:[F

    invoke-virtual {v0, v7, v9}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 1515
    const-string/jumbo v7, "uSplitActive"

    invoke-virtual {v0, v7, v5}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 1516
    const-string/jumbo v5, "uZoomLoupe"

    invoke-virtual {v0, v5, v6}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 1517
    const-string/jumbo v5, "uWipePos"

    sget-object v6, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v6}, Lcom/gunes/tv/GunesVisionProEngine;->getInteractiveWipePosition()F

    move-result v6

    const v7, 0x3f7851ec    # 0.97f

    const v9, 0x3cf5c28f    # 0.03f

    invoke-static {v6, v9, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    invoke-virtual {v0, v5, v6}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1519
    iget-boolean v5, v1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->compiledLiteMode:Z
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_0

    const-string/jumbo v6, "uHdrPop"

    const-string/jumbo v7, "uVibrance"

    const-string/jumbo v10, "uBokehProtect"

    const-string/jumbo v11, "uShadowLift"

    const-string/jumbo v12, "uDenoiseDeband"

    const-string/jumbo v13, "uTurfClarity"

    const-string/jumbo v14, "uSharpness"

    if-eqz v5, :cond_1

    .line 1520
    :try_start_1
    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getSuperResSharpness()F

    move-result v5

    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getCrystalHd()F

    move-result v16

    const v17, 0x3e8f5c29    # 0.28f

    mul-float v16, v16, v17

    add-float v5, v5, v16

    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getMotionDeblur()F

    move-result v16

    const v17, 0x3e6147ae    # 0.22f

    mul-float v16, v16, v17

    add-float v5, v5, v16

    const/16 p1, 0x1

    const v15, 0x3f75c28f    # 0.96f

    const/4 v9, 0x0

    .line 1521
    invoke-static {v5, v9, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    .line 1522
    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v15

    const v17, 0x3cd4fdf4    # 0.026f

    mul-float v15, v15, v17

    move/from16 v17, v8

    const v8, 0x3d4ccccd    # 0.05f

    invoke-static {v15, v9, v8}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v8

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v18, v15, v8

    div-float v9, v15, v18

    .line 1524
    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v18

    const v20, 0x3e851eb8    # 0.26f

    mul-float v18, v18, v20

    move/from16 v20, v15

    add-float v15, v18, v20

    .line 1525
    invoke-virtual {v4}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v18

    const/high16 v21, 0x40000000    # 2.0f

    move-wide/from16 v22, v2

    mul-float v2, v18, v21

    move-object/from16 v18, v4

    move/from16 v4, v20

    const/4 v3, 0x0

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v3

    .line 1526
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getHighlightGuard()F

    move-result v3

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v4

    .line 1527
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getHighlightGuard()F

    move-result v4

    const v21, 0x3e4ccccd    # 0.2f

    mul-float v4, v4, v21

    move/from16 v21, v4

    const/high16 v20, 0x3f800000    # 1.0f

    add-float v4, v21, v20

    .line 1528
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getHighlightGuard()F

    move-result v21

    const/high16 v24, 0x41400000    # 12.0f

    move-object/from16 v25, v7

    mul-float v7, v21, v24

    move/from16 v19, v4

    move-object/from16 v21, v6

    move/from16 v4, v20

    const/4 v6, 0x0

    invoke-static {v7, v6, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    const v6, 0x3f266666    # 0.65f

    mul-float/2addr v4, v6

    .line 1529
    iget-object v6, v1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->warmthShiftBuf:[F

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getWarmth()F

    move-result v7

    const v20, 0x3d6147ae    # 0.055f

    mul-float v7, v7, v20

    aput v7, v6, v17

    .line 1530
    iget-object v6, v1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->warmthShiftBuf:[F

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getWarmth()F

    move-result v7

    neg-float v7, v7

    const v20, 0x3d851eb8    # 0.065f

    mul-float v7, v7, v20

    aput v7, v6, p1

    .line 1532
    invoke-virtual {v0, v14, v5}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1533
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getTurfClarity()F

    move-result v5

    invoke-virtual {v0, v13, v5}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1534
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getDenoiseDeband()F

    move-result v5

    invoke-virtual {v0, v12, v5}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1535
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getBokehProtect()F

    move-result v5

    invoke-virtual {v0, v10, v5}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1536
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getShadowLift()F

    move-result v5

    invoke-virtual {v0, v11, v5}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1537
    const-string/jumbo v5, "uBlackToe"

    invoke-virtual {v0, v5, v8}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1538
    const-string/jumbo v5, "uInvOneMinusToe"

    invoke-virtual {v0, v5, v9}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1539
    const-string/jumbo v5, "uContrastGain"

    invoke-virtual {v0, v5, v15}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1540
    const-string/jumbo v5, "uContrastMix"

    invoke-virtual {v0, v5, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1541
    const-string/jumbo v2, "uHiK"

    invoke-virtual {v0, v2, v3}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1542
    const-string/jumbo v2, "uHiGain"

    move/from16 v3, v19

    invoke-virtual {v0, v2, v3}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1543
    const-string/jumbo v2, "uHiGateScale"

    invoke-virtual {v0, v2, v4}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1544
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getHdrPop()F

    move-result v2

    move-object/from16 v3, v21

    invoke-virtual {v0, v3, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1545
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getVibrance()F

    move-result v2

    move-object/from16 v4, v25

    invoke-virtual {v0, v4, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1546
    const-string/jumbo v2, "uWarmthShift"

    iget-object v3, v1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->warmthShiftBuf:[F

    invoke-virtual {v0, v2, v3}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    goto/16 :goto_2

    :cond_1
    move-wide/from16 v22, v2

    move-object/from16 v18, v4

    move-object v3, v6

    move-object v4, v7

    move/from16 v17, v8

    const/16 p1, 0x1

    .line 1548
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getMotionDeblur()F

    move-result v2

    const v5, 0x3c23d70a    # 0.01f

    cmpl-float v2, v2, v5

    if-gtz v2, :cond_3

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getCrystalHd()F

    move-result v2

    cmpl-float v2, v2, v5

    if-lez v2, :cond_2

    goto :goto_0

    :cond_2
    move/from16 v15, v17

    goto :goto_1

    :cond_3
    :goto_0
    move/from16 v15, p1

    .line 1549
    :goto_1
    const-string/jumbo v2, "uWidePanTexel"

    iget-object v5, v1, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->widePanBuf:[F

    invoke-virtual {v0, v2, v5}, Landroidx/media3/common/util/GlProgram;->setFloatsUniform(Ljava/lang/String;[F)V

    .line 1550
    const-string/jumbo v2, "uUseWideBand"

    invoke-virtual {v0, v2, v15}, Landroidx/media3/common/util/GlProgram;->setIntUniform(Ljava/lang/String;I)V

    .line 1551
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getSuperResSharpness()F

    move-result v2

    invoke-virtual {v0, v14, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1552
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getTurfClarity()F

    move-result v2

    invoke-virtual {v0, v13, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1553
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getDenoiseDeband()F

    move-result v2

    invoke-virtual {v0, v12, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1554
    const-string/jumbo v2, "uContrastHdr"

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v5

    invoke-virtual {v0, v2, v5}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1555
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getShadowLift()F

    move-result v2

    invoke-virtual {v0, v11, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1556
    const-string/jumbo v2, "uHighlightGuard"

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getHighlightGuard()F

    move-result v5

    invoke-virtual {v0, v2, v5}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1557
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getVibrance()F

    move-result v2

    invoke-virtual {v0, v4, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1558
    const-string/jumbo v2, "uWarmth"

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getWarmth()F

    move-result v4

    invoke-virtual {v0, v2, v4}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1559
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getBokehProtect()F

    move-result v2

    invoke-virtual {v0, v10, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1560
    const-string/jumbo v2, "uMotionDeblur"

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getMotionDeblur()F

    move-result v4

    invoke-virtual {v0, v2, v4}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1561
    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getHdrPop()F

    move-result v2

    invoke-virtual {v0, v3, v2}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1562
    const-string/jumbo v2, "uCrystalHd"

    invoke-virtual/range {v18 .. v18}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getCrystalHd()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroidx/media3/common/util/GlProgram;->setFloatUniform(Ljava/lang/String;F)V

    .line 1565
    :goto_2
    invoke-virtual {v0}, Landroidx/media3/common/util/GlProgram;->bindAttributesAndUniforms()V

    const/4 v0, 0x5

    const/4 v2, 0x4

    move/from16 v3, v17

    .line 1566
    invoke-static {v0, v3, v2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 1567
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine;->getRenderedShaderFrames()J

    move-result-wide v2

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Lcom/gunes/tv/GunesVisionProEngine;->access$setRenderedShaderFrames$p(J)V

    .line 1569
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    sub-long v2, v2, v22

    long-to-float v0, v2

    const v2, 0x49742400    # 1000000.0f

    div-float/2addr v0, v2

    const/high16 v2, 0x41800000    # 16.0f

    const v3, 0x3cf5c28f    # 0.03f

    invoke-static {v0, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 1570
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine;->access$getAvgGpuFrameCpuSubmitMs$p()F

    move-result v2

    const v3, 0x3f6b851f    # 0.92f

    mul-float/2addr v2, v3

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, v3

    add-float/2addr v2, v0

    invoke-static {v2}, Lcom/gunes/tv/GunesVisionProEngine;->access$setAvgGpuFrameCpuSubmitMs$p(F)V
    :try_end_1
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1572
    new-instance v2, Landroidx/media3/common/VideoFrameProcessingException;

    check-cast v0, Ljava/lang/Throwable;

    move-wide/from16 v3, p2

    invoke-direct {v2, v0, v3, v4}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;J)V

    throw v2
.end method

.method public release()V
    .locals 2

    .line 1577
    invoke-super {p0}, Landroidx/media3/effect/BaseGlShaderProgram;->release()V

    .line 1579
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->glProgram:Landroidx/media3/common/util/GlProgram;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/media3/common/util/GlProgram;->delete()V

    :cond_0
    const/4 v0, 0x0

    .line 1580
    iput-object v0, p0, Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;->glProgram:Landroidx/media3/common/util/GlProgram;
    :try_end_0
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 1582
    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    check-cast v0, Ljava/lang/Throwable;

    invoke-direct {v1, v0}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
