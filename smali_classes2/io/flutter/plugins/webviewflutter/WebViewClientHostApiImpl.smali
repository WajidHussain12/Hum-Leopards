.class public Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl;
.super Ljava/lang/Object;
.source "WebViewClientHostApiImpl.java"

# interfaces
.implements Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebViewClientHostApi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientCreator;,
        Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientCompatImpl;,
        Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientImpl;,
        Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$ReleasableWebViewClient;
    }
.end annotation


# instance fields
.field private final flutterApi:Lio/flutter/plugins/webviewflutter/WebViewClientFlutterApiImpl;

.field private final instanceManager:Lio/flutter/plugins/webviewflutter/InstanceManager;

.field private final webViewClientCreator:Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientCreator;


# direct methods
.method public constructor <init>(Lio/flutter/plugins/webviewflutter/InstanceManager;Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientCreator;Lio/flutter/plugins/webviewflutter/WebViewClientFlutterApiImpl;)V
    .locals 0

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    iput-object p1, p0, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl;->instanceManager:Lio/flutter/plugins/webviewflutter/InstanceManager;

    .line 239
    iput-object p2, p0, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl;->webViewClientCreator:Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientCreator;

    .line 240
    iput-object p3, p0, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl;->flutterApi:Lio/flutter/plugins/webviewflutter/WebViewClientFlutterApiImpl;

    return-void
.end method


# virtual methods
.method public create(Ljava/lang/Long;Ljava/lang/Boolean;)V
    .locals 3

    .line 245
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl;->webViewClientCreator:Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientCreator;

    iget-object v1, p0, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl;->flutterApi:Lio/flutter/plugins/webviewflutter/WebViewClientFlutterApiImpl;

    .line 246
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v0, v1, p2}, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl$WebViewClientCreator;->createWebViewClient(Lio/flutter/plugins/webviewflutter/WebViewClientFlutterApiImpl;Z)Landroid/webkit/WebViewClient;

    move-result-object p2

    .line 247
    iget-object v0, p0, Lio/flutter/plugins/webviewflutter/WebViewClientHostApiImpl;->instanceManager:Lio/flutter/plugins/webviewflutter/InstanceManager;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, p2, v1, v2}, Lio/flutter/plugins/webviewflutter/InstanceManager;->addDartCreatedInstance(Ljava/lang/Object;J)V

    return-void
.end method
