.class Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;
.super Ljava/lang/Object;
.source "FilePickerDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->onActivityResult(IILandroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

.field final synthetic val$data:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    iput-object p2, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 89
    iget-object v0, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    const-string v1, "Unknown activity error, please fill an issue."

    const-string v2, "unknown_activity"

    if-eqz v0, :cond_c

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 92
    iget-object v3, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    const-string v4, " - URI: "

    const-string v5, "[MultiFilePick] File #"

    const/4 v6, 0x0

    const-string v7, "FilePickerDelegate"

    if-eqz v3, :cond_2

    .line 93
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    :goto_0
    if-ge v6, v1, :cond_1

    .line 96
    iget-object v2, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 97
    iget-object v3, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v3}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$000(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Landroid/app/Activity;

    move-result-object v3

    iget-object v8, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v8}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$100(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Z

    move-result v8

    invoke-static {v3, v2, v8}, Lcom/mr/flutter/plugin/filepicker/FileUtils;->openFileStream(Landroid/content/Context;Landroid/net/Uri;Z)Lcom/mr/flutter/plugin/filepicker/FileInfo;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 100
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 106
    :cond_1
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v1, v0}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$200(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 107
    :cond_2
    iget-object v3, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    const-string v8, "unknown_path"

    if-eqz v3, :cond_7

    .line 108
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 110
    iget-object v2, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v2}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$300(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "dir"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v2, v3, :cond_4

    .line 111
    invoke-static {v1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[SingleFilePick] File URI:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v1}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$000(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mr/flutter/plugin/filepicker/FileUtils;->getFullPathFromTreeUri(Landroid/net/Uri;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 117
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v1, v0}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$200(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/Object;)V

    goto :goto_1

    .line 119
    :cond_3
    iget-object v0, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    const-string v1, "Failed to retrieve directory path."

    invoke-static {v0, v8, v1}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$400(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void

    .line 124
    :cond_4
    iget-object v2, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v2}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$000(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v3}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$100(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Z

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/mr/flutter/plugin/filepicker/FileUtils;->openFileStream(Landroid/content/Context;Landroid/net/Uri;Z)Lcom/mr/flutter/plugin/filepicker/FileInfo;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 127
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "File path:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v1, v0}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$200(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 134
    :cond_6
    iget-object v0, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    const-string v1, "Failed to retrieve path."

    invoke-static {v0, v8, v1}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$400(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 137
    :cond_7
    iget-object v3, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 138
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->val$data:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 139
    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    const-string v3, "selectedItems"

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 140
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 143
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Parcelable;

    .line 144
    instance-of v3, v2, Landroid/net/Uri;

    if-eqz v3, :cond_8

    .line 145
    check-cast v2, Landroid/net/Uri;

    .line 146
    iget-object v3, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v3}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$000(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Landroid/app/Activity;

    move-result-object v3

    iget-object v8, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v8}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$100(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;)Z

    move-result v8

    invoke-static {v3, v2, v8}, Lcom/mr/flutter/plugin/filepicker/FileUtils;->openFileStream(Landroid/content/Context;Landroid/net/Uri;Z)Lcom/mr/flutter/plugin/filepicker/FileInfo;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 149
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 156
    :cond_9
    iget-object v1, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v1, v0}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$200(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/Object;)V

    goto :goto_3

    .line 158
    :cond_a
    iget-object v0, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    const-string v1, "Failed to retrieve path from bundle."

    invoke-static {v0, v8, v1}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$400(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 161
    :cond_b
    iget-object v0, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v0, v2, v1}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$400(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 164
    :cond_c
    iget-object v0, p0, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate$2;->this$0:Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;

    invoke-static {v0, v2, v1}, Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;->access$400(Lcom/mr/flutter/plugin/filepicker/FilePickerDelegate;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method
