package androidx.media3.exoplayer.dash.manifest;

import android.net.Uri;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
public final class Location {
    public final String serviceLocation;
    public final Uri url;

    public Location(Uri uri) {
        this(uri, uri.toString());
    }

    public Location(Uri uri, String str) {
        this.url = uri;
        this.serviceLocation = str;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Location)) {
            return false;
        }
        Location location = (Location) obj;
        return Objects.equals(this.url, location.url) && Objects.equals(this.serviceLocation, location.serviceLocation);
    }

    public int hashCode() {
        return Objects.hash(this.url, this.serviceLocation);
    }
}
