package androidx.tvprovider.media.tv;

import android.content.ContentValues;
import android.database.Cursor;
import android.os.Build;

/* JADX INFO: loaded from: classes6.dex */
public final class Program extends BaseProgram implements Comparable<Program> {
    private static final int INVALID_INTEGER_VALUE = -1;
    private static final long INVALID_LONG_VALUE = -1;
    private static final int IS_RECORDING_PROHIBITED = 1;
    public static final String[] PROJECTION = getProjection();

    Program(Builder builder) {
        super(builder);
    }

    public long getChannelId() {
        Long asLong = this.mValues.getAsLong("channel_id");
        if (asLong == null) {
            return -1L;
        }
        return asLong.longValue();
    }

    public long getStartTimeUtcMillis() {
        Long asLong = this.mValues.getAsLong("start_time_utc_millis");
        if (asLong == null) {
            return -1L;
        }
        return asLong.longValue();
    }

    public long getEndTimeUtcMillis() {
        Long asLong = this.mValues.getAsLong("end_time_utc_millis");
        if (asLong == null) {
            return -1L;
        }
        return asLong.longValue();
    }

    public String[] getBroadcastGenres() {
        return TvContractCompat.Programs.Genres.decode(this.mValues.getAsString("broadcast_genre"));
    }

    public boolean isRecordingProhibited() {
        Integer asInteger = this.mValues.getAsInteger(TvContractCompat.Programs.COLUMN_RECORDING_PROHIBITED);
        return asInteger != null && asInteger.intValue() == 1;
    }

    public int getEventId() {
        Integer asInteger = this.mValues.getAsInteger(TvContractCompat.Programs.COLUMN_EVENT_ID);
        if (asInteger == null) {
            return -1;
        }
        return asInteger.intValue();
    }

    public String getGlobalContentId() {
        return this.mValues.getAsString("global_content_id");
    }

    @Override // androidx.tvprovider.media.tv.BaseProgram
    public int hashCode() {
        return this.mValues.hashCode();
    }

    @Override // androidx.tvprovider.media.tv.BaseProgram
    public boolean equals(Object obj) {
        if (obj instanceof Program) {
            return this.mValues.equals(((Program) obj).mValues);
        }
        return false;
    }

    @Override // java.lang.Comparable
    public int compareTo(Program program) {
        return Long.compare(this.mValues.getAsLong("start_time_utc_millis").longValue(), program.mValues.getAsLong("start_time_utc_millis").longValue());
    }

    @Override // androidx.tvprovider.media.tv.BaseProgram
    public String toString() {
        return "Program{" + this.mValues.toString() + "}";
    }

    @Override // androidx.tvprovider.media.tv.BaseProgram
    public ContentValues toContentValues() {
        ContentValues contentValues = super.toContentValues();
        if (Build.VERSION.SDK_INT < 30) {
            contentValues.remove(TvContractCompat.Programs.COLUMN_EVENT_ID);
            contentValues.remove("global_content_id");
        }
        return contentValues;
    }

    public static Program fromCursor(Cursor cursor) {
        Builder builder = new Builder();
        BaseProgram.setFieldsFromCursor(cursor, builder);
        int columnIndex = cursor.getColumnIndex("channel_id");
        if (columnIndex >= 0 && !cursor.isNull(columnIndex)) {
            builder.setChannelId(cursor.getLong(columnIndex));
        }
        int columnIndex2 = cursor.getColumnIndex("broadcast_genre");
        if (columnIndex2 >= 0 && !cursor.isNull(columnIndex2)) {
            builder.setBroadcastGenres(TvContractCompat.Programs.Genres.decode(cursor.getString(columnIndex2)));
        }
        int columnIndex3 = cursor.getColumnIndex("start_time_utc_millis");
        if (columnIndex3 >= 0 && !cursor.isNull(columnIndex3)) {
            builder.setStartTimeUtcMillis(cursor.getLong(columnIndex3));
        }
        int columnIndex4 = cursor.getColumnIndex("end_time_utc_millis");
        if (columnIndex4 >= 0 && !cursor.isNull(columnIndex4)) {
            builder.setEndTimeUtcMillis(cursor.getLong(columnIndex4));
        }
        int columnIndex5 = cursor.getColumnIndex(TvContractCompat.Programs.COLUMN_RECORDING_PROHIBITED);
        if (columnIndex5 >= 0 && !cursor.isNull(columnIndex5)) {
            builder.setRecordingProhibited(cursor.getInt(columnIndex5) == 1);
        }
        if (Build.VERSION.SDK_INT >= 30) {
            int columnIndex6 = cursor.getColumnIndex(TvContractCompat.Programs.COLUMN_EVENT_ID);
            if (columnIndex6 >= 0 && !cursor.isNull(columnIndex6)) {
                builder.setEventId(cursor.getInt(columnIndex6));
            }
            int columnIndex7 = cursor.getColumnIndex("global_content_id");
            if (columnIndex7 >= 0 && !cursor.isNull(columnIndex7)) {
                builder.setGlobalContentId(cursor.getString(columnIndex7));
            }
        }
        return builder.build();
    }

    private static String[] getProjection() {
        String[] strArr = {"channel_id", "broadcast_genre", "start_time_utc_millis", "end_time_utc_millis"};
        String[] strArr2 = {TvContractCompat.Programs.COLUMN_RECORDING_PROHIBITED};
        String[] strArr3 = {TvContractCompat.Programs.COLUMN_EVENT_ID, "global_content_id"};
        if (Build.VERSION.SDK_INT >= 30) {
            return (String[]) CollectionUtils.concatAll(BaseProgram.PROJECTION, strArr, strArr2, strArr3);
        }
        return (String[]) CollectionUtils.concatAll(BaseProgram.PROJECTION, strArr, strArr2);
    }

    public static class Builder extends BaseProgram.Builder<Builder> {
        public Builder() {
        }

        public Builder(Program program) {
            this.mValues = new ContentValues(program.mValues);
        }

        public Builder setChannelId(long j) {
            this.mValues.put("channel_id", Long.valueOf(j));
            return this;
        }

        public Builder setStartTimeUtcMillis(long j) {
            this.mValues.put("start_time_utc_millis", Long.valueOf(j));
            return this;
        }

        public Builder setEndTimeUtcMillis(long j) {
            this.mValues.put("end_time_utc_millis", Long.valueOf(j));
            return this;
        }

        public Builder setBroadcastGenres(String[] strArr) {
            this.mValues.put("broadcast_genre", TvContractCompat.Programs.Genres.encode(strArr));
            return this;
        }

        public Builder setRecordingProhibited(boolean z) {
            this.mValues.put(TvContractCompat.Programs.COLUMN_RECORDING_PROHIBITED, Integer.valueOf(z ? 1 : 0));
            return this;
        }

        public Builder setEventId(int i) {
            this.mValues.put(TvContractCompat.Programs.COLUMN_EVENT_ID, Integer.valueOf(i));
            return this;
        }

        public Builder setGlobalContentId(String str) {
            this.mValues.put("global_content_id", str);
            return this;
        }

        public Program build() {
            return new Program(this);
        }
    }
}
