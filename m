Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B67606A32D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YFaARKTS;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PxPOewH6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7ED8760AD6;
	Tue,  8 Dec 2026 23:08:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLgN_8jHIvQy; Tue,  8 Dec 2026 23:08:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A12F60AE3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771305;
	b=lA3sekNM3V7D4SO4T8nO85n3QsQ/oyF+IAx+zGIiWDpuDNMNf67Pw4JgqifgKKy1i6s3
	 cL/pOQkqgrlqPjyOWqH5oKAwt+m2hr7OjC2EXR7wLrs52okd1lA3t1f/92DARj3nPNoNM
	 mgnDotHwq0Go33S3BCCE/18RO29TIB7hM9765SGqtBIPFjqBqjtz1JJj2MlzweH1Tz66X
	 D+RYC0MJCLkGr66fw1WRx+LLyd/ZShbi+yIjds3xbQZAmFGkOlWBqMbC1QEz7R2NfxwjG
	 md4eavSv3whTvAuO0zmGC2azp6cgS5gKyzPJXK6sfgu8EVbbwN9XoySXTl23TE0LSgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NqTCSPAv+vsgBAalf6k8sWRP1R0J2S/A6H97BeXDiTo=;
	b=dSik+TogOKmYht32oGaz6LUxFfiZIVAwxDcYqVWOO13JyAUq5koU/JOqqnuHttZPWEBN
	 zde3Crx9ZTBlfmlZkGtvo/NcXdhsZjebeVQcz3HtBB7XBvSWZojndnsDb1Yqz1Vjly4ay
	 2590KmN45eQ+eb2T1F7ZodksKu6l7sSs+s89JECtkF76WoLzV16hcn+a3nEbIjeKfsV2r
	 rHBE1bm1lKhmwtWSq4AMdY+34Mr/f7fTEhSfnIYRi3vdm+gThBcop9UlSHEfzf/bNmrVf
	 siqMNTVl/g2e1vbcK2Z/6Ho3gp6dbPHJIOD6CX140ZBRfuXTcXjGtfVuBulUBaOL0JA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796771305;
	bh=NqTCSPAv+vsgBAalf6k8sWRP1R0J2S/A6H97BeXDiTo=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YFaARKTSoNNboGVRppwN5gynAHwe2Lm4T3qLcmNYfS/UyQeEcRqE7ztuibmKQYpGk
	 TtLJkNnliqZGCrxlWH2zNL8Ksod26d0KZGWjSHpeDuTZpxyH+DJRTsM/dhBUh9cR4h
	 ois59IAggxKqYCyYXblccP6qvct2Qd/vaIzHylBF2MqaMFexmtn6ECHLAQDk23ZXiJ
	 qZkwQUtf7OdRNVyuVPWq72xAoY/4Zeo2JtomFyId80HEnyL7DfcLq2vyQPfYxqfidW
	 +5/gbDTd7j2Po24KOcJrZCvFKaq078/W3XfnD7yaXRvf2fxfftm0tPKAbkhh9voL+i
	 I1AjhZYE6tvgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A12F60AE3;
	Tue,  8 Dec 2026 23:08:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B3381BF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 23:08:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6DAF440587
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 23:08:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sMupXHfL1db1 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 23:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ED4CD40580
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=joshua.a.hay@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=PxPOewH6
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ED4CD40580
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 23:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796771299; x=1828307299;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=NqTCSPAv+vsgBAalf6k8sWRP1R0J2S/A6H97BeXDiTo=;
 b=PxPOewH6bJZKQl6T33xz9Rh2MxoLJt1lerB1q0XW/mdfvCeu74/BSqcj
 A5meDmR6pjqhD9fjoNkQzGbLaaAxhKakbkZP0mkimv7CR6jqMzQhvpcEn
 Wid4/QDoXW/cBSQGC3jLxjad4EPzdcsFG2ERZFjBmlf8SiLV+bWcIN5Qs
 PNhwi3+hNgw7k/CW9/qDmExR/WsLmuUfCBxwnqf+ZTCWgpxDZ0hceO7Si
 LOp1eS9iTOdEO3APnuYwERt5mqlZfeYrvAeXQJc/aHp9B0c3NvxkCCtBk
 fnmedAFRWhypAL6CAqRrKr52HXhaNVx0BhqESPbxe8wD1TPPrxGLiD63+ w==;
