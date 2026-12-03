package androidx.media3.session.artwork;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import androidx.media3.common.MimeTypes;
import androidx.media3.session.MediaSession;
import java.io.ByteArrayOutputStream;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
final class BitmapProcessor {
    private BitmapProcessor() {
    }

    public static final class BitmapProcessingException extends Exception {
        public BitmapProcessingException(String str) {
            super(str);
        }

        public BitmapProcessingException(String str, Throwable th) {
            super(str, th);
        }
    }

    public static byte[] scaleDownIfExceedsLimit(Context context, byte[] bArr) throws BitmapProcessingException {
        return scaleDownIfExceedsLimit(bArr, MediaSession.getBitmapDimensionLimit(context));
    }

    public static byte[] scaleDownIfExceedsLimit(byte[] bArr, int i) throws BitmapProcessingException {
        Bitmap.Config config;
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options);
            if (options.outWidth <= 0 || options.outHeight <= 0) {
                throw new BitmapProcessingException("Failed to decode bitmap bounds. Invalid or unsupported bitmap data.");
            }
            if (options.outWidth <= i && options.outHeight <= i) {
                return bArr;
            }
            options.inJustDecodeBounds = false;
            if (Objects.equals(options.outMimeType, MimeTypes.IMAGE_JPEG)) {
                config = Bitmap.Config.RGB_565;
            } else {
                config = Bitmap.Config.ARGB_8888;
            }
            options.inPreferredConfig = config;
            options.inSampleSize = calculateInSampleSize(options, i, i);
            Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options);
            if (bitmapDecodeByteArray == null) {
                throw new BitmapProcessingException("Failed to decode bitmap.");
            }
            byte[] bArrScaleAndCompress = scaleAndCompress(bitmapDecodeByteArray, i);
            bitmapDecodeByteArray.recycle();
            return bArrScaleAndCompress;
        } catch (BitmapProcessingException e) {
            throw e;
        } catch (Throwable th) {
            throw new BitmapProcessingException("Bitmap processing failed", th);
        }
    }

    public static byte[] scaleAndCompress(Bitmap bitmap, int i) throws BitmapProcessingException {
        Bitmap bitmapCreateScaledBitmap;
        int i2;
        if (bitmap.getWidth() > i || bitmap.getHeight() > i) {
            float f = i;
            float fMin = Math.min(f / bitmap.getWidth(), f / bitmap.getHeight());
            bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, Math.round(bitmap.getWidth() * fMin), Math.round(bitmap.getHeight() * fMin), true);
        } else {
            bitmapCreateScaledBitmap = bitmap;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        Bitmap.CompressFormat compressFormat = Bitmap.CompressFormat.JPEG;
        if (bitmapCreateScaledBitmap.hasAlpha()) {
            compressFormat = Bitmap.CompressFormat.PNG;
            i2 = 100;
        } else {
            i2 = 85;
        }
        if (!bitmapCreateScaledBitmap.compress(compressFormat, i2, byteArrayOutputStream)) {
            throw new BitmapProcessingException("Failed to compress bitmap.");
        }
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        if (bitmapCreateScaledBitmap != bitmap) {
            bitmapCreateScaledBitmap.recycle();
        }
        return byteArray;
    }

    static int calculateInSampleSize(BitmapFactory.Options options, int i, int i2) {
        int i3 = options.outHeight;
        int i4 = options.outWidth;
        int i5 = 1;
        if (i3 <= i2 && i4 <= i) {
            return 1;
        }
        int i6 = i3 / 2;
        int i7 = i4 / 2;
        while (i6 / i5 >= i2 && i7 / i5 >= i) {
            i5 *= 2;
        }
        return i5;
    }
}
