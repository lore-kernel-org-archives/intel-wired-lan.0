Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672A9606A32D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 23:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nrj6dUjw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PhQfEWsk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E39F405BA;
	Mon, 14 Dec 2026 23:42:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3TUlzKWvHhD7; Mon, 14 Dec 2026 23:42:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 715C1405BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797291735;
	b=pPTzsq/dts62wSZi/0TqPhcM6x8jjmIdiJP6uZz8H8wUq5byQ5kX5h7xxXhM7QzplyU+
	 l+RZEIJ3dke6OyoKp1/HK74nPBUOmnyfORxw4ExQEUrxqLrmCEC0OY0WnsdG9UcpQubvE
	 SDvjfZIkwWJvuJtXOnXCS5ombAP+vID1ZqRVeVZNGdW4q7VrAICTUMM7xdGw/ATC7JJtl
	 DVQrHmhs3k7jemjOLOKzlBZArNY4X4TxV8BYvPbYitoqWcKerJCHxrKvFc/BodyB1KINp
	 ql1BW2hX90zCXXDqMHzY3sspi4eW0g5OySXxUz+AE5FYK/lF3CcBJyZs01g8+fardvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1EVzmH5GwVlXfDzSZYDp8mbJe1RqwjafzsUaifKCVDY=;
	b=OuTcwJSNhuhzOrzn/DU7qbihiNW2uY8TkmXGc0nddfQjHyS6sOzq0z5YXFW99rNHJITP
	 vbYXC7SAF1fCjZKSjLSvFVjHd30+Ma4xco8bJcLVL4CV9h263FuS/JfQYJn63R6HFPE7i
	 hDK037G3qc0qFDsVPeK4eFnPyg6P3XVLm4cSjxys09dRxGvkdWIjepqF5GqBZUeVodRLB
	 nOMjlIrABhbHDHMvrp6MYPo2U5JGam4Led1zRBw3+V4MXOjUR4PuskwsDu+MrRZOP+qgL
	 xaGwFTDwQKamGA1gIH0iyFqLflCYpm4S0u4qJ9msXdbGMi6+NHx/uTZGSKP4E8G3Haw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797291735;
	bh=1EVzmH5GwVlXfDzSZYDp8mbJe1RqwjafzsUaifKCVDY=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nrj6dUjw5hrhyVGE7QPM3IcrMwAIdHSRPG+cwYXSgF+grTuc/bRUHlt4DBhxme6dr
	 BBaiZaXlqdfgUmaVK1PpsJCaEB5oXvCMEk6R7rATh8aYbgY0LzL8voLYxA4Lqo0IK+
	 64chPmGYUNKPOuBbpALNQCWPucY8wxjcuBTVZnwJqyVYHLcQH2VNV4JZ1GFSIdlA26
	 lVMXZB65AS0+2exAGv4yyi1GQveHgcIPY/MjTwS93upSrwdF5hAjahFFbGaCL6q9Jy
	 yjPYEi2CxJHz5Qvrd1FPH352dtPkHiwrDOCJKd9CH54+GrAKJSloFq44I7W3qkzmhQ
	 UmhSpVA++idZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 715C1405BB;
	Mon, 14 Dec 2026 23:42:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 47A39D7
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 44A53400E9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HxBypruHolgR for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 23:42:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 58F4A40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=30n4gawckd7eadfifezxffxcv.tfdzekvc-nzivu-creczjkj.fjlfjc.fix@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=PhQfEWsk
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 58F4A40068
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:42:12 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-94c91069873so40859085a.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 15:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797291731; x=1797896531; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1EVzmH5GwVlXfDzSZYDp8mbJe1RqwjafzsUaifKCVDY=;
 b=PhQfEWskLTyBTqNAo5AR/HKVr0UP/HlzKpb+F+op/rMuFt/KVicnknqBQuwbaNzQaD
 7+9FXUe3Dpu2pvQRB38evTT6BPxlhlKNKpG4QCyZXEbWTRoPUEa0Gqm8ViXz5gej1uce
 PfMo1YL6LvkYk+QcpWfquvr+n5jO32HBmsS94ZdfM3i94vupPXRbYHhWePvO7xFz0kEu
 SYz+h5V122a/EndB0XC3lFgJYMkm6ZGat1vn6H7eh/+iOptJl2fn+5bL/YmDYwQ/yPTg
 LoMfVX8J/MhtUO0Bb/b6G33nmnG4dk0K9QdH+JLHCIrEJM/lyYXj1CbwUnYet9hJ1JBc
 ddEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797291731; x=1797896531;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1EVzmH5GwVlXfDzSZYDp8mbJe1RqwjafzsUaifKCVDY=;
 b=jW/DTzQDzuBVsi4MzjPVwqlBl5RH1Qeftf3M39RMZKZI8muvuFjkHqVIt1NY+V1Sv8
 cbnTsrLtlzivLm6rPxpBOuGtiSZF87DkvcGQDMFJnOY2OSnhWH/XdXlmFpDaxNvMq0kW
 lJkGFLgCYKEoIKjP/00F2ZXg0BpeTVjyT4Rbz+HsoC6JK8xQPed73YFg4xwgch84tBMT
 JoMU0lVHzid8rhIDDXI17NmdUoUBqPGL8uQYu8sulD6yWINs7cMJFremoMt4rMm0LLOs
 cIB7qQmG0fDz8BtxZ1QzZSXr7c7APvohYQmISEEH/a9dcjzGVj55zu4ogjcaku/Wa5hQ
 LeBg==
