.class Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApiCodec;
.super Lio/flutter/plugin/common/StandardMessageCodec;
.source "GeneratedAndroidWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WebStorageHostApiCodec"
.end annotation


# static fields
.field public static final INSTANCE:Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApiCodec;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2578
    new-instance v0, Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApiCodec;

    invoke-direct {v0}, Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApiCodec;-><init>()V

    sput-object v0, Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApiCodec;->INSTANCE:Lio/flutter/plugins/webviewflutter/GeneratedAndroidWebView$WebStorageHostApiCodec;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 2580
    invoke-direct {p0}, Lio/flutter/plugin/common/StandardMessageCodec;-><init>()V

    return-void
.end method
