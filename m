Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50776606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qomd95OI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dC+eWGfV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A03581114;
	Wed,  9 Dec 2026 16:21:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JN8yEdgjO8Cb; Wed,  9 Dec 2026 16:21:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2B0538110A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833302;
	b=R23YupLYBbHLaXegg7vtcDFGnO7W3Scb3XzZDL7aS7zEphY/OqtrBtdtwmCbJwy7PgVh
	 EcIL7S0rL41NRmrW549JKC1oDuM8FvcP2Yvj/qaNQUiAY93SP/346592ZKwXuQdy7p054
	 ZzWUWVQmvmRMZSgn+TkSF+du3eAAzG3bjG2xPGRO0HEA/T1ezddLsSt19ub4jzbEN+MtZ
	 SS6LfXo/JQr2vKGY54kQYqcNisCL6q+vpsXe3/VEg17iEe9ZYhtlSk2d0dZ4XoXVm78Gp
	 kDA4yNuF3Wcc7ntKGTkyfWswK5aJnUieZ8O9VBtxXlP8yeqwodfGdRETPtoMbU8IpOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833302;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
	b=eoEfM73OG2sTZrBtWkHortVP/CvuMbE1UGrOllJ5feH94+GuqYgVPwvWSWbvwbmEFcrP
	 1ZOCWm20We5sNJVCI/lvoOOqh7owvcOTxOGLuvEOvp4+NCmSJxWy99lYMwWxqeyDnnL2R
	 j12XljqwGQW1Xf6mXDG9Tx8/e2dnbEfvVJLnuKudiVoD225QOUTkS5FynRq6m3HiF9Vt4
	 UmdzGJyhZqss8SPTGtnnVjZaUZLnJYtDn0Ph4AoaNU/Ex3pmtUkrUra48qFq5l/a23k29
	 NH5hmkJT/W1gqjCcw9i9jcPEzL1MhHYOhL2Pxd89QeB4JxLc6rK01PguS8Fz15QydFw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796833302;
	bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qomd95OIyuKj520A2QB7JZEXEgEq9noWam7Vd73tLoUApORLu0qu/+lGAnmKteNZX
	 flDEg9iPp4v9o4n7FL+QMkQufPCA6DVtjFkVLSYYzFWYyavDnG4CGiH7JUoJrPOkI3
	 Ex/zAhhrMsZKS1Q1aVRaBiEHV+YmU3wnJR+JmPkM87PXHcxp5zyM/C50fSPN7jy+nL
	 PgihnyaDPIAsXc2I9W3QxMA7P6D1Xdv2h3f8bYTLznzrHxWvMGx2mfITGDCnQ12oWh
	 wIQiDBkfKHF0NInGqSWPMZEptOr/2Xdyz6LrozdxwbLPgM+RAmuIEvP4IAhz20jMmF
	 0o5PwVc9bdjQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B0538110A;
	Wed,  9 Dec 2026 16:21:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 35D4818CE
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 30C4960A9B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8kMVXZWe9PPt for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 03:05:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3BCB260A98
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1145"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1145; helo=mail-yw1-x1145.google.com;
 envelope-from=3e8uyawckd8gx02521wu22uzs.q20w17sz-aw5sr-zo1zw676.26826z.25u@flex--jmoroni.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=dC+eWGfV
