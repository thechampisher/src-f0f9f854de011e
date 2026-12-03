package androidx.media3.common.video;

import androidx.media3.common.Format;
import com.google.common.collect.ImmutableMap;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/* JADX INFO: loaded from: classes6.dex */
public interface Frame {
    public static final String KEY_DISPLAY_TIME_NS = "KEY_DISPLAY_TIME_NS";
    public static final String KEY_PRESENTATION_TIME_US = "KEY_PRESENTATION_TIME_US";
    public static final long USAGE_COMPOSER_OVERLAY = 2048;
    public static final long USAGE_CPU_READ_OFTEN = 3;
    public static final long USAGE_CPU_READ_RARELY = 2;
    public static final long USAGE_CPU_WRITE_OFTEN = 48;
    public static final long USAGE_CPU_WRITE_RARELY = 32;
    public static final long USAGE_GPU_COLOR_OUTPUT = 512;
    public static final long USAGE_GPU_SAMPLED_IMAGE = 256;
    public static final long USAGE_VIDEO_ENCODE = 65536;

    @Target({ElementType.TYPE_USE})
    @Retention(RetentionPolicy.SOURCE)
    public @interface Usage {
    }

    long getContentTimeUs();

    Format getFormat();

    ImmutableMap<String, Object> getMetadata();
}
