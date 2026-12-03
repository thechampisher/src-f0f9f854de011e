/**
 * Gunes TV - Lightweight Top-Frame TV Navigation & Focus Engine (Seçenek B)
 * Runs ONLY in the top frame (all_frames: false).
 * Zero video sniffer regexes, zero Base64 unpackers, zero periodic setInterval timers.
 */
(function() {
    "use strict";

    if (window !== window.top) return;
    if (window.__gunesTvNavInitialized) return;
    window.__gunesTvNavInitialized = true;

    const isTopFrame = true;
    const currentHost = (location.hostname || "").toLowerCase();
    const currentPath = (location.pathname || "").toLowerCase();

    const isBotChallengeDomain =
        /(?:^|\.)(?:gstatic\.com|recaptcha\.net|cloudflare\.com|hcaptcha\.com)$/i.test(currentHost) ||
        currentPath.indexOf("/cdn-cgi/challenge-platform") !== -1;

    if (isBotChallengeDomain) {
        return;
    }

    var tvCurrentFocusedElement = null;
    var tvCurrentVisualFocusedElement = null;
    var tvFocusBoxElement = null;
    function makeAnonDomId() {
        return "v" + Math.random().toString(36).slice(2, 10) + Math.random().toString(36).slice(2, 6);
    }
    var ANON_FOCUS_BOX_ID = makeAnonDomId();
    var ANON_FOCUS_STYLE_ID = makeAnonDomId();
    var ANON_GOOGLE_STYLE_ID = makeAnonDomId();
    var ANON_YT_STYLE_ID = makeAnonDomId();
    var lastFocusBoxBorderPx = 0;
    var currentZoomPercent = 80;
    var tvFocusBoxCoordScale = 1.0;
    var tvSpatialCacheScrollY = 0;
    var lastUserKeyNavigationTs = 0;
    var lastKeyRepeatStepTs = 0;
    var tvSpatialCache = null;
    var tvSpatialCacheDirty = true;
    var tvSpatialCacheTimestamp = 0;
    var tvMutationObserverAttached = false;
    var tvSharedMutationObserver = null;
    var observedShadowRoots = typeof WeakSet === "function" ? new WeakSet() : null;
    var pageHasShadowDom = false;
    var adElementCache = typeof WeakMap === "function" ? new WeakMap() : null;
    var CARD_CONTAINER_SELECTOR = "article, .poster, .card, .film, .item, .movie, .episode, .poster-box, .movie-box, .film-box, .video-item, .post-item, .TPost, .movie-preview, tile-dispatcher, item-tile, .tile, .item-ia, ytd-rich-item-renderer, ytd-video-renderer, ytd-grid-video-renderer, ytd-compact-video-renderer, ytm-rich-item-renderer, ytm-media-item, ytm-video-with-context-renderer, ytm-compact-video-renderer, ytm-reel-item-renderer, ytm-shorts-lockup-view-model, ytm-chip-cloud-chip-renderer, ytm-pivot-bar-item-renderer";

    function isElementConnected(el) {
        if (!el) return false;
        if (typeof el.isConnected === "boolean") return el.isConnected;
        try { return document.contains(el); } catch (e) { return false; }
    }

    function getDeepActiveElement() {
        let a = null;
        try {
            a = document.activeElement;
            let guard = 0;
            while (a && a.shadowRoot && a.shadowRoot.activeElement && guard < 12) {
                a = a.shadowRoot.activeElement;
                guard++;
            }
        } catch (e) {}
        return a;
    }

    function getParentCrossingShadow(el) {
        if (!el) return null;
        if (el.parentElement) return el.parentElement;
        try {
            const root = typeof el.getRootNode === "function" ? el.getRootNode() : null;
            if (root && root.host) return root.host;
        } catch (e) {}
        return null;
    }

    function closestCrossingShadow(el, selector) {
        let cur = el;
        let guard = 0;
        while (cur && guard < 24) {
            try {
                if (cur.nodeType === 1 && typeof cur.matches === "function" && cur.matches(selector)) {
                    return cur;
                }
            } catch (e) {}
            cur = getParentCrossingShadow(cur);
            guard++;
        }
        return null;
    }

    function findChildImgDeep(el, maxDepth) {
        if (!el) return null;
        if (el.tagName === "IMG") return el;
        const limit = typeof maxDepth === "number" ? maxDepth : 3;
        try {
            if (el.querySelector) {
                const direct = el.querySelector("img");
                if (direct) return direct;
            }
            if (limit <= 0) return null;
            if (el.shadowRoot) {
                const inShadow = findChildImgDeep(el.shadowRoot, limit - 1);
                if (inShadow) return inShadow;
            }
            const children = el.children || [];
            for (let i = 0; i < children.length && i < 16; i++) {
                const ch = children[i];
                if (ch.shadowRoot) {
                    const found = findChildImgDeep(ch.shadowRoot, limit - 1);
                    if (found) return found;
                }
            }
        } catch (e) {}
        return null;
    }

    function observeShadowRootIfNeeded(shadowRoot) {
        if (!shadowRoot || !tvSharedMutationObserver) return;
        if (observedShadowRoots) {
            if (observedShadowRoots.has(shadowRoot)) return;
            observedShadowRoots.add(shadowRoot);
        }
        try {
            tvSharedMutationObserver.observe(shadowRoot, { childList: true, subtree: true });
        } catch (e) {}
    }

    function querySelectorAllDeep(root, selector, maxNodes) {
        const limit = maxNodes || 1500;
        const results = [];
        const seen = typeof Set === "function" ? new Set() : null;
        const stack = [{ node: root, depth: 0 }];

        while (stack.length > 0 && results.length < limit) {
            const current = stack.pop();
            const container = current.node;
            const depth = current.depth;
            if (!container || depth > 14) continue;

            try {
                if (typeof container.querySelectorAll === "function") {
                    const matched = container.querySelectorAll(selector);
                    for (let i = 0; i < matched.length && results.length < limit; i++) {
                        const m = matched[i];
                        if (!seen || !seen.has(m)) {
                            if (seen) seen.add(m);
                            results.push(m);
                        }
                    }

                    const allEls = container.querySelectorAll("*");
                    for (let j = allEls.length - 1; j >= 0; j--) {
                        const child = allEls[j];
                        if (child && child.shadowRoot) {
                            pageHasShadowDom = true;
                            observeShadowRootIfNeeded(child.shadowRoot);
                            stack.push({ node: child.shadowRoot, depth: depth + 1 });
                        }
                    }
                }
            } catch (e) {}
        }

        return results;
    }

    try {
        browser.runtime.onMessage.addListener(function(msg) {
            if (!msg) return;
            if (msg.type === "cs_set_zoom" && typeof msg.zoomPercent === "number") {
                applyTvZoom(msg.zoomPercent);
            } else if (msg.type === "cs_set_remote_config") {
                if (typeof msg.zoomPercent === "number") {
                    applyTvZoom(msg.zoomPercent);
                } else if (msg.config && typeof msg.config.browser_zoom_percent === "number") {
                    applyTvZoom(msg.config.browser_zoom_percent);
                }
            }
        });
        browser.runtime.sendMessage({ type: "cs_get_remote_config" }).then(function(resp) {
            if (resp) {
                if (typeof resp.zoomPercent === "number") {
                    applyTvZoom(resp.zoomPercent);
                } else if (resp.config && typeof resp.config.browser_zoom_percent === "number") {
                    applyTvZoom(resp.config.browser_zoom_percent);
                }
            }
        }).catch(function() {});
    } catch (e) {}

    const isGoogleDomain = /(?:^|\.)google\./i.test(currentHost);
    const isYouTubeDomain = /(?:^|\.)(?:youtube\.com|youtu\.be|youtube-nocookie\.com)$/i.test(currentHost);

    function ensureTvFocusBoxElement() {

        if (!isTopFrame) return null;

        if (tvFocusBoxElement && document.contains(tvFocusBoxElement)) {

            return tvFocusBoxElement;

        }

        try {

            const existing = document.getElementById(ANON_FOCUS_BOX_ID);

            if (existing) {

                tvFocusBoxElement = existing;

                return existing;

            }

            const box = document.createElement("div");

            box.id = ANON_FOCUS_BOX_ID;

            const host = document.body || document.documentElement;

            if (host) {

                host.appendChild(box);

                tvFocusBoxElement = box;
                lastFocusBoxBorderPx = 0;
                syncFocusBoxBorderWidth(box);

                return box;

            }

        } catch (e) {}

        return null;

    }

    function injectTvFocusStyle() {

        if (!isTopFrame) return;

        try {

            const styleId = ANON_FOCUS_STYLE_ID;

            if (!document.getElementById(styleId)) {

                const st = document.createElement("style");

                st.id = styleId;

                st.textContent =

                    "html, body, * { scroll-behavior: auto !important; } " +

                    ":focus, :focus-visible { outline: none !important; } " +

                    "a, img, button, .poster, .card, article, .item, .film, .movie, .episode, [class*='poster'], [class*='card'] { " +

                    "transition: none !important; " +

                    "} " +

                    "header, nav, .header, .navbar, .poster, .card, [class*='backdrop'], [class*='blur'] { " +

                    "backdrop-filter: none !important; " +

                    "-webkit-backdrop-filter: none !important; " +

                    "} " +

                    "#" + ANON_FOCUS_BOX_ID + " { " +

                    "position: fixed !important; " +

                    "pointer-events: none !important; " +

                    "z-index: 2147483647 !important; " +

                    "box-sizing: border-box !important; " +

                    "border: 4px solid #FF9100 !important; " +

                    "outline: 1.5px solid rgba(0, 0, 0, 0.92) !important; " +

                    "border-radius: 6px !important; " +

                    "background: transparent !important; " +

                    "box-shadow: none !important; " +

                    "margin: 0 !important; " +

                    "padding: 0 !important; " +

                    "transition: none !important; " +

                    "animation: none !important; " +

                    "display: none; " +

                    "} " +

                    "/* Dizibox ve genel film sitelerindeki tepe/alt reklam bantlarını gizle (reklamı geç butonları ve player iframe'leri hariç) */ " +

                    ".reklam:not([class*='skip']):not([class*='gec']):not([class*='atla']), " +
                    ".banner-reklam:not([class*='skip']):not([class*='gec']):not([class*='atla']), " +
                    "[class*='reklam-alan'], [id*='reklam-alan'], " +
                    "[class*='banner-'], [id*='banner-'], [class*='ad-box'], [class*='ads-box'], " +

                    ".slot-banner, " +

                    "iframe[src*='/ads/'], iframe[src*='doubleclick.net'], iframe[src*='googlesyndication.com'], iframe[src*='exoclick'], iframe[src*='juicyads'], " +

                    "a[href*='casino'], a[href*='bahis'] { " +

                    "display: none !important; " +

                    "height: 0 !important; " +

                    "max-height: 0 !important; " +

                    "opacity: 0 !important; " +

                    "visibility: hidden !important; " +

                    "pointer-events: none !important; " +

                    "}";

                (document.head || document.documentElement).appendChild(st);

            }

        } catch (e) {}

    }



    function isAdElement(el) {

        if (!el) return false;

        if (adElementCache && adElementCache.has(el)) {

            return adElementCache.get(el);

        }

        let result = false;

        try {

            const str = ((typeof el.className === "string" ? el.className : "") + " " + (el.id || "") + " " + (el.getAttribute("href") || "") + " " + (el.getAttribute("src") || "")).toLowerCase();

            if (/reklam|ad-banner|banner-ad|slot-banner|ad-slot|ads-slot|sponsor|(?:^|[^a-z])(?:bet|bahis|casino)(?:[^a-z]|$)|adsbygoogle|ad-box|ads-holder|ad_container/i.test(str)) {

                result = true;

            } else {

                let p = getParentCrossingShadow(el);

                let depth = 0;

                while (p && depth < 4) {

                    const pStr = ((typeof p.className === "string" ? p.className : "") + " " + (p.id || "")).toLowerCase();

                    if (/reklam|ad-banner|banner-ad|slot-banner|ad-slot|ads-slot|sponsor|(?:^|[^a-z])(?:bet|bahis|casino)(?:[^a-z]|$)|ad-box|ads-holder/i.test(pStr)) {

                        result = true;

                        break;

                    }

                    p = getParentCrossingShadow(p);

                    depth++;

                }

            }

        } catch (e) {}

        if (adElementCache) {

            adElementCache.set(el, result);

        }

        return result;

    }



    function getZoomedViewportSize() {
        const rawW = window.innerWidth || 1280;
        const rawH = window.innerHeight || 720;
        return {
            width: Math.max(rawW, 1),
            height: Math.max(rawH, 1)
        };
    }

    function syncFocusBoxBorderWidth(box) {
        if (!box) return;
        const pct = Math.max(30, Math.min(150, currentZoomPercent || 80));
        // %30-%50 gibi küçük ölçeklerde turuncu odak çerçevesinin TV ekranından net seçilmesi için
        // CSS kenar kalınlığını hafifçe telafi et (4px..8px arası, animasyonsuz).
        const bw = Math.max(4, Math.min(8, Math.round(4 * (100 / pct))));
        if (bw !== lastFocusBoxBorderPx) {
            lastFocusBoxBorderPx = bw;
            box.style.setProperty("border-width", bw + "px", "important");
        }
    }

    function applyTvZoom(zoomPct) {
        // Sayfa ölçeklendirme artık CSS zoom ile sayfa yüklendikten sonra değil,
        // doğrudan Gecko C++ motoru seviyesinde (layout.css.devPixelsPerPx,
        // browser.viewport.desktopWidth & displayDensityOverride) sayfanın 0. baytından
        // itibaren uygulanır. Böylece sonradan ekran küçülmesi ve yeniden çizim donması olmaz.
        if (!isTopFrame) return;
        if (typeof zoomPct === "number" && zoomPct >= 30 && zoomPct <= 150) {
            currentZoomPercent = zoomPct;
        }
        try {
            tvFocusBoxCoordScale = 1.0;
            tvSpatialCacheDirty = true;
            if (tvFocusBoxElement) {
                syncFocusBoxBorderWidth(tvFocusBoxElement);
            }
            if (tvCurrentFocusedElement) {
                updateTvFocusBox(tvCurrentFocusedElement);
            }
        } catch (e) {}
    }

    function findCardContainer(el) {
        if (!el) return null;
        if (closestCrossingShadow(el, "header, nav, .header, .navbar, .menu, .nav, .pagination, .paging, .wp-pagenavi, .page-numbers, .breadcrumb")) {
            return null;
        }
        let cur = closestCrossingShadow(el, CARD_CONTAINER_SELECTOR);
        if (!cur) return null;
        const maxCardW = (window.innerWidth || 1280) * 0.65;
        const parentHost = getParentCrossingShadow(cur);
        let parentCard = parentHost ? closestCrossingShadow(parentHost, CARD_CONTAINER_SELECTOR) : null;
        if (parentCard) {
            const pWidth = parentCard.offsetWidth || (typeof parentCard.getBoundingClientRect === "function" ? parentCard.getBoundingClientRect().width : 0);
            if (pWidth > 0 && pWidth < maxCardW) {
                cur = parentCard;
            }
        }
        const curWidth = cur.offsetWidth || (typeof cur.getBoundingClientRect === "function" ? cur.getBoundingClientRect().width : 0);
        if (curWidth >= maxCardW) {
            return null;
        }
        return cur;
    }



    function getEffectiveRect(el) {

        if (!el || typeof el.getBoundingClientRect !== "function") {

            return { top: 0, bottom: 0, left: 0, right: 0, width: 0, height: 0 };

        }

        const r = el.getBoundingClientRect();

        if (r.height < 28) {

            const childImg = findChildImgDeep(el, 3);

            if (childImg && typeof childImg.getBoundingClientRect === "function") {

                const ir = childImg.getBoundingClientRect();

                if (ir.width >= 24 && ir.height >= 28) {

                    return ir;

                }

            }

        }

        return r;

    }



    function ensureTvSpatialMutationObserver() {

        if (tvMutationObserverAttached || !isTopFrame || typeof MutationObserver !== "function") return;

        const root = document.documentElement || document.body;

        if (!root) return;

        tvMutationObserverAttached = true;

        try {

            const obs = new MutationObserver(function(mutations) {

                for (let i = 0; i < mutations.length; i++) {

                    const m = mutations[i];

                    if (m.type === "childList") {

                        const added = m.addedNodes;

                        for (let a = 0; a < added.length; a++) {

                            if (added[a] && added[a].nodeType === 1) {

                                tvSpatialCacheDirty = true;

                                return;

                            }

                        }

                        const removed = m.removedNodes;

                        for (let r = 0; r < removed.length; r++) {

                            if (removed[r] && removed[r].nodeType === 1) {

                                tvSpatialCacheDirty = true;

                                return;

                            }

                        }

                    }

                }

            });

            tvSharedMutationObserver = obs;

            obs.observe(root, {

                childList: true,

                subtree: true

            });

        } catch (e) {}

    }



    function isCandidateVisibleFast(el) {

        if (!el) return false;

        if (typeof el.checkVisibility === "function") {

            try {

                if (!el.checkVisibility({ checkOpacity: true, checkVisibilityCSS: true })) return false;

            } catch (e) {}

        } else {

            try {

                const style = window.getComputedStyle(el);

                if (style.display === "none" || style.visibility === "hidden" || style.opacity === "0") return false;

            } catch (e) {

                return false;

            }

        }

        if (el.offsetWidth <= 0 || el.offsetHeight <= 0) {

            const rect = typeof el.getBoundingClientRect === "function" ? el.getBoundingClientRect() : null;
            const hasRect = rect && rect.width >= 6 && rect.height >= 6;
            if (!hasRect) {
                const childImg = findChildImgDeep(el, 3);
                const imgRect = childImg && typeof childImg.getBoundingClientRect === "function" ? childImg.getBoundingClientRect() : null;
                if (!imgRect || imgRect.width <= 0 || imgRect.height <= 0) return false;
            }

        }

        if (isAdElement(el)) return false;

        return true;

    }



    function buildSpatialCacheEntries(elements) {

        const scrollX = window.scrollX || window.pageXOffset || 0;

        const scrollY = window.scrollY || window.pageYOffset || 0;

        const entries = [];

        for (let i = 0; i < elements.length; i++) {

            const el = elements[i];

            const r = getEffectiveRect(el);

            if (r.width <= 0 || r.height <= 0) continue;

            const docLeft = r.left + scrollX;

            const docTop = r.top + scrollY;

            entries.push({

                el: el,

                docLeft: docLeft,

                docTop: docTop,

                docRight: docLeft + r.width,

                docBottom: docTop + r.height,

                width: r.width,

                height: r.height,

                docCx: docLeft + r.width * 0.5,

                docCy: docTop + r.height * 0.5

            });

        }

        return entries;

    }



    function getSpatialCandidateEntries(forceRebuild) {

        ensureTvSpatialMutationObserver();

        const now = Date.now();
        const curScrollY = window.scrollY || window.pageYOffset || 0;

        if (!forceRebuild && tvSpatialCache && tvSpatialCache.length > 0) {

            // Kullanıcı kumandayla aktif gezinirken (veya önbellek tazeyken) DOM taraması yapma,
            // önceden hesaplanmış belge koordinatlarını (0 DOM çağrısı) doğrudan kullan!
            // Shadow DOM / sanal kaydırmalı (infinite-scroller) sayfalarda kaydırma artınca yeni afişleri tara.
            const shadowScrollStale = pageHasShadowDom && Math.abs(curScrollY - tvSpatialCacheScrollY) > 120;

            if (!tvSpatialCacheDirty && !shadowScrollStale && (now - tvSpatialCacheTimestamp < 8000)) {

                return tvSpatialCache;

            }

            if (!shadowScrollStale && (now - lastUserKeyNavigationTs < 1500) && (now - tvSpatialCacheTimestamp < 4500) && Math.abs(curScrollY - tvSpatialCacheScrollY) <= 12) {

                return tvSpatialCache;

            }

        }



        const isGoogleSearch = /(?:^|\.)google\./i.test(currentHost) &&

            (currentPath.indexOf("/search") !== -1 || location.search.indexOf("q=") !== -1);



        if (isGoogleSearch) {

            const googleCands = getGoogleSearchSpatialCandidates();

            if (googleCands && googleCands.length > 0) {

                const googleEntries = buildSpatialCacheEntries(googleCands);

                tvSpatialCache = googleEntries;

                tvSpatialCacheDirty = false;

                tvSpatialCacheTimestamp = now;

                tvSpatialCacheScrollY = curScrollY;

                return googleEntries;

            }

        }



        const selector = 'a[href], button:not([disabled]), input:not([disabled]):not([type="hidden"]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"]), [role="button"], video, [onclick]';

        let nodes = [];

        try {

            nodes = querySelectorAllDeep(document, selector, 1500);

        } catch (e) {

            nodes = Array.from(document.getElementsByTagName("a"));

        }



        // Tek geçişli (O(N)) görünürlük filtresi ve Afiş Kartı Tekilleştirme (Deduplication)

        const finalCandidates = [];

        const cardIndexMap = new Map();

        const cardHasImgMap = new Map();



        for (let i = 0; i < nodes.length; i++) {

            const el = nodes[i];

            if (!isCandidateVisibleFast(el)) continue;



            const cardParent = findCardContainer(el);

            if (cardParent) {

                const hasImg = (el.tagName === "IMG") || (findChildImgDeep(el, 2) !== null);

                if (!cardIndexMap.has(cardParent)) {

                    cardIndexMap.set(cardParent, finalCandidates.length);

                    cardHasImgMap.set(cardParent, hasImg);

                    finalCandidates.push(el);

                } else if (hasImg && !cardHasImgMap.get(cardParent)) {

                    const existingIdx = cardIndexMap.get(cardParent);

                    finalCandidates[existingIdx] = el;

                    cardHasImgMap.set(cardParent, true);

                }

            } else {

                finalCandidates.push(el);

            }

        }



        const entries = buildSpatialCacheEntries(finalCandidates);

        tvSpatialCache = entries;

        tvSpatialCacheDirty = false;

        tvSpatialCacheTimestamp = now;

        tvSpatialCacheScrollY = curScrollY;

        return entries;

    }



    function findBestSpatialEntry(entries, currEntry, direction, scrollY, winH) {

        const currCx = currEntry.docCx;

        const currCy = currEntry.docCy;

        const minDocY = scrollY - winH * 0.75;

        const maxDocY = scrollY + winH * 1.95;



        let bestEntry = null;

        let bestDistance = Infinity;



        for (let i = 0; i < entries.length; i++) {

            const cand = entries[i];

            if (cand === currEntry || cand.el === currEntry.el) continue;

            if (cand.docBottom < minDocY || cand.docTop > maxDocY) continue;



            const candCx = cand.docCx;

            const candCy = cand.docCy;



            let isDirectionMatch = false;

            let primaryDist = 0;

            let crossDist = 0;

            let isAligned = false;



            if (direction === "DOWN") {

                if (candCy > currCy + 8) {

                    isDirectionMatch = true;

                    primaryDist = candCy - currCy;

                    crossDist = Math.abs(candCx - currCx);

                    const overlapX = Math.min(currEntry.docRight, cand.docRight) - Math.max(currEntry.docLeft, cand.docLeft);

                    isAligned = overlapX > 4;

                }

            } else if (direction === "UP") {

                if (candCy < currCy - 8) {

                    isDirectionMatch = true;

                    primaryDist = currCy - candCy;

                    crossDist = Math.abs(candCx - currCx);

                    const overlapX = Math.min(currEntry.docRight, cand.docRight) - Math.max(currEntry.docLeft, cand.docLeft);

                    isAligned = overlapX > 4;

                }

            } else if (direction === "RIGHT") {

                if (candCx > currCx + 8) {

                    isDirectionMatch = true;

                    primaryDist = candCx - currCx;

                    crossDist = Math.abs(candCy - currCy);

                    const overlapY = Math.min(currEntry.docBottom, cand.docBottom) - Math.max(currEntry.docTop, cand.docTop);

                    isAligned = overlapY > 6;

                }

            } else if (direction === "LEFT") {

                if (candCx < currCx - 8) {

                    isDirectionMatch = true;

                    primaryDist = currCx - candCx;

                    crossDist = Math.abs(candCy - currCy);

                    const overlapY = Math.min(currEntry.docBottom, cand.docBottom) - Math.max(currEntry.docTop, cand.docTop);

                    isAligned = overlapY > 6;

                }

            }



            if (isDirectionMatch) {

                let dist;

                if (direction === "LEFT" || direction === "RIGHT") {

                    dist = isAligned

                        ? (primaryDist * 1.0 + crossDist * 0.85)

                        : (primaryDist * 1.15 + crossDist * 3.4 + 120);

                } else {

                    dist = isAligned

                        ? (primaryDist * 1.0 + crossDist * 1.45)

                        : (primaryDist * 1.0 + crossDist * 2.35);

                }

                if (dist < bestDistance) {

                    bestDistance = dist;

                    bestEntry = cand;

                }

            }

        }

        return bestEntry;

    }



    function notifyNativeUiAction(actionName, allowUrlFallback) {
        try {
            if (typeof browser !== "undefined" && browser.runtime && browser.runtime.sendMessage) {
                browser.runtime.sendMessage({ type: "cs_ui_action", action: actionName }).catch(function() {});
                return;
            }
        } catch (e) {}
        if (allowUrlFallback !== false) {
            try {
                window.location.href = "gunestv://action/" + actionName;
            } catch (e) {}
        }
    }

    function navigateTvSpatial(direction, isRepeat) {

        if (!isTopFrame) return false;

        injectTvFocusStyle();

        let entries = getSpatialCandidateEntries(false);

        if (entries.length === 0) return false;



        const vp = getZoomedViewportSize();
        const winH = vp.height;
        const winW = vp.width;

        const scrollX = window.scrollX || window.pageXOffset || 0;

        const scrollY = window.scrollY || window.pageYOffset || 0;



        let active = tvCurrentFocusedElement || getDeepActiveElement();

        if (!active || active === document.body || active === document.documentElement || !isElementConnected(active)) {

            // İlk kez odaklanılıyor: Ekranda görünen ilk elemana odaklan

            let firstVisibleEntry = entries.find(function(e) {

                const vTop = e.docTop - scrollY;

                const vBottom = e.docBottom - scrollY;

                const vLeft = e.docLeft - scrollX;

                const vRight = e.docRight - scrollX;

                return vTop >= 0 && vBottom <= winH && vLeft >= 0 && vRight <= winW;

            }) || entries[0];



            if (firstVisibleEntry) {

                setTvFocus(firstVisibleEntry.el, isRepeat, firstVisibleEntry);

                return true;

            }

            return false;

        }



        let currEntry = null;

        for (let i = 0; i < entries.length; i++) {

            if (entries[i].el === active) {

                currEntry = entries[i];

                break;

            }

        }

        if (!currEntry) {

            const r = getEffectiveRect(active);

            const docLeft = r.left + scrollX;

            const docTop = r.top + scrollY;

            currEntry = {

                el: active,

                docLeft: docLeft,

                docTop: docTop,

                docRight: docLeft + r.width,

                docBottom: docTop + r.height,

                width: r.width,

                height: r.height,

                docCx: docLeft + r.width * 0.5,

                docCy: docTop + r.height * 0.5

            };

        }



        let bestEntry = findBestSpatialEntry(entries, currEntry, direction, scrollY, winH);



        // Eğer önbellekte aday bulunamadıysa ve önbellek kirliyse (veya Shadow DOM sanal liste varsa) 1 kez yenile

        if (!bestEntry && (tvSpatialCacheDirty || pageHasShadowDom)) {

            entries = getSpatialCandidateEntries(true);

            bestEntry = findBestSpatialEntry(entries, currEntry, direction, scrollY, winH);

        }



        if (bestEntry) {

            setTvFocus(bestEntry.el, isRepeat, bestEntry);

            return true;

        } else {

            // İstenen yönde aday bulunamadıysa

            if (direction === "UP") {

                if (scrollY <= 110 || active === entries[0].el) {

                    // Sayfanın en tepesindeyiz veya ilk elemandayız, kontrolü Android üst araç çubuğuna aktar
                    // (window.location.href yerine mesaj kanalı kullanılır; adres çubuğu ve video akışı bozulmaz)
                    notifyNativeUiAction("focus_top_bar");

                    return true;

                }

                // Yukarıda görünür aday yoksa ancak sayfa aşağı kaydırılmışsa anında yukarı kaydır

                const prevScrollYUp = window.scrollY;

                window.scrollBy(0, -280);

                if (Math.abs(window.scrollY - prevScrollYUp) < 5) {

                    notifyNativeUiAction("focus_top_bar");

                }

                return true;

            } else if (direction === "DOWN") {

                const scrollRemaining = document.documentElement.scrollHeight - (winH + scrollY);

                const isNearBottom = scrollRemaining < 160 || (winH + scrollY >= document.documentElement.scrollHeight - 25);

                if (isNearBottom || active === entries[entries.length - 1].el) {

                    // Sayfanın en altındayız veya son elemandayız, Android alt menüsüne geç
                    notifyNativeUiAction("focus_bottom_bar");

                    return true;

                }

                // Aşağıda eleman yoksa sayfayı anında kaydır

                const prevScrollY = window.scrollY;

                window.scrollBy(0, 280);

                if (Math.abs(window.scrollY - prevScrollY) < 5) {

                    notifyNativeUiAction("focus_bottom_bar");

                }

                return true;

            }

        }



        return false;

    }



    function scrollIntoViewIfNeeded(element, candEntry) {

        if (!element) return;

        try {

            const vp = getZoomedViewportSize();
            const vh = vp.height;
            const vw = vp.width;

            const r = getEffectiveRect(element);
            if (r.width <= 0 && r.height <= 0) return;
            const vTop = r.top;
            const vBottom = r.bottom;
            const vLeft = r.left;
            const vRight = r.right;



            const topMargin = Math.round(vh * 0.12);

            const bottomMargin = Math.round(vh * 0.14);

            let dy = 0;

            if (vTop < topMargin) {

                dy = vTop - topMargin - 28;

            } else if (vBottom > vh - bottomMargin) {

                dy = vBottom - (vh - bottomMargin) + 28;

            }

            if (Math.abs(dy) > 6) {

                // Anında kaydırma (animasyonsuz tek karede çizim - Mi Box 4'te sıfır takılma)

                window.scrollBy(0, Math.round(dy));

            }

            if (vLeft < 4 || vRight > vw - 4) {

                if (typeof element.scrollIntoView === "function") {

                    element.scrollIntoView({

                        behavior: "instant",

                        block: "nearest",

                        inline: "nearest"

                    });

                }

            }

        } catch (e) {}

    }



    function getFocusHighlightRect(el) {

        if (!el || typeof el.getBoundingClientRect !== "function") {

            return { top: 0, bottom: 0, left: 0, right: 0, width: 0, height: 0 };

        }

        const card = findCardContainer(el);

        if (card && typeof card.getBoundingClientRect === "function") {

            const cr = card.getBoundingClientRect();

            if (cr.width >= 48 && cr.height >= 48) {

                return cr;

            }

        }

        const childImg = findChildImgDeep(el, 3);

        if (childImg && typeof childImg.getBoundingClientRect === "function") {

            const ir = childImg.getBoundingClientRect();

            if (ir.width >= 36 && ir.height >= 36) {

                return ir;

            }

        }

        return getEffectiveRect(el);

    }



    function updateTvFocusBox(element) {

        const box = ensureTvFocusBoxElement();

        if (!box) return;

        if (!element || !isElementConnected(element)) {

            box.style.display = "none";

            return;

        }

        const r = getFocusHighlightRect(element);

        if (r.width <= 0 || r.height <= 0) {

            box.style.display = "none";

            return;

        }

        const targetLeft = r.left - 2;
        const targetTop = r.top - 2;
        const targetWidth = r.width + 4;
        const targetHeight = r.height + 4;

        box.style.left = Math.round(targetLeft * tvFocusBoxCoordScale) + "px";

        box.style.top = Math.round(targetTop * tvFocusBoxCoordScale) + "px";

        box.style.width = Math.round(targetWidth * tvFocusBoxCoordScale) + "px";

        box.style.height = Math.round(targetHeight * tvFocusBoxCoordScale) + "px";

        box.style.display = "block";

        const br = box.getBoundingClientRect();
        if (br.width > 4 && Math.abs(br.width - targetWidth) > 2) {
            tvFocusBoxCoordScale = tvFocusBoxCoordScale * (targetWidth / br.width);
            box.style.left = Math.round(targetLeft * tvFocusBoxCoordScale) + "px";
            box.style.top = Math.round(targetTop * tvFocusBoxCoordScale) + "px";
            box.style.width = Math.round(targetWidth * tvFocusBoxCoordScale) + "px";
            box.style.height = Math.round(targetHeight * tvFocusBoxCoordScale) + "px";
        }

    }



    function setTvFocus(element, isRepeat, candEntry) {

        if (!element) return;

        try {

            tvCurrentFocusedElement = element;



            // Yalnızca gerçek form girdilerinde DOM focus() çağır;
            // afiş ve linklerde focus() çağırmak tüm DOM ağacında :focus-within stil hesaplaması
            // ve Android'e GeckoView:StateUpdated IPC mesajı tetiklediği için atlanır.

            const tag = (element.tagName || "").toUpperCase();

            if (tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT" || element.isContentEditable) {

                if (typeof element.focus === "function") {

                    element.focus({ preventScroll: true });

                }

            }

            scrollIntoViewIfNeeded(element, candEntry);

            updateTvFocusBox(element);

        } catch (e) {}

    }



    function initTvSpatialNavigation() {

        if (!isTopFrame) return;

        injectTvFocusStyle();



        window.addEventListener("resize", function() {

            tvSpatialCacheDirty = true;

            if (tvCurrentFocusedElement) {

                updateTvFocusBox(tvCurrentFocusedElement);

            }

        }, { passive: true });



        window.addEventListener("scroll", function() {

            if (tvCurrentFocusedElement) {

                updateTvFocusBox(tvCurrentFocusedElement);

            }

        }, { passive: true });



        window.addEventListener("keydown", function(e) {

            const key = e.key || "";

            const code = e.keyCode || 0;

            const isArrow =

                key === "ArrowDown" || code === 40 ||

                key === "ArrowUp" || code === 38 ||

                key === "ArrowLeft" || code === 37 ||

                key === "ArrowRight" || code === 39;



            if (isArrow) {

                const now = Date.now();

                lastUserKeyNavigationTs = now;
                try { globalThis.__gunesLastNavTs = now; } catch (e) {}

                if (e.repeat) {

                    if (now - lastKeyRepeatStepTs < 85) {

                        e.preventDefault();

                        e.stopPropagation();

                        return;

                    }

                }

                lastKeyRepeatStepTs = now;

            }



            if (key === "ArrowDown" || code === 40) {

                if (navigateTvSpatial("DOWN", !!e.repeat)) {

                    e.preventDefault();

                    e.stopPropagation();

                }

            } else if (key === "ArrowUp" || code === 38) {

                if (navigateTvSpatial("UP", !!e.repeat)) {

                    e.preventDefault();

                    e.stopPropagation();

                }

            } else if (key === "ArrowLeft" || code === 37) {

                if (navigateTvSpatial("LEFT", !!e.repeat)) {

                    e.preventDefault();

                    e.stopPropagation();

                }

            } else if (key === "ArrowRight" || code === 39) {

                if (navigateTvSpatial("RIGHT", !!e.repeat)) {

                    e.preventDefault();

                    e.stopPropagation();

                }

            } else if (key === "Enter" || code === 13) {

                // Uzun OK basışında erken tıklanmayı önlemek için Enter keydown anında tıklama yapma!

                e.preventDefault();

                e.stopPropagation();

            }

        }, true);



        window.addEventListener("keyup", function(e) {

            const key = e.key || "";

            const code = e.keyCode || 0;

            if (key === "Enter" || code === 13) {

                if (tvCurrentFocusedElement) {

                    try {

                        tvSpatialCacheDirty = true;

                        if (typeof tvCurrentFocusedElement.focus === "function") {

                            tvCurrentFocusedElement.focus({ preventScroll: true });

                        }

                        tvCurrentFocusedElement.click();

                        e.preventDefault();

                        e.stopPropagation();

                    } catch (err) {}

                }

            }

        }, true);

    }



    function getGoogleSearchSpatialCandidates() {

        const candidates = [];

        try {

            // 1. Google Cookie / Consent dialog butonları
            const consentButtons = Array.from(document.querySelectorAll(
                'button#L2AGLb, button#W0wltc, form[action*="consent"] button, button[aria-label*="kabul" i], div[role="dialog"] button'
            ));
            for (let i = 0; i < consentButtons.length; i++) {
                const b = consentButtons[i];
                if (b && b.offsetWidth > 0 && b.offsetHeight > 0) {
                    candidates.push(b);
                }
            }

            // 2. Arama kutusu (Gerektiğinde odaklanabilmek için)
            const searchInput = document.querySelector('input[name="q"], textarea[name="q"]');
            if (searchInput && searchInput.offsetWidth > 0 && searchInput.offsetHeight > 0) {
                candidates.push(searchInput);
            }

            // 3. Google Mobil ve Masaüstü Organik Arama Sonuç Linkleri
            const processedHrefs = new Set();

            // Önce h3 başlığı içeren ana arama sonucu linklerini, ardından ana sonuç alanı içindeki linkleri al
            const resultLinkSelectors = [
                '#rso a[href]',
                '#search a[href]',
                'div.g a[href]',
                'div[role="main"] a[href]'
            ];

            const allLinks = Array.from(document.querySelectorAll(resultLinkSelectors.join(', ')));

            for (let i = 0; i < allLinks.length; i++) {
                const l = allLinks[i];
                if (!l || l.offsetWidth < 30 || l.offsetHeight < 14) continue;

                const href = l.getAttribute('href') || l.href || '';
                if (!href || href.startsWith('javascript:') || href === '#' || href.startsWith('data:')) continue;

                // Google dahili servis/politika/hesap/filtre linklerini ele
                if (href.indexOf('google.com/preferences') !== -1 ||
                    href.indexOf('policies.google.com') !== -1 ||
                    href.indexOf('accounts.google.com') !== -1 ||
                    href.indexOf('support.google.com') !== -1 ||
                    href.indexOf('google.com/intl') !== -1 ||
                    href.indexOf('/advanced_search') !== -1 ||
                    href.indexOf('/search?') !== -1 ||
                    href.indexOf('google.com/search') !== -1 ||
                    href.indexOf('webcache.googleusercontent.com') !== -1 ||
                    href.indexOf('translate.google.com') !== -1) {
                    continue;
                }

                // Daha önce eklenmemişse ve görünürse ekle (getComputedStyle yerine hızlı checkVisibility kullan)
                if (!processedHrefs.has(href)) {
                    if (typeof l.checkVisibility === "function") {
                        try {
                            if (!l.checkVisibility({ checkOpacity: true, checkVisibilityCSS: true })) continue;
                        } catch (e) {}
                    }
                    processedHrefs.add(href);
                    candidates.push(l);
                }
            }

            // 4. Alt sayfalama (Sonraki / Daha fazla sonuç / 1, 2, 3...)
            const pagination = Array.from(document.querySelectorAll(
                '#pnnext, #pnprev, a[aria-label*="Page" i], a[aria-label*="Sayfa" i], #botstuff a[href*="/search?q="], a[id*="pn"], a[href*="start="]'
            ));
            for (let i = 0; i < pagination.length; i++) {
                const p = pagination[i];
                if (p && p.offsetWidth > 0 && p.offsetHeight > 0 && !candidates.includes(p)) {
                    candidates.push(p);
                }
            }

        } catch (e) {}

        return candidates;

    }



    function initGoogleSearchTvNavigation() {

        if (!isTopFrame) return;

        enhanceGoogleSearchForTvIfApplicable();

        initTvSpatialNavigation();



        function autoFocusFirstResult() {

            try {

                if (tvCurrentFocusedElement && isElementConnected(tvCurrentFocusedElement)) {

                    return;

                }

                const entries = getSpatialCandidateEntries(true);

                if (entries && entries.length > 0) {

                    // Varsa ilk organik arama sonucuna odaklan (harici siteler öncelikli)
                    const firstOrganicEntry = entries.find(function(e) {
                        const c = e.el;
                        if (!c || c.tagName !== "A") return false;
                        const h = c.getAttribute("href") || c.href || "";
                        return h.startsWith("http") && h.indexOf("google.") === -1;
                    }) || entries.find(function(e) {
                        const c = e.el;
                        return c && c.tagName === "A" && (c.hasAttribute("data-ved") || c.hasAttribute("ping"));
                    }) || entries[0];

                    if (firstOrganicEntry) {
                        setTvFocus(firstOrganicEntry.el, false, firstOrganicEntry);
                    }

                }

            } catch (e) {}

        }



        if (document.readyState === "loading") {

            document.addEventListener("DOMContentLoaded", function() {

                enhanceGoogleSearchForTvIfApplicable();
                injectTvFocusStyle();
                setTimeout(autoFocusFirstResult, 250);
                setTimeout(autoFocusFirstResult, 750);

            }, { once: true });

        } else {

            setTimeout(autoFocusFirstResult, 200);
            setTimeout(autoFocusFirstResult, 700);

        }

    }



    function enhanceGoogleSearchForTvIfApplicable() {

        if (!isTopFrame) return;

        try {

            const host = location.hostname || "";

            if (!/(?:^|\.)google\./i.test(host)) return;



            const styleId = ANON_GOOGLE_STYLE_ID;

            if (!document.getElementById(styleId)) {

                const st = document.createElement("style");

                st.id = styleId;

                st.textContent =

                    "#searchform, #tsf, form[role='search'], #sfcnt, .minidiv, .sfbg, #hdtb, #top_nav, [role='navigation'][aria-label*='Arama modu'], [role='navigation'][aria-label*='Search mode'] { display: none !important; } " +

                    "#cnt, #rcnt, #main, #center_col { padding-top: 6px !important; margin-top: 0 !important; } " +

                    "div.g, div[data-hveid], div[data-sokoban-container] { margin-bottom: 14px !important; }";

                (document.head || document.documentElement).appendChild(st);

            }

        } catch (e) {}

    }




    function extractYtVideoIdFromHref(href) {
        if (!href) return "";
        try {
            var m = href.match(/(?:[?&]v=|\/shorts\/|youtu\.be\/|\/embed\/)([A-Za-z0-9_-]{11})/);
            return m ? m[1] : "";
        } catch (e) {
            return "";
        }
    }

    function extractYtCardMeta(anchorEl) {
        var title = "";
        var channelName = "";
        try {
            var card = anchorEl && anchorEl.closest
                ? anchorEl.closest("ytm-rich-item-renderer, ytm-video-with-context-renderer, ytm-compact-video-renderer, ytm-media-item, ytm-reel-item-renderer, ytm-shorts-lockup-view-model, ytd-rich-item-renderer, ytd-video-renderer, ytd-grid-video-renderer, ytd-compact-video-renderer")
                : null;
            var scope = card || anchorEl;
            if (scope && scope.querySelector) {
                var titleEl = scope.querySelector("h3, h4, .media-item-headline, #video-title, .yt-core-attributed-string");
                if (titleEl && titleEl.textContent) {
                    title = titleEl.textContent.replace(/\s+/g, " ").trim();
                }
                var chEl = scope.querySelector("ytm-badge-and-byline-renderer .ytm-badge-and-byline-item-byline, .subhead, #channel-name, ytd-channel-name");
                if (chEl && chEl.textContent) {
                    channelName = chEl.textContent.replace(/\s+/g, " ").trim().split("•")[0].trim();
                }
            }
            if (!title && anchorEl) {
                title = (anchorEl.getAttribute("title") || anchorEl.getAttribute("aria-label") || anchorEl.textContent || "").replace(/\s+/g, " ").trim();
            }
            if (title.length > 140) {
                title = title.slice(0, 140).trim();
            }
        } catch (e) {}
        return { title: title, channelName: channelName };
    }

    function collectVisibleYouTubeQueue(clickedVideoId) {
        var all = [];
        var seen = new Set();
        try {
            var links = document.querySelectorAll('a[href*="/watch?v="], a[href*="/shorts/"]');
            for (var i = 0; i < links.length && all.length < 24; i++) {
                var a = links[i];
                var vid = extractYtVideoIdFromHref(a.getAttribute("href") || a.href || "");
                if (!vid || seen.has(vid)) continue;
                seen.add(vid);
                var meta = extractYtCardMeta(a);
                all.push({
                    videoId: vid,
                    title: meta.title || "YouTube Video",
                    channelName: meta.channelName || ""
                });
            }
        } catch (e) {}
        var idx = all.findIndex(function(item) { return item.videoId === clickedVideoId; });
        var ordered = idx >= 0 ? all.slice(idx).concat(all.slice(0, idx)) : all;
        return ordered.slice(0, 15);
    }

    function initYouTubeLightweightMode() {
        if (!isYouTubeDomain) return;
        try {
            var styleId = ANON_YT_STYLE_ID;
            if (!document.getElementById(styleId)) {
                var st = document.createElement("style");
                st.id = styleId;
                st.textContent =
                    "ytm-app-banner, ytm-promo-banner-renderer, ytm-mealbar-promo-renderer, .open-app-button, " +
                    "ytm-inline-preview-renderer, ytd-moving-thumbnail-renderer, #video-preview { " +
                    "display: none !important; " +
                    "}";
                (document.head || document.documentElement).appendChild(st);
            }
        } catch (e) {}

        if (window.__gunesYtInterceptorAttached) return;
        window.__gunesYtInterceptorAttached = true;

        var lastSentYtId = "";
        var lastSentYtTs = 0;

        document.addEventListener("click", function(e) {
            try {
                var t = e.target;
                if (!t || !t.closest) return;
                // Arama kutusu, butonlar ve kanal/menü linklerine dokunma
                if (t.closest("input, textarea, form[action*='results'] button")) return;
                var anchor = t.closest('a[href*="/watch"], a[href*="/shorts/"]');
                if (!anchor) {
                    var card = t.closest("ytm-rich-item-renderer, ytm-video-with-context-renderer, ytm-compact-video-renderer, ytm-media-item, ytm-reel-item-renderer, ytm-shorts-lockup-view-model, ytd-rich-item-renderer, ytd-video-renderer, ytd-grid-video-renderer, ytd-compact-video-renderer");
                    if (card && !t.closest("button, [role='button'], a[href*='/@'], a[href*='/channel/']")) {
                        anchor = card.querySelector('a[href*="/watch"], a[href*="/shorts/"]');
                    }
                }
                if (!anchor) return;
                var href = anchor.getAttribute("href") || anchor.href || "";
                var videoId = extractYtVideoIdFromHref(href);
                if (!videoId) return;

                e.preventDefault();
                e.stopPropagation();
                e.stopImmediatePropagation();

                var now = Date.now();
                if (videoId === lastSentYtId && (now - lastSentYtTs) < 1200) return;
                lastSentYtId = videoId;
                lastSentYtTs = now;

                var meta = extractYtCardMeta(anchor);
                var queue = collectVisibleYouTubeQueue(videoId);
                if (typeof browser !== "undefined" && browser.runtime && browser.runtime.sendMessage) {
                    browser.runtime.sendMessage({
                        type: "cs_yt_open",
                        videoId: videoId,
                        title: meta.title || "",
                        channelName: meta.channelName || "",
                        queue: queue
                    }).catch(function() {});
                }
            } catch (err) {}
        }, true);
    }

    function startTvNavLifecycle() {
        try {
            applyTvZoom(currentZoomPercent);
            if (isGoogleDomain) {
                initGoogleSearchTvNavigation();
                notifyNativeUiAction("nav_ready", false);
                return;
            }
            if (isYouTubeDomain) {
                initYouTubeLightweightMode();
            }
            initTvSpatialNavigation();
            if (!isYouTubeDomain) {
                enhanceGoogleSearchForTvIfApplicable();
            }
            notifyNativeUiAction("nav_ready", false);
        } catch (e) {}
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", startTvNavLifecycle, { once: true });
    } else {
        startTvNavLifecycle();
    }
})();
