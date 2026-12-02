Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28F4606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 06:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aD2mjclW;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ff9G294v
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 986CE80F3E;
	Wed,  2 Dec 2026 06:57:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JDYQrioZqDQN; Wed,  2 Dec 2026 06:57:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F28380EF4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796194665;
	b=fmBPHFpsLgBRv/GL3LlZT21A4m2uG7QAxw7luF45NKR/8zaRCJ7HOxr/buaE9UNiKCx9
	 UPP/RZbI8v7ACGV13YuIpe2I4Iug5e7lXbsak8AKJ1nEvcaG/bvUUnpJcuAUonbbEc62n
	 MRnixAoqqJO4KzNhBcuO2Mjci4R4qsDmdFy7FCvSgBVjGNp2AVSMSyBBrYJzTqGcpgXGZ
	 ChzCO/nro5rkrBSkMz+UX04EvFQ8idlyluBd/qCNFcH5ee/GuxdFiC2ruosAx5kBqMduO
	 zMojI4J+l4/iHbp9dg/pMVW9ym3yHhwiFYISlzvjLIbW7J8Y3qDnZkZvgfjX3VD0rKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796194665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ICvtSZ2WmgKQFv7rwzKeJsYDtCczLFd/FiNhwEyTj5E=;
	b=bbqhRvzu1OQzusWJ/QVl6GvB+BnvKx+uYfPlq/rWEWXT6s0Tvr8IVc8bUxRd7fuTJ7Ap
	 Nu7TSvu8xD48ToTxXDxxRry8OunJy6PdYEhRIh7X1rrVIXkYY+ky7XHR75uUwDAYhReFU
	 jHbwGripRD79tLE73bWoO00OBTh7ZjH3yxOlUXNJpCrhoM70IvGrw9Xfh3cUuKgGTprT2
	 N8Y6d5KF5IpJJnfYFNrbrC7DnPoA++4uN6s2H1UBLIXCrPDHjJ4eAQhU2QrRVL68/Jg+q
	 pXjwAMtGKmYJqrLsqYXeNBeXdZCqQGJUZkQ3RcWjLhVDs/SQsMhJRw2jV9GoGI0Lang==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796194665;
	bh=ICvtSZ2WmgKQFv7rwzKeJsYDtCczLFd/FiNhwEyTj5E=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aD2mjclWnu6IrknGBNtRevhZVViOzq23twnlz0uvVdLVdQnZAJsHLp5caM/OG1u0S
	 2Yl/u3izmbTVkzVL9gpLvUyRkzXQOPqJjRQx8GssU6lQQk4RhUPrCJXvIi59N6Ou9d
	 SRMMqCRj0bE/Kr8mKw/qw4QQ2+xGbemG9GAnJmdKh9MUj3NpS//cVglVoI6e8UXqL+
	 HaikE+cAZCnNTeYbHLefSQ4A6Qj3eVttWDtixA1AmY0tZApBU63ygugp++ptMfgSl/
	 j6YxtRnyMYWCdNpNuYIOd8K+7ct/8fas343GhFuDYzS/R8ewOBa21NW2IpJokgy3OD
	 9PAMCZGYFB7+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F28380EF4;
	Wed,  2 Dec 2026 06:57:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 258402FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 06:57:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 16F044038B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 06:57:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AhOPPSIemtrD for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 06:57:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EBB1940179
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1047"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1047; helo=mail-pj1-x1047.google.com;
 envelope-from=3zcepawykd4yu4xs84qyyqvo.mywsx3ov-6s1on-vkxvs232.y24y2v.y1q@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ff9G294v
