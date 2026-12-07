Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E383606A330
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jju45NrB;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RRwGggGI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E69DD605F8;
	Mon,  7 Dec 2026 09:07:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OPkihp_HA0M9; Mon,  7 Dec 2026 09:07:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FD1360619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796634476;
	b=GZz6RpxENB+uhtrEF6Rb7XgnFq0/VEvFdn5YmG7E39LdO1fX0Xh1v55D/+sDfnZkUGIE
	 mrEud+uegW8KUEvmGUeOaPqDiGann4zWYpDbQ1igMCnOZe0A83oVz2qW92OvX6NbSRlEQ
	 +PrdLIpedEQQUTmZjxpKZqhp8MgnXqii/JMdj8/xxWZ46N/fKY4+JNPjJ6xd0zjjxSofu
	 5hnu2kOZoNFqUjqkOh8Vhso5gDJ/707uncLZamU0UFkfAVRDLcPKSIxBW2L/XWFvA10cf
	 OXapiiQgNJJtf0BIsfrVUlhaOFPj3rUpNaMX/TsuTLbFqhkEaFkB+DgQ8I/wmtVdhHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796634476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gUevleT91eOe/ajlbVqw/9TFGsRunRH977Jm+hzMunw=;
	b=ghA76EEv1XjzJVvUH6Ns7x/5+lFjVFmkBkjRn8HPsk9tqzM2TQPJPiH1MaTgnCSdLeQY
	 n0MaEjF//iVGdwqyDq0kzPULau8V++RJENmAL1wSJ8QL62n0F1S0vzXAkoBFUxbcakb3i
	 kZnV+YYD2jsPmZ+FVt+YXF0+6WRUOMLCd/yQ61pNaOycgkfAEQ8fld4yLPUb0hsoiK9Ch
	 wmnKq1J44pWovDCbD8m6bd9VrKgi+a0/YI+ZWy+NEz/g4CnCIK35Nk0uBPqWvvyA9b2Ve
	 9hp9K2JTKGVoYwF1mg1RoaOGqOWT90MfTZvwyaDYRdnvESLwPu7VxpTRYd96UgWJNDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796634476;
	bh=gUevleT91eOe/ajlbVqw/9TFGsRunRH977Jm+hzMunw=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jju45NrBntV7hkZFT3lDnU9Qu0XrOgsOO3C6ePYAerYQ/zRq4MedT30lDe1iC58EP
	 MqrwRIQ9bbtIWGUImNlkJcvdTzfmRsUl8roH+s7C5x7Ozbsci0Smu/TcQWq3415L2O
	 ZwF+8uS/5SPMn4cw+LRQUxkOEMhVE8ldAaGo7zM9FqMx3VgIBpiNqSXgFDZfwEmLg1
	 RWMdhAA2TpUuIpraOyMYqwzt4WXn6N5PbFKr+3sICfEqVJEQKhfy7ZVjeCPtCuziYK
	 yfKu8VAwaNU50BmvYTgs8L7QImUxSPXf5eYO6bfnGpWuT5RIdgYYEPdS3T7705Z9I4
	 keCBUQAQh+q9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FD1360619;
	Mon,  7 Dec 2026 09:07:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BDFF7E0
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A3E7540699
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y5GUMHaKyBOz for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 09:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B310B40648
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::648"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::648; helo=mail-pl1-x648.google.com;
 envelope-from=3zncwawykdw8z92xd9v33v0t.r31x28t0-bx6ts-0p20x787.379370.36v@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=RRwGggGI
