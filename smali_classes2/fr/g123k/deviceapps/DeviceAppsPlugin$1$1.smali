.class Lfr/g123k/deviceapps/DeviceAppsPlugin$1$1;
.super Ljava/lang/Object;
.source "DeviceAppsPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/g123k/deviceapps/DeviceAppsPlugin$1;->onInstalledAppsListAvailable(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/g123k/deviceapps/DeviceAppsPlugin$1;

.field final synthetic val$apps:Ljava/util/List;


# direct methods
.method constructor <init>(Lfr/g123k/deviceapps/DeviceAppsPlugin$1;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 89
    iput-object p1, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$1$1;->this$1:Lfr/g123k/deviceapps/DeviceAppsPlugin$1;

    iput-object p2, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$1$1;->val$apps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 92
    iget-object v0, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$1$1;->this$1:Lfr/g123k/deviceapps/DeviceAppsPlugin$1;

    iget-object v0, v0, Lfr/g123k/deviceapps/DeviceAppsPlugin$1;->val$result:Lio/flutter/plugin/common/MethodChannel$Result;

    iget-object v1, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$1$1;->val$apps:Ljava/util/List;

    invoke-interface {v0, v1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method
