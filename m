Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83835606A327
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 02:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AyWqpdng;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K/gB0Ymy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C89780E51;
	Sat, 12 Dec 2026 02:28:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W_Uv5lWum7De; Sat, 12 Dec 2026 02:28:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 91D9E80E7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797042489;
	b=GVL18tTQUamImQszcWJd/eIklfZ+NgrKEc5wgdHM8jHf13RrUKscXGUxbCE7MIR3MxgG
	 mCmqhrF2WxeLlbPiJSZDgVDghrqV2c+fixOETLxttdU6tbDQYmSGXg1qrsv0uW2WQt41f
	 +/C7Iw4EZ10sAjFn10gJG3j6BVdfe+BCZwqdC1wxMR2Nf6tWu9mOqhykWpHDUhv0Nx1UT
	 Vkf2SD8gbXmpKT0AnEvopDaj1OvHhH3gErB6SzOz9smk794ogdI5s7uAiLWVcmb9b4Rrx
	 933iM7Ljm+PkxEwyrjpSzCGZEd58G3AG1Zf/LDKYSKbTDfDHFPkwty0iaio8raXpzfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797042489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0sQcOsSLwh9Yj2rtZiBXOR2XO9e0dd8vdrmVeR8vF2Q=;
	b=ZQbgjavRxkR+35AGGXeDx18V7ynwIebpoxQ/AETxDwLOUFBLpHqePbueoQLp3l4lKmW+
	 FLXRMaiiGLcy4LZe53ISlqT+OBYOR3SS8FUAklnFzSPQ9EF2sUlOIzzKZLJywQ6+3WUHW
	 e9tIJzRI9Hsogvbp9S8faWYp3eLWSkmv4nPWuyv9tjgn6rvmXzYAz5JjkhQZ2BSti3yMP
	 SFE7wMB688gLZt7qNDTY5hErVCpk39V6Ma8xL63fSdIxWuo8S4C+HEWptb9dlrLpbGzQN
	 c292H9I614lN5z3HAtnDGMU+hULvjcg7WtNgqEc1z3cQ2ijYrHeuupV24j3gOq+p7SQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="K/gB0Ymy";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797042489;
	bh=0sQcOsSLwh9Yj2rtZiBXOR2XO9e0dd8vdrmVeR8vF2Q=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AyWqpdng3+h8yuPo0OmBtFWmERAEdkkqpk38wwRkDPB5zN+hfT0vB7CEoWUrMueJ9
	 OZJVP9oz3z6F7k9CgTvrknMkkV6n+cBwhRRxbko689ZEssiZubzQ2dQPDDeJFkSFWs
	 XMGdwrabz4TVgvlh4QS1ccDvO5sYMV15gAy2DPnsR3/LJyjqbYMK067qqCQYv2LnjR
	 2msn/gssshL6zmRnrg1TH+MXYRUYi2Xn9FJ7i1EUmE0EQpdUlWcakGFenQwqnbv1Lz
	 61CCA5YIdt773bEyXaafYGg3gS83m1etzokuBbHT2eZ3EHMJmHlpkPWclkmpd/6oJv
	 /4P7ZCigUnPxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91D9E80E7E;
	Sat, 12 Dec 2026 02:28:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C897F3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 15A5480E7E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lZ1eTMdXQqvl for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 02:28:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2064480E51
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::745"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::745; helo=mail-qk1-x745.google.com;
 envelope-from=3nbecawckd2oruwzwvqowwotm.kwuqvbmt-eqzml-tivtqaba.wacwat.wzo@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=K/gB0Ymy
