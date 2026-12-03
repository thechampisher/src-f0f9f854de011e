package com.gunes.tv;

import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ChannelListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\u001a\u0016\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0002¨\u0006\u0003"}, d2 = {"extractValue", "", "key", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ChannelListFragmentKt {
    private static final String extractValue(String str, String str2) {
        String strGroup;
        Matcher matcher = Pattern.compile(Pattern.quote(str2) + "\\s*=\\s*\"([^\"]*)\"").matcher(str);
        if (!matcher.find() || (strGroup = matcher.group(1)) == null) {
            return null;
        }
        return StringsKt.trim((CharSequence) strGroup).toString();
    }
}
