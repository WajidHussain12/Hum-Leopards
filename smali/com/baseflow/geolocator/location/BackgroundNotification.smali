.class public Lcom/baseflow/geolocator/location/BackgroundNotification;
.super Ljava/lang/Object;
.source "BackgroundNotification.java"


# instance fields
.field private builder:Landroidx/core/app/NotificationCompat$Builder;

.field private final channelId:Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private final notificationId:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    .line 33
    iput-object p3, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->notificationId:Ljava/lang/Integer;

    .line 34
    iput-object p2, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->channelId:Ljava/lang/String;

    .line 35
    new-instance p3, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {p3, p1, p2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 36
    invoke-virtual {p3, p1}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    iput-object p1, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->builder:Landroidx/core/app/NotificationCompat$Builder;

    const/4 p1, 0x0

    .line 37
    invoke-direct {p0, p4, p1}, Lcom/baseflow/geolocator/location/BackgroundNotification;->updateNotification(Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;Z)V

    return-void
.end method

.method private buildBringToFrontIntent()Landroid/app/PendingIntent;
    .locals 4

    .line 46
    iget-object v0, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    .line 47
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 50
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10200000

    .line 51
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x8000000

    .line 53
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-le v2, v3, :cond_0

    const/high16 v1, 0xc000000

    .line 56
    :cond_0
    iget-object v2, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0

    :cond_1
    return-object v1
.end method

.method private getDrawableId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private updateNotification(Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;Z)V
    .locals 3

    .line 79
    invoke-virtual {p1}, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->getNotificationIcon()Lcom/baseflow/geolocator/location/AndroidIconResource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/baseflow/geolocator/location/AndroidIconResource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->getNotificationIcon()Lcom/baseflow/geolocator/location/AndroidIconResource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/baseflow/geolocator/location/AndroidIconResource;->getDefType()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/baseflow/geolocator/location/BackgroundNotification;->getDrawableId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const-string v1, "ic_launcher.png"

    const-string v2, "mipmap"

    .line 81
    invoke-direct {p0, v1, v2}, Lcom/baseflow/geolocator/location/BackgroundNotification;->getDrawableId(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :cond_0
    iget-object v1, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->builder:Landroidx/core/app/NotificationCompat$Builder;

    .line 85
    invoke-virtual {p1}, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->getNotificationTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 86
    invoke-virtual {v1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 87
    invoke-virtual {p1}, Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;->getNotificationText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 88
    invoke-direct {p0}, Lcom/baseflow/geolocator/location/BackgroundNotification;->buildBringToFrontIntent()Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    iput-object p1, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->builder:Landroidx/core/app/NotificationCompat$Builder;

    if-eqz p2, :cond_1

    .line 92
    iget-object p1, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    invoke-static {p1}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object p1

    .line 93
    iget-object p2, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->notificationId:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object v0, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->builder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public build()Landroid/app/Notification;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->builder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method public updateChannel(Ljava/lang/String;)V
    .locals 4

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 64
    iget-object v0, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->context:Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v0

    .line 65
    new-instance v1, Landroid/app/NotificationChannel;

    iget-object v2, p0, Lcom/baseflow/geolocator/location/BackgroundNotification;->channelId:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 70
    invoke-virtual {v1, v3}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 71
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationManagerCompat;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method public updateOptions(Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;Z)V
    .locals 0

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/baseflow/geolocator/location/BackgroundNotification;->updateNotification(Lcom/baseflow/geolocator/location/ForegroundNotificationOptions;Z)V

    return-void
.end method
