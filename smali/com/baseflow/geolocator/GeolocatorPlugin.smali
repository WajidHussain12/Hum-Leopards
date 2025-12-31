.class public Lcom/baseflow/geolocator/GeolocatorPlugin;
.super Ljava/lang/Object;
.source "GeolocatorPlugin.java"

# interfaces
.implements Lio/flutter/embedding/engine/plugins/FlutterPlugin;
.implements Lio/flutter/embedding/engine/plugins/activity/ActivityAware;


# static fields
.field private static final TAG:Ljava/lang/String; = "FlutterGeolocator"


# instance fields
.field private foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

.field private final geolocationManager:Lcom/baseflow/geolocator/location/GeolocationManager;

.field private final locationAccuracyManager:Lcom/baseflow/geolocator/location/LocationAccuracyManager;

.field private locationServiceHandler:Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

.field private methodCallHandler:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

.field private final permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

.field private pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

.field private pluginRegistrar:Lio/flutter/plugin/common/PluginRegistry$Registrar;

.field private final serviceConnection:Landroid/content/ServiceConnection;

.field private streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Lcom/baseflow/geolocator/GeolocatorPlugin$1;

    invoke-direct {v0, p0}, Lcom/baseflow/geolocator/GeolocatorPlugin$1;-><init>(Lcom/baseflow/geolocator/GeolocatorPlugin;)V

    iput-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->serviceConnection:Landroid/content/ServiceConnection;

    .line 63
    new-instance v0, Lcom/baseflow/geolocator/permission/PermissionManager;

    invoke-direct {v0}, Lcom/baseflow/geolocator/permission/PermissionManager;-><init>()V

    iput-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    .line 64
    new-instance v0, Lcom/baseflow/geolocator/location/GeolocationManager;

    invoke-direct {v0}, Lcom/baseflow/geolocator/location/GeolocationManager;-><init>()V

    iput-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->geolocationManager:Lcom/baseflow/geolocator/location/GeolocationManager;

    .line 65
    new-instance v0, Lcom/baseflow/geolocator/location/LocationAccuracyManager;

    invoke-direct {v0}, Lcom/baseflow/geolocator/location/LocationAccuracyManager;-><init>()V

    iput-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationAccuracyManager:Lcom/baseflow/geolocator/location/LocationAccuracyManager;

    return-void
.end method

