Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8952F606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 02:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Uu7JuCEE;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jXN32FaM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69C58605DB;
	Sat, 12 Dec 2026 02:28:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e5T_Nxtjwrm8; Sat, 12 Dec 2026 02:28:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B7B4606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797042493;
	b=O1aNgiqHFzRXwuJ2qZQ9+y1fk7tXm/kL9vtmZHqkB5Ame50nFIJRK7mUGeP48NOkw09l
	 hp7hCCmXa5RgaUqZznm9veqUYG4gVG5oJVM3c2+pL0CUfqD30t082KMMP+BLnQzTMPWln
	 UznGN5ypOBr1VNHFNWtyNB+9BBnRGRKMsIciKnR6tf/EeLBIAJoSH+5LzDccIWAX4Gj+K
	 vq/dk64kPb5P6kYBMmDOmPgrk7BFqzI7GiUf7zKbn+eRN4am/wUtmWdCv/LkWzMDpYTL3
	 swGpKc8VrSIVsnTUcTtEvxoucnnzpGVd9AphLXCXyYtN0e3ES7qbpcrZuxDnT5oa5Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797042493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OthCGEP7ExO7uO0R70Y4qqVUff5cvYXBOLu7kEmWt+U=;
	b=j6y4mQ1Y036a81TsHFOTfJZL0Rs5Sft25atkZgf311bX+ogKn4bde+4K0JkQxwUxjDJK
	 OoadqFlMZvPlhysldIvA/qqdMRYuIp3gDmJTAaHZOUDfHM1hXa+KOShsiTdfWxDCH/2K8
	 KwFXJ0WF4ntMjlmxOI8NsgZM4iwR/faopmmIEdZUVJtMwk/UrcvPEYkPVa8UYl9a0Ovl5
	 G/nDJDL4jKz6EFaNGD1ajzOON+H6s6fYS/T4HtVsLQHKVucdTD6kaMULMji/FSdpPk2Sd
	 edEkVMQZfIzlImRh38RCY35qXsaY2UHXvES23yuALJZqtYQUVZF91UNdRrCGNrBipIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797042493;
	bh=OthCGEP7ExO7uO0R70Y4qqVUff5cvYXBOLu7kEmWt+U=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uu7JuCEEr62TAhhFrteUHW7kHZhVLLzG+RW5o8uyAt3Nv1iRH5GjjlrqED4FroCEz
	 V2zgfDwshiiinQegjQuH2SINxYFieaPzMFZddeAqRIDsjDwc3oFxwG1R8YZlB297ec
	 zkoqxRPwuZmOUN4/9N026AwwIAu90q64P7dFhBw8/AfTbbeqFt5I2XqqilePcvqW6u
	 11fs9SbI9aFfciaTsIZEBPvEdW0G6Snp8vn53ajQVtnjgLTqVnizTzwlj2ijZxyE3e
	 bmMk4+3+fg9b/RC1/XKev8U7DunkFwUJSZHeIx7QmzsJESPsqcNgdsQKRx1NM4sA+j
	 1MKuw22RyFdGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B7B4606EC;
	Sat, 12 Dec 2026 02:28:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 19585750
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0B2B480D1B
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hh11HdNO68ay for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 02:28:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 089AB80F34
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f48"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f48; helo=mail-qv1-xf48.google.com;
 envelope-from=3olecawckd20uxzczytrzzrwp.nzxtyepw-htcpo-wlywtded.zdfzdw.zcr@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=jXN32FaM
