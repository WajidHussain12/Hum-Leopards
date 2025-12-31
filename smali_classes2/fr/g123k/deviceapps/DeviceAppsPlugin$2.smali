.class Lfr/g123k/deviceapps/DeviceAppsPlugin$2;
.super Ljava/lang/Object;
.source "DeviceAppsPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/g123k/deviceapps/DeviceAppsPlugin;->fetchInstalledApps(ZZZLfr/g123k/deviceapps/InstalledAppsCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/g123k/deviceapps/DeviceAppsPlugin;

.field final synthetic val$callback:Lfr/g123k/deviceapps/InstalledAppsCallback;

.field final synthetic val$includeAppIcons:Z

.field final synthetic val$includeSystemApps:Z

.field final synthetic val$onlyAppsWithLaunchIntent:Z


# direct methods
.method constructor <init>(Lfr/g123k/deviceapps/DeviceAppsPlugin;ZZZLfr/g123k/deviceapps/InstalledAppsCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->this$0:Lfr/g123k/deviceapps/DeviceAppsPlugin;

    iput-boolean p2, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$includeSystemApps:Z

    iput-boolean p3, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$includeAppIcons:Z

    iput-boolean p4, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$onlyAppsWithLaunchIntent:Z

    iput-object p5, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$callback:Lfr/g123k/deviceapps/InstalledAppsCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 149
    iget-object v0, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->this$0:Lfr/g123k/deviceapps/DeviceAppsPlugin;

    iget-boolean v1, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$includeSystemApps:Z

    iget-boolean v2, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$includeAppIcons:Z

    iget-boolean v3, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$onlyAppsWithLaunchIntent:Z

    invoke-static {v0, v1, v2, v3}, Lfr/g123k/deviceapps/DeviceAppsPlugin;->access$000(Lfr/g123k/deviceapps/DeviceAppsPlugin;ZZZ)Ljava/util/List;

    move-result-object v0

    .line 151
    iget-object v1, p0, Lfr/g123k/deviceapps/DeviceAppsPlugin$2;->val$callback:Lfr/g123k/deviceapps/InstalledAppsCallback;

    if-eqz v1, :cond_0

    .line 152
    invoke-interface {v1, v0}, Lfr/g123k/deviceapps/InstalledAppsCallback;->onInstalledAppsListAvailable(Ljava/util/List;)V

    :cond_0
    return-void
.end method
