.class Lcom/baseflow/geolocator/location/FusedLocationClient;
.super Ljava/lang/Object;
.source "FusedLocationClient.java"

# interfaces
.implements Lcom/baseflow/geolocator/location/LocationClient;


# static fields
.field private static final TAG:Ljava/lang/String; = "FlutterGeolocator"


# instance fields
.field private final activityRequestCode:I

.field private final context:Landroid/content/Context;

.field private errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

.field private final fusedLocationProviderClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

.field private final locationCallback:Lcom/google/android/gms/location/LocationCallback;

.field private final locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

.field private final nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

.field private positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/baseflow/geolocator/location/LocationOptions;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->context:Landroid/content/Context;

    .line 48
    invoke-static {p1}, Lcom/google/android/gms/location/LocationServices;->getFusedLocationProviderClient(Landroid/content/Context;)Lcom/google/android/gms/location/FusedLocationProviderClient;

    move-result-object v0

    iput-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->fusedLocationProviderClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    .line 49
    iput-object p2, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    .line 50
    new-instance v0, Lcom/baseflow/geolocator/location/NmeaClient;

    invoke-direct {v0, p1, p2}, Lcom/baseflow/geolocator/location/NmeaClient;-><init>(Landroid/content/Context;Lcom/baseflow/geolocator/location/LocationOptions;)V

    iput-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    .line 51
    invoke-direct {p0}, Lcom/baseflow/geolocator/location/FusedLocationClient;->generateActivityRequestCode()I

    move-result p2

    iput p2, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->activityRequestCode:I

    .line 53
    new-instance p2, Lcom/baseflow/geolocator/location/FusedLocationClient$1;

    invoke-direct {p2, p0, p1}, Lcom/baseflow/geolocator/location/FusedLocationClient$1;-><init>(Lcom/baseflow/geolocator/location/FusedLocationClient;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/baseflow/geolocator/location/FusedLocationClient;)Lcom/baseflow/geolocator/location/PositionChangedCallback;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;

    return-object p0
.end method

.method static synthetic access$100(Lcom/baseflow/geolocator/location/FusedLocationClient;)Lcom/google/android/gms/location/LocationCallback;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    return-object p0
.end method

.method static synthetic access$200(Lcom/baseflow/geolocator/location/FusedLocationClient;)Lcom/google/android/gms/location/FusedLocationProviderClient;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->fusedLocationProviderClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    return-object p0
.end method

.method static synthetic access$300(Lcom/baseflow/geolocator/location/FusedLocationClient;)Lcom/baseflow/geolocator/errors/ErrorCallback;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

    return-object p0
.end method

.method static synthetic access$400(Lcom/baseflow/geolocator/location/FusedLocationClient;)Lcom/baseflow/geolocator/location/NmeaClient;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    return-object p0
.end method