Received: from mail-qv1-xf48.google.com (mail-qv1-xf48.google.com
 [IPv6:2607:f8b0:4864:20::f48])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 089AB80F34
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:28:10 +0000 (UTC)
Received: by mail-qv1-xf48.google.com with SMTP id
 6a1803df08f44-923e8c7d8ebso15070676d6.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797042489; x=1797647289; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OthCGEP7ExO7uO0R70Y4qqVUff5cvYXBOLu7kEmWt+U=;
 b=jXN32FaM0xuEPHUoa47LhpNB2x2fOg908ipONQ95axPe/FwpPdYae1XGpkSjpTjmQQ
 WP8lsQZJ8SK2+09wmI1JNsORr766SZIbFbKHRrH/szg9JYthX5AaH3X//xSXInD/Au0v
 NqqpHrVzJj86prrRFm94W5fh5x86CB/EaSg+5L+p/mDoGuze+MmRWawf7kGhgQalfknx
 3yZS74d5YuNKdlmmPnfUDIejyfDLFulqmGGl0NtwAFh6MdEiMph16h2FnSpF06y5B+gx
 mcZMUkKfNXG+c42Q9hDd0Q/q1D9qy80Yiyz1uu8gvvecLsn6Lgb/CDSWZOHsMpoEmglW
 9lVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797042489; x=1797647289;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OthCGEP7ExO7uO0R70Y4qqVUff5cvYXBOLu7kEmWt+U=;
 b=eIOKMflp8jcMGjX8259hOh3LrGorj6ancIZFdryDAdgLpeeyxsTqtwWNcYGDzk1bFa
 EhgpshUaISOit/pb4J0xLDBZ3AhgFMVWynR5mORMG4OdRaHesZ7jrnCECdlfD/eOHO1T
 qqYUWbgMtJ5XS4Aod78MOh9jeyF6u09iTy1O8X49Q5fQ/6s87SpkMtSZXLEkKvQN95lN
 6WqrlIjMIFIXmZjKEkoHueQPFfAM79QAqhd/N7bG9CUdH2dMo1YPWLLr5Ifh2qechxNH
 2AjJdx/W71weu0Eg3pjpe+UgJTfc4qvWxM4Pj3vbKe6EXUqVgUijPZZKfpz6E4hnDwHE
 up9Q==
X-Gm-Message-State: AB4q+uFYvceSsTe0Jk2NieALYrN4Rz4ufxDhdz36Zindv/X8o3JXrzil
 2mOinaK5T1aQnjkCNeRf9mWyQc23rU9pVhxCVIklWjQ8Gm7ILNZL6D6Y9m75v9+uAo7XipE8noI
 rQWz23GPjt6n0LzDRR7AlyhdjgigeXkIPCIsvXK7zMy0JmEhRoeBVAUl67LdUSwC9l5dJ5CFEHb
 cMiiCRcf7GM08h5FdjwqC57GYCw/FwpgYZRh1FpCw16+/EIU9xy5+UIdc=
X-Received: from qvsf9.prod.google.com ([2002:a05:6214:c9:b0:91c:cfa1:ac1b])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:1d2d:b0:922:1670:2f2f
 with SMTP id 6a1803df08f44-923e58c9f2amr64154006d6.55.1797042488720; Fri, 11
 Dec 2026 18:28:08 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:54 +0000
In-Reply-To: <20261212022755.747945-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-3-jmoroni@google.com>
Subject: [PATCH iwl-net v2 2/3] RDMA/irdma: Wait for reset completion before
 releasing memory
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

Once a reset is pending, irdma rejects every CQP command, but the
hardware keeps running until the reset actually happens. Destroy
verbs issued in that window are problematic because:

- irdma_dereg_mr() fails with an error code. If this occurs during
  process exit or device removal, it results in an IB core warning
  and any pinned pages are leaked.
- QP, CQ and SRQ destroy ignore the failure and free queue memory
  that the hardware may still be using.

Fix this by waiting for the AFTER_RESET event from idpf whenever a
destroy related CQP command fails due to a reset, and then return
success.

If the reset done event does not arrive within 30 seconds, the
command fails as before.

For idpf, a reset cannot occur during removal/shutdown, so the
WARN_REMOVE event is used to avoid an unnecessary wait for a reset
done event that will never come.

The wait only applies for idpf. ice and i40e do not send the event
and are unchanged but will be fixed in a subsequent commit.

