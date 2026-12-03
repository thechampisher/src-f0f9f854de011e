package org.mozilla.gecko.util;

import android.os.Bundle;
import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.yaml.snakeyaml.LoaderOptions;
import org.yaml.snakeyaml.TypeDescription;
import org.yaml.snakeyaml.Yaml;
import org.yaml.snakeyaml.constructor.Constructor;
import org.yaml.snakeyaml.error.YAMLException;

/* JADX INFO: loaded from: classes8.dex */
public class DebugConfig {
    private static final String LOGTAG = "GeckoDebugConfig";
    protected List<String> args;
    protected Map<String, String> env;
    protected Map<String, Object> prefs;

    public static class ConfigException extends RuntimeException {
        public ConfigException(String str) {
            super(str);
        }
    }

    public static DebugConfig fromFile(File file) throws FileNotFoundException {
        Constructor constructor = new Constructor((Class<? extends Object>) DebugConfig.class, new LoaderOptions());
        TypeDescription typeDescription = new TypeDescription(DebugConfig.class);
        typeDescription.putMapPropertyType("prefs", String.class, Object.class);
        typeDescription.putMapPropertyType("env", String.class, String.class);
        typeDescription.putListPropertyType("args", String.class);
        Yaml yaml = new Yaml(constructor);
        yaml.addTypeDescription(typeDescription);
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            try {
                DebugConfig debugConfig = (DebugConfig) yaml.load(fileInputStream);
                try {
                    fileInputStream.close();
                } catch (IOException unused) {
                }
                return debugConfig;
            } catch (Throwable th) {
                try {
                    fileInputStream.close();
                } catch (IOException unused2) {
                }
                throw th;
            }
        } catch (YAMLException e) {
            throw new ConfigException(e.getMessage());
        }
    }

    public Bundle mergeIntoExtras(Bundle bundle) {
        if (this.env == null) {
            return bundle;
        }
        Log.d(LOGTAG, "Adding environment variables from debug config: " + this.env);
        if (bundle == null) {
            bundle = new Bundle();
        }
        int i = 0;
        while (true) {
            if (bundle.getString("env" + i) == null) {
                break;
            }
            i++;
        }
        for (Map.Entry<String, String> entry : this.env.entrySet()) {
            bundle.putString("env" + i, entry.getKey() + "=" + entry.getValue());
            i++;
        }
        return bundle;
    }

    public String[] mergeIntoArgs(String[] strArr) {
        if (this.args == null) {
            return strArr;
        }
        Log.d(LOGTAG, "Adding arguments from debug config: " + this.args);
        ArrayList arrayList = new ArrayList();
        if (strArr != null) {
            arrayList.addAll(Arrays.asList(strArr));
        }
        arrayList.addAll(this.args);
        return (String[]) arrayList.toArray(new String[arrayList.size()]);
    }

    public Map<String, Object> mergeIntoPrefs(Map<String, Object> map) {
        if (this.prefs == null) {
            return map;
        }
        Log.d(LOGTAG, "Adding prefs from debug config: " + this.prefs);
        HashMap map2 = new HashMap();
        if (map != null) {
            map2.putAll(map);
        }
        map2.putAll(this.prefs);
        return Collections.unmodifiableMap(map2);
    }
}