X-CSE-ConnectionGUID: sFC+YMEKSZKDG33UzhbaBQ==
X-CSE-MsgGUID: Oph5sFoJSqqAjdhGWGLAaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5655144"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5655144"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 15:08:16 -0800
X-CSE-ConnectionGUID: LK2pfeagQReGPZn0FHvhkw==
X-CSE-MsgGUID: /rgINbccQxubYzVjhDJ4dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15222517"
Received: from dcskidmo-m40-v2.jf.intel.com ([10.166.80.33])
 by fmviesa008.fm.intel.com with ESMTP; 08 Dec 2026 15:08:16 -0800
From: Joshua Hay <joshua.a.hay@intel.com>
To: intel-wired-lan@lists.osuosl.org
Subject: [PATCH iwl-net v2 2/2] idpf: remove hardcoded max queue limits
Date: Tue,  8 Dec 2026 15:06:32 -0800
Message-ID: <20261208230632.335262-3-joshua.a.hay@intel.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261208230632.335262-1-joshua.a.hay@intel.com>
References: <20261208230632.335262-1-joshua.a.hay@intel.com>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Previously, the IDPF was hardcoded to support a maximum of 256
QIDs/queues. Bringing any interface up on a high core count system fails
because the logic allows the IDPF to request > 256 queues, depending on
the max queues from the control plane. num_regs returned by
idpf_vport_get_q_reg will not match num_txq resulting in a "Failed to
initialize queue registers for vport N" message.

Use the maximum queue counts learned from the control plane instead.
Since QIDs and register offset lists are never larger than the maximum
number of queues of a particular type, we need to allocate said lists to
be max(txq, rxq, complq, bufq).

Also remove the statically sized queue pointer arrays in the queue group
structs and unused max queue define. This reduces the size of the TxQ
group struct down to 40 bytes, and because the groups are allocated
contiguously, the num_completions_pending field of different groups
might end up on the same cache line. Add cacheline group macros to
ensure they remain separate and prevent cross-CPU cacheline bouncing
(the struct size before this patch was large enough to keep them
separate).

Fixes: 1c325aac10a8 ("idpf: configure resources for TX queues")
Signed-off-by: Joshua Hay <joshua.a.hay@intel.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reviewed-by: Madhu Chittim <madhu.chittim@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c   | 26 +++++++++++
 drivers/net/ethernet/intel/idpf/idpf_txrx.h   | 13 +++---
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   | 44 ++++++++++++++-----
 3 files changed, 67 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d5..5993a8a9b364 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -1325,6 +1325,9 @@ static void idpf_txq_group_rel(struct idpf_q_vec_rsrc *rsrc)
 			txq_grp->txqs[j] = NULL;
 		}
 
+		kfree(txq_grp->txqs);
+		txq_grp->txqs = NULL;
+
 		if (!split)
 			continue;
 
@@ -1374,6 +1377,8 @@ static void idpf_rxq_grps_free(struct idpf_q_vec_rsrc *rsrc,
 				kfree(rx_qgrp->splitq.rxq_sets[j]);
 				rx_qgrp->splitq.rxq_sets[j] = NULL;
 			}
+			kfree(rx_qgrp->splitq.rxq_sets);
+			rx_qgrp->splitq.rxq_sets = NULL;
 
 			idpf_rxq_sw_queue_rel(rx_qgrp);
 			kfree(rx_qgrp->splitq.bufq_sets);
@@ -1384,6 +1389,8 @@ static void idpf_rxq_grps_free(struct idpf_q_vec_rsrc *rsrc,
 				kfree(rx_qgrp->singleq.rxqs[j]);
 				rx_qgrp->singleq.rxqs[j] = NULL;
 			}
+			kfree(rx_qgrp->singleq.rxqs);
+			rx_qgrp->singleq.rxqs = NULL;
 		}
 	}
 	kfree(rxq_grps);
