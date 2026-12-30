Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3DA606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 15:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Sc2wt6h9;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UWH3Ev+E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 824DE80B1B;
	Wed, 30 Dec 2026 15:29:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Jikzs1NehFX; Wed, 30 Dec 2026 15:29:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C3C7380A78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798644568;
	b=Zxg0BJCAmjNuuNiwdZZ5adq7mOAf0h1mLeVigwaOmclUSXpqd4XYLiueMBuPhpVwqisx
	 rZi8uEsw9j7aRh5cAzKJ/z8Zln7pFvEEKIZyo1p8gRRj3F42f19ZfULA/r5wM3OD6AmHx
	 AghkxJs3pfdulMVRTyKEN/Nw5e4WYpKKHwyTnasQ49zBsFUGTzKbes/puXiD/HP35Hyty
	 asG/9P6SBa3ObY/X4QveHc2kFn/6kehlLLhPYWkxKvKahOgRbrYNiE9/KpzIZAaUFfrKS
	 3d/LcS0lejSlNLUblMiBkeK/GQZpfE3nC9+pkKUKLfWjVHcK14tDZSQXR3Apa+rIOOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798644568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9W4Mp8xHQ6IIGWxUr4VngUP2s9wvZ97XDwIhqT8wnB4=;
	b=nG9hbGYGTkUYjkxRRWjlK5ga6l0WHU5l3eoLCAN7D+CVsWLwTjrNnQCu7NgFtjiSjRG8
	 kxQAJHZu5lUywhIEn5OnmU+PE/ssbY235l8hO8YK/GwII+9AwxG1tAh730YK96v4+u4qJ
	 1noPPCgMZKwVtKxQqYrMwun7FCo4ay5HDE2uMumGuC1y6YURS4c6GDWklsidZ2IoKnqoS
	 JlBqMLr8wucw4eew4fhwCXXpls8IMCBVqhjLJjMFNlB530Ko0n5I2zT/H75SVHlEjbLSf
	 AZ87+e1pkzN+PbdpBCUchZyfmtTGCXJg+Dmb80wWawJYYg4OCZvHSk7HKrGTwRjIdgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798644568;
	bh=9W4Mp8xHQ6IIGWxUr4VngUP2s9wvZ97XDwIhqT8wnB4=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sc2wt6h9ytQWEn12TIWdkZ48IVs7w33YLianoETabS7n4X6pxN/ntGrD5vSIQHMPA
	 yxD0RbC6QuHIHLrn+DUQtQdpuaQB+ZnYHqXeImmvQlt2JbHtgjtF6WD72afufVVt+a
	 rlOvEJssWOYAm/SiT7nrazwbqGzvbSaZSKrZpPqm5ZgXlTngXNiKJOFGujE8xi00+G
	 BNLIKbRaUSeLZ96+6fWW2qzDNk44B68zOG+3+Gnz3gxZ2A/aOOY89b8+RXkHMUSdPq
	 E/naVFt7bGzcj8Gqc/5i/X5NQQbjEKfaBPLelOAQuu2N5UxGjB/heAfdEXw6g4zdnz
	 DRDBzIuRSLGxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3C7380A78;
	Wed, 30 Dec 2026 15:29:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C502D7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5D75D40135
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xlhRVU_1gzyy for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 08:16:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D2C9E4009C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::545"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::545; helo=mail-pg1-x545.google.com;
 envelope-from=38r00awqkd6exzfthpphmf.dpnjoufm-xjsfe-mbomjtut.ptvptm.psh@flex--wyes.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=UWH3Ev+E
Received: from mail-pg1-x545.google.com (mail-pg1-x545.google.com
 [IPv6:2607:f8b0:4864:20::545])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D2C9E4009C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:51 +0000 (UTC)
