Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31DB606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sMk6GaqE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbaakEfo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8AF89606A2;
	Sat, 19 Dec 2026 00:24:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k-Whqi1jo-ek; Sat, 19 Dec 2026 00:24:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AB7F26101B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639851;
	b=TowIcqi7eFYheuu3aAIhMiMC4wiTgNwj/k/29lJXOj8cddF26Fu98j3CEjTVpGeHzhqN
	 BDgNAUHO9gB6l+vWrEs0Y3HvHHqzRHaWXW1MRWOApOO8g6IUdplQsAeqBuT27Z6UukfEP
	 VsF5ru0ZPqQfb9F5DzzjJFlDAxZgB9qEu8PEyFy9tCoq2icEjU5CnWvNB4L2+Qje5oZf0
	 olOrcKkiW+B51SWgWGel+2u5BPBgXfiBhB0HhRV+wf9+ozT9DGLwJSjxrRhiI3gbitwW8
	 UfDgdxu1gG+5ueKzjmF6zzlUNCMBBB7kB0Ty4unM6LROToyvDL5bkCK1sCl9l9c6mHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ksd01H3DKBqPdY4TQU40O6gFvsSEb65SXx8tOcs/4KE=;
	b=l7RMZyS3CM4KFnhlnjA/YDJnVaFZwIKlkG/lXq6M5ujFZWX5QKbSJpr2nM9h2nWFoVMZ
	 WFtvqgtCdcmz+EcYvzFWx3Yb/6eYUxFnwj9d+pJOR3g9xxNnh9EBR3T3V8313C3Bfvbl/
	 X0s46TZlcUwpWwBr1DgrsbrTkUevsQyA4ellByQwgmUdBUsjae1yTbP7CAKGXUiZT1cUF
	 5M8ElIVl2ewrY8Wqy8CNUHOQb76eW/i6u2vq6SC1rz9OQW1FyRCNorHCUnc5Mjo7AJx3m
	 LUBg+2KIsySYdKQizK758V1VpNoy+NfP1eKW56o9Capg+4xWZikC6MI3VdOiSD7ojLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797639851;
	bh=ksd01H3DKBqPdY4TQU40O6gFvsSEb65SXx8tOcs/4KE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sMk6GaqEQo3xYCJB0PvnWQBM17tjxSyu+MTbcrZQceOJqcRbvA11TjIH6Fy0tPQyL
	 9nNPx2BMLaOXYzeKPJGrHd5UsvCjrRGcf9MFUvKCV84t82cwN1yl18NfoxDorwNY9k
	 hkAMp7sCE1ultyIL9n9PJkEgnGB15yn+bNKX9yroy6fe1zSPvVLp+2vL9BWCcj9OPc
	 JUAVu6+Xx96T5Vt3buvVvOOFt5948PATasyTBIaI5rNoagVgL/VjfsODiXmGtDOrct
	 MIDKjJ+au+VLzn/Q5EA4l7ukrXxHMRXjwnF//+GBUcZxsel6EbdEoyd9yUyLAaNFWS
	 ZiA232oInojaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB7F26101B;
	Sat, 19 Dec 2026 00:24:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B0BE364
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2B7D7402B0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fsq1NonReWZ4 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:24:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 52C7540070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=PbaakEfo
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 52C7540070
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797639849; x=1829175849;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ksd01H3DKBqPdY4TQU40O6gFvsSEb65SXx8tOcs/4KE=;
 b=PbaakEfotg/Qpdhy2ys9/lvwXxcg4VDDemUVixwXEWfuKh8FVNWn0YmF
 q1TPu9ICNdf+PbMDftGhEaQtVXatcVO4FlulqgwOIlcz3Y7JWVT9IwlT5
 tPIDzom6tG+QRSPggUAfIugDNdM7h+R0mNJBpQevYeKVfaCTnuQ1xqLpB
 XHWXA5QiI+52G3vqF2sf+C+MReAQJm0bPzfbOZwuNAiLRC1H3CfhnWvNc
 8qsxDc/WIvgHVCSwIlUBVAJI3dpvowwAxthtTifX54N5nWE8vVMdZw390
 MSh/64KlMwQetpcop7uC5c3d5KklM4B98Wr7vbso8oPvzoEYtxLclRns3 Q==;
X-CSE-ConnectionGUID: QX002DdUS0aHsr4Sp6/hkw==
X-CSE-MsgGUID: 2Bd3pnRtSMStmL2b3pcmJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6854829"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6854829"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 16:24:09 -0800
X-CSE-ConnectionGUID: vhgDOOuqQnqNhX+n+C2wpw==
X-CSE-MsgGUID: vBdYAgZBTcCCO4URekaa2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18665771"
Received: from gklab-003-005.igk.intel.com ([10.91.173.16])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 16:24:07 -0800
From: Konstantin Ilichev <konstantin.ilichev@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksander.lobakin@intel.com, przemyslaw.korba@intel.com,
 aleksandr.loktionov@intel.com, samuel.salin@intel.com,
 Konstantin Ilichev <konstantin.ilichev@intel.com>
Subject: [PATCH iwl-net 1/5] idpf: fix completion descriptor stride for queue
 scheduling
Date: Sat, 19 Dec 2026 01:23:55 +0100
Message-ID: <20261219002359.3255522-2-konstantin.ilichev@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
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

When split Tx queues use queue-based scheduling, the completion ring
contains 4-byte descriptors. However, idpf_tx_clean_complq() walks the
ring using an 8-byte descriptor pointer.

