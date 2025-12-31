.class public Lio/flutter/plugins/webviewflutter/JavaScriptChannel;
.super Ljava/lang/Object;
.source "JavaScriptChannel.java"

# interfaces
.implements Lio/flutter/plugins/webviewflutter/Releasable;


# instance fields
.field private flutterApi:Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;

.field final javaScriptChannelName:Ljava/lang/String;

.field private final platformThreadHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->flutterApi:Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;

    .line 39
    iput-object p2, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->javaScriptChannelName:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->platformThreadHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic lambda$postMessage$0(Ljava/lang/Void;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$release$2(Ljava/lang/Void;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public synthetic lambda$postMessage$1$io-flutter-plugins-webviewflutter-JavaScriptChannel(Ljava/lang/String;)V
    .locals 2

    .line 49
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->flutterApi:Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;

    if-eqz v0, :cond_0

    .line 50
    sget-object v1, Lio/flutter/plugins/webviewflutter/JavaScriptChannel$$ExternalSyntheticLambda0;->INSTANCE:Lio/flutter/plugins/webviewflutter/JavaScriptChannel$$ExternalSyntheticLambda0;

    invoke-virtual {v0, p0, p1, v1}, Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;->postMessage(Lio/flutter/plugins/webviewflutter/JavaScriptChannel;Ljava/lang/String;Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaScriptChannelFlutterApi$Reply;)V

    :cond_0
    return-void
.end method

.method public postMessage(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 47
    new-instance v0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lio/flutter/plugins/webviewflutter/JavaScriptChannel$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugins/webviewflutter/JavaScriptChannel;Ljava/lang/String;)V

    .line 54
    iget-object p1, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->platformThreadHandler:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p1, v1, :cond_0

    .line 55
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 57
    :cond_0
    iget-object p1, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->platformThreadHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public release()V
    .locals 2

    .line 63
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->flutterApi:Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;

    if-eqz v0, :cond_0

    .line 64
    sget-object v1, Lio/flutter/plugins/webviewflutter/JavaScriptChannel$$ExternalSyntheticLambda1;->INSTANCE:Lio/flutter/plugins/webviewflutter/JavaScriptChannel$$ExternalSyntheticLambda1;

    invoke-virtual {v0, p0, v1}, Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;->dispose(Lio/flutter/plugins/webviewflutter/JavaScriptChannel;Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$JavaScriptChannelFlutterApi$Reply;)V

    :cond_0
    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;->flutterApi:Lio/flutter/plugins/webviewflutter/JavaScriptChannelFlutterApiImpl;

    return-void
.end method