X-Gm-Message-State: APuU4Z9dnQQf9NcZdvb+oKei8bd6XM7ckFAlM0w+1+UXDwB7g76lyWzD
 kwEdrvzBKyyDVC6FVxsFyem7+LMFAr1PLchU1+V7WCiTbfpKoM62+C4KuPcmHWY5Ay2wqH9at/W
 X4+2d/XyB5fwAtHIc50kxuc0RNrJDdRMywLNPyIQShgpeCGO1FdXrqVRYvgbYPJ/Y6mStAu4oYL
 4YtFzf3Ewu+3uOxm6D6ZDIUdmsMZ20h5DUBVeovhd7Ef56pY9Ei72mR3s=
X-Received: from qkil17.prod.google.com ([2002:a05:620a:c11:b0:93c:be6b:b210])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2310:20b0:94c:a0c9:4d94
 with SMTP id af79cd13be357-94cae6e9bbbmr53088585a.1.1797291730850; Mon, 14
 Dec 2026 15:42:10 -0800 (PST)
Date: Mon, 14 Dec 2026 23:42:02 +0000
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234204.3449583-2-jmoroni@google.com>
Subject: [PATCH iwl-net v3 1/3] idpf: reset the device before removing the
 RDMA aux devices
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
 joshua.a.hay@intel.com, madhu.chittim@intel.com, brianvv@google.com, 
 Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a driver-initiated reset (for example, an IRDMA CQP timeout),
the IDPF driver removes the RDMA aux device before it actually
triggers the HW reset. However, by this point, the IRDMA driver's
reset state has already been latched, which causes all CQP commands
to be dropped. As a result, the destroy calls made during RDMA device
removal free their memory without telling the hardware, which is still
running. This can lead to DMA-after-free.

Fix this by triggering the reset and waiting for it to complete, then
notifying IRDMA with a new "AFTER_RESET" event before the core is
deinitialized, which is where the RDMA aux devices are removed.

idpf_vc_core_deinit() used to release PTP before the reset was
triggered. It now runs after the reset, so call idpf_ptp_release()
before triggering the reset. Otherwise the PTP clock and its aux worker
would keep running across the reset, and indefinitely if the reset
times out.

This relies on "idpf: wait for the reset completed state in
idpf_check_reset_complete()" so that idpf_check_reset_complete() does
not return before the hardware reset has actually completed.

If the device never reports a completed reset, the reset task now gives
up before the core is deinitialized, so the core and the RDMA aux
devices are left in place and no "AFTER_RESET" event is sent. They are
intentionally left in place since the HW has not been confirmed to
be in reset, so removing them would potentially release memory that
may still be in use. IDPF_HR_FUNC_RESET stays set in that case, so
the driver keeps treating a reset as in progress.

Also send a new "WARN_REMOVE" event during removal/shutdown so that
irdma doesn't wait for an "AFTER_RESET" that can never come.

As before, idpf_idc_issue_reset_event() takes device_lock() to keep
adev->dev.driver valid, so a concurrent manual unbind of irdma during
a reset blocks AFTER_RESET and falls back to irdma's bounded wait
timeout.

Tested on an idpf VF (GEN3 HW) together with the irdma change that
waits for the event. In 3/3 test cases, the new event was emitted
about 3 seconds after the reset was requested. Prior to this change,
the aux device was removed ~2 seconds _before_ the reset was even
triggered. The resets were requested through a test-only module
parameter that makes the next CQP command time out.

Fixes: bf86a012e676 ("idpf: implement remaining IDC RDMA core callbacks and handlers")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h      |  3 ++-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  |  5 +++--
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 23 ++++++++++++++-------
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 +++++++
 include/linux/net/intel/iidc_rdma.h         |  2 ++
 5 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index 98adaed4d3a2..311393e7a993 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -1027,7 +1027,8 @@ int idpf_idc_init_aux_core_dev(struct idpf_adapter *adapter,
 			       enum iidc_function_type ftype);
 void idpf_idc_deinit_core_aux_device(struct idpf_adapter *adapter);
 void idpf_idc_deinit_vport_aux_device(struct iidc_rdma_vport_dev_info *vdev_info);
