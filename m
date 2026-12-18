Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E99606A682
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MW/gKkLx;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iidQeLUz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 812A340EF4;
	Fri, 18 Dec 2026 16:27:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-NFIwVhdFEp; Fri, 18 Dec 2026 16:27:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E89440F31
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797611277;
	b=AHe+HpEy2XAjEdA3/JG+PIJgbDwFhtpVGlIGvLuwUEhC+4EMneVI4xa1+r8p0W90hRkO
	 0CsJ9tPefWUCd6syvwemQH9S5aIHAZNxD8GTqHQB4gpbDXbfsQ3Yq5pMqG9lEbj3ZAqf2
	 yPq6iEXLSzKmLiDvPPcAjGDb+YfyRMthpA5E0lU6rWOo5wXJLAB2UDSED34NnF/aHbxZl
	 cXUm8wXMrmm0cW0JTuC3QEYuALn1mWTIT18KKbk7ZdTf/ygSUdNAPUbBsHG0r6aRrIqGl
	 +GylUrQLt99odRCCP0U9DJieYuWMtwKMxjxKND0LxfxGtmCR8pgeqhxkHI+0Kl1fbbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611277;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=o/XFpFnm0NuAea7dipOimeEAAmT3XIrjxp9iP/EBNjI=;
	b=YyczQ8PT2MCNgtietEj+mHTCU9zywwb6MpCnK4iljmodUqf40hpZuUivgyIU3U6kRFsr
	 UOE3XQ4N70UCsfGDMHiX7CM3RjwxEzdyFSoL+vzx5ZXhFFNziND8rOj2psxi0F3Ka6gVv
	 HaGDNNhdEFoJ6ThPZx/ikxIZeCJChOcs6nWUMlHrbPzJ3hEzZfN4pJsZxgINuJclSz9TP
	 lFuSIGIjms8JE8SDyq8ByNPpnwk+DVgqMpsYbckmdzL5lFiZFv1B93HoeGyHip3J6M6ji
	 gOIAXU8Uoz4jn7RCwK7QEKJaqyDHhf9+YxqbbL20c7Xd5j98/nRgfsKX4uhYI0iJPbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797611277;
	bh=o/XFpFnm0NuAea7dipOimeEAAmT3XIrjxp9iP/EBNjI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MW/gKkLxKK8qR1pBti0yTEvZLL3yQ/xf8xf3W9Jw4Abeaum6zma7XFb4O4wcjRvZy
	 Vc7P7q9amevBuDr+A09i7zgVYK4RejKHlucZBPB5+9Y589VYkasdYA12pxVzYO/IQI
	 VXaBwheOvy+h1SQgT3WHhDcl0VXBizWcR8lN9ZOrjLbFh6i/YqFXdP9977J/p+ayK7
	 WMs5lk1UXlgyafzQtuUTZFF99OFwkhBzUnMFFqcfP0jBpvP6GzrJ7oPdw014caqyYd
	 kBElnf2ihdQ697SftHVz1eFqIjRhcDeLWLzmYlq2VJXJ5mW4lSxRBAcSLCBnOF/TYT
	 Zm5IJdlmnCC8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E89440F31;
	Fri, 18 Dec 2026 16:27:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B46825C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:27:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 60C4B400A9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:27:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t8KScqVXVIQd for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 16:27:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D358D40097
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=emil.s.tantilov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=iidQeLUz
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D358D40097
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797611275; x=1829147275;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=o/XFpFnm0NuAea7dipOimeEAAmT3XIrjxp9iP/EBNjI=;
 b=iidQeLUzKBKW+CNH5NK3NlQ4FX9cfRPdVEcfRluRb8XFnDCq1DlMxA4+
 2CcJGDAm4V4W7McOtiCd1A5M4wlmhl1xjIohu+VrS8MA/m9tE3LmTbwla
 1CQ0vt9W+OJMPdIXE8HQ4PrEa7AnPmBg4kkaYlgDJF2bjeqzCo5b616om
 A/gba5IsQt19pAqhW/J2uuODBPBCGNEpybwZQmQWwSID84ZiQdOcYYy8H
 CMrMZBXqXX6VBaEmpJrIQrUZY4z3UyEwHmCoPFS/IDi4AN6CBHHCsqdfr
 cPuMXaeNX9tGx0HfsiVZ7lhYhCDiZX267IYGQGEazsF+wbsZYMjtryFDw g==;
