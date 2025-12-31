.class public Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;
.super Landroid/webkit/WebView;
.source "WebViewHostApiImpl.java"

# interfaces
.implements Lio/flutter/plugin/platform/PlatformView;
.implements Lio/flutter/plugins/webviewflutter/Releasable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WebViewPlatformView"
.end annotation


# instance fields
.field private final currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$ReleasableWebViewClient;",
            ">;"
        }
    .end annotation
.end field

.field private final javaScriptInterfaces:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue<",
            "Lio/flutter/plugins/webviewflutter/JavaScriptChannel;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 117
    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 102
    new-instance p1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-direct {p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 104
    new-instance p1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-direct {p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 106
    new-instance p1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-direct {p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 108
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    .line 156
    invoke-super {p0, p1, p2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    instance-of v0, p1, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;

    if-eqz v0, :cond_1

    .line 158
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    if-eqz v0, :cond_0

    .line 159
    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->get()Lio/flutter/plugins/webviewflutter/Releasable;

    move-result-object v1

    if-eq v1, p1, :cond_0

    .line 160
    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 162
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    new-instance v1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    check-cast p1, Lio/flutter/plugins/webviewflutter/JavaScriptChannel;

    invoke-direct {v1, p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;-><init>(Lio/flutter/plugins/webviewflutter/Releasable;)V

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public dispose()V
    .locals 0

    .line 127
    invoke-virtual {p0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->destroy()V

    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public synthetic onFlutterViewAttached(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onFlutterViewAttached(Lio/flutter/plugin/platform/PlatformView;Landroid/view/View;)V

    return-void
.end method

.method public synthetic onFlutterViewDetached()V
    .locals 0

    invoke-static {p0}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onFlutterViewDetached(Lio/flutter/plugin/platform/PlatformView;)V

    return-void
.end method

.method public synthetic onInputConnectionLocked()V
    .locals 0

    invoke-static {p0}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onInputConnectionLocked(Lio/flutter/plugin/platform/PlatformView;)V

    return-void
.end method

.method public synthetic onInputConnectionUnlocked()V
    .locals 0

    invoke-static {p0}, Lio/flutter/plugin/platform/PlatformView$-CC;->$default$onInputConnectionUnlocked(Lio/flutter/plugin/platform/PlatformView;)V

    return-void
.end method

.method public release()V
    .locals 2

    .line 176
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 177
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 178
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 179
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 180
    invoke-virtual {v1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    goto :goto_0

    .line 182
    :cond_0
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public removeJavascriptInterface(Ljava/lang/String;)V
    .locals 1

    .line 168
    invoke-super {p0, p1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 169
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    .line 170
    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->release()V

    .line 171
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->javaScriptInterfaces:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setDownloadListener(Landroid/webkit/DownloadListener;)V
    .locals 1

    .line 143
    invoke-super {p0, p1}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 144
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentDownloadListener:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    check-cast p1, Lio/flutter/plugins/webviewflutter/DownloadListenerHostApiImpl$DownloadListenerImpl;

    invoke-virtual {v0, p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->set(Lio/flutter/plugins/webviewflutter/Releasable;)V

    return-void
.end method

.method public setWebChromeClient(Landroid/webkit/WebChromeClient;)V
    .locals 1

    .line 149
    invoke-super {p0, p1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 150
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    check-cast p1, Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;

    invoke-virtual {v0, p1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->set(Lio/flutter/plugins/webviewflutter/Releasable;)V

    return-void
.end method

.method public setWebViewClient(Landroid/webkit/WebViewClient;)V
    .locals 2

    .line 132
    invoke-super {p0, p1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 133
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentWebViewClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    move-object v1, p1

    check-cast v1, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$ReleasableWebViewClient;

    invoke-virtual {v0, v1}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->set(Lio/flutter/plugins/webviewflutter/Releasable;)V

    .line 135
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$WebViewPlatformView;->currentWebChromeClient:Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;

    invoke-virtual {v0}, Lio/flutter/plugins/webviewflutter/WebViewHostApiImpl$ReleasableValue;->get()Lio/flutter/plugins/webviewflutter/Releasable;

    move-result-object v0

    check-cast v0, Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {v0, p1}, Lio/flutter/plugins/webviewflutter/WebChromeClientHostApiImpl$WebChromeClientImpl;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    :cond_0
    return-void
.end method
