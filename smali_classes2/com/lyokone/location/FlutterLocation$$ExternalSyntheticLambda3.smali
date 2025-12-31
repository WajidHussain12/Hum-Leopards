.class public final synthetic Lcom/lyokone/location/FlutterLocation$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic f$0:Lcom/lyokone/location/FlutterLocation;


# direct methods
.method public synthetic constructor <init>(Lcom/lyokone/location/FlutterLocation;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lyokone/location/FlutterLocation$$ExternalSyntheticLambda3;->f$0:Lcom/lyokone/location/FlutterLocation;

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/lyokone/location/FlutterLocation$$ExternalSyntheticLambda3;->f$0:Lcom/lyokone/location/FlutterLocation;

    check-cast p1, Lcom/google/android/gms/location/LocationSettingsResponse;

    invoke-virtual {v0, p1}, Lcom/lyokone/location/FlutterLocation;->lambda$startRequestingLocation$2$com-lyokone-location-FlutterLocation(Lcom/google/android/gms/location/LocationSettingsResponse;)V

    return-void
.end method
