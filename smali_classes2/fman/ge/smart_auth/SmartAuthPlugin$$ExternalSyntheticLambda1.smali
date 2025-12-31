.class public final synthetic Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# instance fields
.field public final synthetic f$0:Lio/flutter/plugin/common/MethodChannel$Result;

.field public final synthetic f$1:Lfman/ge/smart_auth/SmartAuthPlugin;


# direct methods
.method public synthetic constructor <init>(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda1;->f$0:Lio/flutter/plugin/common/MethodChannel$Result;

    iput-object p2, p0, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda1;->f$1:Lfman/ge/smart_auth/SmartAuthPlugin;

    return-void
.end method


# virtual methods
.method public final onComplete(Lcom/google/android/gms/tasks/Task;)V
    .locals 2

    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda1;->f$0:Lio/flutter/plugin/common/MethodChannel$Result;

    iget-object v1, p0, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda1;->f$1:Lfman/ge/smart_auth/SmartAuthPlugin;

    invoke-static {v0, v1, p1}, Lfman/ge/smart_auth/SmartAuthPlugin;->$r8$lambda$ESXVe_7gyYIImvxJUG9JHHPY3o8(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method