.method static synthetic access$000(Lcom/baseflow/geolocator/GeolocatorPlugin;Lcom/baseflow/geolocator/GeolocatorLocationService;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/baseflow/geolocator/GeolocatorPlugin;->initialize(Lcom/baseflow/geolocator/GeolocatorLocationService;)V

    return-void
.end method

.method static synthetic access$100(Lcom/baseflow/geolocator/GeolocatorPlugin;)Lcom/baseflow/geolocator/GeolocatorLocationService;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

    return-object p0
.end method

.method static synthetic access$102(Lcom/baseflow/geolocator/GeolocatorPlugin;Lcom/baseflow/geolocator/GeolocatorLocationService;)Lcom/baseflow/geolocator/GeolocatorLocationService;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

    return-object p1
.end method

.method private bindForegroundService(Landroid/content/Context;)V
    .locals 3

    .line 188
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/baseflow/geolocator/GeolocatorLocationService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->serviceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private deregisterListeners()V
    .locals 2

    .line 181
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    if-eqz v0, :cond_0

    .line 182
    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->geolocationManager:Lcom/baseflow/geolocator/location/GeolocationManager;

    invoke-interface {v0, v1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->removeActivityResultListener(Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;)V

    .line 183
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    invoke-interface {v0, v1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->removeRequestPermissionsResultListener(Lio/flutter/plugin/common/PluginRegistry$RequestPermissionsResultListener;)V

    :cond_0
    return-void
.end method

.method private dispose()V
    .locals 2

    const-string v0, "FlutterGeolocator"

    const-string v1, "Disposing Geolocator services"

    .line 212
    invoke-static {v0, v1}, Lio/flutter/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->methodCallHandler:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {v0}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->stopListening()V

    .line 215
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->methodCallHandler:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->setActivity(Landroid/app/Activity;)V

    .line 216
    iput-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->methodCallHandler:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;

    if-eqz v0, :cond_1

    .line 219
    invoke-virtual {v0}, Lcom/baseflow/geolocator/StreamHandlerImpl;->stopListening()V

    .line 220
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;

    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/StreamHandlerImpl;->setForegroundLocationService(Lcom/baseflow/geolocator/GeolocatorLocationService;)V

    .line 221
    iput-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;

    .line 223
    :cond_1
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationServiceHandler:Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

    if-eqz v0, :cond_2

    .line 224
    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;->setContext(Landroid/content/Context;)V

    .line 225
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationServiceHandler:Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

    invoke-virtual {v0}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;->stopListening()V

    .line 226
    iput-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationServiceHandler:Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

    .line 228
    :cond_2
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

    if-eqz v0, :cond_3

    .line 229
    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/GeolocatorLocationService;->setActivity(Landroid/app/Activity;)V

    :cond_3
    return-void
.end method

.method private initialize(Lcom/baseflow/geolocator/GeolocatorLocationService;)V
    .locals 2

    const-string v0, "FlutterGeolocator"

    const-string v1, "Initializing Geolocator services"

    .line 202
    invoke-static {v0, v1}, Lio/flutter/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    iput-object p1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

    .line 204
    invoke-virtual {p1}, Lcom/baseflow/geolocator/GeolocatorLocationService;->flutterEngineConnected()V

    .line 206
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;

    if-eqz v0, :cond_0

    .line 207
    invoke-virtual {v0, p1}, Lcom/baseflow/geolocator/StreamHandlerImpl;->setForegroundLocationService(Lcom/baseflow/geolocator/GeolocatorLocationService;)V

    :cond_0
    return-void
.end method

.method private registerListeners()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginRegistrar:Lio/flutter/plugin/common/PluginRegistry$Registrar;

    if-eqz v0, :cond_0

    .line 172
    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->geolocationManager:Lcom/baseflow/geolocator/location/GeolocationManager;

    invoke-interface {v0, v1}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->addActivityResultListener(Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;)Lio/flutter/plugin/common/PluginRegistry$Registrar;

    .line 173
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginRegistrar:Lio/flutter/plugin/common/PluginRegistry$Registrar;

    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    invoke-interface {v0, v1}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->addRequestPermissionsResultListener(Lio/flutter/plugin/common/PluginRegistry$RequestPermissionsResultListener;)Lio/flutter/plugin/common/PluginRegistry$Registrar;

    goto :goto_0

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    if-eqz v0, :cond_1

    .line 175
    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->geolocationManager:Lcom/baseflow/geolocator/location/GeolocationManager;

    invoke-interface {v0, v1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->addActivityResultListener(Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;)V

    .line 176
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    invoke-interface {v0, v1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->addRequestPermissionsResultListener(Lio/flutter/plugin/common/PluginRegistry$RequestPermissionsResultListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static registerWith(Lio/flutter/plugin/common/PluginRegistry$Registrar;)V
    .locals 5

    .line 79
    new-instance v0, Lcom/baseflow/geolocator/GeolocatorPlugin;

    invoke-direct {v0}, Lcom/baseflow/geolocator/GeolocatorPlugin;-><init>()V

    .line 80
    iput-object p0, v0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginRegistrar:Lio/flutter/plugin/common/PluginRegistry$Registrar;

    .line 81
    invoke-direct {v0}, Lcom/baseflow/geolocator/GeolocatorPlugin;->registerListeners()V

    .line 83
    new-instance v1, Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    iget-object v2, v0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    iget-object v3, v0, Lcom/baseflow/geolocator/GeolocatorPlugin;->geolocationManager:Lcom/baseflow/geolocator/location/GeolocationManager;

    iget-object v4, v0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationAccuracyManager:Lcom/baseflow/geolocator/location/LocationAccuracyManager;

    invoke-direct {v1, v2, v3, v4}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;-><init>(Lcom/baseflow/geolocator/permission/PermissionManager;Lcom/baseflow/geolocator/location/GeolocationManager;Lcom/baseflow/geolocator/location/LocationAccuracyManager;)V

    .line 88
    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->context()Landroid/content/Context;

    move-result-object v2

    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->messenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->startListening(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;)V

    .line 89
    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->activity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->setActivity(Landroid/app/Activity;)V

    .line 91
    new-instance v1, Lcom/baseflow/geolocator/StreamHandlerImpl;

    iget-object v2, v0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    invoke-direct {v1, v2}, Lcom/baseflow/geolocator/StreamHandlerImpl;-><init>(Lcom/baseflow/geolocator/permission/PermissionManager;)V

    .line 92
    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->context()Landroid/content/Context;

    move-result-object v2

    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->messenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/baseflow/geolocator/StreamHandlerImpl;->startListening(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;)V

    .line 94
    new-instance v1, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

    invoke-direct {v1}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;-><init>()V

    .line 95
    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->context()Landroid/content/Context;

    move-result-object v2

    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->messenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;->startListening(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;)V

    .line 96
    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->activeContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;->setContext(Landroid/content/Context;)V

    .line 97
    invoke-interface {p0}, Lio/flutter/plugin/common/PluginRegistry$Registrar;->activeContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/baseflow/geolocator/GeolocatorPlugin;->bindForegroundService(Landroid/content/Context;)V

    return-void
.end method

.method private unbindForegroundService(Landroid/content/Context;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0}, Lcom/baseflow/geolocator/GeolocatorLocationService;->flutterEngineDisconnected()V

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->serviceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method


# virtual methods
.method public onAttachedToActivity(Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;)V
    .locals 2

    const-string v0, "FlutterGeolocator"

    const-string v1, "Attaching Geolocator to activity"

    .line 128
    invoke-static {v0, v1}, Lio/flutter/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iput-object p1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    .line 130
    invoke-direct {p0}, Lcom/baseflow/geolocator/GeolocatorPlugin;->registerListeners()V

    .line 131
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->methodCallHandler:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    if-eqz v0, :cond_0

    .line 132
    invoke-interface {p1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->setActivity(Landroid/app/Activity;)V

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;

    if-eqz v0, :cond_1

    .line 135
    invoke-interface {p1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/baseflow/geolocator/StreamHandlerImpl;->setActivity(Landroid/app/Activity;)V

    .line 137
    :cond_1
    iget-object p1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

    if-eqz p1, :cond_2

    .line 138
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    invoke-interface {v0}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/baseflow/geolocator/GeolocatorLocationService;->setActivity(Landroid/app/Activity;)V

    :cond_2
    return-void
.end method

.method public onAttachedToEngine(Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;)V
    .locals 4

    .line 102
    new-instance v0, Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    iget-object v2, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->geolocationManager:Lcom/baseflow/geolocator/location/GeolocationManager;

    iget-object v3, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationAccuracyManager:Lcom/baseflow/geolocator/location/LocationAccuracyManager;

    invoke-direct {v0, v1, v2, v3}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;-><init>(Lcom/baseflow/geolocator/permission/PermissionManager;Lcom/baseflow/geolocator/location/GeolocationManager;Lcom/baseflow/geolocator/location/LocationAccuracyManager;)V

    iput-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->methodCallHandler:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    .line 106
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getBinaryMessenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v2

    .line 105
    invoke-virtual {v0, v1, v2}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->startListening(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;)V

    .line 107
    new-instance v0, Lcom/baseflow/geolocator/StreamHandlerImpl;

    iget-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->permissionManager:Lcom/baseflow/geolocator/permission/PermissionManager;

    invoke-direct {v0, v1}, Lcom/baseflow/geolocator/StreamHandlerImpl;-><init>(Lcom/baseflow/geolocator/permission/PermissionManager;)V

    iput-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;

    .line 109
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getBinaryMessenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v2

    .line 108
    invoke-virtual {v0, v1, v2}, Lcom/baseflow/geolocator/StreamHandlerImpl;->startListening(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;)V

    .line 111
    new-instance v0, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

    invoke-direct {v0}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;-><init>()V

    iput-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationServiceHandler:Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

    .line 112
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;->setContext(Landroid/content/Context;)V

    .line 113
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->locationServiceHandler:Lcom/baseflow/geolocator/LocationServiceHandlerImpl;

    .line 114
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getBinaryMessenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v2

    .line 113
    invoke-virtual {v0, v1, v2}, Lcom/baseflow/geolocator/LocationServiceHandlerImpl;->startListening(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;)V

    .line 116
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/baseflow/geolocator/GeolocatorPlugin;->bindForegroundService(Landroid/content/Context;)V

    return-void
.end method

.method public onDetachedFromActivity()V
    .locals 2

    const-string v0, "FlutterGeolocator"

    const-string v1, "Detaching Geolocator from activity"

    .line 154
    invoke-static {v0, v1}, Lio/flutter/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-direct {p0}, Lcom/baseflow/geolocator/GeolocatorPlugin;->deregisterListeners()V

    .line 156
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->methodCallHandler:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->setActivity(Landroid/app/Activity;)V

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->streamHandler:Lcom/baseflow/geolocator/StreamHandlerImpl;

    if-eqz v0, :cond_1

    .line 160
    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/StreamHandlerImpl;->setActivity(Landroid/app/Activity;)V

    .line 162
    :cond_1
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->foregroundLocationService:Lcom/baseflow/geolocator/GeolocatorLocationService;

    if-eqz v0, :cond_2

    .line 163
    invoke-virtual {v0, v1}, Lcom/baseflow/geolocator/GeolocatorLocationService;->setActivity(Landroid/app/Activity;)V

    .line 165
    :cond_2
    iget-object v0, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    if-eqz v0, :cond_3

    .line 166
    iput-object v1, p0, Lcom/baseflow/geolocator/GeolocatorPlugin;->pluginBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    :cond_3
    return-void
.end method

.method public onDetachedFromActivityForConfigChanges()V
    .locals 0

    .line 144
    invoke-virtual {p0}, Lcom/baseflow/geolocator/GeolocatorPlugin;->onDetachedFromActivity()V

    return-void
.end method

.method public onDetachedFromEngine(Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;)V
    .locals 0

    .line 121
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/baseflow/geolocator/GeolocatorPlugin;->unbindForegroundService(Landroid/content/Context;)V

    .line 122
    invoke-direct {p0}, Lcom/baseflow/geolocator/GeolocatorPlugin;->dispose()V

    return-void
.end method

.method public onReattachedToActivityForConfigChanges(Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;)V
    .locals 0

    .line 149
    invoke-virtual {p0, p1}, Lcom/baseflow/geolocator/GeolocatorPlugin;->onAttachedToActivity(Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;)V

    return-void
.end method
