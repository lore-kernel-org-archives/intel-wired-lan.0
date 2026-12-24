Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D67606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 00:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ahem7Kl5;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BAQHbZvt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99F2740C85;
	Thu, 24 Dec 2026 00:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ds3pNe33e0Xf; Thu, 24 Dec 2026 00:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 246B440B33
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798073681;
	b=mmjjc8y1qm75SXatb/BPMJKqBXoaCqi4AYI4QLA4C/Fcp3/xNs7Gbuvzu6giK8TGXsxg
	 Yax53iA30fnbK0jObcuvN7CPiWimt9NHTVz3+P2IRP0+fdc9btfG7aoVWFXBgEA4htLE/
	 g3q6GdWMlY5ZRMsQr5bmwO1bCUbeUi4utIBHlQoUlWBvbuLDY+Wi/0SoCB1z8drkbNOts
	 HBLMTUrOn3KSWNjeV7JPqBDjl5JNm51TY45PflMtaW+iaNBVt44HhodhHlFqY8lJzCevu
	 F57DbGONcLL8BmK7s3OeA6/bqH/a3PA2SmMevUeQVLCBLF3mCu94WBG9x4pKqHMYpoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798073681;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=o/4mlhexufKmK+OAvB6TVCpzf/AZpc/LmdnwCLK5/PE=;
	b=fftFvMgbEB/Lt7CN4u2IU9ozOXjSQm7SrMzawcrv2boDZO6sYnztnhhn/EM6WMTjuZq+
	 OEfM/1ozRrsQQ4m2cB5w0QPDvk/dK7imbFmLMDoAF2MRaOJvR/ATYQumBo2sWUnqDaI7L
	 ymLvTU596eUY+oigZNvS2GIfaiT4c0mP+Zr5jWOpsUKHE1AzLBcCw1UpLIt9vRHbb+MCO
	 sGek5qaxXsIW83Tcdm3XzsGXWN3GyYPmLgSmA48fTdESisoUSOAKx7BS2A9/O197hHFk3
	 nXW9ApohVu/hw95jdM0zg+RM4A+xI5ViKfFsa8Z+mDSEbVe+ibpB2VaOes+HgHWsB1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798073681;
	bh=o/4mlhexufKmK+OAvB6TVCpzf/AZpc/LmdnwCLK5/PE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ahem7Kl57zBBIg7IPEExrVbP1fsGrSjUj6jFnJjUKRrb641NHprTWl87H8MB/j3W+
	 9O5KySMu2u6rgtpE8unKo7YShBE9YyTPmjUd3QuzjmvB/s72bTJV1fwWPbZGaIDZw5
	 TmlEZmxwpNJjDNSSThuO1yRRzFBdC/cAmjVpckcU0+Nd3a+6OaJvQaHZHQnCNE3Umn
	 QcSJEnmjwPMaiSeB/y+o8ul9z8OYqNKxYJctHdrneCcRwa00uxDNzwPkZwPMDXKaln
	 3paTb35H/beElb5/si8zjV0sZHWnfFpdTKrJhJ/Aoi3lLWMGCHMiMG/lK4atKVPT9q
	 pTbNoQPTzAiyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 246B440B33;
	Thu, 24 Dec 2026 00:54:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AC512A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 00:54:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1C21A400FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 00:54:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KzVhCNo56wJI for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 00:54:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1AE9A4008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=emil.s.tantilov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=BAQHbZvt
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1AE9A4008F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 00:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798073678; x=1829609678;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=o/4mlhexufKmK+OAvB6TVCpzf/AZpc/LmdnwCLK5/PE=;
 b=BAQHbZvt1NNk6MoQEmfRzmJEI5LkOXeZ2F9oreb1vJIWyaNZ+EEb10WC
 0S8wWfg+ONC8aC2G87PRu7PYmbltFgi8hU71VsUA5nnv3YStFzhjvbcwV
 Q8g0lIAsyJxfQrhPRfw+Qecn/eL1AJ92VO9UjiPhynl+CuQap9l4t06WC
 doC7I0vhf7RR9CKGH9s2Eox7R0uCn9Nm63RsaiU61qV3Gs7B+yX4r8ywy
 w89w+vDBBY9J6N4zFYAc3buuuCcfzBGtVVn3iAP3EUh8J1F1Z9P8EENvT
 waz/aYVX23J4R+f8b0jnrBsVpbRXZc03e//vfgv/bzpEuead75087LFGL Q==;
