package com.google.android.gms.internal.mlkit_translate;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.util.Log;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
final class zzvs {
    /* JADX WARN: Code duplicated, block: B:39:0x0079 A[Catch: IOException | XmlPullParserException -> 0x0084, XmlPullParserException -> 0x0086, TryCatch #2 {IOException | XmlPullParserException -> 0x0084, blocks: (B:3:0x0007, B:5:0x000d, B:7:0x0013, B:12:0x0025, B:40:0x007e, B:15:0x002d, B:19:0x003d, B:21:0x0043, B:26:0x0050, B:34:0x0067, B:39:0x0079, B:38:0x0074), top: B:48:0x0007 }] */
    public static Map zza(Context context, int i) {
        HashMap map = new HashMap();
        try {
            Resources resources = context.getResources();
            if (resources == null) {
                Log.e("DefaultsXmlParser", "Could not find the resources of the current context while trying to set defaults from an XML.");
                return map;
            }
            XmlResourceParser xml = resources.getXml(i);
            String name = null;
            String text = null;
            String text2 = null;
            for (int eventType = xml.getEventType(); eventType != 1; eventType = xml.next()) {
                if (eventType == 2) {
                    name = xml.getName();
                } else if (eventType == 3) {
                    if (xml.getName().equals("entry")) {
                        if (text == null || text2 == null) {
                            Log.w("DefaultsXmlParser", "An entry in the defaults XML has an invalid key and/or value tag.");
                        } else {
                            map.put(text, text2);
                        }
                        text = null;
                        text2 = null;
                    }
                    name = null;
                } else if (eventType == 4 && name != null) {
                    int iHashCode = name.hashCode();
                    if (iHashCode != 106079) {
                        if (iHashCode == 111972721 && name.equals("value")) {
                            text2 = xml.getText();
                        } else {
                            Log.w("DefaultsXmlParser", "Encountered an unexpected tag while parsing the defaults XML.");
                        }
                    } else if (name.equals("key")) {
                        text = xml.getText();
                    } else {
                        Log.w("DefaultsXmlParser", "Encountered an unexpected tag while parsing the defaults XML.");
                    }
                }
            }
            return map;
        } catch (IOException | XmlPullParserException e) {
            Log.e("DefaultsXmlParser", "Encountered an error while parsing the defaults XML file.", e);
            return map;
        }
    }
}
