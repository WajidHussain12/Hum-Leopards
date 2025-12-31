.class public Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;
.super Ljava/lang/Object;
.source "DeviceAppsChangedListener.java"


# instance fields
.field private appsBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final callback:Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;

.field private final sinks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/flutter/plugin/common/EventChannel$EventSink;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->callback:Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;

    .line 24
    new-instance p1, Ljava/util/HashSet;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(I)V

    iput-object p1, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->sinks:Ljava/util/Set;

    return-void
.end method

.method private createBroadcastReceiver()V
    .locals 1

    .line 45
    new-instance v0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener$1;

    invoke-direct {v0, p0}, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener$1;-><init>(Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;)V

    iput-object v0, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->appsBroadcastReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method onPackageChanged(Ljava/lang/String;)V
    .locals 3

    .line 96
    iget-object v0, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->sinks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/plugin/common/EventChannel$EventSink;

    .line 97
    iget-object v2, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->callback:Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;

    invoke-interface {v2, p1, v1}, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;->onPackageChanged(Ljava/lang/String;Lio/flutter/plugin/common/EventChannel$EventSink;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method onPackageInstalled(Ljava/lang/String;)V
    .locals 3

    .line 78
    iget-object v0, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->sinks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/plugin/common/EventChannel$EventSink;

    .line 79
    iget-object v2, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->callback:Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;

    invoke-interface {v2, p1, v1}, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;->onPackageInstalled(Ljava/lang/String;Lio/flutter/plugin/common/EventChannel$EventSink;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method onPackageUninstalled(Ljava/lang/String;)V
    .locals 3

    .line 90
    iget-object v0, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->sinks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/plugin/common/EventChannel$EventSink;

    .line 91
    iget-object v2, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->callback:Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;

    invoke-interface {v2, p1, v1}, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;->onPackageUninstalled(Ljava/lang/String;Lio/flutter/plugin/common/EventChannel$EventSink;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method onPackageUpdated(Ljava/lang/String;)V
    .locals 3

    .line 84
    iget-object v0, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->sinks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/flutter/plugin/common/EventChannel$EventSink;

    .line 85
    iget-object v2, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->callback:Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;

    invoke-interface {v2, p1, v1}, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListenerInterface;->onPackageUpdated(Ljava/lang/String;Lio/flutter/plugin/common/EventChannel$EventSink;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public register(Landroid/content/Context;Lio/flutter/plugin/common/EventChannel$EventSink;)V
    .locals 2

    .line 28
    iget-object v0, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->appsBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 29
    invoke-direct {p0}, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->createBroadcastReceiver()V

    .line 32
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    .line 33
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    .line 34
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    .line 35
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    .line 36
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    .line 37
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 39
    iget-object v1, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->sinks:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 41
    iget-object p2, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->appsBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public unregister(Landroid/content/Context;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->appsBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 103
    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 106
    :cond_0
    iget-object p1, p0, Lfr/g123k/deviceapps/listener/DeviceAppsChangedListener;->sinks:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    return-void
.end method