Regular split Tx queues can use queue-based scheduling when the control
plane grants VIRTCHNL2_CAP_SPLITQ_QSCHED; this mode is not limited to XDP.

With this mismatch, the driver skips every other descriptor. Starting from
index zero, after desc_count / 2 advances of the clean index, possibly
across multiple polls, the next descriptor read is beyond the allocated
ring. A generation mismatch stops the current poll and can stall Tx
completions, potentially leading to a watchdog reset. If data beyond
the ring passes the completion checks, the driver may instead clean Tx
buffers using invalid completion fields.

Select the descriptor size from the completion queue scheduling mode
and use it for both the initial address and subsequent advances. Read
the completion fields through the common 4-byte descriptor layout.

The mismatch was found by an AI-assisted code review and confirmed by
inspecting capability negotiation, ring allocation and traversal. The
issue has not been reproduced on hardware, and the fix has not been
tested on hardware.

Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
Fixes: cfe5efec9177 ("idpf: add 4-byte completion descriptor definition")
Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 35 +++++++++++----------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d5..d87f2a3d17ee 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -2193,15 +2193,15 @@ static void idpf_tx_clean_bufs(struct idpf_tx_queue *txq, u32 buf_id,
  *
  * Returns bytes/packets cleaned
  */
-static void idpf_tx_handle_rs_completion(struct idpf_tx_queue *txq,
-					 struct idpf_splitq_tx_compl_desc *desc,
-					 struct libeth_sq_napi_stats *cleaned,
-					 int budget)
+static void
+idpf_tx_handle_rs_completion(struct idpf_tx_queue *txq,
+			     struct idpf_splitq_4b_tx_compl_desc *desc,
+			     struct libeth_sq_napi_stats *cleaned, int budget)
 {
 	/* RS completion contains queue head for queue based scheduling or
 	 * completion tag for flow based scheduling.
 	 */
-	u16 rs_compl_val = le16_to_cpu(desc->common.q_head_compl_tag.q_head);
+	u16 rs_compl_val = le16_to_cpu(desc->q_head_compl_tag.q_head);
 
 	if (!idpf_queue_has(FLOW_SCH_EN, txq)) {
 		idpf_tx_splitq_clean(txq, rs_compl_val, budget, cleaned, false);
@@ -2222,33 +2222,36 @@ static void idpf_tx_handle_rs_completion(struct idpf_tx_queue *txq,
 static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
 				 int *cleaned)
 {
-	struct idpf_splitq_tx_compl_desc *tx_desc;
+	unsigned int complq_budget, desc_size;
 	s16 ntc = complq->next_to_clean;
 	struct idpf_netdev_priv *np;
-	unsigned int complq_budget;
 	bool complq_ok = true;
+	u8 *desc;
 	int i;
 
 	complq_budget = complq->clean_budget;
-	tx_desc = &complq->comp[ntc];
+	desc_size = idpf_queue_has(FLOW_SCH_EN, complq) ?
+		    sizeof(*complq->comp) : sizeof(*complq->comp_4b);
+	desc = (u8 *)complq->desc_ring + ntc * desc_size;
 	ntc -= complq->desc_count;
 
 	do {
+		struct idpf_splitq_4b_tx_compl_desc *tx_desc = (void *)desc;
 		struct libeth_sq_napi_stats cleaned_stats = { };
 		struct idpf_tx_queue *tx_q;
-		__le16 hw_head;
 		int rel_tx_qid;
+		__le16 hw_head;
 		u8 ctype;	/* completion type */
 		u16 gen;
 
 		/* if the descriptor isn't done, no work yet to do */
-		gen = le16_get_bits(tx_desc->common.qid_comptype_gen,
+		gen = le16_get_bits(tx_desc->qid_comptype_gen,
 				    IDPF_TXD_COMPLQ_GEN_M);
 		if (idpf_queue_has(GEN_CHK, complq) != gen)
 			break;
 
 		/* Find necessary info of TX queue to clean buffers */
-		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
+		rel_tx_qid = le16_get_bits(tx_desc->qid_comptype_gen,
 					   IDPF_TXD_COMPLQ_QID_M);
 		if (rel_tx_qid >= complq->txq_grp->num_txq ||
 		    !complq->txq_grp->txqs[rel_tx_qid]) {
@@ -2258,11 +2261,11 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
 		tx_q = complq->txq_grp->txqs[rel_tx_qid];
 
 		/* Determine completion type */
-		ctype = le16_get_bits(tx_desc->common.qid_comptype_gen,
+		ctype = le16_get_bits(tx_desc->qid_comptype_gen,
 				      IDPF_TXD_COMPLQ_COMPL_TYPE_M);
 		switch (ctype) {
 		case IDPF_TXD_COMPLT_RE:
-			hw_head = tx_desc->common.q_head_compl_tag.q_head;
+			hw_head = tx_desc->q_head_compl_tag.q_head;
 
 			idpf_tx_splitq_clean(tx_q, le16_to_cpu(hw_head),
 					     budget, &cleaned_stats, true);
@@ -2286,15 +2289,15 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
 		u64_stats_update_end(&tx_q->stats_sync);
 
 fetch_next_desc:
-		tx_desc++;
+		desc += desc_size;
 		ntc++;
 		if (unlikely(!ntc)) {
 			ntc -= complq->desc_count;
-			tx_desc = &complq->comp[0];
+			desc = complq->desc_ring;
 			idpf_queue_change(GEN_CHK, complq);
 		}
 
-		prefetch(tx_desc);
+		prefetch(desc);
 
 		/* update budget accounting */
 		complq_budget--;
-- 
2.47.3