Received: by mail-pg1-x545.google.com with SMTP id
 41be03b00d2f7-cd5ca3840c5so8028763a12.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798618611; x=1799223411; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9W4Mp8xHQ6IIGWxUr4VngUP2s9wvZ97XDwIhqT8wnB4=;
 b=UWH3Ev+EnL2nZtfI7QlWPMfx/CAv/psn4XUeJfQC6nn8xvzZEXN+C35jTTQ4jWJMfc
 gSJ2vlVCkzeCLr+/IeuBHwSWu0lKC7E+s7FUifLGlS8jauYhq5QrxwLoDClfvNXyvBmQ
 5A5bXcU+GSDXJbQVxygZKQo+4UhgQSZiMBB/4sSgUJLmxOIw3P9qf3Vpm5VegvFtARMa
 XF9+K36w2610Od5PF25X0lEsjKTElazTfILZsfTYYRCf4vvjBucqLjG1Of6ITRHU0WEd
 cCvfUq85FoyE9XtP1ZuPmhKIjP8H4oz1i7Sgqucwgu+BdSP32H3r3LJ82R3R5wGdGmC7
 jW4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798618611; x=1799223411;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9W4Mp8xHQ6IIGWxUr4VngUP2s9wvZ97XDwIhqT8wnB4=;
 b=tGsaD0dJgdLU47bnE6tcMXpGClsvP25WTiD5wyDUnma0zsA4RMR3U04/j1t2CdKq3C
 zaeAd19z/1uP/duCAhXwX5Da1BiTUdyzz8Az79PeUtEt2kuhufSJ2oKwjfWAvOg0y/Oh
 +BHxK/mSp88uVP8UgUNcwPHXtboTxuOtSPre7qHyQIDcnUhAE+13BuTx/sNM0oDeCO0B
 T+TG8ZKyTwbDWZnf7vB86HI5YlRT4CZRyD+QaGFKssucu/JEL/lr1KbCIh44M4mldOd9
 GlcqJsAg6dfyEH3zePH2SAE3pj/DLjFy0DNuszPBIe/GS9wYOQkhs2vRUnrlanusgq8C
 8Wsw==
X-Forwarded-Encrypted: i=1;
 AL+hErG3hCnooshQtomCXbgc5bfCbBYf4+cmt3MHqc6bnqjMGmaYJcTstb4qf41BXwnvN7veslpfhkmM5I8OxUTkw/M=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFVFQVy4Pik3pQ3xG1AlkT09ie4YNeK/3PNUoKJ0GJ/aCE568aF
 g/Jt2NCggs9ECLGAo4SLxMCEdvPNroepUDyhtY5RFS+6FYuJLwimU983o29nvhuJBz+24f7UoA=
 =