Received: from mail-pj1-x1047.google.com (mail-pj1-x1047.google.com
 [IPv6:2607:f8b0:4864:20::1047])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EBB1940179
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 06:57:42 +0000 (UTC)
Received: by mail-pj1-x1047.google.com with SMTP id
 98e67ed59e1d1-3b3fd219d07so10605792a91.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 22:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796194662; x=1796799462; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ICvtSZ2WmgKQFv7rwzKeJsYDtCczLFd/FiNhwEyTj5E=;
 b=Ff9G294vniVk6azFuBS6asdNApk/XR+fD3qP9IcaQ7+iMXPEO2UmUxO4vdwnK0VdqP
 lPaqZ9A16K7vX9y3XpTu9acZz4P+hxeZoWwGNhhqNsO0Oj736Yj1raoufE0CIltZy+Ux
 9W6sLHnhbxoGklQRR8fCF6TNWMkdS90xGZHw3H3WgUaAKDtTURBYOuw1Ya0j08JOazYB
 laUF5y7bP52w0KdqC7RM10C8PU+k0xiDWhBkXZn27XmQuw8+EO5fRzgnzMzqLuVwiTkD
 2K9gz4Z5u9onJIbb2FXzUEn3FwhLOEecyMg0tljNiqQjBjqndmftG7EPAgm9p1QdK90k
 D4Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796194662; x=1796799462;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ICvtSZ2WmgKQFv7rwzKeJsYDtCczLFd/FiNhwEyTj5E=;
 b=Atzzl207Bobsg/GoVee91FlxHdrWQcIQRPhU7s474vHcvvDWwRCK92+GVzjfxTFwkY
 fYKdpGn0kS1jYpMIfoNdntEsXOoEEr7kzSYSZrXG5JepKgrRizYnuOHptvTcncVFAwSu
 3nwNgt0kL267K0m70X9puv8x68bj39s4T8cm5L8CRS+785gXgtBYKZgZKVxKDCq1h9pR
 o+WNGWUEbYnTgvIaU5wfGVvyb0pxMktFf9nUWUaWnicLSA6VU8eR4YJbXJ4fu7zRnpiu
 Pr6F44J5BBMa6xX0z32783xMbbYe9f9IhsIJB757CjE6LrBmL4Gg4f4XcG4C4g2D/3IJ
 SLUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG0fLpFqsJfCelgl3UcDUp6FvPdD+csmWIN4KojuDSPb5GQisDThzwjuxA5gzX28OI+adVk7lCBmXa6X82iLdM=@lists.osuosl.org
X-Gm-Message-State: APuU4Z8/JzQe7ldYj55dmMrP0wfr1l3K1tt66J9qHLvZCQD5AwzjOMst
 sJyxreE8oTBYiCRtu2FiyBDoPSa3IFi2EDs2Y9vTGBwsv/m+au7GoHZw8zciZWSQwc5ogI5ifAa
 rcg2BkA==
X-Received: from pjbgi20.prod.google.com ([2002:a17:90b:1114:b0:3b5:4efa:4e64])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:240f:b0:3b4:ab19:ae09
 with SMTP id 98e67ed59e1d1-3b4ab19af51mr19540795a91.52.1796194661288; Tue, 01
 Dec 2026 22:57:41 -0800 (PST)
Date: Wed,  2 Dec 2026 15:57:20 +0900
In-Reply-To: <20261202065737.207610-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202065737.207610-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202065737.207610-3-kuniyu@google.com>
Subject: [PATCH v1 iwl-next 2/5] idpf: Use coherent DMA buffer for Rx header
 split without XDP.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
 Kuniyuki Iwashima <kuni1840@gmail.com>, intel-wired-lan@lists.osuosl.org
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With header split enabled under an IOMMU DMA domain, idpf uses
page_pool backed by 4K pages for Rx header buffers.

Since a single 4K page is sliced across multiple header buffers,
queued skbs in socket receive and out-of-order queues pin these
pages and retain their DMA mappings, exhausting the 32-bit IOVA
window and causing alloc_iova() contention and Rx drops.