.method private static buildLocationRequest(Lcom/baseflow/geolocator/location/LocationOptions;)Lcom/google/android/gms/location/LocationRequest;
    .locals 5

    .line 86
    invoke-static {}, Lcom/google/android/gms/location/LocationRequest;->create()Lcom/google/android/gms/location/LocationRequest;

    move-result-object v0

    if-eqz p0, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/baseflow/geolocator/location/LocationOptions;->getAccuracy()Lcom/baseflow/geolocator/location/LocationAccuracy;

    move-result-object v1

    invoke-static {v1}, Lcom/baseflow/geolocator/location/FusedLocationClient;->toPriority(Lcom/baseflow/geolocator/location/LocationAccuracy;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/LocationRequest;->setPriority(I)Lcom/google/android/gms/location/LocationRequest;

    .line 90
    invoke-virtual {p0}, Lcom/baseflow/geolocator/location/LocationOptions;->getTimeInterval()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/location/LocationRequest;->setInterval(J)Lcom/google/android/gms/location/LocationRequest;

    .line 91
    invoke-virtual {p0}, Lcom/baseflow/geolocator/location/LocationOptions;->getTimeInterval()J

    move-result-wide v1

    const-wide/16 v3, 0x2

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/location/LocationRequest;->setFastestInterval(J)Lcom/google/android/gms/location/LocationRequest;

    .line 92
    invoke-virtual {p0}, Lcom/baseflow/geolocator/location/LocationOptions;->getDistanceFilter()J

    move-result-wide v1

    long-to-float p0, v1

    invoke-virtual {v0, p0}, Lcom/google/android/gms/location/LocationRequest;->setSmallestDisplacement(F)Lcom/google/android/gms/location/LocationRequest;

    :cond_0
    return-object v0
.end method

.method private static buildLocationSettingsRequest(Lcom/google/android/gms/location/LocationRequest;)Lcom/google/android/gms/location/LocationSettingsRequest;
    .locals 1

    .line 100
    new-instance v0, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;-><init>()V

    .line 101
    invoke-virtual {v0, p0}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->addLocationRequest(Lcom/google/android/gms/location/LocationRequest;)Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    .line 103
    invoke-virtual {v0}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->build()Lcom/google/android/gms/location/LocationSettingsRequest;

    move-result-object p0

    return-object p0
.end method

.method private declared-synchronized generateActivityRequestCode()I
    .locals 2

    monitor-enter p0

    .line 120
    :try_start_0
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    const/high16 v1, 0x10000

    .line 121
    invoke-virtual {v0, v1}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic lambda$getLastKnownPosition$1(Lcom/baseflow/geolocator/errors/ErrorCallback;Ljava/lang/Exception;)V
    .locals 1

    const-string p1, "Geolocator"

    const-string v0, "Error trying to get last the last known GPS location"

    .line 165
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_0

    .line 167
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->errorWhileAcquiringPosition:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p0, p1}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$isLocationServiceEnabled$0(Lcom/baseflow/geolocator/location/LocationServiceListener;Lcom/google/android/gms/tasks/Task;)V
    .locals 3

    .line 138
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_0

    .line 139
    sget-object v0, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p0, v0}, Lcom/baseflow/geolocator/location/LocationServiceListener;->onLocationServiceError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    .line 142
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/location/LocationSettingsResponse;

    if-eqz p1, :cond_5

    .line 144
    invoke-virtual {p1}, Lcom/google/android/gms/location/LocationSettingsResponse;->getLocationSettingsStates()Lcom/google/android/gms/location/LocationSettingsStates;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 145
    invoke-virtual {p1}, Lcom/google/android/gms/location/LocationSettingsStates;->isGpsUsable()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 147
    invoke-virtual {p1}, Lcom/google/android/gms/location/LocationSettingsStates;->isNetworkLocationUsable()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-nez v2, :cond_4

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    .line 148
    :cond_4
    :goto_2
    invoke-interface {p0, v0}, Lcom/baseflow/geolocator/location/LocationServiceListener;->onLocationServiceResult(Z)V

    goto :goto_3

    .line 150
    :cond_5
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p0, p1}, Lcom/baseflow/geolocator/location/LocationServiceListener;->onLocationServiceError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    :goto_3
    return-void
.end method