Received: from mail-pl1-x648.google.com (mail-pl1-x648.google.com
 [IPv6:2607:f8b0:4864:20::648])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B310B40648
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:51 +0000 (UTC)
Received: by mail-pl1-x648.google.com with SMTP id
 d9443c01a7336-2f20dc236b7so14143325ad.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 01:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796634471; x=1797239271; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gUevleT91eOe/ajlbVqw/9TFGsRunRH977Jm+hzMunw=;
 b=RRwGggGIBy04ABeMe+m96XW+PCk8jyME05SgP1phBeMl7n2/vTcr2EGehErtGU98me
 tfN7KI3wBmB+m0R2WnTDvHFZicZ2QyS5A296T7+KFFALxu4AwESTsDps/4sQkHH5q6s/
 BoybaOKg4Dlcgaxknfse2TubLLC1tmZQO/7Z0t58m7ZPX3ju7HBOvWcOc1/NKM6l+GjO
 QhyjsXQfuT9vr0PACFvayw/MuT6KdRJbefv2Ot4a0mMNGBnZik2S6ASEOL0291IusRlM
 0upTQc9OVONPNFxf/FTYPoqrzPNL2xvYZryXjq0x9LAxoF7P2OhbUlViBDHw5wZZfrx7
 OqBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634471; x=1797239271;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gUevleT91eOe/ajlbVqw/9TFGsRunRH977Jm+hzMunw=;
 b=0DaXBYJzr0b+J4mtUTxzcIil/kqn64LG8IEs5EakFfnkmhXzP8GwJzJFj8bSQkvDEf
 yBuqzAOg6JZ9Ca4Sd1+uSFS1j9qUVZ8cK8iD0v/XShfniJploDQG8XyfMJpNEdTo7zsS
 DIrIHtOwQKzTVelT+wbrDNsR/VarxlCoIbBhoajM6sZhyNvggQSnLUM59FxofiYqZrGc
 xwbxlftKL8PgZFEjO7LbQoOEB6L+RLADJzs7pWETT97eJzN3K9TUOHrStypLa4PZUMPa
 dew7HAJztKSNGfCZ0Tz9bbDa9HKX2nfDqjZdtzhR00b7Fb1GF9MkFcvKc6yRQZ6tnBx3
 FpIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEiEZygvyc1yCjh9F9fQvStQJVDZAxxfGqNva1gvSt3eI97sTc+r1RVQflcjZbKiGrXzg0xy4vSgZ4HKivgISE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEXaedlm5HksvtbSoUz6cm00LNZy0zITagB5Iq3nCMnbd0CHYX+
 7F0DQjFPoyxtc7LjNctPphFgr/iXdBdQkqyHscJjEriDkKdRmPnKZuWpO2XtUJSrF6+YbI6KX7n
 S1FKAQw==
X-Received: from plbiy9.prod.google.com ([2002:a17:903:1309:b0:2f0:31b2:9171])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f710:b0:2e2:dfe4:adab
 with SMTP id d9443c01a7336-2f1ba148d38mr92373445ad.10.1796634470369; Mon, 07
 Dec 2026 01:07:50 -0800 (PST)
Date: Mon,  7 Dec 2026 18:07:14 +0900
In-Reply-To: <20261207090747.2862150-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207090747.2862150-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207090747.2862150-2-kuniyu@google.com>
Subject: [PATCH v3 iwl-next 1/5] idpf: Reuse idpf_rx_update_bufq_desc() in
 idpf_rx_post_buf_desc().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Brian Vazquez <brianvv@google.com>, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 intel-wired-lan@lists.osuosl.org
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

idpf_rx_post_buf_desc() and idpf_rx_update_bufq_desc() duplicate
the same header and payload buffer allocation and descriptor setup
logic, except that idpf_rx_post_buf_desc() allocates with
GFP_KERNEL for the initial ring fill while idpf_rx_clean_refillq()
allocates with GFP_ATOMIC from NAPI.

Also, in later commits we will extend buffer allocation to support
coherent header buffers and early DMA unmapping.

Let's add a gfp_t gfp parameter to idpf_rx_update_bufq_desc(), move
it up, and reuse it in idpf_rx_post_buf_desc().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 123 ++++++++------------
 1 file changed, 50 insertions(+), 73 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index 4c83afe4d699..d271b5382285 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -596,48 +596,68 @@ static void idpf_post_buf_refill(struct idpf_sw_queue *refillq, u16 buf_id)
 }
 
 /**
- * idpf_rx_post_buf_desc - Post buffer to bufq descriptor ring
- * @bufq: buffer queue to post to
- * @buf_id: buffer id to post
- *
- * Only used for the initial fill, from process context, so it allocates
- * with GFP_KERNEL.
+ * idpf_rx_update_bufq_desc - Update buffer queue descriptor
+ * @bufq: Pointer to the buffer queue
+ * @buf_id: buffer ID
+ * @buf_desc: Buffer queue descriptor
+ * @gfp: allocation flags (GFP_KERNEL for initial fill, GFP_ATOMIC from NAPI)
  *
- * Return: %false if buffer could not be allocated, %true otherwise.
+ * Return: 0 on success and negative on failure.
  */