X-CSE-ConnectionGUID: GMMK/JCpR/KbzCHNjKDVqw==
X-CSE-MsgGUID: OKMRDZkVQqqx8MESla5Msw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7128575"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7128575"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 16:54:34 -0800
X-CSE-ConnectionGUID: X6hILK6/Qmu15gSI914g6w==
X-CSE-MsgGUID: UHpfPFDFQyaLxRViTTDnIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="17192496"
Received: from coyote-pass-p6-34563.jf.intel.com ([10.166.80.105])
 by orviesa009.jf.intel.com with ESMTP; 23 Dec 2026 16:54:34 -0800
From: Emil Tantilov <emil.s.tantilov@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: emil.s.tantilov@intel.com, aleksander.lobakin@intel.com,
 przemyslaw.kitszel@intel.com, joshua.a.hay@intel.com, decot@google.com,
 willemb@google.com
Subject: [PATCH iwl-net v2] idpf: quiesce completion queue cleaners before the
 SW marker poll
Date: Wed, 23 Dec 2026 16:35:31 -0800
Message-Id: <20261224003531.55024-1-emil.s.tantilov@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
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

Introduce idpf_vport_intr_dis(), which disables NAPI, writes the vector
DYN_CTL registers to 0 and disables DIM, and is called before
DISABLE_QUEUES in idpf_vport_stop() and the idpf_vport_open() unwind.
NAPI goes first, and synchronize_net() waits for a poll that has
completed NAPI but not yet re-armed its vector. The device flushes the
completion queue when it posts a marker, so the masked vectors do not
delay it.

Clear IDPF_VPORT_UP in idpf_vport_stop() before the vectors and queues
are disabled, instead of at the end, and check it in idpf_xdp_xmit(), as
a link event can turn the carrier back on during the stop. The MAC
filters are removed from HW right before that: once the vport is not up,
a filter that ndo_set_rx_mode() deletes is only dropped from the list,
and would stay in HW. idpf_vport_intr_dis() runs after IDPF_VPORT_UP is
cleared, so its synchronize_net() also waits for the ndo_xdp_xmit()
calls that saw the vport up, and idpf_xdpsqs_deinit_timers() then
cancels the XDPSQ timers. It checks num_xdp_txq rather than xdp_prog,
which a detach during remove clears without releasing the XDPSQs.

idpf_qp_disable() now disables NAPI and the interrupt of its vector in
the same order, and cancels the timers of the pair's XDP and XSk SQs.
XDP_TX from other vectors and ndo_xdp_xmit() can still clean the pair's
XDPSQ and queue its timer again; that path is not fenced here.

The open unwind from before the vectors were enabled now only deletes
the NAPIs. It used to call napi_disable() on NAPIs that were never
enabled, which hangs.

Fixes: 9d39447051a0 ("idpf: remove SW marker handling from NAPI")
Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
Fixes: 87b8ee64685b ("idpf: Fix error handling in idpf_vport_open()")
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

Changes in v2:
- Remove the MAC filters from HW before clearing IDPF_VPORT_UP, so that
  a concurrent ndo_set_rx_mode() cannot drop a filter from the list
  without deleting it in HW.
- Call synchronize_net() between disabling NAPI and writing the vectors
  to 0, so that a poll that has completed NAPI cannot re-arm its vector.
  idpf_vport_intr_dis() and idpf_qp_disable() share this in
  idpf_qvecs_dis(), with one grace period for all the vectors of the
  vport.
- Remove idpf_vport_intr_napi_dis_all(), which has no callers left.
- Rename idpf_xdpsqs_quiesce() to idpf_xdpsqs_deinit_timers() and drop
  its synchronize_net(): the one in idpf_vport_intr_dis() runs after
  IDPF_VPORT_UP is cleared and already waits for the ndo_xdp_xmit()
  calls that saw the vport up. Check num_xdp_txq instead of xdp_prog
  in it, as an XDP detach during remove clears xdp_prog without
  releasing the XDPSQs.
- Add idpf_xdpsq_deinit_timer() to cancel the timer of one XDPSQ,
  shared by idpf_xdpsqs_deinit_timers() and idpf_qp_disable().