Commit 90912f9f4f2d ("idpf: convert header split mode to libeth +
napi_build_skb()") removed coherent header allocation, so we
reintroduce a coherent copy path only for DMA-coherent devices
under IOMMU DMA domains without XDP to prevent pinned header pages
from exhausting the 32-bit IOVA window.

Rx headers are small and fixed-size, so copying headers into
napi_alloc_skb() from a pre-allocated buffer eliminates per-packet
IOMMU mapping churn and header page pinning.

Let's allocate a single coherent DMA buffer array per buffer
queue when header split is enabled on a DMA-coherent device under
an IOMMU DMA domain without XDP.

If dma_alloc_coherent_node() fails, the queue group falls back to
the existing page_pool path.

On Rx, idpf_rx_splitq_clean_skb() copies headers from the coherent
array (or the full frame when pkt_len <= L1_CACHE_BYTES, or
ETH_HLEN otherwise on header buffer overflow) into napi_alloc_skb()
and attaches payload fragments directly.

If an allocation or bounds check fails mid-frame, rxq->rx_drop
drops remaining descriptors of a multi-descriptor frame across
NAPI polls.

Note that idpf_rx_rsc() also calls pskb_may_pull() to linearise
IP and TCP headers on header buffer overflow.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 261 ++++++++++++++++++--
 drivers/net/ethernet/intel/idpf/idpf_txrx.h |  22 +-
 2 files changed, 262 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index 7a33ab913069..78558c16412f 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -1,12 +1,17 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (C) 2023 Intel Corporation */
 
+#include <linux/dma-mapping.h>
+#include <linux/iommu.h>
+
 #include "idpf.h"
 #include "idpf_ptp.h"
 #include "idpf_virtchnl.h"
 #include "xdp.h"
 #include "xsk.h"
 
+#define IDPF_RX_HDR_BUF_SIZE		ALIGN(LIBETH_MAX_HEAD, LIBETH_RX_BUF_STRIDE)
+
 #define idpf_tx_buf_next(buf)		(*(u32 *)&(buf)->priv)
 LIBETH_SQE_CHECK_PRIV(u32);
 
@@ -361,10 +366,25 @@ static void idpf_rx_page_rel(struct libeth_fqe *rx_buf)
  */
 static void idpf_rx_hdr_buf_rel_all(struct idpf_buf_queue *bufq)
 {
-	struct libeth_fq fq = {
-		.fqes	= bufq->hdr_buf,
-		.pp	= bufq->hdr_pp,
-	};
+	struct libeth_fq fq;
+
+	if (idpf_queue_has(HSPLIT_COHERENT, bufq)) {
+		if (!bufq->hdr_buf_va)
+			return;
+
+		dma_free_coherent(&bufq->q_vector->vport->adapter->pdev->dev,
+				  bufq->desc_count * IDPF_RX_HDR_BUF_SIZE,
+				  bufq->hdr_buf_va, bufq->hdr_buf_pa);
+		bufq->hdr_buf_va = NULL;
+		bufq->hdr_buf_pa = 0;
+		return;
+	}
+
+	if (!bufq->hdr_pp)
+		return;
+
+	fq.fqes = bufq->hdr_buf;
+	fq.pp = bufq->hdr_pp;
 
 	for (u32 i = 0; i < bufq->desc_count; i++)
 		idpf_rx_page_rel(&bufq->hdr_buf[i]);
@@ -385,6 +405,9 @@ static void idpf_rx_buf_rel_bufq(struct idpf_buf_queue *bufq)
 		.pp	= bufq->pp,
 	};
 
+	if (idpf_queue_has(HSPLIT_COHERENT, bufq))
+		idpf_rx_hdr_buf_rel_all(bufq);
+
 	/* queue already cleared, nothing to do */
 	if (!bufq->buf)
 		return;
@@ -442,8 +465,15 @@ static void idpf_rx_desc_rel(struct idpf_rx_queue *rxq, struct device *dev,
 	if (!rxq)
 		return;
 
-	if (!idpf_queue_has(XSK, rxq))
-		libeth_xdp_return_stash(&rxq->xdp);
+	if (!idpf_queue_has(XSK, rxq)) {
+		if (idpf_queue_has(HSPLIT_COHERENT, rxq)) {
+			dev_kfree_skb_any(rxq->skb);
+			rxq->skb = NULL;
+			rxq->rx_drop = false;
+		} else {
+			libeth_xdp_return_stash(&rxq->xdp);
+		}
+	}
 
 	if (!idpf_is_queue_model_split(model))
 		idpf_rx_buf_rel_all(rxq);
@@ -622,6 +652,13 @@ static int idpf_rx_update_bufq_desc(struct idpf_buf_queue *bufq, u32 buf_id,
 	buf_desc->pkt_addr = cpu_to_le64(addr);
 	buf_desc->qword0.buf_id = cpu_to_le16(buf_id);
 
+	if (idpf_queue_has(HSPLIT_COHERENT, bufq)) {
+		buf_desc->hdr_addr =
+			cpu_to_le64(bufq->hdr_buf_pa +
+				    (dma_addr_t)buf_id * IDPF_RX_HDR_BUF_SIZE);
+		return 0;
+	}
+
 	if (!idpf_queue_has(HSPLIT_EN, bufq))
 		return 0;
 
@@ -746,7 +783,8 @@ static int idpf_rx_buf_alloc_all(struct idpf_buf_queue *rxbufq)
 {
 	int err = 0;
 
-	if (idpf_queue_has(HSPLIT_EN, rxbufq)) {
+	if (idpf_queue_has(HSPLIT_EN, rxbufq) &&
+	    !idpf_queue_has(HSPLIT_COHERENT, rxbufq)) {
 		err = idpf_rx_hdr_buf_alloc_all(rxbufq);
 		if (err)
 			goto rx_buf_alloc_all_out;
@@ -799,6 +837,46 @@ static int idpf_rx_bufs_init(struct idpf_buf_queue *bufq,
 	return idpf_rx_buf_alloc_all(bufq);
 }
 
+static void idpf_rx_hdr_buf_alloc_coherent(struct idpf_rxq_group *rx_qgrp,
+					   u16 num_bufqs)
+{
+	struct idpf_buf_queue *bufq = &rx_qgrp->splitq.bufq_sets[0].bufq;
+	struct device *dev = &bufq->q_vector->vport->adapter->pdev->dev;
+
+	if (!idpf_queue_has(HSPLIT_COHERENT, bufq))
+		return;
+
+	for (unsigned int j = 0; j < num_bufqs; j++) {
+		dma_addr_t pa;
+		void *va;
+
+		bufq = &rx_qgrp->splitq.bufq_sets[j].bufq;
+		va = dma_alloc_coherent_node(dev,
+					     bufq->desc_count * IDPF_RX_HDR_BUF_SIZE,
+					     &pa, GFP_KERNEL | __GFP_NOWARN,
+					     idpf_q_vector_to_mem(bufq->q_vector));
+		if (!va)
+			goto fallback;
+
+		bufq->hdr_buf_va = va;
+		bufq->hdr_buf_pa = pa;
+		bufq->rx_hbuf_size = IDPF_RX_HDR_BUF_SIZE;
+	}
+
+	return;
+
+fallback:
+	for (unsigned int j = 0; j < num_bufqs; j++) {
+		bufq = &rx_qgrp->splitq.bufq_sets[j].bufq;
+		idpf_rx_hdr_buf_rel_all(bufq);
+		idpf_queue_clear(HSPLIT_COHERENT, bufq);
+	}
+
+	for (unsigned int j = 0; j < rx_qgrp->splitq.num_rxq_sets; j++)
+		idpf_queue_clear(HSPLIT_COHERENT,
+				 &rx_qgrp->splitq.rxq_sets[j]->rxq);
+}
+
 /**
  * idpf_rx_bufs_init_all - Initialize all RX bufs
  * @vport: pointer to vport struct
@@ -834,6 +912,9 @@ int idpf_rx_bufs_init_all(struct idpf_vport *vport,
 			continue;
 		}
 
+		idpf_rx_hdr_buf_alloc_coherent(rx_qgrp,
+					       rsrc->num_bufqs_per_qgrp);
+
 		/* Otherwise, allocate bufs for the buffer queues */
 		for (unsigned int j = 0; j < rsrc->num_bufqs_per_qgrp; j++) {
 			enum libeth_fqe_type type;
@@ -1850,8 +1931,10 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 				u16 num_rxq)
 {
 	struct idpf_adapter *adapter = vport->adapter;
+	struct device *dev = &adapter->pdev->dev;
 	struct idpf_rxq_group *rxq_grps;
-	bool hs, rsc;
+	struct iommu_domain *domain;
+	bool hs, rsc, coherent_hdr;
 	int err;
 
 	rxq_grps = kzalloc_objs(struct idpf_rxq_group, rsrc->num_rxq_grp);
@@ -1861,6 +1944,11 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 	hs = idpf_vport_get_hsplit(vport) == ETHTOOL_TCP_DATA_SPLIT_ENABLED;
 	rsc = idpf_is_feature_ena(vport, NETIF_F_GRO_HW);
 
+	domain = iommu_get_domain_for_dev(dev);
+	coherent_hdr = hs && !idpf_xdp_enabled(vport) &&
+		domain && iommu_is_dma_domain(domain) &&
+		!dma_dev_need_sync(dev);
+
 	for (unsigned int i = 0; i < rsrc->num_rxq_grp; i++) {
 		struct idpf_rxq_group *rx_qgrp = &rxq_grps[i];
 
@@ -1906,6 +1994,7 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 			q->rx_buffer_low_watermark = IDPF_LOW_WATERMARK;
 
 			idpf_queue_assign(HSPLIT_EN, q, hs);
+			idpf_queue_assign(HSPLIT_COHERENT, q, coherent_hdr);
 			idpf_queue_assign(RSC_EN, q, rsc);
 
 			bufq_set->refillqs = kcalloc(num_rxq, swq_size,
@@ -1949,6 +2038,7 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 				      &rx_qgrp->splitq.bufq_sets[1].refillqs[j];
 
 			idpf_queue_assign(HSPLIT_EN, q, hs);
+			idpf_queue_assign(HSPLIT_COHERENT, q, coherent_hdr);
 			idpf_queue_assign(RSC_EN, q, rsc);
 			q->rx_ptype_lkup = adapter->splitq_pt_lkup;
 
@@ -3450,14 +3540,20 @@ static int idpf_rx_rsc(struct idpf_rx_queue *rxq, struct sk_buff *skb,
 	if (unlikely(!(ipv4 ^ ipv6)))
 		return -EINVAL;
 
+	if (unlikely(eth_type_vlan(skb->protocol)))
+		l3_start = VLAN_HLEN;
+
+	if (unlikely(!pskb_may_pull(skb, l3_start +
+					 (ipv4 ? sizeof(struct iphdr) :
+						 sizeof(struct ipv6hdr)) +
+					 sizeof(struct tcphdr))))
+		return -EINVAL;
+
 	rsc_segments = DIV_ROUND_UP(skb->data_len, rsc_seg_len);
 
 	NAPI_GRO_CB(skb)->count = rsc_segments;
 	skb_shinfo(skb)->gso_size = rsc_seg_len;
 
-	if (unlikely(eth_type_vlan(skb->protocol)))
-		l3_start = VLAN_HLEN;
-
 	skb_set_network_header(skb, l3_start);
 
 	if (ipv4) {
@@ -3638,13 +3734,122 @@ static bool idpf_rx_splitq_test_staterr(const u8 stat_err_field,
  * Return: %true if the buffer is an EOP buffer, %false otherwise, indicating
  * that this is in fact a non-EOP buffer.
  */
-static bool idpf_rx_splitq_is_eop(struct virtchnl2_rx_flex_desc_adv_nic_3 *rx_desc)
+static bool
+idpf_rx_splitq_is_eop(const struct virtchnl2_rx_flex_desc_adv_nic_3 *rx_desc)
 {
 	/* if we are the last buffer then there is nothing else to do */
 	return likely(idpf_rx_splitq_test_staterr(rx_desc->status_err0_qw1,
 						  IDPF_RXD_EOF_SPLITQ));
 }
 
+static void
+idpf_rx_splitq_clean_skb(struct idpf_rx_queue *rxq,
+			 const struct idpf_buf_queue *rx_bufq,
+			 const struct virtchnl2_rx_flex_desc_adv_nic_3 *rx_desc,
+			 struct libeth_fqe *rx_buf, u16 buf_id, u32 hdr_len,
+			 u32 pkt_len, struct sk_buff **skb_p,
+			 struct libeth_rq_napi_stats *rs)
+{
+	bool sync = libeth_rx_sync_for_cpu(rx_buf, pkt_len);
+	bool eop = idpf_rx_splitq_is_eop(rx_desc);
+	struct sk_buff *skb = *skb_p;
+
+	if (unlikely(rxq->rx_drop)) {
+		if (sync)
+			libeth_rx_recycle_slow(rx_buf->netmem);
+		if (eop)
+			rxq->rx_drop = false;
+		return;
+	}
+
+	if (!skb) {
+		const void *va;
+		u32 copy;
+
+		if (hdr_len) {
+			if (unlikely(hdr_len > IDPF_RX_HDR_BUF_SIZE))
+				goto drop_sync;
+
+			va = rx_bufq->hdr_buf_va +
+			     (size_t)buf_id * IDPF_RX_HDR_BUF_SIZE;
+			copy = hdr_len;
+
+			rs->hsplit++;
+		} else {
+			u64_stats_update_begin(&rxq->stats_sync);
+			u64_stats_inc(&rxq->q_stats.hsplit_buf_ovf);
+			u64_stats_update_end(&rxq->stats_sync);
+
+			if (!sync)
+				goto drop;
+
+			if (unlikely(netmem_is_net_iov(rx_buf->netmem)))
+				goto drop_sync;
+
+			copy = pkt_len <= L1_CACHE_BYTES ? pkt_len : ETH_HLEN;
+			va = page_address(__netmem_to_page(rx_buf->netmem)) +
+			     rx_buf->offset + rx_bufq->pp->p.offset;
+			rx_buf->offset += copy;
+			pkt_len -= copy;
+		}
+
+		skb = napi_alloc_skb(rxq->napi, copy);
+		if (unlikely(!skb))
+			goto drop_sync;
+
+		skb_put_data(skb, va, copy);
+		if (sync && !pkt_len) {
+			libeth_rx_recycle_slow(rx_buf->netmem);
+			sync = false;
+		}
+	}
+
+	if (sync) {
+		int nr_frags = skb_shinfo(skb)->nr_frags;
+
+		if (unlikely(nr_frags >= MAX_SKB_FRAGS)) {
+			dev_kfree_skb_any(skb);
+			*skb_p = NULL;
+			goto drop_sync;
+		}
+
+		skb_mark_for_recycle(skb);
+		skb_add_rx_frag_netmem(skb, nr_frags, rx_buf->netmem,
+				       rx_buf->offset + rx_bufq->pp->p.offset,
+				       pkt_len, rx_buf->truesize);
+	}
+
+	if (!eop) {
+		*skb_p = skb;
+		return;
+	}
+
+	rs->packets++;
+	rs->bytes += skb->len;
+	if (skb_is_nonlinear(skb))
+		rs->fragments += skb_shinfo(skb)->nr_frags + 1;
+
+	skb_record_rx_queue(skb, rxq->idx);
+	skb->protocol = eth_type_trans(skb, rxq->napi->dev);
+
+	if (unlikely(__idpf_rx_process_skb_fields(rxq, skb, rx_desc))) {
+		napi_consume_skb(skb, true);
+		*skb_p = NULL;
+		return;
+	}
+
+	napi_gro_receive(rxq->napi, skb);
+	*skb_p = NULL;
+	return;
+
+drop_sync:
+	if (sync)
+		libeth_rx_recycle_slow(rx_buf->netmem);
+drop:
+	if (!eop)
+		rxq->rx_drop = true;
+}
+
 /**
  * idpf_rx_splitq_clean - Clean completed descriptors from Rx queue
  * @rxq: Rx descriptor queue to retrieve receive buffer queue
@@ -3659,15 +3864,19 @@ static bool idpf_rx_splitq_is_eop(struct virtchnl2_rx_flex_desc_adv_nic_3 *rx_de
  */
 static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 {
+	bool coherent_hdr = idpf_queue_has(HSPLIT_COHERENT, rxq);
+	struct sk_buff *skb = coherent_hdr ? rxq->skb : NULL;
 	struct idpf_buf_queue *rx_bufq = NULL;
 	struct libeth_rq_napi_stats rs = { };
 	u16 ntc = rxq->next_to_clean;
 	LIBETH_XDP_ONSTACK_BUFF(xdp);
 	LIBETH_XDP_ONSTACK_BULK(bq);
 
-	libeth_xdp_tx_init_bulk(&bq, rxq->xdp_prog, rxq->xdp_rxq.dev,
-				rxq->xdpsqs, rxq->num_xdp_txq);
-	libeth_xdp_init_buff(xdp, &rxq->xdp, &rxq->xdp_rxq);
+	if (!coherent_hdr) {
+		libeth_xdp_tx_init_bulk(&bq, rxq->xdp_prog, rxq->xdp_rxq.dev,
+					rxq->xdpsqs, rxq->num_xdp_txq);
+		libeth_xdp_init_buff(xdp, &rxq->xdp, &rxq->xdp_rxq);
+	}
 
 	/* Process Rx packets bounded by budget */
 	while (likely(rs.packets < budget)) {
@@ -3718,7 +3927,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 
 		rx_buf = &rx_bufq->buf[buf_id];
 
-		if (!rx_bufq->hdr_pp)
+		if (!coherent_hdr && !rx_bufq->hdr_pp)
 			goto payload;
 
 #define __HBO_BIT	VIRTCHNL2_RX_FLEX_DESC_ADV_STATUS0_HBO_M
@@ -3734,6 +3943,16 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 #undef __HDR_LEN_MASK
 #undef __HBO_BIT
 
+		if (coherent_hdr) {
+			idpf_rx_splitq_clean_skb(rxq, rx_bufq, rx_desc, rx_buf,
+						 buf_id, hdr_len, pkt_len, &skb,
+						 &rs);
+			rx_buf->netmem = 0;
+			idpf_post_buf_refill(refillq, buf_id);
+			IDPF_RX_BUMP_NTC(rxq, ntc);
+			continue;
+		}
+
 		hdr = &rx_bufq->hdr_buf[buf_id];
 
 		if (unlikely(!hdr_len && !xdp->data)) {
@@ -3765,10 +3984,14 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 		idpf_xdp_run_pass(xdp, &bq, rxq->napi, &rs, rx_desc);
 	}
 
-	idpf_xdp_finalize_rx(&bq);
+	if (coherent_hdr) {
+		rxq->skb = skb;
+	} else {
+		idpf_xdp_finalize_rx(&bq);
+		libeth_xdp_save_buff(&rxq->xdp, xdp);
+	}
 
 	rxq->next_to_clean = ntc;
-	libeth_xdp_save_buff(&rxq->xdp, xdp);
 
 	u64_stats_update_begin(&rxq->stats_sync);
 	u64_stats_add(&rxq->q_stats.packets, rs.packets);
@@ -3858,7 +4081,7 @@ static void idpf_rx_clean_refillq_all(struct idpf_buf_queue *bufq, int nid)
 	int i;
 
 	page_pool_nid_changed(bufq->pp, nid);
-	if (bufq->hdr_pp)
+	if (!idpf_queue_has(HSPLIT_COHERENT, bufq) && bufq->hdr_pp)
 		page_pool_nid_changed(bufq->hdr_pp, nid);
 
 	bufq_set = container_of(bufq, struct idpf_bufq_set, bufq);
diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
index ad54fc5bc8bb..0df23e01be53 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
@@ -288,6 +288,7 @@ struct idpf_ptype_state {
  * @__IDPF_Q_CRC_EN: enable CRC offload in singleq mode
  * @__IDPF_Q_RSC_EN: enable Receive Side Coalescing on Rx (splitq)
  * @__IDPF_Q_HSPLIT_EN: enable header split on Rx (splitq)
+ * @__IDPF_Q_HSPLIT_COHERENT: use coherent DMA buffer for Rx header split
  * @__IDPF_Q_PTP: indicates whether the Rx timestamping is enabled for the
  *		  queue
  * @__IDPF_Q_NOIRQ: queue is polling-driven and has no interrupt
@@ -303,6 +304,7 @@ enum idpf_queue_flags_t {
 	__IDPF_Q_CRC_EN,
 	__IDPF_Q_RSC_EN,
 	__IDPF_Q_HSPLIT_EN,
+	__IDPF_Q_HSPLIT_COHERENT,
 	__IDPF_Q_PTP,
 	__IDPF_Q_NOIRQ,
 	__IDPF_Q_XDP,
@@ -491,6 +493,8 @@ struct idpf_tx_queue_stats {
  * @xdp: XDP buffer with the current frame
  * @xsk: current XDP buffer in XSk mode
  * @pool: XSk pool if installed
+ * @skb: partially built skb in coherent header split mode
+ * @rx_drop: drop remaining descriptors of the current Rx packet
  * @cached_phc_time: Cached PHC time for the Rx queue
  * @stats_sync: See struct u64_stats_sync
  * @q_stats: See union idpf_rx_queue_stats
@@ -552,6 +556,10 @@ struct idpf_rx_queue {
 			struct libeth_xdp_buff *xsk;
 			struct xsk_buff_pool *pool;
 		};
+		struct {
+			struct sk_buff *skb;
+			bool rx_drop;
+		};
 	};
 	u64 cached_phc_time;
 
@@ -727,6 +735,8 @@ libeth_cacheline_set_assert(struct idpf_tx_queue, 64,
  * @pool: &xsk_buff_pool on XSk queues
  * @hdr_buf: &libeth_fqe for header buffers
  * @hdr_pp: &page_pool for header buffers
+ * @hdr_buf_va: virtual address of coherent header buffer array
+ * @hdr_buf_pa: DMA address of coherent header buffer array
  * @tail: Tail offset
  * @flags: See enum idpf_queue_flags_t
  * @desc_count: Number of descriptors
@@ -758,8 +768,16 @@ struct idpf_buf_queue {
 			struct xsk_buff_pool *pool;
 		};
 	};
-	struct libeth_fqe *hdr_buf;
-	struct page_pool *hdr_pp;
+	union {
+		struct {
+			struct libeth_fqe *hdr_buf;
+			struct page_pool *hdr_pp;
+		};
+		struct {
+			void *hdr_buf_va;
+			dma_addr_t hdr_buf_pa;
+		};
+	};
 	void __iomem *tail;
 
 	DECLARE_BITMAP(flags, __IDPF_Q_FLAGS_NBITS);
-- 
2.56.1.911.g883d8bcb20-goog

