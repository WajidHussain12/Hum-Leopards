.class public Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView;
.super Ljava/lang/Object;
.source "GeneratedAndroidWebView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebChromeClientFlutterApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebChromeClientFlutterApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$FlutterAssetManagerHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$FlutterAssetManagerHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebChromeClientHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebChromeClientHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$DownloadListenerFlutterApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$DownloadListenerFlutterApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$DownloadListenerHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$DownloadListenerHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewClientFlutterApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewClientFlutterApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewClientHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewClientHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaScriptChannelFlutterApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaScriptChannelFlutterApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaScriptChannelHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaScriptChannelHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebSettingsHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebSettingsHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$CookieManagerHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$CookieManagerHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaObjectFlutterApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaObjectFlutterApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaObjectHostApi;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaObjectHostApiCodec;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$Result;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewPoint;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebResourceErrorData;,
        Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebResourceRequestData;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Throwable;)Ljava/util/Map;
    .locals 0

    .line 26
    invoke-static {p0}, Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView;->wrapError(Ljava/lang/Throwable;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static wrapError(Ljava/lang/Throwable;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 2652
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2653
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "message"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2654
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2655
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cause: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2657
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", Stacktrace: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "details"

    .line 2655
    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
