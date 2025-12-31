.class public final synthetic Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/baseflow/geolocator/location/PositionChangedCallback;


# instance fields
.field public final synthetic f$0:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Lcom/baseflow/geolocator/location/LocationClient;

.field public final synthetic f$3:Lio/flutter/plugin/common/MethodChannel$Result;


# direct methods
.method public synthetic constructor <init>(Lcom/baseflow/geolocator/MethodCallHandlerImpl;[ZLcom/baseflow/geolocator/location/LocationClient;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$0:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    iput-object p2, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$1:[Z

    iput-object p3, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$2:Lcom/baseflow/geolocator/location/LocationClient;

    iput-object p4, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$3:Lio/flutter/plugin/common/MethodChannel$Result;

    return-void
.end method


# virtual methods
.method public final onPositionChanged(Landroid/location/Location;)V
    .locals 4

    iget-object v0, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$0:Lcom/baseflow/geolocator/MethodCallHandlerImpl;

    iget-object v1, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$1:[Z

    iget-object v2, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$2:Lcom/baseflow/geolocator/location/LocationClient;

    iget-object v3, p0, Lcom/baseflow/geolocator/MethodCallHandlerImpl$$ExternalSyntheticLambda4;->f$3:Lio/flutter/plugin/common/MethodChannel$Result;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/baseflow/geolocator/MethodCallHandlerImpl;->lambda$onGetCurrentPosition$5$com-baseflow-geolocator-MethodCallHandlerImpl([ZLcom/baseflow/geolocator/location/LocationClient;Lio/flutter/plugin/common/MethodChannel$Result;Landroid/location/Location;)V

    return-void
.end method
