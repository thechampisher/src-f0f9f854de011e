package org.mozilla.gecko.media;

import android.media.MediaFormat;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes8.dex */
public final class FormatParam implements Parcelable {
    public static final Parcelable.Creator<FormatParam> CREATOR = new Parcelable.Creator<FormatParam>() { // from class: org.mozilla.gecko.media.FormatParam.1
        @Override // android.os.Parcelable.Creator
        public FormatParam createFromParcel(Parcel parcel) {
            return new FormatParam(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public FormatParam[] newArray(int i) {
            return new FormatParam[i];
        }
    };
    private static final String KEY_CONFIG_0 = "csd-0";
    private static final String KEY_CONFIG_1 = "csd-1";
    private MediaFormat mFormat;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public MediaFormat asFormat() {
        return this.mFormat;
    }

    public FormatParam(MediaFormat mediaFormat) {
        this.mFormat = mediaFormat;
    }

    protected FormatParam(Parcel parcel) {
        this.mFormat = new MediaFormat();
        readFromParcel(parcel);
    }

    public void readFromParcel(Parcel parcel) {
        fromBundle(parcel.readBundle());
    }

    private void fromBundle(Bundle bundle) {
        if (bundle.containsKey("mime")) {
            this.mFormat.setString("mime", bundle.getString("mime"));
        }
        if (bundle.containsKey("width")) {
            this.mFormat.setInteger("width", bundle.getInt("width"));
        }
        if (bundle.containsKey("height")) {
            this.mFormat.setInteger("height", bundle.getInt("height"));
        }
        if (bundle.containsKey("channel-count")) {
            this.mFormat.setInteger("channel-count", bundle.getInt("channel-count"));
        }
        if (bundle.containsKey("sample-rate")) {
            this.mFormat.setInteger("sample-rate", bundle.getInt("sample-rate"));
        }
        if (bundle.containsKey(KEY_CONFIG_0)) {
            this.mFormat.setByteBuffer(KEY_CONFIG_0, ByteBuffer.wrap(bundle.getByteArray(KEY_CONFIG_0)));
        }
        if (bundle.containsKey(KEY_CONFIG_1)) {
            this.mFormat.setByteBuffer(KEY_CONFIG_1, ByteBuffer.wrap(bundle.getByteArray(KEY_CONFIG_1)));
        }
        if (bundle.containsKey("bitrate")) {
            this.mFormat.setInteger("bitrate", bundle.getInt("bitrate"));
        }
        if (bundle.containsKey("bitrate-mode")) {
            this.mFormat.setInteger("bitrate-mode", bundle.getInt("bitrate-mode"));
        }
        if (bundle.containsKey("color-format")) {
            this.mFormat.setInteger("color-format", bundle.getInt("color-format"));
        }
        if (bundle.containsKey("frame-rate")) {
            this.mFormat.setInteger("frame-rate", bundle.getInt("frame-rate"));
        }
        if (bundle.containsKey("i-frame-interval")) {
            this.mFormat.setInteger("i-frame-interval", bundle.getInt("i-frame-interval"));
        }
        if (bundle.containsKey("stride")) {
            this.mFormat.setInteger("stride", bundle.getInt("stride"));
        }
        if (bundle.containsKey("slice-height")) {
            this.mFormat.setInteger("slice-height", bundle.getInt("slice-height"));
        }
        if (bundle.containsKey("color-range")) {
            this.mFormat.setInteger("color-range", bundle.getInt("color-range"));
        }
        if (bundle.containsKey("color-standard")) {
            this.mFormat.setInteger("color-standard", bundle.getInt("color-standard"));
        }
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeBundle(toBundle());
    }

    private Bundle toBundle() {
        Bundle bundle = new Bundle();
        if (this.mFormat.containsKey("mime")) {
            bundle.putString("mime", this.mFormat.getString("mime"));
        }
        if (this.mFormat.containsKey("width")) {
            bundle.putInt("width", this.mFormat.getInteger("width"));
        }
        if (this.mFormat.containsKey("height")) {
            bundle.putInt("height", this.mFormat.getInteger("height"));
        }
        if (this.mFormat.containsKey("channel-count")) {
            bundle.putInt("channel-count", this.mFormat.getInteger("channel-count"));
        }
        if (this.mFormat.containsKey("sample-rate")) {
            bundle.putInt("sample-rate", this.mFormat.getInteger("sample-rate"));
        }
        if (this.mFormat.containsKey(KEY_CONFIG_0)) {
            ByteBuffer byteBuffer = this.mFormat.getByteBuffer(KEY_CONFIG_0);
            bundle.putByteArray(KEY_CONFIG_0, Sample.byteArrayFromBuffer(byteBuffer, 0, byteBuffer.capacity()));
        }
        if (this.mFormat.containsKey(KEY_CONFIG_1)) {
            ByteBuffer byteBuffer2 = this.mFormat.getByteBuffer(KEY_CONFIG_1);
            bundle.putByteArray(KEY_CONFIG_1, Sample.byteArrayFromBuffer(byteBuffer2, 0, byteBuffer2.capacity()));
        }
        if (this.mFormat.containsKey("bitrate")) {
            bundle.putInt("bitrate", this.mFormat.getInteger("bitrate"));
        }
        if (this.mFormat.containsKey("bitrate-mode")) {
            bundle.putInt("bitrate-mode", this.mFormat.getInteger("bitrate-mode"));
        }
        if (this.mFormat.containsKey("color-format")) {
            bundle.putInt("color-format", this.mFormat.getInteger("color-format"));
        }
        if (this.mFormat.containsKey("frame-rate")) {
            bundle.putInt("frame-rate", this.mFormat.getInteger("frame-rate"));
        }
        if (this.mFormat.containsKey("i-frame-interval")) {
            bundle.putInt("i-frame-interval", this.mFormat.getInteger("i-frame-interval"));
        }
        if (this.mFormat.containsKey("stride")) {
            bundle.putInt("stride", this.mFormat.getInteger("stride"));
        }
        if (this.mFormat.containsKey("slice-height")) {
            bundle.putInt("slice-height", this.mFormat.getInteger("slice-height"));
        }
        if (this.mFormat.containsKey("color-range")) {
            bundle.putInt("color-range", this.mFormat.getInteger("color-range"));
        }
        if (this.mFormat.containsKey("color-standard")) {
            bundle.putInt("color-standard", this.mFormat.getInteger("color-standard"));
        }
        return bundle;
    }
}