- Update the commit message accordingly, and note that ndo_xdp_xmit()
  and XDP_TX from other vectors can still queue the timer of the pair's
  XDPSQ again during idpf_qp_disable().
- Drop the Reviewed-by tag from Joshua Hay due to the changes above.

v1: https://lore.kernel.org/intel-wired-lan/20261218160855.38591-1-emil.s.tantilov@intel.com/

 drivers/net/ethernet/intel/idpf/idpf_lib.c  | 20 ++++++--
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 52 +++++++++++++++------
 drivers/net/ethernet/intel/idpf/idpf_txrx.h |  1 +
 drivers/net/ethernet/intel/idpf/xdp.c       | 35 +++++++++++++-
 drivers/net/ethernet/intel/idpf/xdp.h       |  2 +
 5 files changed, 90 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f186204..a22b57a4bcaf6 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1017,8 +1017,15 @@ static void idpf_vport_stop(struct idpf_vport *vport, bool rtnl)
 	if (!test_bit(IDPF_VPORT_UP, np->state))
 		goto unlock;
 
+	/* Remove the MAC filters from HW before clearing IDPF_VPORT_UP */
+	idpf_remove_features(vport);
+	/* Link events and ndo_xdp_xmit() now see the vport as down */
+	clear_bit(IDPF_VPORT_UP, np->state);
 	netif_carrier_off(vport->netdev);
 	netif_tx_disable(vport->netdev);
+	/* The SW marker poll in DISABLE_QUEUES must not race other cleaners */
+	idpf_vport_intr_dis(rsrc);
+	idpf_xdpsqs_deinit_timers(vport);
 
 	chunks = &adapter->vport_config[vport->idx]->qid_reg_info;
 
@@ -1033,14 +1040,11 @@ static void idpf_vport_stop(struct idpf_vport *vport, bool rtnl)
 	if (test_and_clear_bit(IDPF_VPORT_DEL_QUEUES, vport->flags))
 		idpf_send_delete_queues_msg(adapter, chunks, vport_id);
 
-	idpf_remove_features(vport);
-
 	vport->link_up = false;
 	idpf_vport_intr_deinit(vport, rsrc);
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
+	idpf_xdpsqs_deinit_timers(vport);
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
index e3a68b4e97d59..a2e703c23e503 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -1098,6 +1098,23 @@ static void idpf_qvec_ena_irq(struct idpf_q_vector *qv)
 		idpf_vport_intr_update_itr_ena_irq(qv);
 }
 
+/**
+ * idpf_qvecs_dis - Disable NAPI, then the interrupts of the vectors
+ * @q_vectors: vectors to disable
+ * @num_q_vectors: number of vectors
+ */
+static void idpf_qvecs_dis(struct idpf_q_vector *q_vectors, u16 num_q_vectors)
+{
+	for (u16 i = 0; i < num_q_vectors; i++)
+		napi_disable(&q_vectors[i].napi);
+
+	/* A poll past napi_complete_done() can still re-arm its vector */
+	synchronize_net();
+
+	for (u16 i = 0; i < num_q_vectors; i++)
+		writel(0, q_vectors[i].intr_reg.dyn_ctl);
+}
+
 /**
  * idpf_vector_to_queue_set - create a queue set associated with the given
  *			      queue vector
@@ -1254,8 +1271,15 @@ static int idpf_qp_disable(const struct idpf_vport *vport,
 	q_vector = idpf_find_rxq_vec(vport, qid);
 	netif_stop_subqueue(vport->netdev, qid);
 
-	writel(0, q_vector->intr_reg.dyn_ctl);
-	napi_disable(&q_vector->napi);
+	idpf_qvecs_dis(q_vector, 1);
+
+	/* The SW marker poll must not race the XDP/XSK SQ cleanup timers */
+	for (u32 i = 0; i < qs->num; i++) {
+		const struct idpf_queue_ptr *q = &qs->qs[i];
+
+		if (q->type == VIRTCHNL2_QUEUE_TYPE_TX)
+			idpf_xdpsq_deinit_timer(q->txq);
+	}
 
 	err = idpf_send_disable_queue_set_msg(qs);
 	if (err) {
@@ -3899,16 +3923,6 @@ static void idpf_vport_intr_napi_del_all(struct idpf_q_vec_rsrc *rsrc)
 		netif_napi_del(&rsrc->q_vectors[v_idx].napi);
 }
 
