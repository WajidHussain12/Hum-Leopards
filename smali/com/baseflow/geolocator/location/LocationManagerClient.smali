.class Lcom/baseflow/geolocator/location/LocationManagerClient;
.super Ljava/lang/Object;
.source "LocationManagerClient.java"

# interfaces
.implements Lcom/baseflow/geolocator/location/LocationClient;
.implements Landroid/location/LocationListener;


# static fields
.field private static final TWO_MINUTES:J = 0x1d4c0L


# instance fields
.field public context:Landroid/content/Context;

.field private currentBestLocation:Landroid/location/Location;

.field private currentLocationProvider:Ljava/lang/String;

.field private errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

.field private isListening:Z

.field private final locationManager:Landroid/location/LocationManager;

.field private final locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

.field private final nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

.field private positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/baseflow/geolocator/location/LocationOptions;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->isListening:Z

    const-string v0, "location"

    .line 38
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    .line 39
    iput-object p2, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    .line 40
    iput-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->context:Landroid/content/Context;

    .line 41
    new-instance v0, Lcom/baseflow/geolocator/location/NmeaClient;

    invoke-direct {v0, p1, p2}, Lcom/baseflow/geolocator/location/NmeaClient;-><init>(Landroid/content/Context;Lcom/baseflow/geolocator/location/LocationOptions;)V

    iput-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    return-void
.end method

