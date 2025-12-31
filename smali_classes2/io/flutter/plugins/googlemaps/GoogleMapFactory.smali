.class public Lio/flutter/plugins/googlemaps/GoogleMapFactory;
.super Lio/flutter/plugin/platform/PlatformViewFactory;
.source "GoogleMapFactory.java"


# instance fields
.field private final binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

.field private final googleMapInitializer:Lio/flutter/plugins/googlemaps/GoogleMapInitializer;

.field private final lifecycleProvider:Lio/flutter/plugins/googlemaps/LifecycleProvider;


# direct methods
.method constructor <init>(Lio/flutter/plugin/common/BinaryMessenger;Landroid/content/Context;Lio/flutter/plugins/googlemaps/LifecycleProvider;)V
    .locals 1

    .line 24
    sget-object v0, Lio/flutter/plugin/common/StandardMessageCodec;->INSTANCE:Lio/flutter/plugin/common/StandardMessageCodec;

    invoke-direct {p0, v0}, Lio/flutter/plugin/platform/PlatformViewFactory;-><init>(Lio/flutter/plugin/common/MessageCodec;)V

    .line 26
    iput-object p1, p0, Lio/flutter/plugins/googlemaps/GoogleMapFactory;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    .line 27
    iput-object p3, p0, Lio/flutter/plugins/googlemaps/GoogleMapFactory;->lifecycleProvider:Lio/flutter/plugins/googlemaps/LifecycleProvider;

    .line 28
    new-instance p3, Lio/flutter/plugins/googlemaps/GoogleMapInitializer;

    invoke-direct {p3, p2, p1}, Lio/flutter/plugins/googlemaps/GoogleMapInitializer;-><init>(Landroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;)V

    iput-object p3, p0, Lio/flutter/plugins/googlemaps/GoogleMapFactory;->googleMapInitializer:Lio/flutter/plugins/googlemaps/GoogleMapInitializer;

    return-void
.end method


# virtual methods
.method public create(Landroid/content/Context;ILjava/lang/Object;)Lio/flutter/plugin/platform/PlatformView;
    .locals 3

    .line 34
    check-cast p3, Ljava/util/Map;

    .line 35
    new-instance v0, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;

    invoke-direct {v0}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;-><init>()V

    const-string v1, "options"

    .line 37
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0}, Lio/flutter/plugins/googlemaps/Convert;->interpretGoogleMapOptions(Ljava/lang/Object;Lio/flutter/plugins/googlemaps/GoogleMapOptionsSink;)V

    const-string v1, "initialCameraPosition"

    .line 38
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 39
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/flutter/plugins/googlemaps/Convert;->toCameraPosition(Ljava/lang/Object;)Lcom/google/android/gms/maps/model/CameraPosition;

    move-result-object v1

    .line 40
    invoke-virtual {v0, v1}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;->setInitialCameraPosition(Lcom/google/android/gms/maps/model/CameraPosition;)V

    :cond_0
    const-string v1, "markersToAdd"

    .line 42
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 43
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;->setInitialMarkers(Ljava/lang/Object;)V

    :cond_1
    const-string v1, "polygonsToAdd"

    .line 45
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 46
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;->setInitialPolygons(Ljava/lang/Object;)V

    :cond_2
    const-string v1, "polylinesToAdd"

    .line 48
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 49
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;->setInitialPolylines(Ljava/lang/Object;)V

    :cond_3
    const-string v1, "circlesToAdd"

    .line 51
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 52
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;->setInitialCircles(Ljava/lang/Object;)V

    :cond_4
    const-string v1, "tileOverlaysToAdd"

    .line 54
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 55
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    invoke-virtual {v0, p3}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;->setInitialTileOverlays(Ljava/util/List;)V

    .line 57
    :cond_5
    iget-object p3, p0, Lio/flutter/plugins/googlemaps/GoogleMapFactory;->binaryMessenger:Lio/flutter/plugin/common/BinaryMessenger;

    iget-object v1, p0, Lio/flutter/plugins/googlemaps/GoogleMapFactory;->lifecycleProvider:Lio/flutter/plugins/googlemaps/LifecycleProvider;

    invoke-virtual {v0, p2, p1, p3, v1}, Lio/flutter/plugins/googlemaps/GoogleMapBuilder;->build(ILandroid/content/Context;Lio/flutter/plugin/common/BinaryMessenger;Lio/flutter/plugins/googlemaps/LifecycleProvider;)Lio/flutter/plugins/googlemaps/GoogleMapController;

    move-result-object p1

    return-object p1
.end method
