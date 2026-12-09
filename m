Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF7C606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VojALr61;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OZdKSe8H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B04F681135;
	Wed,  9 Dec 2026 16:21:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dDyVQk031Wg8; Wed,  9 Dec 2026 16:21:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EA43E80F4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833303;
	b=XQ033WIHtta69MLJ/H0PNTx5PntvtHQh3R+D2vT5zg4pcWV88aVI+eCXteF3VSrbY5CR
	 xEd5V+ZUSU9do+OCLP1DY2KytN/vpSoFoDQbCwXJHTZGMtIejPXvfXNYFPMBnf0deokQT
	 2AIFSDWoJeL5gh2FbLOjjixpsvoooY+GIDNKVhL3Id8fmB5ngsA7Ms0U+q0wG8oh5Nsns
	 9SEcgeqoS7uaSW+z0eVLSWZmbZX5y7J39JgWAYK9wFdCWfbdfvivIKPmQ7liMRcmUeoKe
	 EmCdEFiVvcke/QmBnGdDWozZbYl7Cv6tyhBbiXStWUSZ5PO9PqQCn+BTl38YTEvB1WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833303;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XnGy5sd/3c06ruDaeGcKd42hM297TiSZVdZmmWKS/Bg=;
	b=EjkL6kQUvd2OVwgejhQKQBX7NrusWA5LzIOVb41htcCl9T/DAhfmwGHtpJLbmJQrbuPr
	 fWGB0mb6S6ZHNNUUtD2xKnKABpObnmdSdHI622bGLqtIkNSGa9dqp440H0TdBc/75m1T/
	 /VoqiO9uQZ650wY4lIjh2bKq30RUzEEa7sGkWG2/GUsZNS7am0PsM9HnCThtLf1pg1OX+
	 XSLdydEzYwL4ZncmGbQX+3Tbxf7UY9AYGALBkD/zgDg41SBoYupPw0aiNVz/TWRqxj4/v
	 HG3ajYi2sZZ9V/9PlBDuzcen0rEc79pKGQpFIKxx/zwKCMHD5Ldsd6IYHZtHBUnTffg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796833303;
	bh=XnGy5sd/3c06ruDaeGcKd42hM297TiSZVdZmmWKS/Bg=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VojALr611Wf/yddTx2v12ttZnhNv7iooHeuyffl94YSFXgtcIvjacIJmyl/bTR6i0
	 DedNoaTDmQiwtsCmPqGanl3ro7+3aNurrwbnRNKd8NU4RnjvpaD0zVUDzwFACtAbRf
	 ELw53gvTP2JQlXsSdaZ5nSVQ4GUo+4Hzuq6wW8WIBW0+bdgWCwykwMdlbTmp5WxgCC
	 DBui7SDpRdfzQLQZNyCksb2bnNLW2a7sELrB68h4/FJ58n6X7GlIIMDQItpXJsK41o
	 26JvXDwqPaHe76oguU0QY/yYTugBHvVi09+XQi738Cll85GNuAR0g6ux8KiJ0tnond
	 Kt1mGPysdNr8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA43E80F4D;
	Wed,  9 Dec 2026 16:21:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D7CC81BF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BE14960A98
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xYIgTvAWebxt for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 03:05:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C1B5E60A9B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3fcuyawckd8oz24743yw44w1u.s42y39u1-cy7ut-1q31y898.48a481.47w@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=OZdKSe8H
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C1B5E60A9B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:35 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-93f20addba1so98824785a.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 08 Dec 2026 19:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796785534; x=1797390334; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XnGy5sd/3c06ruDaeGcKd42hM297TiSZVdZmmWKS/Bg=;
 b=OZdKSe8HjhjDMl3E2uKg5jOloD+RC/wnAHsGTY/C7ACfDiNiCN6ea3wqdNqUVt2lUZ
 xz4WiJajjNFihZFv3+DNPm69j3AlJIuRciTJFeeGlgxvrpwWa9QlofLqMuB2Ev7yU9Kp
 2Pb81AAvWiwgfEgDBo2kOYctkB7KY/d1iQ8368tfSkVC/u+iVoJB4MjlGI53TIr7z6gI
 5RCafv7orbji1/0Z9dQc4aWbo6nKyU+fDKqUqT2I1H8qfBRL6sIEqoHE3kQjGPhyvRXN
 i39j6qDubrt98tQKCHu1HAUSN+k67w4QqLDRU5fNnFZNBfojQWghftkmAskaXJ6FOZB2
 A+ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796785534; x=1797390334;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XnGy5sd/3c06ruDaeGcKd42hM297TiSZVdZmmWKS/Bg=;
 b=kAYbhHmGMfftKQcoTbtuQz3/T2dAZkqTlUeSuAPDH/+U+RPAb5ANdTgseMhNCBSGrc
 OfEBKrXgKXTMT+AWZdLEU8JRcDEiR6Mlc04rfUASU0D3BA66qyh0qfhPYltIqiLReqL/
 gp+KmaylVS1KnYCIKpvTzPWZ0lxfnDhH5ULb6M9YVYrN0g6A8hE3w8ysBZ+wPAWtNn46
 aZGiEcYR6RQ/uL9JmB8xI8cjGNyWqtmiBaSP5GR6P5egZ3JOM8i33NhpT8orqL7Kai6k
 LkpdWIh5QZIsxH3qzUe3mDEbBduWJNmnodbYOrr8FNXcVoKnuWtjvWXK1Jw4VN3omTgC
 R1Lw==