-static bool idpf_rx_post_buf_desc(struct idpf_buf_queue *bufq, u16 buf_id)
+static int idpf_rx_update_bufq_desc(struct idpf_buf_queue *bufq, u32 buf_id,
+				    struct virtchnl2_splitq_rx_buf_desc *buf_desc,
+				    gfp_t gfp)
 {
-	struct virtchnl2_splitq_rx_buf_desc *splitq_rx_desc = NULL;
 	struct libeth_fq_fp fq = {
-		.count	= bufq->desc_count,
+		.pp		= bufq->pp,
+		.fqes		= bufq->buf,
+		.truesize	= bufq->truesize,
+		.count		= bufq->desc_count,
 	};
-	u16 nta = bufq->next_to_alloc;
 	dma_addr_t addr;
 
-	splitq_rx_desc = &bufq->split_buf[nta];
+	addr = __libeth_rx_alloc(&fq, buf_id, gfp);
+	if (addr == DMA_MAPPING_ERROR)
+		return -ENOMEM;
+
+	buf_desc->pkt_addr = cpu_to_le64(addr);
+	buf_desc->qword0.buf_id = cpu_to_le16(buf_id);
 
-	if (idpf_queue_has(HSPLIT_EN, bufq)) {
-		fq.pp = bufq->hdr_pp;
-		fq.fqes = bufq->hdr_buf;
-		fq.truesize = bufq->hdr_truesize;
+	if (!idpf_queue_has(HSPLIT_EN, bufq))
+		return 0;
 
-		addr = __libeth_rx_alloc(&fq, buf_id, GFP_KERNEL);
-		if (addr == DMA_MAPPING_ERROR)
-			return false;
+	fq.pp = bufq->hdr_pp;
+	fq.fqes = bufq->hdr_buf;
+	fq.truesize = bufq->hdr_truesize;
 
-		splitq_rx_desc->hdr_addr = cpu_to_le64(addr);
+	addr = __libeth_rx_alloc(&fq, buf_id, gfp);
+	if (addr == DMA_MAPPING_ERROR) {
+		idpf_rx_page_rel(&bufq->buf[buf_id]);
+		return -ENOMEM;
 	}
 
-	fq.pp = bufq->pp;
-	fq.fqes = bufq->buf;
-	fq.truesize = bufq->truesize;
+	buf_desc->hdr_addr = cpu_to_le64(addr);
 
-	addr = __libeth_rx_alloc(&fq, buf_id, GFP_KERNEL);
-	if (addr == DMA_MAPPING_ERROR)
-		return false;
+	return 0;
+}
 
-	splitq_rx_desc->pkt_addr = cpu_to_le64(addr);
-	splitq_rx_desc->qword0.buf_id = cpu_to_le16(buf_id);
+/**
+ * idpf_rx_post_buf_desc - Post buffer to bufq descriptor ring
+ * @bufq: buffer queue to post to
+ * @buf_id: buffer id to post
+ *
+ * Only used for the initial fill, from process context, so it allocates
+ * with GFP_KERNEL.
+ *
+ * Return: %false if buffer could not be allocated, %true otherwise.
+ */
+static bool idpf_rx_post_buf_desc(struct idpf_buf_queue *bufq, u16 buf_id)
+{
+	u16 nta = bufq->next_to_alloc;
+
+	if (idpf_rx_update_bufq_desc(bufq, buf_id, &bufq->split_buf[nta],
+				     GFP_KERNEL))
+		return false;
 
 	nta++;
 	if (unlikely(nta == bufq->desc_count))
@@ -3777,50 +3797,6 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 	return rs.packets;
 }
 
-/**
- * idpf_rx_update_bufq_desc - Update buffer queue descriptor
- * @bufq: Pointer to the buffer queue
- * @buf_id: buffer ID
- * @buf_desc: Buffer queue descriptor
- *
- * Return: 0 on success and negative on failure.
- */
-static int idpf_rx_update_bufq_desc(struct idpf_buf_queue *bufq, u32 buf_id,
-				    struct virtchnl2_splitq_rx_buf_desc *buf_desc)
-{
-	struct libeth_fq_fp fq = {
-		.pp		= bufq->pp,
-		.fqes		= bufq->buf,
-		.truesize	= bufq->truesize,
-		.count		= bufq->desc_count,
-	};
-	dma_addr_t addr;
-
-	addr = libeth_rx_alloc(&fq, buf_id);
-	if (addr == DMA_MAPPING_ERROR)
-		return -ENOMEM;
-
-	buf_desc->pkt_addr = cpu_to_le64(addr);
-	buf_desc->qword0.buf_id = cpu_to_le16(buf_id);
-
-	if (!idpf_queue_has(HSPLIT_EN, bufq))
-		return 0;
-
-	fq.pp = bufq->hdr_pp;
-	fq.fqes = bufq->hdr_buf;
-	fq.truesize = bufq->hdr_truesize;
-
-	addr = libeth_rx_alloc(&fq, buf_id);
-	if (addr == DMA_MAPPING_ERROR) {
-		idpf_rx_page_rel(&bufq->buf[buf_id]);
-		return -ENOMEM;
-	}
-
-	buf_desc->hdr_addr = cpu_to_le64(addr);
-
-	return 0;
-}
-
 /**
  * idpf_rx_clean_refillq - Clean refill queue buffers
  * @bufq: buffer queue to post buffers back to
@@ -3848,7 +3824,8 @@ static void idpf_rx_clean_refillq(struct idpf_buf_queue *bufq,
 			break;
 
 		buf_id = FIELD_GET(IDPF_RFL_BI_BUFID_M, refill_desc);
-		failure = idpf_rx_update_bufq_desc(bufq, buf_id, buf_desc);
+		failure = idpf_rx_update_bufq_desc(bufq, buf_id, buf_desc,
+						   GFP_ATOMIC);
 		if (failure)
 			break;
 
-- 
2.56.1.915.g69d5ec7298-goog

