.class public final Lfman/ge/smart_auth/SmartAuthPlugin;
.super Ljava/lang/Object;
.source "SmartAuthPlugin.kt"

# interfaces
.implements Lio/flutter/embedding/engine/plugins/FlutterPlugin;
.implements Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;
.implements Lio/flutter/embedding/engine/plugins/activity/ActivityAware;
.implements Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;,
        Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;,
        Lfman/ge/smart_auth/SmartAuthPlugin$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSmartAuthPlugin.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SmartAuthPlugin.kt\nfman/ge/smart_auth/SmartAuthPlugin\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,516:1\n1#2:517\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0092\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 G2\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u0004:\u0003GHIB\u0005\u00a2\u0006\u0002\u0010\u0005J0\u0010\u0014\u001a\"\u0012\u0004\u0012\u00020\u0016\u0012\u0006\u0012\u0004\u0018\u00010\u00160\u0015j\u0010\u0012\u0004\u0012\u00020\u0016\u0012\u0006\u0012\u0004\u0018\u00010\u0016`\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0018\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0008\u0010\u001f\u001a\u00020\u001bH\u0002J\u0018\u0010 \u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0010\u0010!\u001a\u00020\u001b2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0016\u0010\"\u001a\u00020\u001b2\u000c\u0010#\u001a\u0008\u0012\u0004\u0012\u00020\u001b0$H\u0002J\u001a\u0010%\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\"\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020)2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0016J\u0010\u0010-\u001a\u00020\u001b2\u0006\u0010.\u001a\u00020\u000bH\u0016J\u0010\u0010/\u001a\u00020\u001b2\u0006\u00100\u001a\u000201H\u0016J\u0008\u00102\u001a\u00020\u001bH\u0016J\u0008\u00103\u001a\u00020\u001bH\u0016J\u0010\u00104\u001a\u00020\u001b2\u0006\u0010.\u001a\u000201H\u0016J\u001a\u00105\u001a\u00020\u001b2\u0006\u0010*\u001a\u00020)2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0002J\u001a\u00106\u001a\u00020\u001b2\u0006\u0010*\u001a\u00020)2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0002J\u0018\u00107\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0011H\u0016J\u0010\u00108\u001a\u00020\u001b2\u0006\u0010.\u001a\u00020\u000bH\u0016J\u0010\u00109\u001a\u00020\u001b2\u0006\u0010*\u001a\u00020)H\u0002J\u001a\u0010:\u001a\u00020\u001b2\u0006\u0010*\u001a\u00020)2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0002J\u0008\u0010;\u001a\u00020\u001bH\u0002J\u0008\u0010<\u001a\u00020\u001bH\u0002J\u0018\u0010=\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0018\u0010>\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0010\u0010?\u001a\u00020\u001b2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0018\u0010@\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0010\u0010A\u001a\u00020\u001b2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0010\u0010B\u001a\u00020\u001b2\u0006\u0010\u001e\u001a\u00020\u0011H\u0002J\u0008\u0010C\u001a\u00020\u001bH\u0002J\u0012\u0010D\u001a\u00020\u001b2\u0008\u0010E\u001a\u0004\u0018\u00010FH\u0002R\u0014\u0010\u0006\u001a\u0008\u0018\u00010\u0007R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0018\u00010\u0013R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006J"
    }
    d2 = {
        "Lfman/ge/smart_auth/SmartAuthPlugin;",
        "Lio/flutter/embedding/engine/plugins/FlutterPlugin;",
        "Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;",
        "Lio/flutter/embedding/engine/plugins/activity/ActivityAware;",
        "Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;",
        "()V",
        "consentReceiver",
        "Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;",
        "mActivity",
        "Landroid/app/Activity;",
        "mBinding",
        "Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;",
        "mChannel",
        "Lio/flutter/plugin/common/MethodChannel;",
        "mContext",
        "Landroid/content/Context;",
        "pendingResult",
        "Lio/flutter/plugin/common/MethodChannel$Result;",
        "smsReceiver",
        "Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;",
        "credentialToMap",
        "Ljava/util/HashMap;",
        "",
        "Lkotlin/collections/HashMap;",
        "credential",
        "Lcom/google/android/gms/auth/api/credentials/Credential;",
        "deleteCredential",
        "",
        "call",
        "Lio/flutter/plugin/common/MethodCall;",
        "result",
        "dispose",
        "getCredential",
        "getSignature",
        "ignoreIllegalState",
        "fn",
        "Lkotlin/Function0;",
        "maybeBuildCredential",
        "onActivityResult",
        "",
        "requestCode",
        "",
        "resultCode",
        "data",
        "Landroid/content/Intent;",
        "onAttachedToActivity",
        "binding",
        "onAttachedToEngine",
        "flutterPluginBinding",
        "Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;",
        "onDetachedFromActivity",
        "onDetachedFromActivityForConfigChanges",
        "onDetachedFromEngine",
        "onGetCredentialRequest",
        "onHintRequest",
        "onMethodCall",
        "onReattachedToActivityForConfigChanges",
        "onSaveCredentialRequest",
        "onSmsConsentRequest",
        "removeSmsRetrieverListener",
        "removeSmsUserConsentListener",
        "requestHint",
        "saveCredential",
        "startSmsRetriever",
        "startSmsUserConsent",
        "stopSmsRetriever",
        "stopSmsUserConsent",
        "unregisterAllReceivers",
        "unregisterReceiver",
        "receiver",
        "Landroid/content/BroadcastReceiver;",
        "Companion",
        "ConsentBroadcastReceiver",
        "SmsBroadcastReceiver",
        "smart_auth_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lfman/ge/smart_auth/SmartAuthPlugin$Companion;

.field private static final GET_CREDENTIAL_REQUEST:I = 0x2b5f

.field private static final HINT_REQUEST:I = 0x2b5c

.field private static final PLUGIN_TAG:Ljava/lang/String; = "Pinput/SmartAuth"

.field private static final SAVE_CREDENTIAL_REQUEST:I = 0x2b5e

.field private static final USER_CONSENT_REQUEST:I = 0x2b5d


# instance fields
.field private consentReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;

.field private mActivity:Landroid/app/Activity;

.field private mBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

.field private mChannel:Lio/flutter/plugin/common/MethodChannel;

.field private mContext:Landroid/content/Context;

.field private pendingResult:Lio/flutter/plugin/common/MethodChannel$Result;

.field private smsReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$6yvvJti16LarJpk6sOa1Y3yeLHk(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;ZLcom/google/android/gms/tasks/Task;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lfman/ge/smart_auth/SmartAuthPlugin;->getCredential$lambda$1(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;ZLcom/google/android/gms/tasks/Task;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ESXVe_7gyYIImvxJUG9JHHPY3o8(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;Lcom/google/android/gms/tasks/Task;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->saveCredential$lambda$0(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method

.method public static synthetic $r8$lambda$J1IsEQXoRPJF9s0fzKcYPVJv_x8(Lio/flutter/plugin/common/MethodChannel$Result;Lcom/google/android/gms/tasks/Task;)V
    .locals 0

    invoke-static {p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin;->deleteCredential$lambda$2(Lio/flutter/plugin/common/MethodChannel$Result;Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lfman/ge/smart_auth/SmartAuthPlugin$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lfman/ge/smart_auth/SmartAuthPlugin$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lfman/ge/smart_auth/SmartAuthPlugin;->Companion:Lfman/ge/smart_auth/SmartAuthPlugin$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$credentialToMap(Lfman/ge/smart_auth/SmartAuthPlugin;Lcom/google/android/gms/auth/api/credentials/Credential;)Ljava/util/HashMap;
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin;->credentialToMap(Lcom/google/android/gms/auth/api/credentials/Credential;)Ljava/util/HashMap;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getMActivity$p(Lfman/ge/smart_auth/SmartAuthPlugin;)Landroid/app/Activity;
    .locals 0

    .line 30
    iget-object p0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method public static final synthetic access$getPendingResult$p(Lfman/ge/smart_auth/SmartAuthPlugin;)Lio/flutter/plugin/common/MethodChannel$Result;
    .locals 0

    .line 30
    iget-object p0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->pendingResult:Lio/flutter/plugin/common/MethodChannel$Result;

    return-object p0
.end method

.method public static final synthetic access$ignoreIllegalState(Lfman/ge/smart_auth/SmartAuthPlugin;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static final synthetic access$removeSmsRetrieverListener(Lfman/ge/smart_auth/SmartAuthPlugin;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->removeSmsRetrieverListener()V

    return-void
.end method

.method public static final synthetic access$removeSmsUserConsentListener(Lfman/ge/smart_auth/SmartAuthPlugin;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->removeSmsUserConsentListener()V

    return-void
.end method

.method private final credentialToMap(Lcom/google/android/gms/auth/api/credentials/Credential;)Ljava/util/HashMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/auth/api/credentials/Credential;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 324
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 325
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/credentials/Credential;->getAccountType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "accountType"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/credentials/Credential;->getFamilyName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "familyName"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/credentials/Credential;->getGivenName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "givenName"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/credentials/Credential;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/credentials/Credential;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "name"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/credentials/Credential;->getPassword()Ljava/lang/String;

    move-result-object v2

    const-string v3, "password"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/credentials/Credential;->getProfilePictureUri()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "profilePictureUri"

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private final deleteCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 2

    .line 230
    invoke-direct {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->maybeBuildCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)Lcom/google/android/gms/auth/api/credentials/Credential;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 231
    :cond_0
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez v0, :cond_1

    const-string v0, "mContext"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-static {v0}, Lcom/google/android/gms/auth/api/credentials/Credentials;->getClient(Landroid/content/Context;)Lcom/google/android/gms/auth/api/credentials/CredentialsClient;

    move-result-object v0

    const-string v1, "getClient(mContext)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    invoke-virtual {v0, p1}, Lcom/google/android/gms/auth/api/credentials/CredentialsClient;->delete(Lcom/google/android/gms/auth/api/credentials/Credential;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda0;-><init>(Lio/flutter/plugin/common/MethodChannel$Result;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private static final deleteCredential$lambda$2(Lio/flutter/plugin/common/MethodChannel$Result;Lcom/google/android/gms/tasks/Task;)V
    .locals 1

    const-string v0, "$result"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "task"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method

.method private final dispose()V
    .locals 3

    .line 359
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->unregisterAllReceivers()V

    .line 360
    new-instance v0, Lfman/ge/smart_auth/SmartAuthPlugin$dispose$1;

    invoke-direct {v0, p0}, Lfman/ge/smart_auth/SmartAuthPlugin$dispose$1;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, v0}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    const/4 v0, 0x0

    .line 361
    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mActivity:Landroid/app/Activity;

    .line 362
    iget-object v1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    if-eqz v1, :cond_0

    move-object v2, p0

    check-cast v2, Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;

    invoke-interface {v1, v2}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->removeActivityResultListener(Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;)V

    .line 363
    :cond_0
    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    return-void
.end method

.method private final getCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 9

    const-string v0, "accountType"

    .line 180
    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "serverClientId"

    .line 181
    invoke-virtual {p1, v1}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "idTokenNonce"

    .line 182
    invoke-virtual {p1, v2}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "isIdTokenRequested"

    .line 183
    invoke-virtual {p1, v3}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    const-string v4, "isPasswordLoginSupported"

    .line 184
    invoke-virtual {p1, v4}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    const-string v5, "showResolveDialog"

    .line 185
    invoke-virtual {p1, v5}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    const/4 v5, 0x0

    if-nez p1, :cond_0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 188
    new-instance v6, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;

    invoke-direct {v6}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;-><init>()V

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/String;

    aput-object v0, v8, v5

    invoke-virtual {v6, v8}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;->setAccountTypes([Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;

    move-result-object v6

    const-string v8, "Builder().setAccountTypes(accountType)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    new-array v7, v7, [Ljava/lang/String;

    aput-object v0, v7, v5

    .line 189
    invoke-virtual {v6, v7}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;->setAccountTypes([Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;

    :cond_1
    if-eqz v2, :cond_2

    .line 190
    invoke-virtual {v6, v2}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;->setIdTokenNonce(Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;

    :cond_2
    if-eqz v3, :cond_3

    .line 191
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {v6, v0}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;->setIdTokenRequested(Z)Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;

    :cond_3
    if-eqz v4, :cond_4

    .line 193
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 192
    invoke-virtual {v6, v0}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;->setPasswordLoginSupported(Z)Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;

    :cond_4
    if-eqz v1, :cond_5

    .line 195
    invoke-virtual {v6, v1}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;->setServerClientId(Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;

    .line 198
    :cond_5
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez v0, :cond_6

    const-string v0, "mContext"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_6
    invoke-static {v0}, Lcom/google/android/gms/auth/api/credentials/Credentials;->getClient(Landroid/content/Context;)Lcom/google/android/gms/auth/api/credentials/CredentialsClient;

    move-result-object v0

    const-string v1, "getClient(mContext)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    invoke-virtual {v6}, Lcom/google/android/gms/auth/api/credentials/CredentialRequest$Builder;->build()Lcom/google/android/gms/auth/api/credentials/CredentialRequest;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/auth/api/credentials/CredentialsClient;->request(Lcom/google/android/gms/auth/api/credentials/CredentialRequest;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 200
    new-instance v1, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda2;

    invoke-direct {v1, p2, p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda2;-><init>(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;Z)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private static final getCredential$lambda$1(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;ZLcom/google/android/gms/tasks/Task;)V
    .locals 2

    const-string v0, "$result"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "task"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    invoke-virtual {p3}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/auth/api/credentials/CredentialRequestResponse;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/credentials/CredentialRequestResponse;->getCredential()Lcom/google/android/gms/auth/api/credentials/Credential;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 202
    invoke-virtual {p3}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/google/android/gms/auth/api/credentials/CredentialRequestResponse;

    invoke-virtual {v0}, Lcom/google/android/gms/auth/api/credentials/CredentialRequestResponse;->getCredential()Lcom/google/android/gms/auth/api/credentials/Credential;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 204
    invoke-direct {p1, v0}, Lfman/ge/smart_auth/SmartAuthPlugin;->credentialToMap(Lcom/google/android/gms/auth/api/credentials/Credential;)Ljava/util/HashMap;

    move-result-object p1

    invoke-interface {p0, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void

    .line 209
    :cond_0
    invoke-virtual {p3}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p3

    .line 210
    instance-of v0, p3, Lcom/google/android/gms/common/api/ResolvableApiException;

    if-eqz v0, :cond_1

    move-object v0, p3

    check-cast v0, Lcom/google/android/gms/common/api/ResolvableApiException;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/ResolvableApiException;->getStatusCode()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    iget-object v0, p1, Lfman/ge/smart_auth/SmartAuthPlugin;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 212
    :try_start_0
    iput-object p0, p1, Lfman/ge/smart_auth/SmartAuthPlugin;->pendingResult:Lio/flutter/plugin/common/MethodChannel$Result;

    .line 213
    check-cast p3, Lcom/google/android/gms/common/api/ResolvableApiException;

    const-string p1, "null cannot be cast to non-null type android.app.Activity"

    .line 214
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0x2b5f

    .line 213
    invoke-virtual {p3, v0, p1}, Lcom/google/android/gms/common/api/ResolvableApiException;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 219
    check-cast p1, Ljava/lang/Throwable;

    const-string p2, "Pinput/SmartAuth"

    const-string p3, "Failed to send resolution."

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    const/4 p1, 0x0

    .line 223
    invoke-interface {p0, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method

.method private final getSignature(Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 2

    .line 98
    new-instance v0, Lfman/ge/smart_auth/AppSignatureHelper;

    iget-object v1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez v1, :cond_0

    const-string v1, "mContext"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    invoke-direct {v0, v1}, Lfman/ge/smart_auth/AppSignatureHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lfman/ge/smart_auth/AppSignatureHelper;->getAppSignatures()Ljava/util/ArrayList;

    move-result-object v0

    .line 99
    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method

.method private final ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 396
    :try_start_0
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 398
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ignoring exception: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Pinput/SmartAuth"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private final maybeBuildCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)Lcom/google/android/gms/auth/api/credentials/Credential;
    .locals 5

    const-string v0, "accountType"

    .line 337
    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "id"

    .line 338
    invoke-virtual {p1, v1}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "name"

    .line 339
    invoke-virtual {p1, v2}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "password"

    .line 340
    invoke-virtual {p1, v3}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "profilePictureUri"

    .line 341
    invoke-virtual {p1, v4}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 p1, 0x0

    .line 344
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p2, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1

    .line 348
    :cond_0
    new-instance p2, Lcom/google/android/gms/auth/api/credentials/Credential$Builder;

    invoke-direct {p2, v1}, Lcom/google/android/gms/auth/api/credentials/Credential$Builder;-><init>(Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 349
    invoke-virtual {p2, v0}, Lcom/google/android/gms/auth/api/credentials/Credential$Builder;->setAccountType(Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/Credential$Builder;

    :cond_1
    if-eqz v2, :cond_2

    .line 350
    invoke-virtual {p2, v2}, Lcom/google/android/gms/auth/api/credentials/Credential$Builder;->setName(Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/Credential$Builder;

    :cond_2
    if-eqz v3, :cond_3

    .line 351
    invoke-virtual {p2, v3}, Lcom/google/android/gms/auth/api/credentials/Credential$Builder;->setPassword(Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/Credential$Builder;

    :cond_3
    if-eqz p1, :cond_4

    .line 352
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/google/android/gms/auth/api/credentials/Credential$Builder;->setProfilePictureUri(Landroid/net/Uri;)Lcom/google/android/gms/auth/api/credentials/Credential$Builder;

    .line 354
    :cond_4
    invoke-virtual {p2}, Lcom/google/android/gms/auth/api/credentials/Credential$Builder;->build()Lcom/google/android/gms/auth/api/credentials/Credential;

    move-result-object p1

    return-object p1
.end method

.method private final onGetCredentialRequest(ILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    const-string p1, "com.google.android.gms.credentials.Credential"

    .line 312
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/auth/api/credentials/Credential;

    if-eqz p1, :cond_0

    .line 314
    new-instance p2, Lfman/ge/smart_auth/SmartAuthPlugin$onGetCredentialRequest$1;

    invoke-direct {p2, p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin$onGetCredentialRequest$1;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;Lcom/google/android/gms/auth/api/credentials/Credential;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 319
    :cond_0
    new-instance p1, Lfman/ge/smart_auth/SmartAuthPlugin$onGetCredentialRequest$2;

    invoke-direct {p1, p0}, Lfman/ge/smart_auth/SmartAuthPlugin$onGetCredentialRequest$2;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private final onHintRequest(ILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    const-string p1, "com.google.android.gms.credentials.Credential"

    .line 286
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/auth/api/credentials/Credential;

    if-eqz p1, :cond_0

    .line 288
    new-instance p2, Lfman/ge/smart_auth/SmartAuthPlugin$onHintRequest$1;

    invoke-direct {p2, p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin$onHintRequest$1;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;Lcom/google/android/gms/auth/api/credentials/Credential;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 293
    :cond_0
    new-instance p1, Lfman/ge/smart_auth/SmartAuthPlugin$onHintRequest$2;

    invoke-direct {p1, p0}, Lfman/ge/smart_auth/SmartAuthPlugin$onHintRequest$2;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private final onSaveCredentialRequest(I)V
    .locals 1

    .line 307
    new-instance v0, Lfman/ge/smart_auth/SmartAuthPlugin$onSaveCredentialRequest$1;

    invoke-direct {v0, p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin$onSaveCredentialRequest$1;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;I)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, v0}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private final onSmsConsentRequest(ILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    const-string p1, "com.google.android.gms.auth.api.phone.EXTRA_SMS_MESSAGE"

    .line 298
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 299
    new-instance p2, Lfman/ge/smart_auth/SmartAuthPlugin$onSmsConsentRequest$1;

    invoke-direct {p2, p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin$onSmsConsentRequest$1;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;Ljava/lang/String;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    .line 301
    :cond_0
    new-instance p1, Lfman/ge/smart_auth/SmartAuthPlugin$onSmsConsentRequest$2;

    invoke-direct {p1, p0}, Lfman/ge/smart_auth/SmartAuthPlugin$onSmsConsentRequest$2;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p1}, Lfman/ge/smart_auth/SmartAuthPlugin;->ignoreIllegalState(Lkotlin/jvm/functions/Function0;)V

    :goto_0
    return-void
.end method

.method private final removeSmsRetrieverListener()V
    .locals 1

    .line 373
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->smsReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 374
    check-cast v0, Landroid/content/BroadcastReceiver;

    invoke-direct {p0, v0}, Lfman/ge/smart_auth/SmartAuthPlugin;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 375
    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->smsReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;

    :cond_0
    return-void
.end method

.method private final removeSmsUserConsentListener()V
    .locals 1

    .line 380
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->consentReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 381
    check-cast v0, Landroid/content/BroadcastReceiver;

    invoke-direct {p0, v0}, Lfman/ge/smart_auth/SmartAuthPlugin;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 382
    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->consentReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;

    :cond_0
    return-void
.end method

.method private final requestHint(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 8

    .line 104
    iput-object p2, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->pendingResult:Lio/flutter/plugin/common/MethodChannel$Result;

    const-string p2, "showAddAccountButton"

    .line 105
    invoke-virtual {p1, p2}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    const-string v0, "showCancelButton"

    .line 106
    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    const-string v1, "isPhoneNumberIdentifierSupported"

    .line 108
    invoke-virtual {p1, v1}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    const-string v2, "isEmailAddressIdentifierSupported"

    .line 110
    invoke-virtual {p1, v2}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    const-string v3, "accountTypes"

    .line 111
    invoke-virtual {p1, v3}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "idTokenNonce"

    .line 112
    invoke-virtual {p1, v4}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "isIdTokenRequested"

    .line 113
    invoke-virtual {p1, v5}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    const-string v6, "serverClientId"

    .line 114
    invoke-virtual {p1, v6}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 116
    new-instance v6, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    invoke-direct {v6}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;-><init>()V

    .line 117
    new-instance v7, Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig$Builder;

    invoke-direct {v7}, Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig$Builder;-><init>()V

    if-eqz p2, :cond_0

    .line 119
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v7, p2}, Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig$Builder;->setShowAddAccountButton(Z)Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig$Builder;

    :cond_0
    if-eqz v0, :cond_1

    .line 121
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v7, p2}, Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig$Builder;->setShowCancelButton(Z)Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig$Builder;

    .line 123
    :cond_1
    invoke-virtual {v7}, Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig$Builder;->build()Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig;

    move-result-object p2

    invoke-virtual {v6, p2}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->setHintPickerConfig(Lcom/google/android/gms/auth/api/credentials/CredentialPickerConfig;)Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    if-eqz v1, :cond_2

    .line 126
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 125
    invoke-virtual {v6, p2}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->setPhoneNumberIdentifierSupported(Z)Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    :cond_2
    if-eqz v2, :cond_3

    .line 130
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 129
    invoke-virtual {v6, p2}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->setEmailAddressIdentifierSupported(Z)Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    :cond_3
    if-eqz v3, :cond_4

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object v3, p2, v0

    .line 133
    invoke-virtual {v6, p2}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->setAccountTypes([Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    :cond_4
    if-eqz v4, :cond_5

    .line 135
    invoke-virtual {v6, v4}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->setIdTokenNonce(Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    :cond_5
    if-eqz v5, :cond_6

    .line 137
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v6, p2}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->setIdTokenRequested(Z)Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    :cond_6
    if-eqz p1, :cond_7

    .line 139
    invoke-virtual {v6, p1}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->setServerClientId(Ljava/lang/String;)Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;

    .line 143
    :cond_7
    iget-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez p1, :cond_8

    const-string p1, "mContext"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_8
    invoke-static {p1}, Lcom/google/android/gms/auth/api/credentials/Credentials;->getClient(Landroid/content/Context;)Lcom/google/android/gms/auth/api/credentials/CredentialsClient;

    move-result-object p1

    invoke-virtual {v6}, Lcom/google/android/gms/auth/api/credentials/HintRequest$Builder;->build()Lcom/google/android/gms/auth/api/credentials/HintRequest;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/auth/api/credentials/CredentialsClient;->getHintPickerIntent(Lcom/google/android/gms/auth/api/credentials/HintRequest;)Landroid/app/PendingIntent;

    move-result-object p1

    const-string p2, "getClient(mContext).getH\u2026tent(hintRequest.build())"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_9

    .line 147
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v1

    const/16 v2, 0x2b5c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 146
    invoke-static/range {v0 .. v7}, Landroidx/core/app/ActivityCompat;->startIntentSenderForResult(Landroid/app/Activity;Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V

    :cond_9
    return-void
.end method

.method private final saveCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 2

    .line 154
    invoke-direct {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->maybeBuildCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)Lcom/google/android/gms/auth/api/credentials/Credential;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 156
    :cond_0
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez v0, :cond_1

    const-string v0, "mContext"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-static {v0}, Lcom/google/android/gms/auth/api/credentials/Credentials;->getClient(Landroid/content/Context;)Lcom/google/android/gms/auth/api/credentials/CredentialsClient;

    move-result-object v0

    const-string v1, "getClient(mContext)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v0, p1}, Lcom/google/android/gms/auth/api/credentials/CredentialsClient;->save(Lcom/google/android/gms/auth/api/credentials/Credential;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2, p0}, Lfman/ge/smart_auth/SmartAuthPlugin$$ExternalSyntheticLambda1;-><init>(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private static final saveCredential$lambda$0(Lio/flutter/plugin/common/MethodChannel$Result;Lfman/ge/smart_auth/SmartAuthPlugin;Lcom/google/android/gms/tasks/Task;)V
    .locals 2

    const-string v0, "$result"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "task"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 158
    invoke-virtual {p2}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 159
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void

    .line 162
    :cond_0
    invoke-virtual {p2}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p2

    .line 163
    instance-of v0, p2, Lcom/google/android/gms/common/api/ResolvableApiException;

    if-eqz v0, :cond_1

    move-object v0, p2

    check-cast v0, Lcom/google/android/gms/common/api/ResolvableApiException;

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/ResolvableApiException;->getStatusCode()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    iget-object v0, p1, Lfman/ge/smart_auth/SmartAuthPlugin;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 165
    :try_start_0
    iput-object p0, p1, Lfman/ge/smart_auth/SmartAuthPlugin;->pendingResult:Lio/flutter/plugin/common/MethodChannel$Result;

    .line 166
    check-cast p2, Lcom/google/android/gms/common/api/ResolvableApiException;

    const-string p1, "null cannot be cast to non-null type android.app.Activity"

    .line 167
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0x2b5e

    .line 166
    invoke-virtual {p2, v0, p1}, Lcom/google/android/gms/common/api/ResolvableApiException;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 171
    check-cast p1, Ljava/lang/Throwable;

    const-string p2, "Pinput/SmartAuth"

    const-string v0, "Failed to send resolution."

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    const/4 p1, 0x0

    .line 174
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    return-void
.end method

.method private final startSmsRetriever(Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 5

    .line 238
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->unregisterAllReceivers()V

    .line 239
    iput-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->pendingResult:Lio/flutter/plugin/common/MethodChannel$Result;

    .line 240
    new-instance p1, Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;

    invoke-direct {p1, p0}, Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;)V

    iput-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->smsReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;

    .line 241
    iget-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    const-string v0, "mContext"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    .line 242
    :cond_0
    iget-object v2, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->smsReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;

    check-cast v2, Landroid/content/BroadcastReceiver;

    .line 243
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "com.google.android.gms.auth.api.phone.SMS_RETRIEVED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v4, "com.google.android.gms.auth.api.phone.permission.SEND"

    .line 241
    invoke-virtual {p1, v2, v3, v4, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 247
    iget-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez p1, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, p1

    :goto_0
    invoke-static {v1}, Lcom/google/android/gms/auth/api/phone/SmsRetriever;->getClient(Landroid/content/Context;)Lcom/google/android/gms/auth/api/phone/SmsRetrieverClient;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/phone/SmsRetrieverClient;->startSmsRetriever()Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private final startSmsUserConsent(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 5

    .line 261
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->unregisterAllReceivers()V

    .line 262
    iput-object p2, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->pendingResult:Lio/flutter/plugin/common/MethodChannel$Result;

    .line 263
    new-instance p2, Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;

    invoke-direct {p2, p0}, Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;-><init>(Lfman/ge/smart_auth/SmartAuthPlugin;)V

    iput-object p2, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->consentReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;

    .line 264
    iget-object p2, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    const-string v0, "mContext"

    const/4 v1, 0x0

    if-nez p2, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v1

    .line 265
    :cond_0
    iget-object v2, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->consentReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;

    check-cast v2, Landroid/content/BroadcastReceiver;

    .line 266
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "com.google.android.gms.auth.api.phone.SMS_RETRIEVED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v4, "com.google.android.gms.auth.api.phone.permission.SEND"

    .line 264
    invoke-virtual {p2, v2, v3, v4, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 270
    iget-object p2, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez p2, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, p2

    :goto_0
    invoke-static {v1}, Lcom/google/android/gms/auth/api/phone/SmsRetriever;->getClient(Landroid/content/Context;)Lcom/google/android/gms/auth/api/phone/SmsRetrieverClient;

    move-result-object p2

    const-string v0, "senderPhoneNumber"

    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodCall;->argument(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/auth/api/phone/SmsRetrieverClient;->startSmsUserConsent(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method private final stopSmsRetriever(Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 1

    .line 251
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->smsReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$SmsBroadcastReceiver;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 252
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    goto :goto_0

    .line 254
    :cond_0
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->removeSmsRetrieverListener()V

    const/4 v0, 0x1

    .line 255
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private final stopSmsUserConsent(Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 1

    .line 275
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->consentReceiver:Lfman/ge/smart_auth/SmartAuthPlugin$ConsentBroadcastReceiver;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 276
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    goto :goto_0

    .line 278
    :cond_0
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->removeSmsUserConsentListener()V

    const/4 v0, 0x1

    .line 279
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/flutter/plugin/common/MethodChannel$Result;->success(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private final unregisterAllReceivers()V
    .locals 0

    .line 367
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->removeSmsRetrieverListener()V

    .line 368
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->removeSmsUserConsentListener()V

    return-void
.end method

.method private final unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 388
    :try_start_0
    iget-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    const-string v0, "mContext"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 390
    check-cast p1, Ljava/lang/Throwable;

    const-string v0, "Pinput/SmartAuth"

    const-string v1, "Unregistering receiver failed."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 91
    :pswitch_0
    invoke-direct {p0, p2, p3}, Lfman/ge/smart_auth/SmartAuthPlugin;->onGetCredentialRequest(ILandroid/content/Intent;)V

    goto :goto_0

    .line 90
    :pswitch_1
    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->onSaveCredentialRequest(I)V

    goto :goto_0

    .line 89
    :pswitch_2
    invoke-direct {p0, p2, p3}, Lfman/ge/smart_auth/SmartAuthPlugin;->onSmsConsentRequest(ILandroid/content/Intent;)V

    goto :goto_0

    .line 88
    :pswitch_3
    invoke-direct {p0, p2, p3}, Lfman/ge/smart_auth/SmartAuthPlugin;->onHintRequest(ILandroid/content/Intent;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x2b5c
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onAttachedToActivity(Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;)V
    .locals 1

    const-string v0, "binding"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-interface {p1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mActivity:Landroid/app/Activity;

    .line 65
    iput-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    .line 66
    move-object v0, p0

    check-cast v0, Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;

    invoke-interface {p1, v0}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->addActivityResultListener(Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;)V

    return-void
.end method

.method public onAttachedToEngine(Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;)V
    .locals 3

    const-string v0, "flutterPluginBinding"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v0, Lio/flutter/plugin/common/MethodChannel;

    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getBinaryMessenger()Lio/flutter/plugin/common/BinaryMessenger;

    move-result-object v1

    const-string v2, "fman.smart_auth"

    invoke-direct {v0, v1, v2}, Lio/flutter/plugin/common/MethodChannel;-><init>(Lio/flutter/plugin/common/BinaryMessenger;Ljava/lang/String;)V

    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mChannel:Lio/flutter/plugin/common/MethodChannel;

    .line 42
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "flutterPluginBinding.applicationContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mContext:Landroid/content/Context;

    .line 43
    iget-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mChannel:Lio/flutter/plugin/common/MethodChannel;

    if-eqz p1, :cond_0

    move-object v0, p0

    check-cast v0, Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;

    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodChannel;->setMethodCallHandler(Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;)V

    :cond_0
    return-void
.end method

.method public onDetachedFromActivity()V
    .locals 0

    .line 52
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->dispose()V

    return-void
.end method

.method public onDetachedFromActivityForConfigChanges()V
    .locals 0

    .line 54
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->dispose()V

    return-void
.end method

.method public onDetachedFromEngine(Lio/flutter/embedding/engine/plugins/FlutterPlugin$FlutterPluginBinding;)V
    .locals 1

    const-string v0, "binding"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-direct {p0}, Lfman/ge/smart_auth/SmartAuthPlugin;->dispose()V

    .line 48
    iget-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mChannel:Lio/flutter/plugin/common/MethodChannel;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Lio/flutter/plugin/common/MethodChannel;->setMethodCallHandler(Lio/flutter/plugin/common/MethodChannel$MethodCallHandler;)V

    .line 49
    :cond_0
    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mChannel:Lio/flutter/plugin/common/MethodChannel;

    return-void
.end method

.method public onMethodCall(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V
    .locals 2

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "result"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object v0, p1, Lio/flutter/plugin/common/MethodCall;->method:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "deleteCredential"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 78
    :cond_0
    invoke-direct {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->deleteCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "saveCredential"

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 77
    :cond_1
    invoke-direct {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->saveCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto/16 :goto_1

    :sswitch_2
    const-string v1, "requestHint"

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 76
    :cond_2
    invoke-direct {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->requestHint(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    :sswitch_3
    const-string p1, "stopSmsRetriever"

    .line 70
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    .line 74
    :cond_3
    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->stopSmsRetriever(Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    :sswitch_4
    const-string p1, "getAppSignature"

    .line 70
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 71
    :cond_4
    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->getSignature(Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    :sswitch_5
    const-string p1, "startSmsRetriever"

    .line 70
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    .line 72
    :cond_5
    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->startSmsRetriever(Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    :sswitch_6
    const-string v1, "startSmsUserConsent"

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    .line 73
    :cond_6
    invoke-direct {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->startSmsUserConsent(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    :sswitch_7
    const-string v1, "getCredential"

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    .line 79
    :cond_7
    invoke-direct {p0, p1, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->getCredential(Lio/flutter/plugin/common/MethodCall;Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    :sswitch_8
    const-string p1, "stopSmsUserConsent"

    .line 70
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_0

    .line 75
    :cond_8
    invoke-direct {p0, p2}, Lfman/ge/smart_auth/SmartAuthPlugin;->stopSmsUserConsent(Lio/flutter/plugin/common/MethodChannel$Result;)V

    goto :goto_1

    .line 80
    :cond_9
    :goto_0
    invoke-interface {p2}, Lio/flutter/plugin/common/MethodChannel$Result;->notImplemented()V

    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x3f9f6ca8 -> :sswitch_8
        -0x3a7b5fb3 -> :sswitch_7
        -0x7fbd848 -> :sswitch_6
        0x238b3df -> :sswitch_5
        0x6e1a60d -> :sswitch_4
        0x2ffb877f -> :sswitch_3
        0x448765b6 -> :sswitch_2
        0x6e798db4 -> :sswitch_1
        0x7c9d7062 -> :sswitch_0
    .end sparse-switch
.end method

.method public onReattachedToActivityForConfigChanges(Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;)V
    .locals 1

    const-string v0, "binding"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-interface {p1}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mActivity:Landroid/app/Activity;

    .line 59
    iput-object p1, p0, Lfman/ge/smart_auth/SmartAuthPlugin;->mBinding:Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;

    .line 60
    move-object v0, p0

    check-cast v0, Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;

    invoke-interface {p1, v0}, Lio/flutter/embedding/engine/plugins/activity/ActivityPluginBinding;->addActivityResultListener(Lio/flutter/plugin/common/PluginRegistry$ActivityResultListener;)V

    return-void
.end method