@@ -1745,6 +1752,10 @@ static int idpf_txq_group_alloc(struct idpf_vport *vport,
 		struct idpf_txq_group *tx_qgrp = &rsrc->txq_grps[i];
 		struct idpf_adapter *adapter = vport->adapter;
 
+		tx_qgrp->txqs = kzalloc_objs(*tx_qgrp->txqs, num_txq);
+		if (!tx_qgrp->txqs)
+			goto err_alloc;
+
 		tx_qgrp->vport = vport;
 		tx_qgrp->num_txq = num_txq;
 
@@ -1839,6 +1850,13 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 
 		rx_qgrp->vport = vport;
 		if (!idpf_is_queue_model_split(rsrc->rxq_model)) {
+			rx_qgrp->singleq.rxqs =
+				kzalloc_objs(*rx_qgrp->singleq.rxqs, num_rxq);
+			if (!rx_qgrp->singleq.rxqs) {
+				err = -ENOMEM;
+				goto err_alloc;
+			}
+
 			rx_qgrp->singleq.num_rxq = num_rxq;
 			for (unsigned int j = 0; j < num_rxq; j++) {
 				rx_qgrp->singleq.rxqs[j] = kzalloc_obj(*rx_qgrp->singleq.rxqs[j]);
@@ -1849,6 +1867,14 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 			}
 			goto skip_splitq_rx_init;
 		}
+
+		rx_qgrp->splitq.rxq_sets =
+			kzalloc_objs(*rx_qgrp->splitq.rxq_sets, num_rxq);
+		if (!rx_qgrp->splitq.rxq_sets) {
+			err = -ENOMEM;
+			goto err_alloc;
+		}
+
 		rx_qgrp->splitq.num_rxq_sets = num_rxq;
 
 		for (unsigned int j = 0; j < num_rxq; j++) {
diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
index ac243a62d8d8..e9be1343ba98 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
@@ -15,8 +15,6 @@
 
 #include "idpf_lan_txrx.h"
 
-#define IDPF_LARGE_MAX_Q			256
-#define IDPF_MAX_Q				16
 #define IDPF_MIN_Q				2
 /* Mailbox Queue */
 #define IDPF_MAX_MBXQ				1
@@ -24,7 +22,6 @@
 #define IDPF_MIN_TXQ_DESC			128
 #define IDPF_MIN_RXQ_DESC			64
 #define IDPF_MIN_TXQ_COMPLQ_DESC		256
-#define IDPF_MAX_QIDS				256
 
 /* Number of descriptors in a queue should be a multiple of 32. RX queue
  * descriptors alone should be a multiple of IDPF_REQ_RXQ_DESC_MULTIPLE
@@ -947,12 +944,12 @@ struct idpf_rxq_group {
 	union {
 		struct {
 			u16 num_rxq;
-			struct idpf_rx_queue *rxqs[IDPF_LARGE_MAX_Q];
+			struct idpf_rx_queue **rxqs;
 		} singleq;
 		struct {
 			u16 num_rxq_sets;
 			u16 num_bufq_sets;
-			struct idpf_rxq_set *rxq_sets[IDPF_LARGE_MAX_Q];
+			struct idpf_rxq_set **rxq_sets;
 			struct idpf_bufq_set *bufq_sets;
 		} splitq;
 	};
@@ -973,14 +970,18 @@ struct idpf_rxq_group {
  * for some number of txqs associated in this txq_group.
  */
 struct idpf_txq_group {
+	__cacheline_group_begin_aligned(read_mostly);
 	struct idpf_vport *vport;
 
 	u16 num_txq;
-	struct idpf_tx_queue *txqs[IDPF_LARGE_MAX_Q];
+	struct idpf_tx_queue **txqs;
 
 	struct idpf_compl_queue *complq;
+	__cacheline_group_end_aligned(read_mostly);
 
+	__cacheline_group_begin_aligned(read_write);
 	aligned_u64 num_completions_pending;
+	__cacheline_group_end_aligned(read_write);
 };
 
 static inline int idpf_q_vector_to_mem(const struct idpf_q_vector *q_vector)
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index d78dd78c4797..94291202c1bc 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -1122,6 +1122,22 @@ static int __idpf_queue_reg_init(struct idpf_vport *vport,
 	return k;
 }
 
+/**
+ * idpf_get_max_qset - max(txq, complq, rxq, bufq)
+ * @max_q: vport max queue info
+ *
+ * Return the largest possible number of QIDs.
+ */
+static int idpf_get_max_qset(struct idpf_vport_max_q *max_q)
+{
+	int max_tx_qtypes, max_rx_qtypes;
+
+	max_tx_qtypes = max(max_q->max_txq, max_q->max_complq);
+	max_rx_qtypes = max(max_q->max_rxq, max_q->max_bufq);
+
+	return max(max_tx_qtypes, max_rx_qtypes);
+}
+
 /**
  * idpf_queue_reg_init - initialize queue registers
  * @vport: virtual port structure
@@ -1134,16 +1150,20 @@ int idpf_queue_reg_init(struct idpf_vport *vport,
 			struct idpf_q_vec_rsrc *rsrc,
 			struct idpf_queue_id_reg_info *chunks)
 {
+	struct idpf_vport_config *vport_config;
 	int num_regs, ret = 0;
 	u32 *reg_vals;
+	int max_qset;
+
+	vport_config = vport->adapter->vport_config[vport->idx];
+	max_qset = idpf_get_max_qset(&vport_config->max_q);
 
-	/* We may never deal with more than 256 same type of queues */
-	reg_vals = kzalloc(sizeof(void *) * IDPF_LARGE_MAX_Q, GFP_KERNEL);
+	reg_vals = kzalloc_objs(u32, max_qset);
 	if (!reg_vals)
 		return -ENOMEM;
 
 	/* Initialize Tx queue tail register address */
-	num_regs = idpf_vport_get_q_reg(reg_vals, IDPF_LARGE_MAX_Q,
+	num_regs = idpf_vport_get_q_reg(reg_vals, max_qset,
 					VIRTCHNL2_QUEUE_TYPE_TX,
 					chunks);
 	if (num_regs < rsrc->num_txq) {
@@ -1162,7 +1182,7 @@ int idpf_queue_reg_init(struct idpf_vport *vport,
 	 * model
 	 */
 	if (idpf_is_queue_model_split(rsrc->rxq_model)) {
-		num_regs = idpf_vport_get_q_reg(reg_vals, IDPF_LARGE_MAX_Q,
+		num_regs = idpf_vport_get_q_reg(reg_vals, max_qset,
 						VIRTCHNL2_QUEUE_TYPE_RX_BUFFER,
 						chunks);
 		if (num_regs < rsrc->num_bufq) {
@@ -1177,7 +1197,7 @@ int idpf_queue_reg_init(struct idpf_vport *vport,
 			goto free_reg_vals;
 		}
 	} else {
-		num_regs = idpf_vport_get_q_reg(reg_vals, IDPF_LARGE_MAX_Q,
+		num_regs = idpf_vport_get_q_reg(reg_vals, max_qset,
 						VIRTCHNL2_QUEUE_TYPE_RX,
 						chunks);
 		if (num_regs < rsrc->num_rxq) {
@@ -3632,15 +3652,17 @@ int idpf_vport_queue_ids_init(struct idpf_vport *vport,
 			      struct idpf_q_vec_rsrc *rsrc,
 			      struct idpf_queue_id_reg_info *chunks)
 {
+	struct idpf_vport_config *vport_config;
 	int num_ids, err = 0;
 	u16 q_type;
 	u32 *qids;
 
-	qids = kzalloc_objs(u32, IDPF_MAX_QIDS);
+	vport_config = vport->adapter->vport_config[vport->idx];
+	qids = kzalloc_objs(u32, idpf_get_max_qset(&vport_config->max_q));
 	if (!qids)
 		return -ENOMEM;
 
-	num_ids = idpf_vport_get_queue_ids(qids, IDPF_MAX_QIDS,
+	num_ids = idpf_vport_get_queue_ids(qids, vport_config->max_q.max_txq,
 					   VIRTCHNL2_QUEUE_TYPE_TX,
 					   chunks);
 	if (num_ids < rsrc->num_txq) {
@@ -3654,7 +3676,7 @@ int idpf_vport_queue_ids_init(struct idpf_vport *vport,
 		goto mem_rel;
 	}
 
-	num_ids = idpf_vport_get_queue_ids(qids, IDPF_MAX_QIDS,
+	num_ids = idpf_vport_get_queue_ids(qids, vport_config->max_q.max_rxq,
 					   VIRTCHNL2_QUEUE_TYPE_RX,
 					   chunks);
 	if (num_ids < rsrc->num_rxq) {
@@ -3672,7 +3694,8 @@ int idpf_vport_queue_ids_init(struct idpf_vport *vport,
 		goto check_rxq;
 
 	q_type = VIRTCHNL2_QUEUE_TYPE_TX_COMPLETION;
-	num_ids = idpf_vport_get_queue_ids(qids, IDPF_MAX_QIDS, q_type, chunks);
+	num_ids = idpf_vport_get_queue_ids(qids, vport_config->max_q.max_complq,
+					   q_type, chunks);
 	if (num_ids < rsrc->num_complq) {
 		err = -EINVAL;
 		goto mem_rel;
@@ -3689,7 +3712,8 @@ int idpf_vport_queue_ids_init(struct idpf_vport *vport,
 		goto mem_rel;
 
 	q_type = VIRTCHNL2_QUEUE_TYPE_RX_BUFFER;
-	num_ids = idpf_vport_get_queue_ids(qids, IDPF_MAX_QIDS, q_type, chunks);
+	num_ids = idpf_vport_get_queue_ids(qids, vport_config->max_q.max_bufq,
+					   q_type, chunks);
 	if (num_ids < rsrc->num_bufq) {
 		err = -EINVAL;
 		goto mem_rel;
-- 
2.49.0