X-CSE-ConnectionGUID: Z4sKH0uMSYOcYr9dGsjnbg==
X-CSE-MsgGUID: lp+laDGeRyKe2oZyszgR9g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6781795"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6781795"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:27:53 -0800
X-CSE-ConnectionGUID: 9jru44D+TKSRygSLqNAt3A==
X-CSE-MsgGUID: eneQp0chRrWEUa2Xkgig1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18134213"
Received: from coyote-pass-p6-34563.jf.intel.com ([10.166.80.105])
 by orviesa002.jf.intel.com with ESMTP; 18 Dec 2026 08:27:53 -0800
From: Emil Tantilov <emil.s.tantilov@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: aleksander.lobakin@intel.com, przemyslaw.kitszel@intel.com,
 joshua.a.hay@intel.com, decot@google.com, willemb@google.com
Subject: [PATCH iwl-net] idpf: quiesce completion queue cleaners before the SW
 marker poll
Date: Fri, 18 Dec 2026 08:08:55 -0800
Message-Id: <20261218160855.38591-1-emil.s.tantilov@intel.com>
X-Mailer: git-send-email 2.37.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 9d39447051a0 ("idpf: remove SW marker handling from NAPI"),
idpf_wait_for_sw_marker_completion() polls the completion queue for the
SW markers of a Tx queue disable from process context, and writes back
next_to_clean and GEN_CHK. Other cleaners of the same completion queue
still run while it does:
- NAPI, as idpf_vport_stop() and the idpf_vport_open() unwind send
  DISABLE_QUEUES with the vector interrupts and NAPI still enabled. The
  marker raises the interrupt, and NAPI logs "Unknown TX completion
  type: 5" and moves past it.
- On the XDPSQs, the libeth cleanup timer and ndo_xdp_xmit().
A marker consumed before the poll starts fails the disable with "Failed
to receive marker packets" after 500 ms. Otherwise both sides write
next_to_clean and GEN_CHK, and the pair can go stale or out of sync.

Introduce idpf_vport_intr_dis(), which disables NAPI with
idpf_vport_intr_napi_dis_all(), writes the vector DYN_CTL registers to
0 and disables DIM with idpf_vport_intr_dis_dim_all(), and is called
before DISABLE_QUEUES in idpf_vport_stop() and the idpf_vport_open()
unwind. NAPI goes first, as a poll that napi_disable() waits for
re-arms its vector on completion. The device flushes the completion
queue when it posts a marker, so the masked vectors do not delay it.

Clear IDPF_VPORT_UP at the start of idpf_vport_stop() and check it in
idpf_xdp_xmit(), as a link event can turn the carrier back on during
the stop. idpf_xdpsqs_quiesce() then waits for ndo_xdp_xmit() calls in
flight and cancels the XDPSQ timers.

idpf_qp_disable() now also disables NAPI before writing its vector to 0,
and cancels the timers of the pair's XDP and XSk SQs. XDP_TX from other
vectors and ndo_xdp_xmit() can still clean the pair's XDPSQ; that path
is not fenced here.

The open unwind from before the vectors were enabled now only deletes
the NAPIs. It used to call napi_disable() on NAPIs that were never
enabled, which hangs.

Fixes: 9d39447051a0 ("idpf: remove SW marker handling from NAPI")
Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
Fixes: 87b8ee64685b ("idpf: Fix error handling in idpf_vport_open()")
Reviewed-by: Joshua Hay <joshua.a.hay@intel.com>
Signed-off-by: Emil Tantilov <emil.s.tantilov@intel.com>
---
Issue was seen sporadically in testing. To reproduce,
set net.core.busy_poll=50, generate traffic via iperf -c -P 64 -t 0,
and run a script in the background that does ifdown/up with 2/3 seconds
sleep in between. Check dmesg for:

  idpf 0000:83:00.0 ens801f0: Unknown TX completion type: 5
  idpf 0000:83:00.0 ens801f0: Failed to receive marker packets

XDP was tested by sending a burst over ndo_xdp_xmit() from two CPUs with
xdp-trafficgen udp -t 2 -n 100000 <ifname>, and bringing the interface
down 0.5-0.8 s later. Without this patch, the XDPSQ cleanup timers of both
CPUs fired while DISABLE_QUEUES was outstanding (it took about 660 ms to
complete), the marker polls of those two XDPSQs timed out after 500 ms each,
and the kernel logs:

  idpf 0000:83:00.0 ens801f0: Failed to receive marker packets