X-Gm-Message-State: APuU4Z+BjGyv8Ztv4FVSIEYSlh4BssodT88jHTgm3kOGhluRl3yi23aq
 42UBc+SuN7TpE5VX8wIImkOsefp3slC9/g1M7r9IpBQ3YFs9gru20K7wCofJfVXKZy2brY+AWyk
 PGyzhxG5zagNWjjOOf9W3QT132qu/Vxk54jz/j6uyG0fSQx7ESIx1UaY6riKgxZl/Y1dqFd0TMi
 +jmx6/zhbxpStLaHD6ocauNrUAlL3Qnrk/19u3gH06RiwSI73PwLxI+bo=
X-Received: from qkf21.prod.google.com ([2002:a05:620a:a215:b0:945:ea5e:43b2])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:19a7:b0:949:90a3:3ccb
 with SMTP id af79cd13be357-94ac2e9c651mr263854585a.61.1796785533708; Tue, 08
 Dec 2026 19:05:33 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:21 +0000
In-Reply-To: <20261209030522.1257086-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030522.1257086-3-jmoroni@google.com>
Subject: [PATCH iwl-net 2/3] RDMA/irdma: Wait for reset completion before
 releasing memory
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
 joshua.a.hay@intel.com, madhu.chittim@intel.com, mustafa.ismail@intel.com, 
 Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:21:40 +0000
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

If the event does not arrive within 30 seconds, or before the core
device is removed, the command fails as before.

The wait only applies for idpf. ice and i40e do not send the event
and are unchanged but will be fixed in a subsequent commit.

Tested on an idpf VF (GEN3 HW), with resets requested through a debug
hook that simulates a CQP timeout. Destroys returned 0, and five
resets with 8 GiB of registered memory left nothing pinned. With a
peer writing into an MR across the reset, nothing was written after
ibv_dereg_mr() returned in 10/10 runs. Without this change, writes
continued for ~23 ms in 3/3 runs. A dma-buf MR gave the same result
for deregistration and for a revoke by a test exporter (5/5 each).

Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/hw.c         |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c |  6 ++
 drivers/infiniband/hw/irdma/main.h       |  5 ++
 drivers/infiniband/hw/irdma/utils.c      | 74 +++++++++++++++++++++++-
 4 files changed, 85 insertions(+), 2 deletions(-)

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
index b3e49e5bef10..f7f91c8fd82a 100644
--- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
+++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
@@ -13,6 +13,8 @@ static void ig3rdma_idc_core_event_handler(struct iidc_rdma_core_dev_info *cdev_
 	if (*event->type & BIT(IIDC_RDMA_EVENT_WARN_RESET)) {
 		rf->reset = true;
 		rf->sc_dev.vchnl_up = false;
+	} else if (*event->type & BIT(IIDC_RDMA_EVENT_AFTER_RESET)) {
+		irdma_hw_reset_done(rf);
 	}
 }
 
@@ -182,6 +184,9 @@ static int ig3rdma_core_probe(struct auxiliary_device *aux_dev,
 	if (err)
 		goto err_cfg_rf;
 
+	/* idpf supports "reset done" notification */
+	rf->hw_reset_wait = true;
+
 	err = irdma_ctrl_init_hw(rf);
 	if (err)
 		goto err_ctrl_init;
@@ -211,6 +216,7 @@ static void ig3rdma_core_remove(struct auxiliary_device *aux_dev)
 	struct iidc_rdma_core_dev_info *cdev_info = idc_adev->cdev_info;
 	struct irdma_pci_f *rf = auxiliary_get_drvdata(aux_dev);
 
+	complete_all(&rf->reset_comp);
 	idpf_idc_vport_dev_ctrl(cdev_info, false);
 	irdma_ctrl_deinit_hw(rf);
 	ig3rdma_decfg_rf(rf);
diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 8c17a201c1fd..45cc2eda58d0 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -84,6 +84,7 @@ extern struct iidc_rdma_core_auxiliary_drv ig3rdma_core_auxiliary_drv;
 #define IRDMA_EVENT_TIMEOUT_MS		5000
 #define IRDMA_VCHNL_EVENT_TIMEOUT	100000
 #define IRDMA_RST_TIMEOUT_HZ		4
+#define IRDMA_HW_RESET_WAIT_MS		30000
 
 #define	IRDMA_NO_QSET	0xffff
 
@@ -343,6 +344,9 @@ struct irdma_pci_f {
 	struct irdma_device *iwdev;
 	DECLARE_HASHTABLE(ah_hash_tbl, 8);
 	struct mutex ah_tbl_lock; /* protect AH hash table access */
+	struct completion reset_comp;
+	bool hw_reset_done;
+	bool hw_reset_wait; /* destroys wait for hw_reset_done */
 };
 
 struct irdma_device {
@@ -517,6 +521,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 			u16 maj_err_code, u16 min_err_code);
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
+void irdma_hw_reset_done(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 3efc4125bb59..5c5a03950a41 100644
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
@@ -779,6 +841,14 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 	if (put_cqp_request)
 		irdma_put_cqp_request(&rf->cqp, cqp_request);
 
+reset:
+	/* A destroy that fails because of a reset is not needed once the reset
+	 * is done. Wait for that so that the caller does not release memory the
+	 * HW may still be using.
+	 */
+	if (wait_reset && rf->reset && irdma_wait_hw_reset(rf))
+		return 0;
+
 	return status;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