.method private static accuracyToFloat(Lcom/baseflow/geolocator/location/LocationAccuracy;)F
    .locals 1

    .line 118
    sget-object v0, Lcom/baseflow/geolocator/location/LocationManagerClient$1;->$SwitchMap$com$baseflow$geolocator$location$LocationAccuracy:[I

    invoke-virtual {p0}, Lcom/baseflow/geolocator/location/LocationAccuracy;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/high16 p0, 0x42c80000    # 100.0f

    return p0

    :cond_0
    const/high16 p0, 0x42480000    # 50.0f

    return p0

    :cond_1
    const/high16 p0, 0x437a0000    # 250.0f

    return p0

    :cond_2
    const/high16 p0, 0x43fa0000    # 500.0f

    return p0
.end method

.method private static getBestProvider(Landroid/location/LocationManager;Lcom/baseflow/geolocator/location/LocationAccuracy;)Ljava/lang/String;
    .locals 5

    .line 78
    new-instance v0, Landroid/location/Criteria;

    invoke-direct {v0}, Landroid/location/Criteria;-><init>()V

    const/4 v1, 0x0

    .line 80
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setBearingRequired(Z)V

    .line 81
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    .line 82
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    .line 84
    sget-object v2, Lcom/baseflow/geolocator/location/LocationManagerClient$1;->$SwitchMap$com$baseflow$geolocator$location$LocationAccuracy:[I

    invoke-virtual {p1}, Lcom/baseflow/geolocator/location/LocationAccuracy;->ordinal()I

    move-result p1

    aget p1, v2, p1

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1

    const/4 v4, 0x3

    if-eq p1, v4, :cond_0

    .line 101
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 102
    invoke-virtual {v0, v4}, Landroid/location/Criteria;->setHorizontalAccuracy(I)V

    .line 103
    invoke-virtual {v0, v4}, Landroid/location/Criteria;->setPowerRequirement(I)V

    goto :goto_0

    .line 96
    :cond_0
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 97
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setHorizontalAccuracy(I)V

    .line 98
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setPowerRequirement(I)V

    goto :goto_0

    .line 91
    :cond_1
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 92
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setHorizontalAccuracy(I)V

    .line 93
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setPowerRequirement(I)V

    goto :goto_0

    .line 86
    :cond_2
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 87
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setHorizontalAccuracy(I)V

    .line 88
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setPowerRequirement(I)V

    .line 107
    :goto_0
    invoke-virtual {p0, v0, v2}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object p1

    .line 109
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 110
    invoke-virtual {p0, v2}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object p0

    .line 111
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    :cond_3
    return-object p1
.end method

.method static isBetterLocation(Landroid/location/Location;Landroid/location/Location;)Z
    .locals 9

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 47
    :cond_0
    invoke-virtual {p0}, Landroid/location/Location;->getTime()J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x1d4c0

    const/4 v5, 0x0

    cmp-long v6, v1, v3

    if-lez v6, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    const-wide/32 v6, -0x1d4c0

    cmp-long v4, v1, v6

    if-gez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    const-wide/16 v6, 0x0

    cmp-long v8, v1, v6

    if-lez v8, :cond_3

    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    if-eqz v3, :cond_4

    return v0

    :cond_4
    if-eqz v4, :cond_5

    return v5

    .line 56
    :cond_5
    invoke-virtual {p0}, Landroid/location/Location;->getAccuracy()F

    move-result v2

    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    if-lez v4, :cond_6

    const/4 v4, 0x1

    goto :goto_3

    :cond_6
    const/4 v4, 0x0

    :goto_3
    cmpg-float v3, v2, v3

    if-gez v3, :cond_7

    const/4 v3, 0x1

    goto :goto_4

    :cond_7
    const/4 v3, 0x0

    :goto_4
    const/high16 v6, 0x43480000    # 200.0f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_8

    const/4 v2, 0x1

    goto :goto_5

    :cond_8
    const/4 v2, 0x0

    .line 62
    :goto_5
    invoke-virtual {p0}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 63
    invoke-virtual {p0}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_6

    :cond_9
    const/4 p0, 0x0

    :goto_6
    if-eqz v3, :cond_a

    return v0

    :cond_a
    if-eqz v1, :cond_b

    if-nez v4, :cond_b

    return v0

    :cond_b
    if-eqz v1, :cond_c

    if-nez v2, :cond_c

    if-eqz p0, :cond_c

    return v0

    :cond_c
    return v5
.end method


# virtual methods
.method public synthetic checkLocationService(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/baseflow/geolocator/location/LocationClient$-CC;->$default$checkLocationService(Lcom/baseflow/geolocator/location/LocationClient;Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public getLastKnownPosition(Lcom/baseflow/geolocator/location/PositionChangedCallback;Lcom/baseflow/geolocator/errors/ErrorCallback;)V
    .locals 3

    .line 147
    iget-object p2, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 149
    iget-object v2, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    invoke-virtual {v2, v1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 151
    invoke-static {v1, v0}, Lcom/baseflow/geolocator/location/LocationManagerClient;->isBetterLocation(Landroid/location/Location;Landroid/location/Location;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 156
    :cond_1
    invoke-interface {p1, v0}, Lcom/baseflow/geolocator/location/PositionChangedCallback;->onPositionChanged(Landroid/location/Location;)V

    return-void
.end method

.method public isLocationServiceEnabled(Lcom/baseflow/geolocator/location/LocationServiceListener;)V
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 135
    invoke-interface {p1, v0}, Lcom/baseflow/geolocator/location/LocationServiceListener;->onLocationServiceResult(Z)V

    return-void

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/baseflow/geolocator/location/LocationManagerClient;->checkLocationService(Landroid/content/Context;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/baseflow/geolocator/location/LocationServiceListener;->onLocationServiceResult(Z)V

    return-void
.end method

.method public onActivityResult(II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized onLocationChanged(Landroid/location/Location;)V
    .locals 2

    monitor-enter p0

    .line 213
    :try_start_0
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/baseflow/geolocator/location/LocationOptions;->getAccuracy()Lcom/baseflow/geolocator/location/LocationAccuracy;

    move-result-object v0

    invoke-static {v0}, Lcom/baseflow/geolocator/location/LocationManagerClient;->accuracyToFloat(Lcom/baseflow/geolocator/location/LocationAccuracy;)F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x42480000    # 50.0f

    .line 215
    :goto_0
    iget-object v1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->currentBestLocation:Landroid/location/Location;

    invoke-static {p1, v1}, Lcom/baseflow/geolocator/location/LocationManagerClient;->isBetterLocation(Landroid/location/Location;Landroid/location/Location;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 216
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v1

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_1

    .line 217
    iput-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->currentBestLocation:Landroid/location/Location;

    .line 219
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;

    if-eqz v0, :cond_1

    .line 220
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    invoke-virtual {v0, p1}, Lcom/baseflow/geolocator/location/NmeaClient;->enrichExtrasWithNmea(Landroid/location/Location;)V

    .line 221
    iget-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;

    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->currentBestLocation:Landroid/location/Location;

    invoke-interface {p1, v0}, Lcom/baseflow/geolocator/location/PositionChangedCallback;->onPositionChanged(Landroid/location/Location;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->currentLocationProvider:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 244
    iget-boolean p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->isListening:Z

    if-eqz p1, :cond_0

    .line 245
    iget-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    invoke-virtual {p1, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 248
    :cond_0
    iget-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

    if-eqz p1, :cond_1

    .line 249
    sget-object v0, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p1, v0}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    :cond_1
    const/4 p1, 0x0

    .line 252
    iput-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->currentLocationProvider:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    const/4 p3, 0x2

    if-ne p2, p3, :cond_0

    .line 231
    invoke-virtual {p0, p1}, Lcom/baseflow/geolocator/location/LocationManagerClient;->onProviderEnabled(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 233
    invoke-virtual {p0, p1}, Lcom/baseflow/geolocator/location/LocationManagerClient;->onProviderDisabled(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public startPositionUpdates(Landroid/app/Activity;Lcom/baseflow/geolocator/location/PositionChangedCallback;Lcom/baseflow/geolocator/errors/ErrorCallback;)V
    .locals 7

    .line 171
    iget-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->context:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/baseflow/geolocator/location/LocationManagerClient;->checkLocationService(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 172
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p3, p1}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    return-void

    .line 176
    :cond_0
    iput-object p2, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;

    .line 177
    iput-object p3, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

    .line 180
    iget-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/baseflow/geolocator/location/LocationOptions;->getAccuracy()Lcom/baseflow/geolocator/location/LocationAccuracy;

    move-result-object p1

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/baseflow/geolocator/location/LocationAccuracy;->best:Lcom/baseflow/geolocator/location/LocationAccuracy;

    .line 182
    :goto_0
    iget-object p2, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    invoke-static {p2, p1}, Lcom/baseflow/geolocator/location/LocationManagerClient;->getBestProvider(Landroid/location/LocationManager;Lcom/baseflow/geolocator/location/LocationAccuracy;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->currentLocationProvider:Ljava/lang/String;

    .line 184
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 185
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p3, p1}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    return-void

    :cond_2
    const-wide/16 p1, 0x0

    const/4 p3, 0x0

    .line 191
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    if-eqz v0, :cond_3

    .line 192
    invoke-virtual {v0}, Lcom/baseflow/geolocator/location/LocationOptions;->getTimeInterval()J

    move-result-wide p1

    .line 193
    iget-object p3, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    invoke-virtual {p3}, Lcom/baseflow/geolocator/location/LocationOptions;->getDistanceFilter()J

    move-result-wide v0

    long-to-float p3, v0

    move-wide v2, p1

    move v4, p3

    goto :goto_1

    :cond_3
    move-wide v2, p1

    const/4 v4, 0x0

    :goto_1
    const/4 p1, 0x1

    .line 196
    iput-boolean p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->isListening:Z

    .line 197
    iget-object p1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    invoke-virtual {p1}, Lcom/baseflow/geolocator/location/NmeaClient;->start()V

    .line 198
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->currentLocationProvider:Ljava/lang/String;

    .line 199
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    move-object v5, p0

    .line 198
    invoke-virtual/range {v0 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    return-void
.end method

.method public stopPositionUpdates()V
    .locals 1

    const/4 v0, 0x0

    .line 205
    iput-boolean v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->isListening:Z

    .line 206
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    invoke-virtual {v0}, Lcom/baseflow/geolocator/location/NmeaClient;->stop()V

    .line 207
    iget-object v0, p0, Lcom/baseflow/geolocator/location/LocationManagerClient;->locationManager:Landroid/location/LocationManager;

    invoke-virtual {v0, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    return-void
.end method