The issue is not HW specific.

 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 16 +++++++++---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 29 ++++++++++++++++++---
 drivers/net/ethernet/intel/idpf/idpf_txrx.h |  1 +
 drivers/net/ethernet/intel/idpf/xdp.c       | 29 ++++++++++++++++++++-
 drivers/net/ethernet/intel/idpf/xdp.h       |  1 +
 5 files changed, 69 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f186204..0332ffd41d5ac 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1017,8 +1017,13 @@ static void idpf_vport_stop(struct idpf_vport *vport, bool rtnl)
 	if (!test_bit(IDPF_VPORT_UP, np->state))
 		goto unlock;
 
+	/* Link events and ndo_xdp_xmit() now see the vport as down */
+	clear_bit(IDPF_VPORT_UP, np->state);
 	netif_carrier_off(vport->netdev);
 	netif_tx_disable(vport->netdev);
+	/* The SW marker poll in DISABLE_QUEUES must not race other cleaners */
+	idpf_vport_intr_dis(rsrc);
+	idpf_xdpsqs_quiesce(vport);
 
 	chunks = &adapter->vport_config[vport->idx]->qid_reg_info;
 
@@ -1040,7 +1045,6 @@ static void idpf_vport_stop(struct idpf_vport *vport, bool rtnl)
 	idpf_xdp_rxq_info_deinit_all(rsrc);
 	idpf_vport_queues_rel(vport, rsrc);
 	idpf_vport_intr_rel(rsrc);
-	clear_bit(IDPF_VPORT_UP, np->state);
 
 unlock:
 	if (rtnl)
@@ -1601,7 +1605,7 @@ static int idpf_vport_open(struct idpf_vport *vport, bool rtnl)
 	if (err) {
 		dev_err(&adapter->pdev->dev, "Failed to configure queues for vport %u, %d\n",
 			vport->vport_id, err);
-		goto rxq_deinit;
+		goto intr_dis;
 	}
 
 	err = idpf_send_map_unmap_queue_vector_msg(adapter, rsrc, vport_id,
@@ -1609,7 +1613,7 @@ static int idpf_vport_open(struct idpf_vport *vport, bool rtnl)
 	if (err) {
 		dev_err(&adapter->pdev->dev, "Failed to map queue vectors for vport %u: %d\n",
 			vport->vport_id, err);
-		goto rxq_deinit;
+		goto intr_dis;
 	}
 
 	err = idpf_send_enable_queues_msg(vport);
@@ -1647,9 +1651,15 @@ static int idpf_vport_open(struct idpf_vport *vport, bool rtnl)
 disable_vport:
 	idpf_send_disable_vport_msg(adapter, vport_id);
 disable_queues:
+	idpf_vport_intr_dis(rsrc);
+	idpf_xdpsqs_quiesce(vport);
 	idpf_send_disable_queues_msg(vport);
+	idpf_send_map_unmap_queue_vector_msg(adapter, rsrc, vport_id, false);
+	goto rxq_deinit;
 unmap_queue_vectors:
 	idpf_send_map_unmap_queue_vector_msg(adapter, rsrc, vport_id, false);
+intr_dis:
+	idpf_vport_intr_dis(rsrc);
 rxq_deinit:
 	idpf_xdp_rxq_info_deinit_all(rsrc);
 intr_deinit:
diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d59..7b4c5d00d46c1 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -1254,8 +1254,17 @@ static int idpf_qp_disable(const struct idpf_vport *vport,
 	q_vector = idpf_find_rxq_vec(vport, qid);
 	netif_stop_subqueue(vport->netdev, qid);
 
-	writel(0, q_vector->intr_reg.dyn_ctl);
 	napi_disable(&q_vector->napi);
+	writel(0, q_vector->intr_reg.dyn_ctl);
+
+	/* The SW marker poll must not race the XDP/XSK SQ cleanup timers */
+	for (u32 i = 0; i < qs->num; i++) {
+		const struct idpf_queue_ptr *q = &qs->qs[i];
+
+		if (q->type == VIRTCHNL2_QUEUE_TYPE_TX &&
+		    idpf_queue_has(XDP, q->txq))
+			libeth_xdpsq_deinit_timer(q->txq->timer);
+	}
 
 	err = idpf_send_disable_queue_set_msg(qs);
 	if (err) {
@@ -4271,17 +4280,31 @@ static void idpf_vport_intr_dis_dim_all(struct idpf_q_vec_rsrc *rsrc)
 	}
 }
 
+/**
+ * idpf_vport_intr_dis - Disable NAPI, the interrupts and DIM of the vport
+ * @rsrc: pointer to queue and vector resources
+ */
+void idpf_vport_intr_dis(struct idpf_q_vec_rsrc *rsrc)
+{
+	idpf_vport_intr_napi_dis_all(rsrc);
+
+	for (u16 v_idx = 0; v_idx < rsrc->num_q_vectors; v_idx++)
+		writel(0, rsrc->q_vectors[v_idx].intr_reg.dyn_ctl);
+
+	idpf_vport_intr_dis_dim_all(rsrc);
+}
+
 /**
  * idpf_vport_intr_deinit - Release all vector associations for the vport
  * @vport: main vport structure
  * @rsrc: pointer to queue and vector resources
+ *
+ * Vectors that were enabled must be disabled with idpf_vport_intr_dis() first.
  */
 void idpf_vport_intr_deinit(struct idpf_vport *vport,
 			    struct idpf_q_vec_rsrc *rsrc)
 {
 	idpf_vport_intr_dis_irq_all(rsrc);
-	idpf_vport_intr_napi_dis_all(rsrc);
-	idpf_vport_intr_dis_dim_all(rsrc);
 	idpf_vport_intr_napi_del_all(rsrc);
 	idpf_vport_intr_rel_irq(vport, rsrc);
 }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
index fe0c913f9bb95..bd4cbae9c8011 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
@@ -1098,6 +1098,7 @@ void idpf_vport_intr_rel(struct idpf_q_vec_rsrc *rsrc);
 int idpf_vport_intr_alloc(struct idpf_vport *vport,
 			  struct idpf_q_vec_rsrc *rsrc);
 void idpf_vport_intr_update_itr_ena_irq(struct idpf_q_vector *q_vector);
+void idpf_vport_intr_dis(struct idpf_q_vec_rsrc *rsrc);
 void idpf_vport_intr_deinit(struct idpf_vport *vport,
 			    struct idpf_q_vec_rsrc *rsrc);
 int idpf_vport_intr_init(struct idpf_vport *vport,
diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index cbccd45467681..fc206909cd92f 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -228,6 +228,32 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport)
 	}
 }
 