.method private requestPositionUpdates(Lcom/baseflow/geolocator/location/LocationOptions;)V
    .locals 3

    .line 126
    invoke-static {p1}, Lcom/baseflow/geolocator/location/FusedLocationClient;->buildLocationRequest(Lcom/baseflow/geolocator/location/LocationOptions;)Lcom/google/android/gms/location/LocationRequest;

    move-result-object p1

    .line 127
    iget-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    invoke-virtual {v0}, Lcom/baseflow/geolocator/location/NmeaClient;->start()V

    .line 128
    iget-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->fusedLocationProviderClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    iget-object v1, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    .line 129
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    .line 128
    invoke-interface {v0, p1, v1, v2}, Lcom/google/android/gms/location/FusedLocationProviderClient;->requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationCallback;Landroid/os/Looper;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private static toPriority(Lcom/baseflow/geolocator/location/LocationAccuracy;)I
    .locals 1

    .line 107
    sget-object v0, Lcom/baseflow/geolocator/location/FusedLocationClient$2;->$SwitchMap$com$baseflow$geolocator$location$LocationAccuracy:[I

    invoke-virtual {p0}, Lcom/baseflow/geolocator/location/LocationAccuracy;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/16 p0, 0x64

    return p0

    :cond_0
    const/16 p0, 0x66

    return p0

    :cond_1
    const/16 p0, 0x68

    return p0

    :cond_2
    const/16 p0, 0x69

    return p0
.end method


# virtual methods
.method public synthetic checkLocationService(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/baseflow/geolocator/location/LocationClient$-CC;->$default$checkLocationService(Lcom/baseflow/geolocator/location/LocationClient;Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public getLastKnownPosition(Lcom/baseflow/geolocator/location/PositionChangedCallback;Lcom/baseflow/geolocator/errors/ErrorCallback;)V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->fusedLocationProviderClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    .line 161
    invoke-interface {v0}, Lcom/google/android/gms/location/FusedLocationProviderClient;->getLastLocation()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 162
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda4;-><init>(Lcom/baseflow/geolocator/location/PositionChangedCallback;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2}, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda1;-><init>(Lcom/baseflow/geolocator/errors/ErrorCallback;)V

    .line 163
    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public isLocationServiceEnabled(Lcom/baseflow/geolocator/location/LocationServiceListener;)V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/gms/location/LocationServices;->getSettingsClient(Landroid/content/Context;)Lcom/google/android/gms/location/SettingsClient;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    invoke-direct {v1}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;-><init>()V

    .line 135
    invoke-virtual {v1}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->build()Lcom/google/android/gms/location/LocationSettingsRequest;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/android/gms/location/SettingsClient;->checkLocationSettings(Lcom/google/android/gms/location/LocationSettingsRequest;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda0;-><init>(Lcom/baseflow/geolocator/location/LocationServiceListener;)V

    .line 136
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public synthetic lambda$startPositionUpdates$2$com-baseflow-geolocator-location-FusedLocationClient(Lcom/google/android/gms/location/LocationSettingsResponse;)V
    .locals 0

    .line 210
    iget-object p1, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    invoke-direct {p0, p1}, Lcom/baseflow/geolocator/location/FusedLocationClient;->requestPositionUpdates(Lcom/baseflow/geolocator/location/LocationOptions;)V

    return-void
.end method

.method public synthetic lambda$startPositionUpdates$3$com-baseflow-geolocator-location-FusedLocationClient(Landroid/app/Activity;Lcom/baseflow/geolocator/errors/ErrorCallback;Ljava/lang/Exception;)V
    .locals 2

    .line 213
    instance-of v0, p3, Lcom/google/android/gms/common/api/ResolvableApiException;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    .line 217
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p2, p1}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    return-void

    .line 221
    :cond_0
    check-cast p3, Lcom/google/android/gms/common/api/ResolvableApiException;

    .line 222
    invoke-virtual {p3}, Lcom/google/android/gms/common/api/ResolvableApiException;->getStatusCode()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 227
    :try_start_0
    iget v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->activityRequestCode:I

    invoke-virtual {p3, p1, v0}, Lcom/google/android/gms/common/api/ResolvableApiException;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 229
    :catch_0
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p2, p1}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    goto :goto_0

    .line 232
    :cond_1
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p2, p1}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    goto :goto_0

    .line 235
    :cond_2
    check-cast p3, Lcom/google/android/gms/common/api/ApiException;

    .line 236
    invoke-virtual {p3}, Lcom/google/android/gms/common/api/ApiException;->getStatusCode()I

    move-result p1

    const/16 p3, 0x2136

    if-ne p1, p3, :cond_3

    .line 238
    iget-object p1, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    invoke-direct {p0, p1}, Lcom/baseflow/geolocator/location/FusedLocationClient;->requestPositionUpdates(Lcom/baseflow/geolocator/location/LocationOptions;)V

    goto :goto_0

    .line 242
    :cond_3
    sget-object p1, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p2, p1}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    :goto_0
    return-void