X-Received: from pgin31-n1.prod.google.com
 ([2002:a05:6a02:879f:10b0:ce4:1fa9:7391])
 (user=wyes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:c902:b0:42e:1cc0:4542
 with SMTP id adf61e73a8af0-430e01b4f4cmr24419569637.53.1798618610446; Wed, 30
 Dec 2026 00:16:50 -0800 (PST)
Date: Wed, 30 Dec 2026 13:46:12 +0530
In-Reply-To: <20261230081613.661621-1-wyes@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230081613.661621-1-wyes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230081613.661621-2-wyes@google.com>
Subject: [PATCH net 1/2] idpf: serialize RDMA vport aux device unplug with MTU
 events
From: Wyes Karny <wyes@google.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 intel-wired-lan@lists.osuosl.org, jacob.e.keller@intel.com, 
 tatyana.e.nikolova@intel.com, jmoroni@google.com
Cc: netdev@vger.kernel.org, emil.s.tantilov@intel.com, 
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, joshua.a.hay@intel.com, 
 madhu.chittim@intel.com, brianvv@google.com, praan@google.com, 
 Wyes Karny <wyes@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 30 Dec 2026 15:29:26 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the RDMA core auxiliary driver is removed, it calls
idpf_idc_vport_dev_ctrl(cdev_info, false), which unplugs and frees the
RDMA vport auxiliary devices and then clears vdev_info->adev.
vport->vdev_info itself is kept so that the vport auxiliary device can
be plugged again when the core driver comes back.

idpf_idc_vdev_mtu_event() shares no lock with that path. It only checks
vdev_info, calls device_lock(&vdev_info->adev->dev), and reloads
vdev_info->adev for device_unlock(). As a result, an MTU change:

 - after the RDMA core driver has been unbound dereferences a NULL adev,
 - racing with the unbind can lock an adev that has just been freed,
 - that sees adev become NULL after device_lock() jumps to the unlock
   label and dereferences NULL in device_unlock().

idpf_plug_vport_aux_dev() also publishes vdev_info->adev before the
auxiliary device is initialized and added.

Add adapter->vdev_lock, similar to adev_mutex in ice. Publish
vport->vdev_info and vdev_info->adev under it only after the auxiliary
device has been added, and clear them under it before the device is
unplugged. The unplug itself runs outside the lock, so the RDMA driver's
remove callback never runs under it. idpf_idc_vdev_mtu_event() holds the
lock while it delivers the event, and locks and unlocks a single cached
adev.

Because the vport auxiliary device is now published only after it has
been added, an MTU change while the RDMA driver probes it finds no device
to notify. Publishing it before auxiliary_device_add() is not an option:
the probe takes rtnl_lock (ib_register_device() ->
rdma_roce_rescan_device()) under device_lock(), and the MTU path waits
on device_lock() with rtnl_lock held. Instead, send
IIDC_RDMA_EVENT_AFTER_MTU_CHANGE once the device is published. irdma
ignores it if its MTU is already current.

The NULL dereference was found by code inspection and reproduced on a
v6.18-based kernel by unbinding the RDMA core driver from the PF and
then changing the MTU of the netdev backing the RDMA vport:

  echo idpf.8086.rdma.core.1 > /sys/bus/auxiliary/drivers/irdma.core/unbind
  ip link set dev <netdev> mtu 9000

  BUG: kernel NULL pointer dereference, address: 0000000000000098
  RIP: 0010:mutex_lock+0x13/0x20
  Call Trace:
   idpf_idc_vdev_mtu_event+0x49/0xb0
   idpf_change_mtu+0x3f/0xb0
   netif_set_mtu_ext+0x18a/0x280
   do_setlink+0x306/0x1000

With this change, the same sequence completes and re-binding irdma.core
plugs the vport auxiliary device again. The change was also tested on
that kernel with lockdep enabled, by repeatedly unbinding and re-binding
the RDMA core driver while changing the MTU in a loop. No lockdep
reports were seen, and irdma picked up an MTU change made while it was
probing. The races beyond the sequential case were reported by the
Sashiko AI review tool.

Fixes: ed6e1c8796a4 ("idpf: implement IDC vport aux driver MTU change handler")
Signed-off-by: Wyes Karny <wyes@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h      |  8 +-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  | 92 +++++++++++++++------
 drivers/net/ethernet/intel/idpf/idpf_lib.c  |  6 +-
 drivers/net/ethernet/intel/idpf/idpf_main.c |  2 +
 4 files changed, 77 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index c2631ac35a8b..0efd3b2e7a06 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -686,6 +686,9 @@ struct idpf_edt_caps_ilog2 {
  * @vector_lock: Lock to protect vector distribution
  * @queue_lock: Lock to protect queue distribution
  * @vc_buf_lock: Lock to protect virtchnl buffer
+ * @vdev_lock: Lock to protect the vports' RDMA auxiliary devices
+ *	       (vport->vdev_info and vdev_info->adev) against concurrent
+ *	       plug/unplug and event delivery
  * @ptp: Storage for PTP-related data
  */
 struct idpf_adapter {
@@ -752,6 +755,7 @@ struct idpf_adapter {
 	struct mutex vector_lock;
 	struct mutex queue_lock;
 	struct mutex vc_buf_lock;
+	struct mutex vdev_lock;
 
 	struct idpf_ptp *ptp;
 };
@@ -1024,9 +1028,9 @@ int idpf_idc_init(struct idpf_adapter *adapter);
 int idpf_idc_init_aux_core_dev(struct idpf_adapter *adapter,
 			       enum iidc_function_type ftype);
 void idpf_idc_deinit_core_aux_device(struct idpf_adapter *adapter);
-void idpf_idc_deinit_vport_aux_device(struct iidc_rdma_vport_dev_info *vdev_info);
+void idpf_idc_deinit_vport_aux_device(struct idpf_vport *vport);
 void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info);
-void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
+void idpf_idc_vdev_mtu_event(struct idpf_vport *vport,
 			     enum iidc_rdma_event_type event_type);
 
 int idpf_add_del_fsteer_filters(struct idpf_adapter *adapter,
diff --git a/drivers/net/ethernet/intel/idpf/idpf_idc.c b/drivers/net/ethernet/intel/idpf/idpf_idc.c
index b6cd1c25ae5d..9171cd168f6c 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_idc.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_idc.c
@@ -58,6 +58,7 @@ static int idpf_plug_vport_aux_dev(struct iidc_rdma_core_dev_info *cdev_info,
 	struct iidc_rdma_vport_auxiliary_dev *iadev;
 	char name[IDPF_IDC_MAX_ADEV_NAME_LEN];
 	struct auxiliary_device *adev;
+	struct idpf_adapter *adapter;
 	int ret;
 
 	iadev = kzalloc_obj(*iadev);
@@ -65,7 +66,6 @@ static int idpf_plug_vport_aux_dev(struct iidc_rdma_core_dev_info *cdev_info,
 		return -ENOMEM;
 
 	adev = &iadev->adev;
-	vdev_info->adev = &iadev->adev;
 	iadev->vdev_info = vdev_info;
 
 	ret = ida_alloc(&idpf_idc_ida, GFP_KERNEL);
@@ -87,17 +87,20 @@ static int idpf_plug_vport_aux_dev(struct iidc_rdma_core_dev_info *cdev_info,
 	if (ret)
 		goto err_aux_dev_add;
 
+	adapter = pci_get_drvdata(cdev_info->pdev);
+	mutex_lock(&adapter->vdev_lock);
+	vdev_info->adev = adev;
+	mutex_unlock(&adapter->vdev_lock);
+
 	return 0;
 
 err_aux_dev_add:
 	ida_free(&idpf_idc_ida, adev->id);
-	vdev_info->adev = NULL;
 	auxiliary_device_uninit(adev);
 	return ret;
 err_aux_dev_init:
 	ida_free(&idpf_idc_ida, adev->id);
 err_ida_alloc:
-	vdev_info->adev = NULL;
 	kfree(iadev);
 
 	return ret;
@@ -123,56 +126,66 @@ static int idpf_idc_init_aux_vport_dev(struct idpf_vport *vport)
 	if (!(le16_to_cpu(vport_msg->vport_flags) & VIRTCHNL2_VPORT_ENABLE_RDMA))
 		return 0;
 
-	vport->vdev_info = kzalloc_obj(*vdev_info);
-	if (!vport->vdev_info)
+	vdev_info = kzalloc_obj(*vdev_info);
+	if (!vdev_info)
 		return -ENOMEM;
 
 	cdev_info = vport->adapter->cdev_info;
 
-	vdev_info = vport->vdev_info;
 	vdev_info->vport_id = vport->vport_id;
 	vdev_info->netdev = vport->netdev;
 	vdev_info->core_adev = cdev_info->adev;
 
 	err = idpf_plug_vport_aux_dev(cdev_info, vdev_info);
 	if (err) {
-		vport->vdev_info = NULL;
 		kfree(vdev_info);
 		return err;
 	}
 
+	mutex_lock(&adapter->vdev_lock);
+	vport->vdev_info = vdev_info;
+	mutex_unlock(&adapter->vdev_lock);
+
 	return 0;
 }
 
 /**
  * idpf_idc_vdev_mtu_event - Function to handle IDC vport mtu change events
- * @vdev_info: IDC vport device info pointer
+ * @vport: virtual port data struct
  * @event_type: type of event to pass to handler
  */
-void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
+void idpf_idc_vdev_mtu_event(struct idpf_vport *vport,
 			     enum iidc_rdma_event_type event_type)
 {
 	struct iidc_rdma_vport_auxiliary_drv *iadrv;
+	struct idpf_adapter *adapter = vport->adapter;
+	struct iidc_rdma_vport_dev_info *vdev_info;
 	struct iidc_rdma_event event = { };
 	struct auxiliary_device *adev;
 
-	if (!vdev_info)
-		/* RDMA is not enabled */
-		return;
-
 	set_bit(event_type, event.type);
 
-	device_lock(&vdev_info->adev->dev);
-	adev = vdev_info->adev;
-	if (!adev || !adev->dev.driver)
+	/* vdev_lock keeps the vport auxiliary device from being unplugged
+	 * and freed while the event is delivered.
+	 */
+	mutex_lock(&adapter->vdev_lock);
+	vdev_info = vport->vdev_info;
+	/* RDMA is not enabled, or the vport auxiliary device is unplugged */
+	if (!vdev_info || !vdev_info->adev)
 		goto unlock;
-	iadrv = container_of(adev->dev.driver,
-			     struct iidc_rdma_vport_auxiliary_drv,
-			     adrv.driver);
-	if (iadrv->event_handler)
-		iadrv->event_handler(vdev_info, &event);
+
+	adev = vdev_info->adev;
+	device_lock(&adev->dev);
+	if (adev->dev.driver) {
+		iadrv = container_of(adev->dev.driver,
+				     struct iidc_rdma_vport_auxiliary_drv,
+				     adrv.driver);
+		if (iadrv->event_handler)
+			iadrv->event_handler(vdev_info, &event);
+	}
+	device_unlock(&adev->dev);
 unlock:
-	device_unlock(&vdev_info->adev->dev);
+	mutex_unlock(&adapter->vdev_lock);
 }
 
 /**
@@ -312,6 +325,15 @@ static int idpf_idc_vport_dev_up(struct idpf_adapter *adapter)
 		else
 			err = idpf_plug_vport_aux_dev(vport->adapter->cdev_info,
 						      vport->vdev_info);
+
+		/* The vport auxiliary device is published only after it has
+		 * been added, so an MTU change during the RDMA driver's probe
+		 * found no device to notify. Let the RDMA driver resync its
+		 * MTU now; it ignores the event if its MTU is already current.
+		 */
+		if (!err)
+			idpf_idc_vdev_mtu_event(vport,
+						IIDC_RDMA_EVENT_AFTER_MTU_CHANGE);
 	}
 
 	return err;
@@ -327,12 +349,17 @@ static void idpf_idc_vport_dev_down(struct idpf_adapter *adapter)
 
 	for (i = 0; i < adapter->num_alloc_vports; i++) {
 		struct idpf_vport *vport = adapter->vports[i];
+		struct auxiliary_device *adev;
 
 		if (!vport || !vport->vdev_info)
 			continue;
 
-		idpf_unplug_aux_dev(vport->vdev_info->adev);
+		mutex_lock(&adapter->vdev_lock);
+		adev = vport->vdev_info->adev;
 		vport->vdev_info->adev = NULL;
+		mutex_unlock(&adapter->vdev_lock);
+
+		idpf_unplug_aux_dev(adev);
 	}
 }
 
@@ -509,14 +536,27 @@ void idpf_idc_deinit_core_aux_device(struct idpf_adapter *adapter)
 
 /**
  * idpf_idc_deinit_vport_aux_device - de-initialize Auxiliary Device(s)
- * @vdev_info: IDC vport device info pointer
+ * @vport: virtual port data struct
  */
-void idpf_idc_deinit_vport_aux_device(struct iidc_rdma_vport_dev_info *vdev_info)
+void idpf_idc_deinit_vport_aux_device(struct idpf_vport *vport)
 {
+	struct idpf_adapter *adapter = vport->adapter;
+	struct iidc_rdma_vport_dev_info *vdev_info;
+	struct auxiliary_device *adev = NULL;
+
+	mutex_lock(&adapter->vdev_lock);
+	vdev_info = vport->vdev_info;
+	vport->vdev_info = NULL;
+	if (vdev_info) {
+		adev = vdev_info->adev;
+		vdev_info->adev = NULL;
+	}
+	mutex_unlock(&adapter->vdev_lock);
+
 	if (!vdev_info)
 		return;
 
-	idpf_unplug_aux_dev(vdev_info->adev);
+	idpf_unplug_aux_dev(adev);
 
 	kfree(vdev_info);
 }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index bf59d63bb7ec..0e9b63bc9fc9 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1146,7 +1146,7 @@ static void idpf_vport_dealloc(struct idpf_vport *vport)
 	struct idpf_adapter *adapter = vport->adapter;
 	unsigned int i = vport->idx;
 
-	idpf_idc_deinit_vport_aux_device(vport->vdev_info);
+	idpf_idc_deinit_vport_aux_device(vport);
 
 	idpf_deinit_mac_addr(vport);
 
@@ -2080,7 +2080,7 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
 		idpf_vport_calc_num_q_desc(new_vport, new_rsrc);
 		break;
 	case IDPF_SR_MTU_CHANGE:
-		idpf_idc_vdev_mtu_event(vport->vdev_info,
+		idpf_idc_vdev_mtu_event(vport,
 					IIDC_RDMA_EVENT_BEFORE_MTU_CHANGE);
 		break;
 	case IDPF_SR_RSC_CHANGE:
@@ -2148,7 +2148,7 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
 	kfree(new_vport);
 
 	if (reset_cause == IDPF_SR_MTU_CHANGE)
-		idpf_idc_vdev_mtu_event(vport->vdev_info,
+		idpf_idc_vdev_mtu_event(vport,
 					IIDC_RDMA_EVENT_AFTER_MTU_CHANGE);
 
 	return err;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..092a5ccbfa73 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -180,6 +180,7 @@ static void idpf_remove(struct pci_dev *pdev)
 	mutex_destroy(&adapter->vector_lock);
 	mutex_destroy(&adapter->queue_lock);
 	mutex_destroy(&adapter->vc_buf_lock);
+	mutex_destroy(&adapter->vdev_lock);
 
 	idpf_decfg_device(adapter);
 	pci_set_drvdata(pdev, NULL);
@@ -349,6 +350,7 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	mutex_init(&adapter->vector_lock);
 	mutex_init(&adapter->queue_lock);
 	mutex_init(&adapter->vc_buf_lock);
+	mutex_init(&adapter->vdev_lock);
 
 	INIT_DELAYED_WORK(&adapter->init_task, idpf_init_task);
 	INIT_DELAYED_WORK(&adapter->serv_task, idpf_service_task);
-- 
2.98.0.rc2.307.g244b56dba8-goog