Tested on an idpf VF (GEN3 HW), with resets requested through a debug
hook that simulates a CQP timeout. Destroys returned 0, and five
resets with 8 GiB of registered memory left nothing pinned. With a
peer writing into an MR across the reset, nothing was written after
ibv_dereg_mr() returned in 10/10 runs. Without this change, writes
continued for ~23 ms in 3/3 runs. A dma-buf MR gave the same result
for deregistration and for a revoke by a test exporter (5/5 each).

Removing idpf while a reset is pending was tested with the same hook
armed during an unbind of idpf. Without the WARN_REMOVE handling the
unbind took 31 seconds. With it the unbind does not wait, and the
destroys failed as before in both cases.

Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/hw.c         |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c | 20 +++++++
 drivers/infiniband/hw/irdma/main.h       |  6 ++
 drivers/infiniband/hw/irdma/utils.c      | 73 +++++++++++++++++++++++-
 4 files changed, 99 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..bc829ee716bb 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -2022,6 +2022,8 @@ int irdma_ctrl_init_hw(struct irdma_pci_f *rf)
 {
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 	int status;
+
+	init_completion(&rf->reset_comp);
 	do {
 		status = irdma_setup_init_state(rf);
 		if (status)
diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniband/hw/irdma/ig3rdma_if.c
index b3e49e5bef10..e7a88e0c135b 100644
--- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
+++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
@@ -12,7 +12,15 @@ static void ig3rdma_idc_core_event_handler(struct iidc_rdma_core_dev_info *cdev_
 
 	if (*event->type & BIT(IIDC_RDMA_EVENT_WARN_RESET)) {
 		rf->reset = true;
+		rf->hw_reset_started = true;
 		rf->sc_dev.vchnl_up = false;
+	} else if (*event->type & BIT(IIDC_RDMA_EVENT_AFTER_RESET)) {
+		irdma_hw_reset_done(rf);
+	} else if (*event->type & BIT(IIDC_RDMA_EVENT_WARN_REMOVE)) {
+		/* idpf is being removed and will not report a reset. Stop
+		 * waiting.
+		 */
+		complete_all(&rf->reset_comp);
 	}
 }
 
@@ -182,6 +190,12 @@ static int ig3rdma_core_probe(struct auxiliary_device *aux_dev,
 	if (err)
 		goto err_cfg_rf;
 
+	/* idpf supports "reset done" notification. Set the flag before device
+	 * registration to ensure there is no window for a destroy and reset to
+	 * occur without waiting.
+	 */
+	rf->hw_reset_wait = true;
+
 	err = irdma_ctrl_init_hw(rf);
 	if (err)
 		goto err_ctrl_init;
@@ -211,6 +225,12 @@ static void ig3rdma_core_remove(struct auxiliary_device *aux_dev)
 	struct iidc_rdma_core_dev_info *cdev_info = idc_adev->cdev_info;
 	struct irdma_pci_f *rf = auxiliary_get_drvdata(aux_dev);
 
+	/* Reset events cannot be delivered during core removal. If idpf has
+	 * not started a reset, it cannot start one until removal is done, so
+	 * stop waiting. Otherwise, let the destroys wait for the timeout.
+	 */
+	if (!rf->hw_reset_started)
+		complete_all(&rf->reset_comp);
 	idpf_idc_vport_dev_ctrl(cdev_info, false);
 	irdma_ctrl_deinit_hw(rf);
 	ig3rdma_decfg_rf(rf);
diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 8c17a201c1fd..18e6bdfae0a2 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -84,6 +84,7 @@ extern struct iidc_rdma_core_auxiliary_drv ig3rdma_core_auxiliary_drv;
 #define IRDMA_EVENT_TIMEOUT_MS		5000
 #define IRDMA_VCHNL_EVENT_TIMEOUT	100000
 #define IRDMA_RST_TIMEOUT_HZ		4
+#define IRDMA_HW_RESET_WAIT_MS		30000
 
 #define	IRDMA_NO_QSET	0xffff
 
@@ -343,6 +344,10 @@ struct irdma_pci_f {
 	struct irdma_device *iwdev;
 	DECLARE_HASHTABLE(ah_hash_tbl, 8);
 	struct mutex ah_tbl_lock; /* protect AH hash table access */
+	struct completion reset_comp;
+	bool hw_reset_started;
+	bool hw_reset_done;
+	bool hw_reset_wait;
 };
 
 struct irdma_device {
@@ -517,6 +522,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 			u16 maj_err_code, u16 min_err_code);
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
+void irdma_hw_reset_done(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 3efc4125bb59..1017d5b2010f 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -736,6 +736,64 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 	return true;
 }
 
+/**
+ * irdma_hw_reset_done - Signal that the hardware has been reset
+ * @rf: RDMA PCI function
+ *
+ * Called once the LAN driver reports that the reset took effect. Hardware DMA
+ * is guaranteed to be stopped at this point, so it is safe to release objects
+ * without issuing any CQP command.
+ */
+void irdma_hw_reset_done(struct irdma_pci_f *rf)
+{
+	WRITE_ONCE(rf->hw_reset_done, true);
+	complete_all(&rf->reset_comp);
+}
+
+/**
+ * irdma_wait_hw_reset - wait for a pending reset to stop the hardware
+ * @rf: RDMA PCI function
+ *
+ * rf->reset only means that a reset was requested or announced (the hardware
+ * may still be running). Wait for the LAN driver to report that the reset took
+ * effect, but only if the LAN driver supports the notification.
+ *
+ * Return: true if the hardware was reset, false if it is not known.
+ */
+static bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
+{
+	unsigned long timeout = msecs_to_jiffies(IRDMA_HW_RESET_WAIT_MS);
+
+	if (rf->hw_reset_wait &&
+	    !wait_for_completion_timeout(&rf->reset_comp, timeout)) {
+		dev_warn(&rf->pcidev->dev,
+			 "timed out waiting for device reset\n");
+		/* Do not make every later destroy wait this long again */
+		complete_all(&rf->reset_comp);
+	}
+
+	return READ_ONCE(rf->hw_reset_done);
+}
+
+/**
+ * irdma_cqp_op_is_destroy - check whether a command destroys an object
+ * @cqp_cmd: CQP command
+ *
+ * Return: true if the command frees an object with memory subject to HW DMA.
+ */
+static bool irdma_cqp_op_is_destroy(u8 cqp_cmd)
+{
+	switch (cqp_cmd) {
+	case IRDMA_OP_QP_DESTROY:
+	case IRDMA_OP_CQ_DESTROY:
+	case IRDMA_OP_SRQ_DESTROY:
+	case IRDMA_OP_DEALLOC_STAG:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /**
  * irdma_handle_cqp_op - process cqp command
  * @rf: RDMA PCI function
@@ -746,11 +804,15 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 {
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 	struct cqp_cmds_info *info = &cqp_request->info;
+	bool wait_reset = cqp_request->waiting &&
+			  irdma_cqp_op_is_destroy(info->cqp_cmd);
 	int status;
 	bool put_cqp_request = true;
 
-	if (rf->reset)
-		return -EBUSY;
+	if (rf->reset) {
+		status = -EBUSY;
+		goto reset;
+	}
 
 	irdma_get_cqp_request(cqp_request);
 	status = irdma_process_cqp_cmd(dev, info);
@@ -779,6 +841,13 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 	if (put_cqp_request)
 		irdma_put_cqp_request(&rf->cqp, cqp_request);
 
+reset:
+	/* A destroy that fails because of a reset must wait for the reset to
+	 * actually complete, but after that, is considered a success.
+	 */
+	if (wait_reset && rf->reset && irdma_wait_hw_reset(rf))
+		return 0;
+
 	return status;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

