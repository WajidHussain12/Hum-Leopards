.class Lfr/g123k/deviceapps/DeviceAppsPlugin$1;
.super Ljava/lang/Object;
.source "DeviceAppsPlugin.java"

# interfaces
.implements Lfr/g123k/deviceapps/InstalledAppsCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/g123k/deviceapps/DeviceAppsPlugin;->onMethodCall(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/g123k/deviceapps/DeviceAppsPlugin;

.field final synthetic val$result:Lio/flutter/plugin/common/MethodChannel$Result;


# direct methods
.method constructor <init>(Lfr/g123k/deviceapps/DeviceAppsPlugin;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$1;->this$0:Lfr/g123k/deviceapps/DeviceAppsPlugin;

    iput-object p2, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$1;->val$result:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInstalledAppsListAvailable(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 89
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lfr/g123k/deviceapps/DeviceAppsPlugin$1$1;

    invoke-direct {v1, p0, p1}, Lfr/g123k/deviceapps/DeviceAppsPlugin$1$1;-><init>(Lfr/g123k/deviceapps/DeviceAppsPlugin$1;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