Received: from mail-yw1-x1145.google.com (mail-yw1-x1145.google.com
 [IPv6:2607:f8b0:4864:20::1145])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3BCB260A98
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:05:32 +0000 (UTC)
Received: by mail-yw1-x1145.google.com with SMTP id
 00721157ae682-8b155f4eb8eso9200147b3.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 08 Dec 2026 19:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796785531; x=1797390331; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
 b=dC+eWGfVHv+J88cHsj6bU6+tMLp0NDg7meR1sanCEmcuh4d0lO3beGo/KolbvKd9jU
 18F+ABLGRhlzwySfbApIiRhZWIRa8aBfG0TqObJvppBy2IfgdE0foxdh+vq4LrCHmkKz
 fhf0Xt2fbX6Y0SN376P7QHlyorM9srVyVGdSol8WVdSBx8tSuuCk7FhTn9Bk8/F1A0qC
 p1OTf/zw1fR2i9r1wbqxBPtFuqgDpYzAJ80pnLtb3NCcrjJbEhKh++6HGe24xd2O/JL7
 qnAvx4KdTY7I8oNiIPhMdPVaq/ABRtuswSpu36xcYDffUU+VrW2++6WHkCudrm57UXFU
 G6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796785531; x=1797390331;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CIbHd1eOLjBky8PBztT1h1K4fAyNo2mJV6fB/T2vhJI=;
 b=YDfO0IehgsTm5laA2nWKjRMk8tThXDylAR9Sth4VxEXAGZ75O6QpwM+fdL/06DHyzh
 wprOlUpCwQGUbvuR0d9zEUomzvmbvQyyPuA81FCC4qunyT5uCE6bC9VAqSiRK2wZ04fX
 6ZKlgREhR5G3P2ypqY06qfj1b5A42thax+XVBQOKMmhQP6cOQHqJZxwuoCXZRGXzfTI6
 YfhkIOmq6EQ6FaGsGR+wodff4MX62ihqENmevPVlAjNo90TnaN//qkhJbdy7xwkCatEQ
 2BFCd7wChfxenDU6tY3V9Xy5pPPhPZbeiZZFjUjExHvd3F7CddEsKcGwdYwnI/DKrTvp
 h9zA==
X-Gm-Message-State: AB4q+uHuPuNJyZXl5MsGmiSiscIY+k5bAQrcO1Zj+HLaMfd1lRRyi6/S
 ro6Q2BPVJOwxAjQYb1L/33yyZZ4zEzlHTeavUocEiJpUR0/22H2MPTdTZc124Y1qKXkDEONDoWU
 zbvI2Rb3sTXMccnoMeKDS9iXRu7lGcyTBFrzVR3V8/UB7akwscd75ynnkfjAzyMURMOddFEhtM5
 NIXrSE4yLRRLr3IxoAI3MK/XGpdc7DQyhRRzZJvWdt4Gw207BerSlCnuQ=
X-Received: from ywtt20.prod.google.com ([2002:a05:690c:a594:b0:8b4:d8f1:cc81])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:60c6:b0:8b4:da4e:ef2f
 with SMTP id 00721157ae682-8b735aa1493mr4253677b3.30.1796785531081; Tue, 08
 Dec 2026 19:05:31 -0800 (PST)
Date: Wed,  9 Dec 2026 03:05:20 +0000
In-Reply-To: <20261209030522.1257086-1-jmoroni@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030522.1257086-2-jmoroni@google.com>
Subject: [PATCH iwl-net 1/3] idpf: reset the device before removing the RDMA
 aux devices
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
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
devices are left in place and no AFTER_RESET event is sent. They are
intentionally left in place since the HW has not been confirmed to
be in reset, so removing them would potentially release memory that
may still be in use. IDPF_HR_FUNC_RESET stays set in that case, so
the driver keeps treating a reset as in progress.

Tested on an idpf VF (GEN3 HW) together with the irdma change that
waits for the event. In 3/3 test cases, the new event was emitted
about 3 seconds after the reset was requested. Prior to this change,
the aux device was removed ~2 seconds _before_ the reset was even
requested.

Fixes: bf86a012e676 ("idpf: implement remaining IDC RDMA core callbacks and handlers")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf.h     |  3 ++-
 drivers/net/ethernet/intel/idpf/idpf_idc.c |  5 +++--
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 22 +++++++++++++++-------
 include/linux/net/intel/iidc_rdma.h        |  1 +
 4 files changed, 21 insertions(+), 10 deletions(-)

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
diff --git a/include/linux/net/intel/iidc_rdma.h b/include/linux/net/intel/iidc_rdma.h
index 8baad1082042..3a85005c3af4 100644
--- a/include/linux/net/intel/iidc_rdma.h
+++ b/include/linux/net/intel/iidc_rdma.h
@@ -18,6 +18,7 @@ enum iidc_rdma_event_type {
 	IIDC_RDMA_EVENT_AFTER_TC_CHANGE,
 	IIDC_RDMA_EVENT_WARN_RESET,
 	IIDC_RDMA_EVENT_CRIT_ERR,
+	IIDC_RDMA_EVENT_AFTER_RESET,
 	IIDC_RDMA_EVENT_NBITS		/* must be last */
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

