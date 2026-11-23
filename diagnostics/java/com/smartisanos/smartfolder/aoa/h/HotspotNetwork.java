package com.smartisanos.smartfolder.aoa.h;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import android.net.nsd.NsdServiceInfo;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;

import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.util.Enumeration;

/**
 * Address and discovery network for the phone's own hotspot. Station Wi-Fi
 * still uses WifiInfo; this covers the case where that address is 0.0.0.0.
 */
public final class HotspotNetwork {
    private static volatile Network discovered;
    private static volatile boolean listening;
    private static volatile boolean prompted;

    private HotspotNetwork() {}

    public static String ipv4(Context context) {
        listen(context);
        String fromNetwork = addressOf(context, discovered);
        if (fromNetwork != null) {
            return fromNetwork;
        }
        String fromLinks = scanNetworks(context, true);
        if (fromLinks != null) {
            return fromLinks;
        }
        return scanInterfaces();
    }

    public static String displayName(Context context) {
        if (ipv4(context) == null) {
            return null;
        }
        int id = context.getResources().getIdentifier(
                "hotspot_network_name", "string", context.getPackageName());
        if (id != 0) {
            return context.getString(id);
        }
        return "手机热点";
    }

    /** One dialog per process while the connect page is showing a phone hotspot. */
    public static void promptIfHotspot(final Context context, String shownName) {
        String name = displayName(context);
        if (context == null || prompted || name == null || shownName == null || !name.equals(shownName)) {
            return;
        }
        prompted = true;
        final String title = text(context, "hotspot_connect_title", "手机热点连接");
        final String message = text(context, "hotspot_connect_tip",
                "手机正在作为热点。请让电脑连接此热点，然后在电脑上打开二维码，用手机扫码连接。电脑端的扫描列表暂时找不到本机。");
        int action = context.getResources().getIdentifier(
                "hotspot_connect_ok", "string", context.getPackageName());
        final int buttonId = action != 0 ? action : android.R.string.ok;
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                try {
                    Class<?> type = Class.forName("com.smartisanos.smartfolder.aoa.view.a");
                    Object builder = type.getMethod("a", Context.class).invoke(null, context);
                    type.getMethod("setTitle", CharSequence.class).invoke(builder, title);
                    type.getMethod("a", CharSequence.class).invoke(builder, message);
                    type.getMethod("a", int.class, View.OnClickListener.class).invoke(
                            builder, Integer.valueOf(buttonId), new View.OnClickListener() {
                                @Override
                                public void onClick(View v) {
                                }
                            });
                    Object alert = type.getMethod("create").invoke(builder);
                    alert.getClass().getMethod("show").invoke(alert);
                } catch (Exception ignored) {
                    prompted = false;
                }
            }
        });
    }

    private static String text(Context context, String name, String fallback) {
        int id = context.getResources().getIdentifier(name, "string", context.getPackageName());
        return id != 0 ? context.getString(id) : fallback;
    }

    /** Point NSD at the hotspot network so the announcement is not stuck on the default route. */
    public static void attach(Context context, NsdServiceInfo info) {
        if (info == null || Build.VERSION.SDK_INT < 33) {
            return;
        }
        listen(context);
        Network network = discovered != null ? discovered : findNetwork(context, ipv4(context));
        if (network == null) {
            return;
        }
        try {
            NsdServiceInfo.class.getMethod("setNetwork", Network.class).invoke(info, network);
        } catch (Exception ignored) {
        }
    }

    private static void listen(Context context) {
        if (context == null || Build.VERSION.SDK_INT < 21 || listening) {
            return;
        }
        final Context app = context.getApplicationContext();
        ConnectivityManager manager = manager(app);
        if (manager == null) {
            return;
        }
        try {
            NetworkRequest request = new NetworkRequest.Builder()
                    .addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
                    .removeCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                    .build();
            manager.registerNetworkCallback(request, new ConnectivityManager.NetworkCallback() {
                @Override
                public void onAvailable(Network network) {
                    if (addressOf(app, network) != null) {
                        discovered = network;
                    }
                }

                @Override
                public void onLost(Network network) {
                    if (network.equals(discovered)) {
                        discovered = null;
                    }
                }
            });
            listening = true;
        } catch (RuntimeException ignored) {
        }
    }

    private static String scanNetworks(Context context, boolean hotspotFirst) {
        ConnectivityManager manager = manager(context);
        if (manager == null || Build.VERSION.SDK_INT < 21) {
            return null;
        }
        String fallback = null;
        Network[] networks = manager.getAllNetworks();
        if (networks == null) {
            return null;
        }
        for (int i = 0; i < networks.length; i++) {
            String host = addressOf(context, networks[i]);
            if (host == null) {
                continue;
            }
            NetworkCapabilities caps = manager.getNetworkCapabilities(networks[i]);
            if (caps != null && caps.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR)) {
                continue;
            }
            if (hotspotFirst && caps != null
                    && !caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)) {
                discovered = networks[i];
                return host;
            }
            if (fallback == null) {
                fallback = host;
                if (discovered == null) {
                    discovered = networks[i];
                }
            }
        }
        return fallback;
    }

    private static Network findNetwork(Context context, String host) {
        if (host == null || Build.VERSION.SDK_INT < 21) {
            return null;
        }
        ConnectivityManager manager = manager(context);
        if (manager == null) {
            return null;
        }
        Network[] networks = manager.getAllNetworks();
        if (networks == null) {
            return null;
        }
        for (int i = 0; i < networks.length; i++) {
            if (host.equals(addressOf(context, networks[i]))) {
                return networks[i];
            }
        }
        return null;
    }

    private static String addressOf(Context context, Network network) {
        if (network == null || context == null || Build.VERSION.SDK_INT < 21) {
            return null;
        }
        ConnectivityManager manager = manager(context);
        if (manager == null) {
            return null;
        }
        LinkProperties links = manager.getLinkProperties(network);
        if (links == null) {
            return null;
        }
        for (LinkAddress link : links.getLinkAddresses()) {
            String host = siteLocal(link.getAddress());
            if (host != null) {
                return host;
            }
        }
        return null;
    }

    private static String scanInterfaces() {
        String best = null;
        int bestScore = 0;
        try {
            Enumeration<NetworkInterface> interfaces = NetworkInterface.getNetworkInterfaces();
            if (interfaces == null) {
                return null;
            }
            while (interfaces.hasMoreElements()) {
                NetworkInterface network = interfaces.nextElement();
                if (network == null || !network.isUp() || network.isLoopback()) {
                    continue;
                }
                String name = network.getName();
                if (name == null || isCellular(name.toLowerCase())) {
                    continue;
                }
                int score = score(name.toLowerCase());
                if (score < bestScore) {
                    continue;
                }
                Enumeration<InetAddress> addresses = network.getInetAddresses();
                while (addresses.hasMoreElements()) {
                    String host = siteLocal(addresses.nextElement());
                    if (host == null) {
                        continue;
                    }
                    best = host;
                    bestScore = score;
                    break;
                }
            }
        } catch (Exception ignored) {
            return best;
        }
        return best;
    }

    private static String siteLocal(InetAddress address) {
        if (!(address instanceof Inet4Address) || !address.isSiteLocalAddress()) {
            return null;
        }
        String host = address.getHostAddress();
        if (host == null || host.length() == 0 || "0.0.0.0".equals(host)) {
            return null;
        }
        return host;
    }

    private static ConnectivityManager manager(Context context) {
        if (context == null) {
            return null;
        }
        Object service = context.getApplicationContext()
                .getSystemService(Context.CONNECTIVITY_SERVICE);
        return service instanceof ConnectivityManager ? (ConnectivityManager) service : null;
    }

    private static boolean isCellular(String name) {
        return name.startsWith("rmnet")
                || name.startsWith("ccmni")
                || name.startsWith("pdp")
                || name.startsWith("wwan")
                || name.startsWith("clat")
                || name.startsWith("dummy")
                || name.startsWith("tun")
                || name.startsWith("usb")
                || name.startsWith("rndis")
                || name.startsWith("bnep");
    }

    private static int score(String name) {
        if (name.startsWith("ap") || name.startsWith("softap") || name.startsWith("swlan")
                || name.startsWith("sap") || name.contains("softap")) {
            return 3;
        }
        if (name.startsWith("wlan") || name.startsWith("wifi")) {
            return 2;
        }
        return 1;
    }
}
