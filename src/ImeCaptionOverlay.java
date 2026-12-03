import java.lang.reflect.Method;

public final class ImeCaptionOverlay {
    private static final String FRAMEWORK_PACKAGE = "android";
    private static final String SHELL_PACKAGE = "com.android.shell";
    private static final String CAPTION_HEIGHT = "android:dimen/input_method_navigation_bar_height";
    private static final int COMPLEX_UNIT_DIP = 1;

    public static void main(String[] args) throws Exception {
        if (args.length != 1) {
            throw new IllegalArgumentException("Expected the overlay name.");
        }

        Class<?> overlayType = Class.forName("android.content.om.FabricatedOverlay");
        Object overlay = overlayType.getConstructor(String.class, String.class)
                .newInstance(args[0], FRAMEWORK_PACKAGE);
        overlayType.getMethod("setOwningPackage", String.class).invoke(overlay, SHELL_PACKAGE);
        overlayType.getMethod("setResourceValue", String.class, float.class, int.class, String.class)
                .invoke(overlay, CAPTION_HEIGHT, 0f, COMPLEX_UNIT_DIP, null);

        Class<?> transactionType = Class.forName("android.content.om.OverlayManagerTransaction");
        Class<?> builderType = Class.forName(transactionType.getName() + "$Builder");
        Object builder = builderType.getConstructor().newInstance();
        builderType.getMethod("registerFabricatedOverlay", overlayType).invoke(builder, overlay);
        Object transaction = builderType.getMethod("build").invoke(builder);

        Class<?> serviceManager = Class.forName("android.os.ServiceManager");
        Object binder = serviceManager.getMethod("getService", String.class).invoke(null, "overlay");
        Class<?> stub = Class.forName("android.content.om.IOverlayManager$Stub");
        Object manager = stub.getMethod("asInterface", Class.forName("android.os.IBinder"))
                .invoke(null, binder);
        Method commit = Class.forName("android.content.om.IOverlayManager")
                .getMethod("commit", transactionType);
        commit.invoke(manager, transaction);
    }
}
