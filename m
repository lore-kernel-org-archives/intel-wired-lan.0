Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8548A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 19:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pwUtvsLa;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FDaI1XBH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60E99405DF;
	Mon,  7 Dec 2026 19:45:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XPz1xe1TcSZ4; Mon,  7 Dec 2026 19:45:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 640C1405D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796672758;
	b=j01ZAf1XLFYVuh9qkpkP1YKJWEvBDwXTKC2oVL5oYRhE0agiSvwH7VvB4d21AMpuC+ln
	 DBQuZUh8U6jh/LQngwugNq7qt/E6HNLUu5rB8D0ctz+7uLeLQm9/iYzGxteFA90yLxexr
	 rAVQ9vutRcMzN3ItUex8uYhJRJldiw9U718Ua5lGFOdTVUzlI/kfGkK/ldmmJUhsen46+
	 fLW14Wd5yEXFgL5Po5gbXl8Xv9hBOsScCBQ2vpjownbQDLM/yvwNy7/Vx4uROV/OeSbes
	 jQnBaYQZZN1Ig5MkjgMYxMU6D0yPxCayM5GDe7FNiVHkj86EONlcMR1AZfhfQL5QKcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Pr+Z83XTqMVrthd6THzdFTBMYRfqXWnxWH7mLRx0x+E=;
	b=PMmQ/EGG9MpUMu2dUThU7nuvfGCInp4lsv7nco4jwwQI6Nl8zXwCyAZLGh3ALAvpeHTX
	 82T6aOcG26apVaX6q30r8EZ0RvZSBx00qAeMm7PMHbjrfc75GA/rygChie61gKmBWS2aR
	 Y7c3Ugk87IKw7eTsQPaam0y0Wz+keAblxkqRVo6OjYH2HBDw/4eKOpJGB0y/ldg03YUqh
	 qCy3B57uja9lLLT8BOzxT3nIPzD2ly9P+F/gRd5wyz2a9LmLCq0HQH2D4GZlgbUDOtZnr
	 S0MYJTWvS6IT9B+GGTFtr6A4fWRJZG2gz18yXXW0YMcZ4mTPdSiRCvvWIqZ1slDNu0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796672758;
	bh=Pr+Z83XTqMVrthd6THzdFTBMYRfqXWnxWH7mLRx0x+E=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pwUtvsLad9iwZ1Cu5uF0NZcdblg1bH2OdQPi60OBERa/gF+SWySKo9whnYhazeoKN
	 5ihpntX20B7r2GS+/ug3BD1/u7s6v+uCnmp9OKdZbsXeegKkrtElT9YVMDSWLSBY2+
	 VffslZx9lYbt6pgryjKWJsHpuRiDKziYk6HtFJz+HsmVXXdH5L3+cVBeVW08e8jAb7
	 xuXtfcCvnL94XNMQFtAhc22BI/3BS7AJ/PryFf/YkumkVlK71QTt3b51MWJw1nFUv5
	 h3huJAGM/ps9ILC8z55kcimvWUjfs+7tnePUh2oXxVfQPDTT7BTPMNAs77eWPehAYF
	 Mds690oVZ298g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 640C1405D6;
	Mon,  7 Dec 2026 19:45:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 90EC0372
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 775774017C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bH6Xa6wPLeW5 for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 19:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8812C40177
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=joshua.a.hay@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=FDaI1XBH
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8812C40177
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796672755; x=1828208755;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=Pr+Z83XTqMVrthd6THzdFTBMYRfqXWnxWH7mLRx0x+E=;
 b=FDaI1XBHstMSwiyi2N/vUyOVJdsVK8Z1cUmqqgTtO2cto5KaPXC7bbwS
 7OebHPhN8B8Ag8quqPYyrpoKhECl4wPwSLbal8l7Z42vxIPlGgtxmwrHR
 XZ2R5+vKMC027AcrOnfPh88SG1W1jOp5BF2t6znz72wpj3QnDaijVL/yn
 pwqWrXZ+eli+C2flIFSHL1ytSYeIwJOokWD0AV0KyEXY1dovDcMAWTres
 Zm38QFphSUQG+lIkNKkEQOe95VdZWFsIBNr4rvMDOkoy62MJX/FYICd7/
 SrxKG+PwQCJZLWNAUwezIHP70H8yDNl7YH06JYmzTTe0XmHtXrIhopz0M g==;
X-CSE-ConnectionGUID: J/RV1JhJTVa9TzQsmrQYKQ==
X-CSE-MsgGUID: VdSnqcaWSmmgkRd20ksVAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5499537"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5499537"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:45:54 -0800
X-CSE-ConnectionGUID: iThbN28gRGebWulKMQFiPg==
X-CSE-MsgGUID: Wu3r7w1kR8mtMX+bQv9Wbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14839048"
Received: from dcskidmo-m40-v2.jf.intel.com ([10.166.80.33])
 by fmviesa005.fm.intel.com with ESMTP; 07 Dec 2026 11:45:54 -0800
From: Joshua Hay <joshua.a.hay@intel.com>
To: intel-wired-lan@lists.osuosl.org
Subject: [[PATCH iwl-net 2/2] idpf: remove hardcoded max queue limits
Date: Mon,  7 Dec 2026 11:44:11 -0800
Message-ID: <20261207194411.262917-3-joshua.a.hay@intel.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261207194411.262917-1-joshua.a.hay@intel.com>
References: <20261207194411.262917-1-joshua.a.hay@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
structs and unused max queue define.

Fixes: 1c325aac10a8 ("idpf: configure resources for TX queues")
Signed-off-by: Joshua Hay <joshua.a.hay@intel.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reviewed-by: Madhu Chittim <madhu.chittim@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c   | 26 +++++++++++
 drivers/net/ethernet/intel/idpf/idpf_txrx.h   |  9 ++--
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   | 44 ++++++++++++++-----
 3 files changed, 63 insertions(+), 16 deletions(-)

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
index ac243a62d8d8..91ea1edad8fb 100644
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
@@ -976,7 +973,7 @@ struct idpf_txq_group {
 	struct idpf_vport *vport;
 
 	u16 num_txq;
-	struct idpf_tx_queue *txqs[IDPF_LARGE_MAX_Q];
+	struct idpf_tx_queue **txqs;
 
 	struct idpf_compl_queue *complq;
 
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