.end method

.method public onActivityResult(II)Z
    .locals 2

    .line 173
    iget v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->activityRequestCode:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    .line 175
    iget-object p1, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

    if-nez p2, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    invoke-direct {p0, p1}, Lcom/baseflow/geolocator/location/FusedLocationClient;->requestPositionUpdates(Lcom/baseflow/geolocator/location/LocationOptions;)V

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1

    .line 185
    :cond_2
    iget-object p1, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

    if-eqz p1, :cond_3

    .line 186
    sget-object p2, Lcom/baseflow/geolocator/errors/ErrorCodes;->locationServicesDisabled:Lcom/baseflow/geolocator/errors/ErrorCodes;

    invoke-interface {p1, p2}, Lcom/baseflow/geolocator/errors/ErrorCallback;->onError(Lcom/baseflow/geolocator/errors/ErrorCodes;)V

    :cond_3
    return v1
.end method

.method public startPositionUpdates(Landroid/app/Activity;Lcom/baseflow/geolocator/location/PositionChangedCallback;Lcom/baseflow/geolocator/errors/ErrorCallback;)V
    .locals 1

    .line 200
    iput-object p2, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->positionChangedCallback:Lcom/baseflow/geolocator/location/PositionChangedCallback;

    .line 201
    iput-object p3, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->errorCallback:Lcom/baseflow/geolocator/errors/ErrorCallback;

    .line 203
    iget-object p2, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationOptions:Lcom/baseflow/geolocator/location/LocationOptions;

    invoke-static {p2}, Lcom/baseflow/geolocator/location/FusedLocationClient;->buildLocationRequest(Lcom/baseflow/geolocator/location/LocationOptions;)Lcom/google/android/gms/location/LocationRequest;

    move-result-object p2

    .line 204
    invoke-static {p2}, Lcom/baseflow/geolocator/location/FusedLocationClient;->buildLocationSettingsRequest(Lcom/google/android/gms/location/LocationRequest;)Lcom/google/android/gms/location/LocationSettingsRequest;

    move-result-object p2

    .line 206
    iget-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/google/android/gms/location/LocationServices;->getSettingsClient(Landroid/content/Context;)Lcom/google/android/gms/location/SettingsClient;

    move-result-object v0

    .line 208
    invoke-interface {v0, p2}, Lcom/google/android/gms/location/SettingsClient;->checkLocationSettings(Lcom/google/android/gms/location/LocationSettingsRequest;)Lcom/google/android/gms/tasks/Task;

    move-result-object p2

    new-instance v0, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda3;-><init>(Lcom/baseflow/geolocator/location/FusedLocationClient;)V

    .line 209
    invoke-virtual {p2, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p2

    new-instance v0, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p3}, Lcom/baseflow/geolocator/location/FusedLocationClient$$ExternalSyntheticLambda2;-><init>(Lcom/baseflow/geolocator/location/FusedLocationClient;Landroid/app/Activity;Lcom/baseflow/geolocator/errors/ErrorCallback;)V

    .line 211
    invoke-virtual {p2, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public stopPositionUpdates()V
    .locals 2

    .line 249
    iget-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->nmeaClient:Lcom/baseflow/geolocator/location/NmeaClient;

    invoke-virtual {v0}, Lcom/baseflow/geolocator/location/NmeaClient;->stop()V

    .line 250
    iget-object v0, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->fusedLocationProviderClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    iget-object v1, p0, Lcom/baseflow/geolocator/location/FusedLocationClient;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    invoke-interface {v0, v1}, Lcom/google/android/gms/location/FusedLocationProviderClient;->removeLocationUpdates(Lcom/google/android/gms/location/LocationCallback;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method