Received: from mail-qk1-x745.google.com (mail-qk1-x745.google.com
 [IPv6:2607:f8b0:4864:20::745])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2064480E51
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:06 +0000 (UTC)
Received: by mail-qk1-x745.google.com with SMTP id
 af79cd13be357-94a7d3639e1so271214685a.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797042485; x=1797647285; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0sQcOsSLwh9Yj2rtZiBXOR2XO9e0dd8vdrmVeR8vF2Q=;
 b=K/gB0YmyVqoqDwhFPlXxpoAcKskjdU1qCUO1JizJ3ybUl0ZfDgFoAolLnoJbEpM/Ov
 L6MpTkyS/lxgN6DNby9LVyUuYnl20iVo1TXZZOF6Zk13zxyCGOXeZlmChuHjAeCzgu/+
 cLbcsCwVffZovhQk6YjE3l/V4cKd1puFmK+hzQEmX0MrBgaGN5on5Ly+sYs2UXukQZe4
 S9hXI4t1zSpHoXJGLfRaQizztJ6kUo6V11e/DUH93RdSg9nozzatx2HFas7AB81V5lQJ
 DMOjgpd0jWHmzaYzgsl00wEqeua2jWfMmPiH37vemf7JTr2VqGiNi4USe8uk2CmLar9j
 8V8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797042485; x=1797647285;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0sQcOsSLwh9Yj2rtZiBXOR2XO9e0dd8vdrmVeR8vF2Q=;
 b=aP/xmVmRUvsY4d0kAph9iEGAqxlh24QbAHDzw3/GTX+Hf/jQeYHcLBtPhuTGm84GQ3
 EPrFyOn6gnxm7BX+FBL2DZ60bYx7ZaiAZZewtaH0CcIEWfAnhckEa813onfCn3B8NQR0
 RjHNZGeSdhhHYsoo82Cio6WkPknnbZwGigqVgPs0PHWLGSV82T5ziXLdgrPTBXYx5Fa3
 wG2RVtDDV8sY9lrB7egzmqw7TUt2QBP2LqHduM8RkqTnjaVKiko4Yl2YvzpWiDHm2f7g
 S8UEktlm661vfrkzCA5dOjkMZwY2Rx7zZG4AEgeY6VvuBaMlxFQzQuSnmc/IwyhB/Id4
 ck3Q==
X-Gm-Message-State: APuU4Z8SoMUr8lfmfq47E2nEhG1WcVa78pmoe0ucWgnhMYBfWz6//jpX
 f+tonB3AbsJ/9KSSQVKfvfSYkM5BD3NIJG3eLFpF8qlkYEP7lmwPucOdr56EpE9rjsJ1p6bRMbJ
 EIXfSvmsQyw+U4jmU9JK7e4S/pj3U5U1fKbwTnsCKmfNnXBN5/baWRPeLKRPD1VLbqKchI6cqZe
 uql5MRUd+w08pGYDKxKQbkDx8v4FkmSMGGu05LoIFDjKk+RHuFpBsqsjg=
X-Received: from qkoe9.prod.google.com ([2002:a05:620a:12a9:b0:93f:20dc:bb74])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:40c6:b0:947:920d:662d
 with SMTP id af79cd13be357-94afde4ead7mr37450885a.35.1797042485324; Fri, 11
 Dec 2026 18:28:05 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:53 +0000
In-Reply-To: <20261212022755.747945-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-2-jmoroni@google.com>
Subject: [PATCH iwl-net v2 1/3] idpf: reset the device before removing the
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

If the device never reports a completed reset, the reset task now gives
up before the core is deinitialized, so the core and the RDMA aux
devices are left in place and no "AFTER_RESET" event is sent. They are
intentionally left in place since the HW has not been confirmed to
be in reset, so removing them would potentially release memory that
may still be in use. IDPF_HR_FUNC_RESET stays set in that case, so
the driver keeps treating a reset as in progress.

Also send a new "WARN_REMOVE" event during removal/shutdown so that
irdma doesn't wait for an "AFTER_RESET" that can never come.

Tested on an idpf VF (GEN3 HW) together with the irdma change that
waits for the event. In 3/3 test cases, the new event was emitted
about 3 seconds after the reset was requested. Prior to this change,
the aux device was removed ~2 seconds _before_ the reset was even
requested. The resets were requested through a test-only module
parameter that makes the next CQP command time out.

Fixes: bf86a012e676 ("idpf: implement remaining IDC RDMA core callbacks and handlers")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h      |  3 ++-
 drivers/net/ethernet/intel/idpf/idpf_idc.c  |  5 +++--
 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 22 ++++++++++++++-------
 drivers/net/ethernet/intel/idpf/idpf_main.c |  8 ++++++++
 include/linux/net/intel/iidc_rdma.h         |  2 ++
 5 files changed, 30 insertions(+), 10 deletions(-)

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
index f0ebc0f18620..795e1f15cfa5 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1939,15 +1939,16 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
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
 
-		idpf_vc_core_deinit(adapter);
-		if (!is_reset)
+		if (!idpf_is_reset_detected(adapter))
 			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
-		idpf_deinit_dflt_mbx(adapter);
 	} else {
 		dev_err(dev, "Unhandled hard reset cause\n");
 		err = -EBADRQC;
@@ -1962,6 +1963,13 @@ static void idpf_init_hard_reset(struct idpf_adapter *adapter)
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