-void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info);
+void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info,
+				enum iidc_rdma_event_type event_type);
 void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
 			     enum iidc_rdma_event_type event_type);
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_idc.c b/drivers/net/ethernet/intel/idpf/idpf_idc.c
index 9d3c55854477..7016b6548784 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_idc.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_idc.c
@@ -261,10 +261,11 @@ static void idpf_unplug_aux_dev(struct auxiliary_device *adev)
 /**
  * idpf_idc_issue_reset_event - Function to handle reset IDC event
  * @cdev_info: IDC core device info pointer
+ * @event_type: Reset event type.
  */
-void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info)
+void idpf_idc_issue_reset_event(struct iidc_rdma_core_dev_info *cdev_info,
+				enum iidc_rdma_event_type event_type)
 {
-	enum iidc_rdma_event_type event_type = IIDC_RDMA_EVENT_WARN_RESET;
 	struct iidc_rdma_core_auxiliary_drv *iadrv;
 	struct iidc_rdma_event event = { };
 	struct auxiliary_device *adev;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f18620..2f2a34860d20 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1939,15 +1939,17 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
 	/* Prepare for reset */
 	if (test_bit(IDPF_HR_DRV_LOAD, adapter->flags)) {
 		reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD);
-	} else if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
-		bool is_reset = idpf_is_reset_detected(adapter);
-
-		idpf_idc_issue_reset_event(adapter->cdev_info);
+	} else if (test_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
+		/* Notify the RDMA driver that a reset is pending. It will be
+		 * notified again after the reset completes before the aux devs
+		 * are removed.
+		 */
+		idpf_idc_issue_reset_event(adapter->cdev_info,
+					   IIDC_RDMA_EVENT_WARN_RESET);
+		idpf_ptp_release(adapter);
 
-		idpf_vc_core_deinit(adapter);
-		if (!is_reset)
+		if (!idpf_is_reset_detected(adapter))
 			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
-		idpf_deinit_dflt_mbx(adapter);
 	} else {
 		dev_err(dev, "Unhandled hard reset cause\n");
 		err = -EBADRQC;
@@ -1962,6 +1964,13 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
 		goto unlock_mutex;
 	}
 
+	if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
+		idpf_idc_issue_reset_event(adapter->cdev_info,
+					   IIDC_RDMA_EVENT_AFTER_RESET);
+		idpf_vc_core_deinit(adapter);
+		idpf_deinit_dflt_mbx(adapter);
+	}
+
 	/* Reset is complete and so start building the driver resources again */
 	err = idpf_init_dflt_mbx(adapter);
 	if (err) {
diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 21be83dc82b1..30c9ccd4cb83 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -134,6 +134,11 @@ static void idpf_remove(struct pci_dev *pdev)
 	if (adapter->num_vfs)
 		idpf_sriov_configure(pdev, 0);
 
+	/* The reset task cannot run any more. Tell the RDMA driver not to wait
+	 * for a reset while its devices are removed.
+	 */
+	idpf_idc_issue_reset_event(adapter->cdev_info,
+				   IIDC_RDMA_EVENT_WARN_REMOVE);
 	idpf_vc_core_deinit(adapter);
 
 	/* Be a good citizen and leave the device clean on exit */
@@ -206,6 +211,9 @@ static void idpf_shutdown(struct pci_dev *pdev)
 	 * transaction that is already running keeps its own timeouts.
 	 */
 	WRITE_ONCE(adapter->vc_xn_timeout_ms, IDPF_VC_XN_SHUTDOWN_TIMEOUT_MSEC);
+
+	idpf_idc_issue_reset_event(adapter->cdev_info,
+				   IIDC_RDMA_EVENT_WARN_REMOVE);
 	idpf_vc_core_deinit(adapter);
 	idpf_deinit_dflt_mbx(adapter);
 
diff --git a/include/linux/net/intel/iidc_rdma.h b/include/linux/net/intel/iidc_rdma.h
index 8baad1082042..041f77abefa3 100644
--- a/include/linux/net/intel/iidc_rdma.h
+++ b/include/linux/net/intel/iidc_rdma.h
@@ -18,6 +18,8 @@ enum iidc_rdma_event_type {
 	IIDC_RDMA_EVENT_AFTER_TC_CHANGE,
 	IIDC_RDMA_EVENT_WARN_RESET,
 	IIDC_RDMA_EVENT_CRIT_ERR,
+	IIDC_RDMA_EVENT_AFTER_RESET,
+	IIDC_RDMA_EVENT_WARN_REMOVE,
 	IIDC_RDMA_EVENT_NBITS		/* must be last */
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