-/**
- * idpf_vport_intr_napi_dis_all - Disable NAPI for all q_vectors in the vport
- * @rsrc: pointer to queue and vector resources
- */
-static void idpf_vport_intr_napi_dis_all(struct idpf_q_vec_rsrc *rsrc)
-{
-	for (u16 v_idx = 0; v_idx < rsrc->num_q_vectors; v_idx++)
-		napi_disable(&rsrc->q_vectors[v_idx].napi);
-}
-
 /**
  * idpf_vport_intr_rel - Free memory allocated for interrupt vectors
  * @rsrc: pointer to queue and vector resources
@@ -4271,17 +4285,27 @@ static void idpf_vport_intr_dis_dim_all(struct idpf_q_vec_rsrc *rsrc)
 	}
 }
 
+/**
+ * idpf_vport_intr_dis - Disable NAPI, the interrupts and DIM of the vport
+ * @rsrc: pointer to queue and vector resources
+ */
+void idpf_vport_intr_dis(struct idpf_q_vec_rsrc *rsrc)
+{
+	idpf_qvecs_dis(rsrc->q_vectors, rsrc->num_q_vectors);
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
index cbccd45467681..53b1b64b4b142 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -228,6 +228,38 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport)
 	}
 }
 
+/**
+ * idpf_xdpsq_deinit_timer - cancel the cleanup timer of an XDPSQ
+ * @txq: Tx queue, ignored if it is not an XDPSQ
+ */
+void idpf_xdpsq_deinit_timer(const struct idpf_tx_queue *txq)
+{
+	if (idpf_queue_has(XDP, txq))
+		libeth_xdpsq_deinit_timer(txq->timer);
+}
+
+/**
+ * idpf_xdpsqs_deinit_timers - cancel the cleanup timers of the XDPSQs
+ * @vport: vport whose XDPSQs are about to be disabled
+ *
+ * Must be called after idpf_vport_intr_dis(), with IDPF_VPORT_UP already
+ * clear: its grace period then waits for the ndo_xdp_xmit() calls that saw
+ * the vport up, so that neither ndo_xdp_xmit() nor XDP_TX can queue the
+ * cleanup timers again.
+ */
+void idpf_xdpsqs_deinit_timers(const struct idpf_vport *vport)
+{
+	u32 sqs;
+
+	/* A detach during remove clears xdp_prog but keeps the XDPSQs */
+	if (!vport->num_xdp_txq)
+		return;
+
+	sqs = vport->dflt_qv_rsrc.xdp_txq_offset;
+	for (u32 i = sqs; i < vport->num_txq; i++)
+		idpf_xdpsq_deinit_timer(vport->txqs[i]);
+}
+
 static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
 			      bool gen)
 {
@@ -369,7 +401,8 @@ int idpf_xdp_xmit(struct net_device *dev, int n, struct xdp_frame **frames,
 	const struct idpf_vport *vport = np->vport;
 	u32 xdp_txq_offset;
 
-	if (unlikely(!netif_carrier_ok(dev) || !vport->link_up))
+	if (unlikely(!netif_carrier_ok(dev) || !vport->link_up ||
+		     !test_bit(IDPF_VPORT_UP, np->state)))
 		return -ENETDOWN;
 
 	xdp_txq_offset = vport->dflt_qv_rsrc.xdp_txq_offset;
diff --git a/drivers/net/ethernet/intel/idpf/xdp.h b/drivers/net/ethernet/intel/idpf/xdp.h
index 63e56f7d43e00..e86dac1c58f95 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.h
+++ b/drivers/net/ethernet/intel/idpf/xdp.h
@@ -17,6 +17,8 @@ void idpf_xdp_copy_prog_to_rqs(const struct idpf_q_vec_rsrc *rsrc,
 
 int idpf_xdpsqs_get(const struct idpf_vport *vport);
 void idpf_xdpsqs_put(const struct idpf_vport *vport);
+void idpf_xdpsq_deinit_timer(const struct idpf_tx_queue *txq);
+void idpf_xdpsqs_deinit_timers(const struct idpf_vport *vport);
 
 u32 idpf_xdpsq_poll(struct idpf_tx_queue *xdpsq, u32 budget);
 bool idpf_xdp_tx_flush_bulk(struct libeth_xdp_tx_bulk *bq, u32 flags);
-- 
2.37.3

