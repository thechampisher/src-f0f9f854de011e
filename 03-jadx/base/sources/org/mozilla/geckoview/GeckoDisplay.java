package org.mozilla.geckoview;

import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Build;
import android.view.Surface;
import android.view.SurfaceControl;
import android.view.WindowInsets;
import androidx.core.view.WindowInsetsCompat;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class GeckoDisplay {
    private final GeckoSession mSession;

    public interface NewSurfaceProvider {
        void requestNewSurface();
    }

    protected GeckoDisplay(GeckoSession geckoSession) {
        this.mSession = geckoSession;
    }

    public static class SurfaceInfo {
        final int mHeight;
        final int mLeft;
        final NewSurfaceProvider mNewSurfaceProvider;
        final Surface mSurface;
        final SurfaceControl mSurfaceControl;
        final int mTop;
        final int mWidth;

        private SurfaceInfo(Builder builder) {
            this.mSurface = builder.mSurface;
            this.mSurfaceControl = builder.mSurfaceControl;
            this.mNewSurfaceProvider = builder.mNewSurfaceProvider;
            this.mLeft = builder.mLeft;
            this.mTop = builder.mTop;
            this.mWidth = builder.mWidth;
            this.mHeight = builder.mHeight;
        }

        public static class Builder {
            private int mHeight;
            private int mLeft;
            private NewSurfaceProvider mNewSurfaceProvider;
            private Surface mSurface;
            private SurfaceControl mSurfaceControl;
            private int mTop;
            private int mWidth;

            public Builder(Surface surface) {
                this.mSurface = surface;
            }

            public Builder surfaceControl(SurfaceControl surfaceControl) {
                this.mSurfaceControl = surfaceControl;
                return this;
            }

            public Builder newSurfaceProvider(NewSurfaceProvider newSurfaceProvider) {
                this.mNewSurfaceProvider = newSurfaceProvider;
                return this;
            }

            public Builder offset(int i, int i2) {
                this.mLeft = i;
                this.mTop = i2;
                return this;
            }

            public Builder size(int i, int i2) {
                this.mWidth = i;
                this.mHeight = i2;
                return this;
            }

            public SurfaceInfo build() {
                if (this.mLeft < 0 || this.mTop < 0) {
                    throw new IllegalArgumentException("Left and Top offsets can not be negative.");
                }
                return new SurfaceInfo(this);
            }
        }
    }

    public void surfaceChanged(SurfaceInfo surfaceInfo) {
        ThreadUtils.assertOnUiThread();
        if (this.mSession.getDisplay() == this) {
            this.mSession.onSurfaceChanged(surfaceInfo);
        }
    }

    public void surfaceDestroyed() {
        ThreadUtils.assertOnUiThread();
        if (this.mSession.getDisplay() == this) {
            this.mSession.onSurfaceDestroyed();
        }
    }

    public void screenOriginChanged(int i, int i2) {
        ThreadUtils.assertOnUiThread();
        if (this.mSession.getDisplay() == this) {
            this.mSession.onScreenOriginChanged(i, i2);
        }
    }

    public void safeAreaInsetsChanged(int i, int i2, int i3, int i4) {
        ThreadUtils.assertOnUiThread();
        if (this.mSession.getDisplay() == this) {
            this.mSession.onSafeAreaInsetsChanged(i, i2, i3, i4);
        }
    }

    public void setDynamicToolbarMaxHeight(int i) {
        ThreadUtils.assertOnUiThread();
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.setDynamicToolbarMaxHeight(i);
        }
    }

    public void setVerticalClipping(int i) {
        ThreadUtils.assertOnUiThread();
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.setFixedBottomOffset(i);
        }
    }

    public boolean shouldPinOnScreen() {
        ThreadUtils.assertOnUiThread();
        return this.mSession.getDisplay() == this && this.mSession.shouldPinOnScreen();
    }

    public GeckoResult<Bitmap> capturePixels() {
        return screenshot().capture();
    }

    public static final class ScreenshotBuilder {
        private static final int ASPECT = 2;
        private static final int FULL = 3;
        private static final int NONE = 0;
        private static final int RECYCLE = 4;
        private static final int SCALE = 1;
        private int mAspectPreservingWidth;
        private int mOffsetX;
        private int mOffsetY;
        private int mOutHeight;
        private int mOutWidth;
        private Bitmap mRecycle;
        private float mScale;
        private final GeckoSession mSession;
        private int mSizeType = 0;
        private int mSrcHeight;
        private int mSrcWidth;

        ScreenshotBuilder(GeckoSession geckoSession) {
            this.mSession = geckoSession;
        }

        public ScreenshotBuilder source(int i, int i2, int i3, int i4) {
            this.mOffsetX = i;
            this.mOffsetY = i2;
            this.mSrcWidth = i3;
            this.mSrcHeight = i4;
            return this;
        }

        public ScreenshotBuilder source(Rect rect) {
            this.mOffsetX = rect.left;
            this.mOffsetY = rect.top;
            this.mSrcWidth = rect.width();
            this.mSrcHeight = rect.height();
            return this;
        }

        private void checkAndSetSizeType(int i) {
            if (this.mSizeType != 0) {
                throw new IllegalStateException("Size has already been set.");
            }
            this.mSizeType = i;
        }

        public ScreenshotBuilder aspectPreservingSize(int i) {
            checkAndSetSizeType(2);
            this.mAspectPreservingWidth = i;
            return this;
        }

        public ScreenshotBuilder scale(float f) {
            checkAndSetSizeType(1);
            this.mScale = f;
            return this;
        }

        public ScreenshotBuilder size(int i, int i2) {
            checkAndSetSizeType(3);
            this.mOutWidth = i;
            this.mOutHeight = i2;
            return this;
        }

        public ScreenshotBuilder bitmap(Bitmap bitmap) {
            checkAndSetSizeType(4);
            this.mRecycle = bitmap;
            return this;
        }

        public GeckoResult<Bitmap> capture() {
            ThreadUtils.assertOnUiThread();
            if (!this.mSession.isCompositorReady()) {
                return GeckoResult.fromException(new IllegalStateException("Compositor must be ready before pixels can be captured"));
            }
            GeckoResult<Bitmap> geckoResult = new GeckoResult<>();
            Rect rect = new Rect();
            if (this.mSrcWidth == 0 || this.mSrcHeight == 0) {
                this.mSession.getSurfaceBounds(rect);
                this.mSrcWidth = rect.width();
                this.mSrcHeight = rect.height();
            }
            int i = this.mSizeType;
            if (i == 0) {
                this.mOutWidth = this.mSrcWidth;
                this.mOutHeight = this.mSrcHeight;
            } else if (i == 1) {
                this.mSession.getSurfaceBounds(rect);
                this.mOutWidth = (int) (rect.width() * this.mScale);
                this.mOutHeight = (int) (rect.height() * this.mScale);
            } else if (i == 2) {
                this.mSession.getSurfaceBounds(rect);
                this.mOutWidth = this.mAspectPreservingWidth;
                this.mOutHeight = (int) (((double) rect.height()) * (((double) this.mAspectPreservingWidth) / ((double) rect.width())));
            } else if (i == 4) {
                this.mOutWidth = this.mRecycle.getWidth();
                this.mOutHeight = this.mRecycle.getHeight();
            }
            Bitmap bitmapCreateBitmap = this.mRecycle;
            if (bitmapCreateBitmap == null) {
                try {
                    bitmapCreateBitmap = Bitmap.createBitmap(this.mOutWidth, this.mOutHeight, Bitmap.Config.ARGB_8888);
                } catch (Throwable th) {
                    if ((th instanceof NullPointerException) || (th instanceof OutOfMemoryError)) {
                        return GeckoResult.fromException(new OutOfMemoryError("Not enough memory to allocate for bitmap"));
                    }
                    return GeckoResult.fromException(new Throwable("Failed to create bitmap", th));
                }
            }
            this.mSession.mCompositor.requestScreenPixels(geckoResult, bitmapCreateBitmap, this.mOffsetX, this.mOffsetY, this.mSrcWidth, this.mSrcHeight, this.mOutWidth, this.mOutHeight);
            return geckoResult;
        }
    }

    public ScreenshotBuilder screenshot() {
        return new ScreenshotBuilder(this.mSession);
    }

    private static int getKeyboardHeight(WindowInsetsCompat windowInsetsCompat) {
        int i;
        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsets windowInsets = windowInsetsCompat.toWindowInsets();
            if (windowInsets == null || (i = windowInsets.getInsets(WindowInsets.Type.ime()).bottom) == 0) {
                return 0;
            }
            return i - windowInsets.getInsets(WindowInsets.Type.navigationBars()).bottom;
        }
        if (Build.VERSION.SDK_INT >= 29) {
            return windowInsetsCompat.getInsets(WindowInsetsCompat.Type.ime()).bottom;
        }
        return windowInsetsCompat.getSystemWindowInsets().bottom;
    }

    public void windowInsetsChanged(WindowInsetsCompat windowInsetsCompat) {
        ThreadUtils.assertOnUiThread();
        int keyboardHeight = getKeyboardHeight(windowInsetsCompat);
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.onKeyboardHeight(keyboardHeight);
        }
    }
}