+/**
+ * idpf_xdpsqs_quiesce - stop the cleaners of the XDPSQs before disabling them
+ * @vport: vport whose XDPSQs are about to be disabled
+ *
+ * Must be called with IDPF_VPORT_UP clear and NAPI disabled, so that neither
+ * ndo_xdp_xmit() nor XDP_TX can queue the cleanup timers again.
+ */
+void idpf_xdpsqs_quiesce(const struct idpf_vport *vport)
+{
+	u32 sqs;
+
+	if (!idpf_xdp_enabled(vport))
+		return;
+
+	/* Wait for ndo_xdp_xmit() calls that saw the vport up */
+	synchronize_net();
+
+	sqs = vport->dflt_qv_rsrc.xdp_txq_offset;
+	for (u32 i = sqs; i < vport->num_txq; i++) {
+		struct idpf_tx_queue *xdpsq = vport->txqs[i];
+
+		if (idpf_queue_has(XDP, xdpsq))
+			libeth_xdpsq_deinit_timer(xdpsq->timer);
+	}
+}
+
 static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
 			      bool gen)
 {
@@ -369,7 +395,8 @@ int idpf_xdp_xmit(struct net_device *dev, int n, struct xdp_frame **frames,
 	const struct idpf_vport *vport = np->vport;
 	u32 xdp_txq_offset;
 
-	if (unlikely(!netif_carrier_ok(dev) || !vport->link_up))
+	if (unlikely(!netif_carrier_ok(dev) || !vport->link_up ||
+		     !test_bit(IDPF_VPORT_UP, np->state)))
 		return -ENETDOWN;
 
 	xdp_txq_offset = vport->dflt_qv_rsrc.xdp_txq_offset;
diff --git a/drivers/net/ethernet/intel/idpf/xdp.h b/drivers/net/ethernet/intel/idpf/xdp.h
index 63e56f7d43e00..822a8d148137b 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.h
+++ b/drivers/net/ethernet/intel/idpf/xdp.h
@@ -17,6 +17,7 @@ void idpf_xdp_copy_prog_to_rqs(const struct idpf_q_vec_rsrc *rsrc,
 
 int idpf_xdpsqs_get(const struct idpf_vport *vport);
 void idpf_xdpsqs_put(const struct idpf_vport *vport);
+void idpf_xdpsqs_quiesce(const struct idpf_vport *vport);
 
 u32 idpf_xdpsq_poll(struct idpf_tx_queue *xdpsq, u32 budget);
 bool idpf_xdp_tx_flush_bulk(struct libeth_xdp_tx_bulk *bq, u32 flags);
-- 
2.37.3

