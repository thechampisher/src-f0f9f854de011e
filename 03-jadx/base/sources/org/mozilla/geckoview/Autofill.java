package org.mozilla.geckoview;

import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Build;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewStructure;
import android.view.autofill.AutofillValue;
import androidx.autofill.HintConstants;
import androidx.collection.ArrayMap;
import androidx.compose.ui.platform.AndroidComposeViewAccessibilityDelegateCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import org.mozilla.gecko.util.BundleEventListener;
import org.mozilla.gecko.util.EventCallback;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class Autofill {
    private static final boolean DEBUG = false;

    @Retention(RetentionPolicy.SOURCE)
    public @interface AutofillHint {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface AutofillInputType {
    }

    public @interface AutofillNotify {
    }

    public interface Delegate {
        default void onNodeAdd(GeckoSession geckoSession, Node node, NodeData nodeData) {
        }

        default void onNodeBlur(GeckoSession geckoSession, Node node, NodeData nodeData) {
        }

        default void onNodeFocus(GeckoSession geckoSession, Node node, NodeData nodeData) {
        }

        default void onNodeRemove(GeckoSession geckoSession, Node node, NodeData nodeData) {
        }

        default void onNodeUpdate(GeckoSession geckoSession, Node node, NodeData nodeData) {
        }

        default void onSessionCancel(GeckoSession geckoSession) {
        }

        default void onSessionCommit(GeckoSession geckoSession, Node node, NodeData nodeData) {
        }

        default void onSessionStart(GeckoSession geckoSession) {
        }
    }

    public static final class Hint {
        public static final int EMAIL_ADDRESS = 0;
        public static final int NONE = -1;
        public static final int PASSWORD = 1;
        public static final int URI = 2;
        public static final int USERNAME = 3;

        private Hint() {
        }

        public static String toString(int i) {
            int i2 = i + 1;
            String[] strArr = {"NONE", "EMAIL", "PASSWORD", "URI", "USERNAME"};
            if (i2 < 0 || i2 >= 5) {
                return null;
            }
            return strArr[i2];
        }
    }

    public static final class InputType {
        public static final int NONE = -1;
        public static final int NUMBER = 1;
        public static final int PHONE = 2;
        public static final int TEXT = 0;

        private InputType() {
        }

        public static String toString(int i) {
            int i2 = i + 1;
            String[] strArr = {"NONE", "TEXT", "NUMBER", "PHONE"};
            if (i2 < 0 || i2 >= 4) {
                return null;
            }
            return strArr[i2];
        }
    }

    public static class NodeData {
        EventCallback callback;
        final int id;
        Node node;
        String value;

        NodeData(int i, Node node) {
            this.id = i;
            this.node = node;
        }

        public String getValue() {
            return this.value;
        }

        public int getId() {
            return this.id;
        }
    }

    public static final class Session {
        private static final String LOGTAG = "AutofillSession";
        private final GeckoSession mGeckoSession;
        private SparseArray<Node> mIdToNode;
        private Node mRoot;
        private HashMap<String, NodeData> mUuidToNodeData;
        private int mCurrentIndex = 0;
        private String mId = null;
        private String mFocusedUuid = null;

        Session(GeckoSession geckoSession) {
            this.mGeckoSession = geckoSession;
            clear(UUID.randomUUID().toString());
        }

        public Rect getDefaultDimensions() {
            Rect rect = new Rect();
            this.mGeckoSession.getSurfaceBounds(rect);
            return rect;
        }

        void clear(String str) {
            this.mId = str;
            this.mFocusedUuid = null;
            this.mRoot = Node.newDummyRoot(getDefaultDimensions(), str);
            this.mIdToNode = new SparseArray<>();
            this.mUuidToNodeData = new HashMap<>();
            addNode(this.mRoot);
        }

        boolean isEmpty() {
            return this.mUuidToNodeData.size() == 1;
        }

        public NodeData dataFor(Node node) {
            NodeData nodeData = this.mUuidToNodeData.get(node.getUuid());
            Objects.requireNonNull(nodeData);
            return nodeData;
        }

        public void autofill(SparseArray<CharSequence> sparseArray) {
            ThreadUtils.assertOnUiThread();
            if (isEmpty()) {
                return;
            }
            HashMap map = new HashMap();
            for (int i = 0; i < sparseArray.size(); i++) {
                int iKeyAt = sparseArray.keyAt(i);
                Node node = getNode(iKeyAt);
                if (node == null) {
                    Log.w(LOGTAG, "Could not find node id=" + iKeyAt);
                } else {
                    CharSequence charSequenceValueAt = sparseArray.valueAt(i);
                    if (node == getRoot()) {
                        Log.w(LOGTAG, "Ignoring autofill on session root.");
                    } else {
                        Node root = node.getRoot();
                        if (!map.containsKey(root)) {
                            map.put(root, new GeckoBundle());
                        }
                        ((GeckoBundle) map.get(root)).putString(node.getUuid(), String.valueOf(charSequenceValueAt));
                    }
                }
            }
            for (Node node2 : map.keySet()) {
                NodeData nodeDataDataFor = dataFor(node2);
                Objects.requireNonNull(nodeDataDataFor);
                nodeDataDataFor.callback.sendSuccess(map.get(node2));
            }
        }

        void addRoot(Node node, EventCallback eventCallback) {
            this.mRoot.addChild(node);
            addNode(node);
            dataFor(node).callback = eventCallback;
        }

        void addNode(Node node) {
            NodeData nodeData = this.mUuidToNodeData.get(node.getUuid());
            if (nodeData == null) {
                int i = this.mCurrentIndex;
                this.mCurrentIndex = i + 1;
                NodeData nodeData2 = new NodeData(i, node);
                this.mUuidToNodeData.put(node.getUuid(), nodeData2);
                nodeData = nodeData2;
            } else {
                nodeData.node = node;
            }
            this.mIdToNode.put(nodeData.id, node);
            Iterator<Node> it = node.getChildren().iterator();
            while (it.hasNext()) {
                addNode(it.next());
            }
        }

        public boolean isVisible(Node node) {
            if (!Objects.equals(node.mSessionId, this.mId)) {
                Log.w(LOGTAG, "Requesting visibility for older session " + node.mSessionId);
                return false;
            }
            if (this.mRoot == node) {
                return true;
            }
            Node focused = getFocused();
            if (focused == null) {
                return false;
            }
            Node root = focused.getRoot();
            Node parent = focused.getParent();
            return (parent != null && parent.getUuid().equals(node.getParent() != null ? node.getParent().getUuid() : null)) || (root != null && root.getUuid().equals(node.getRoot() != null ? node.getRoot().getUuid() : null));
        }

        public Node getFocused() {
            return getNode(this.mFocusedUuid);
        }

        void setFocus(Node node) {
            this.mFocusedUuid = node != null ? node.getUuid() : null;
        }

        public NodeData getFocusedData() {
            Node focused = getFocused();
            if (focused != null) {
                return dataFor(focused);
            }
            return null;
        }

        Node getNode(String str) {
            NodeData nodeData;
            if (str == null || (nodeData = this.mUuidToNodeData.get(str)) == null) {
                return null;
            }
            return nodeData.node;
        }

        Node getNode(int i) {
            return this.mIdToNode.get(i);
        }

        public Node getRoot() {
            return this.mRoot;
        }

        String getId() {
            return this.mId;
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("Session {id=");
            Node focused = getFocused();
            sb.append(this.mId);
            sb.append(", focused=");
            sb.append(this.mFocusedUuid);
            sb.append(", focusedRoot=");
            sb.append((focused == null || focused.getRoot() == null) ? null : focused.getRoot().getUuid());
            sb.append(", root=");
            sb.append(getRoot());
            sb.append("}");
            return sb.toString();
        }

        public void fillViewStructure(View view, ViewStructure viewStructure, int i) {
            ThreadUtils.assertOnUiThread();
            fillViewStructure(getRoot(), view, viewStructure, i);
        }

        public void fillViewStructure(Node node, View view, ViewStructure viewStructure, int i) {
            ThreadUtils.assertOnUiThread();
            NodeData nodeDataDataFor = dataFor(node);
            if (nodeDataDataFor == null) {
                return;
            }
            if (Build.VERSION.SDK_INT >= 26) {
                viewStructure.setAutofillId(view.getAutofillId(), nodeDataDataFor.id);
                viewStructure.setWebDomain(node.getDomain());
                viewStructure.setAutofillValue(AutofillValue.forText(nodeDataDataFor.value));
            }
            viewStructure.setId(nodeDataDataFor.id, null, null, null);
            viewStructure.setDimens(0, 0, 0, 0, node.getDimensions().width(), node.getDimensions().height());
            if (Build.VERSION.SDK_INT >= 26) {
                ViewStructure.HtmlInfo.Builder builderNewHtmlInfoBuilder = viewStructure.newHtmlInfoBuilder(node.getTag());
                for (String str : node.getAttributes().keySet()) {
                    builderNewHtmlInfoBuilder.addAttribute(str, String.valueOf(node.getAttribute(str)));
                }
                viewStructure.setHtmlInfo(builderNewHtmlInfoBuilder.build());
            }
            viewStructure.setChildCount(node.getChildren().size());
            Iterator<Node> it = node.getChildren().iterator();
            int i2 = 0;
            while (it.hasNext()) {
                fillViewStructure(it.next(), view, viewStructure.newChild(i2), i);
                i2++;
            }
            String tag = node.getTag();
            tag.hashCode();
            if (tag.equals("textarea") || tag.equals(TvContractCompat.PARAM_INPUT)) {
                viewStructure.setClassName(AndroidComposeViewAccessibilityDelegateCompat.TextFieldClassName);
                viewStructure.setEnabled(node.getEnabled());
                viewStructure.setFocusable(node.getFocusable());
                viewStructure.setFocused(node.equals(getFocused()));
                viewStructure.setVisibility(isVisible(node) ? 0 : 4);
                if (Build.VERSION.SDK_INT >= 26) {
                    viewStructure.setAutofillType(1);
                }
            } else if (i2 > 0) {
                viewStructure.setClassName("android.view.ViewGroup");
            } else {
                viewStructure.setClassName(AndroidComposeViewAccessibilityDelegateCompat.ClassName);
            }
            if (Build.VERSION.SDK_INT < 26 || !TvContractCompat.PARAM_INPUT.equals(node.getTag())) {
                return;
            }
            int hint = node.getHint();
            if (hint == 0) {
                viewStructure.setAutofillHints(new String[]{HintConstants.AUTOFILL_HINT_EMAIL_ADDRESS});
                viewStructure.setInputType(33);
            } else if (hint == 1) {
                viewStructure.setAutofillHints(new String[]{HintConstants.AUTOFILL_HINT_PASSWORD});
                viewStructure.setInputType(225);
            } else if (hint == 2) {
                viewStructure.setInputType(17);
            } else if (hint == 3) {
                viewStructure.setAutofillHints(new String[]{HintConstants.AUTOFILL_HINT_USERNAME});
                viewStructure.setInputType(161);
            }
            int inputType = node.getInputType();
            if (inputType == 1) {
                viewStructure.setInputType(2);
            } else {
                if (inputType != 2) {
                    return;
                }
                viewStructure.setAutofillHints(new String[]{HintConstants.AUTOFILL_HINT_PHONE});
                viewStructure.setInputType(3);
            }
        }
    }

    public static final class Node {
        private final Map<String, String> mAttributes;
        private final Map<String, Node> mChildren;
        private final Rect mDimens;
        private final String mDomain;
        private final boolean mEnabled;
        private final boolean mFocusable;
        private final int mHint;
        private final int mInputType;
        private final Node mParent;
        private final Node mRoot;
        private final Rect mScreenRect;
        private final String mSessionId;
        private final String mTag;
        private final String mUuid;

        String getUuid() {
            return this.mUuid;
        }

        Node getRoot() {
            return this.mRoot;
        }

        Node getParent() {
            return this.mParent;
        }

        Rect getDimensions() {
            return this.mDimens;
        }

        public Rect getScreenRect() {
            return this.mScreenRect;
        }

        void setScreenRect(RectF rectF) {
            rectF.roundOut(this.mScreenRect);
        }

        public Collection<Node> getChildren() {
            return this.mChildren.values();
        }

        Node addChild(Node node) {
            this.mChildren.put(node.getUuid(), node);
            return this;
        }

        public Map<String, String> getAttributes() {
            return this.mAttributes;
        }

        public String getAttribute(String str) {
            return this.mAttributes.get(str);
        }

        public boolean getEnabled() {
            return this.mEnabled;
        }

        public boolean getFocusable() {
            return this.mFocusable;
        }

        public int getHint() {
            return this.mHint;
        }

        public int getInputType() {
            return this.mInputType;
        }

        public String getTag() {
            return this.mTag;
        }

        public String getDomain() {
            return this.mDomain;
        }

        static Node newDummyRoot(Rect rect, String str) {
            return new Node(rect, str);
        }

        Node(Rect rect, String str) {
            this.mRoot = null;
            this.mParent = null;
            this.mUuid = UUID.randomUUID().toString();
            this.mDimens = rect;
            this.mScreenRect = new Rect();
            this.mSessionId = str;
            this.mAttributes = new ArrayMap();
            this.mEnabled = false;
            this.mFocusable = false;
            this.mHint = -1;
            this.mInputType = -1;
            this.mTag = "";
            this.mDomain = "";
            this.mChildren = new HashMap();
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("Node {uuid=");
            sb.append(this.mUuid);
            sb.append(", sessionId=");
            sb.append(this.mSessionId);
            sb.append(", parent=");
            Node node = this.mParent;
            sb.append(node != null ? node.getUuid() : null);
            sb.append(", root=");
            Node node2 = this.mRoot;
            sb.append(node2 != null ? node2.getUuid() : null);
            sb.append(", dims=");
            sb.append(getDimensions().toShortString());
            sb.append(", screenRect=");
            sb.append(getScreenRect().toShortString());
            sb.append(", children=[");
            Iterator<Node> it = this.mChildren.values().iterator();
            while (it.hasNext()) {
                sb.append(it.next().getUuid());
                sb.append(", ");
            }
            sb.append("], attrs=");
            sb.append(this.mAttributes);
            sb.append(", enabled=");
            sb.append(this.mEnabled);
            sb.append(", focusable=");
            sb.append(this.mFocusable);
            sb.append(", hint=");
            sb.append(Hint.toString(this.mHint));
            sb.append(", type=");
            sb.append(InputType.toString(this.mInputType));
            sb.append(", tag=");
            sb.append(this.mTag);
            sb.append(", domain=");
            sb.append(this.mDomain);
            sb.append("}");
            return sb.toString();
        }

        Node(GeckoBundle geckoBundle, Rect rect, String str) {
            this(geckoBundle, null, null, rect, str);
        }

        Node(GeckoBundle geckoBundle, Node node, Node node2, Rect rect, String str) {
            GeckoBundle bundle = geckoBundle.getBundle("bounds");
            this.mSessionId = str;
            this.mUuid = geckoBundle.getString("uuid");
            this.mDomain = geckoBundle.getString("origin", "");
            Rect rect2 = new Rect(bundle.getInt("left"), bundle.getInt("top"), bundle.getInt("right"), bundle.getInt("bottom"));
            if (rect2.isEmpty()) {
                this.mDimens = rect;
            } else {
                this.mDimens = rect2;
            }
            this.mScreenRect = new Rect();
            this.mParent = node2;
            this.mRoot = node == null ? this : node;
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("children");
            HashMap map = new HashMap(bundleArray != null ? bundleArray.length : 0);
            if (bundleArray != null) {
                int length = bundleArray.length;
                int i = 0;
                while (i < length) {
                    Rect rect3 = rect;
                    Node node3 = new Node(bundleArray[i], this.mRoot, this, rect3, str);
                    map.put(node3.getUuid(), node3);
                    i++;
                    rect = rect3;
                }
            }
            this.mChildren = map;
            this.mTag = geckoBundle.getString("tag", "").toLowerCase(Locale.ROOT);
            GeckoBundle bundle2 = geckoBundle.getBundle("attributes");
            HashMap map2 = new HashMap();
            for (String str2 : bundle2.keys()) {
                map2.put(str2, String.valueOf(bundle2.get(str2)));
            }
            this.mAttributes = map2;
            boolean zEnabledFromBundle = enabledFromBundle(this.mTag, geckoBundle.getBoolean("editable", false), geckoBundle.getBoolean("disabled", false));
            this.mEnabled = zEnabledFromBundle;
            this.mFocusable = zEnabledFromBundle;
            String lowerCase = geckoBundle.getString("type", "text").toLowerCase(Locale.ROOT);
            String lowerCase2 = geckoBundle.getString("autofillhint", "").toLowerCase(Locale.ROOT);
            this.mInputType = typeFromBundle(lowerCase, lowerCase2);
            this.mHint = hintFromBundle(lowerCase, lowerCase2);
        }

        private boolean enabledFromBundle(String str, boolean z, boolean z2) {
            str.hashCode();
            if (str.equals("textarea")) {
                return !z2;
            }
            if (str.equals(TvContractCompat.PARAM_INPUT) && z) {
                return !z2;
            }
            return false;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:28:0x004d A[RETURN] */
        private int hintFromBundle(String str, String str2) {
            str.hashCode();
            switch (str) {
                case "url":
                    return 2;
                case "text":
                    if (str2.equals(HintConstants.AUTOFILL_HINT_USERNAME)) {
                        return 3;
                    }
                    return -1;
                case "email":
                    return 0;
                case "password":
                    return 1;
                default:
                    return -1;
            }
        }

        private int typeFromBundle(String str, String str2) {
            str.hashCode();
            switch (str) {
                case "number":
                    return 1;
                case "tel":
                    return 2;
                case "url":
                case "email":
                case "password":
                    return 0;
                case "text":
                    if (str2.equals(HintConstants.AUTOFILL_HINT_USERNAME)) {
                        return 0;
                    }
                default:
                    return -1;
            }
        }
    }

    static final class Support implements BundleEventListener {
        private static final String LOGTAG = "AutofillSupport";
        private final Session mAutofillSession;
        private Delegate mDelegate;
        private final GeckoSession mGeckoSession;

        public Support(GeckoSession geckoSession) {
            this.mGeckoSession = geckoSession;
            this.mAutofillSession = new Session(geckoSession);
        }

        public void registerListeners() {
            this.mGeckoSession.getEventDispatcher().registerUiThreadListener(this, "GeckoView:StartAutofill", "GeckoView:AddAutofill", "GeckoView:ClearAutofill", "GeckoView:CommitAutofill", "GeckoView:OnAutofillFocus", "GeckoView:UpdateAutofill");
        }

        @Override // org.mozilla.gecko.util.BundleEventListener
        public void handleMessage(String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
            Log.d(LOGTAG, "handleMessage " + str);
            if ("GeckoView:AddAutofill".equals(str)) {
                addNode(geckoBundle.getBundle("node"), eventCallback);
                return;
            }
            if ("GeckoView:StartAutofill".equals(str)) {
                start(geckoBundle.getString("sessionId"));
                return;
            }
            if ("GeckoView:ClearAutofill".equals(str)) {
                clear();
                return;
            }
            if ("GeckoView:OnAutofillFocus".equals(str)) {
                onFocusChanged(geckoBundle.getBundle("node"));
            } else if ("GeckoView:CommitAutofill".equals(str)) {
                commit(geckoBundle.getBundle("node"));
            } else if ("GeckoView:UpdateAutofill".equals(str)) {
                update(geckoBundle.getBundle("node"));
            }
        }

        public void setDelegate(Delegate delegate) {
            ThreadUtils.assertOnUiThread();
            this.mDelegate = delegate;
        }

        public Delegate getDelegate() {
            ThreadUtils.assertOnUiThread();
            return this.mDelegate;
        }

        public Session getAutofillSession() {
            ThreadUtils.assertOnUiThread();
            return this.mAutofillSession;
        }

        void addNode(GeckoBundle geckoBundle, EventCallback eventCallback) {
            Session autofillSession = getAutofillSession();
            Node node = new Node(geckoBundle, autofillSession.getDefaultDimensions(), autofillSession.getId());
            autofillSession.addRoot(node, eventCallback);
            addValues(geckoBundle);
            Delegate delegate = this.mDelegate;
            if (delegate != null) {
                delegate.onNodeAdd(this.mGeckoSession, node, getAutofillSession().dataFor(node));
            }
        }

        private void addValues(GeckoBundle geckoBundle) {
            String string = geckoBundle.getString("uuid");
            if (string == null) {
                return;
            }
            String string2 = geckoBundle.getString("value");
            Node node = getAutofillSession().getNode(string);
            if (node == null) {
                Log.w(LOGTAG, "Cannot find node uuid=" + string);
                return;
            }
            Objects.requireNonNull(node);
            NodeData nodeDataDataFor = getAutofillSession().dataFor(node);
            Objects.requireNonNull(nodeDataDataFor);
            nodeDataDataFor.value = string2;
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray("children");
            if (bundleArray != null) {
                for (GeckoBundle geckoBundle2 : bundleArray) {
                    addValues(geckoBundle2);
                }
            }
        }

        void start(String str) {
            getAutofillSession().clear(str);
            Delegate delegate = this.mDelegate;
            if (delegate != null) {
                delegate.onSessionStart(this.mGeckoSession);
            }
        }

        void commit(GeckoBundle geckoBundle) {
            if (getAutofillSession().isEmpty() || geckoBundle == null) {
                return;
            }
            String string = geckoBundle.getString("uuid");
            Node node = getAutofillSession().getNode(string);
            if (node == null) {
                Log.w(LOGTAG, "Cannot find node uuid=" + string);
            } else {
                Delegate delegate = this.mDelegate;
                if (delegate != null) {
                    delegate.onSessionCommit(this.mGeckoSession, node, getAutofillSession().dataFor(node));
                }
            }
        }

        void update(GeckoBundle geckoBundle) {
            if (getAutofillSession().isEmpty() || geckoBundle == null) {
                return;
            }
            String string = geckoBundle.getString("uuid");
            Node node = getAutofillSession().getNode(string);
            String string2 = geckoBundle.getString("value", "");
            if (node == null) {
                Log.d(LOGTAG, "could not find node " + string);
            } else {
                getAutofillSession().dataFor(node).value = string2;
                Delegate delegate = this.mDelegate;
                if (delegate != null) {
                    delegate.onNodeUpdate(this.mGeckoSession, node, getAutofillSession().dataFor(node));
                }
            }
        }

        void clear() {
            if (getAutofillSession().isEmpty()) {
                return;
            }
            getAutofillSession().clear(null);
            Delegate delegate = this.mDelegate;
            if (delegate != null) {
                delegate.onSessionCancel(this.mGeckoSession);
            }
        }

        void onFocusChanged(GeckoBundle geckoBundle) {
            Session autofillSession = getAutofillSession();
            if (autofillSession.isEmpty()) {
                return;
            }
            Node focused = getAutofillSession().getFocused();
            Node node = null;
            String uuid = focused != null ? focused.getUuid() : null;
            String string = geckoBundle != null ? geckoBundle.getString("uuid") : null;
            if (string != null) {
                node = autofillSession.getNode(string);
                if (node == null) {
                    Log.w(LOGTAG, "Cannot find node uuid=" + string);
                    return;
                } else if (geckoBundle != null) {
                    node.setScreenRect(geckoBundle.getRectF("screenRect"));
                }
            }
            if (Objects.equals(string, uuid)) {
                return;
            }
            autofillSession.setFocus(node);
            Delegate delegate = this.mDelegate;
            if (delegate != null) {
                if (focused != null) {
                    delegate.onNodeBlur(this.mGeckoSession, focused, getAutofillSession().dataFor(focused));
                }
                if (string != null) {
                    this.mDelegate.onNodeFocus(this.mGeckoSession, node, getAutofillSession().dataFor(node));
                }
            }
        }

        public void onActiveChanged(boolean z) {
            Delegate delegate;
            ThreadUtils.assertOnUiThread();
            Node focused = getAutofillSession().getFocused();
            if (focused == null || (delegate = this.mDelegate) == null) {
                return;
            }
            if (z) {
                delegate.onNodeFocus(this.mGeckoSession, focused, getAutofillSession().dataFor(focused));
            } else {
                delegate.onNodeBlur(this.mGeckoSession, focused, getAutofillSession().dataFor(focused));
            }
        }
    }
}
