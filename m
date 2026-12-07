Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F12C606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4q72Mup/;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOIBMFQo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E6B1080C3F;
	Mon,  7 Dec 2026 09:08:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id soYVC0X0HYZp; Mon,  7 Dec 2026 09:07:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CBAE480DA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796634479;
	b=Q4O6J283fUIEl/Bn1gtl/Zras2Q0DJanlPX88pkqerAxrd+6pnI8xpgfNIu3b26ioSEy
	 wAxbhBYV0i6U336qa2A3ThLFz5OtyMJ5vuZIhtUyUE/RvX9vvII7mFnQTyI8y2ZYsLCBg
	 VmrvPTSVnmAVtdPwZYHWpsQ+doz2+R4+uCf0FB/s+5Ta7YKp+lWa/8eDkhDrbnzewlPdn
	 rQCEcxv1wBE8UJofqE+JJZRGvlp9MKYf6gtvLBLQKCX+wXtTo5O0gktb3mMwbnnAhFobr
	 MQUsS9NaT7PVfhXsaM9IVqMun0LYhOuUsFsYpI3oKRYy0iTgtwwgtzuQmZPLfXMSSYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796634479;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XGEvxKTXJ2V4hgAH8a42Q4u5vb5AJP7/4S1kshrBQqs=;
	b=JPAnOQJtLoOTgJG2Fq142XPHtFPsRkeLkMi1syYXP9v5/KxzmdPXYn2RNIDNBIbNjdKP
	 BJRzqJNGPh097aD9VedQd8voBwKrrMDGCFxp+aIQUnscmLt8mIV+OogILDhKTaTkv8Ku9
	 3X3OxdRFcOeK8m5ZUvlGLMfqLpkwrwH99pz/j80mf/M0OUVGcgyNwf1esS7CmKhOtj77x
	 x/LzcElqibAksUOHgxOzMLKFdIxBBCCmIylD1T5XEPM5yJQTZlmsKmfzmkpnHsxqnMCPI
	 N8EuAhxAkXASI/MMyM4N6DAH+NGpxuikw3Gz4dwsOkcwp0r2CYWtTcokyZPG5eCBBbg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796634479;
	bh=XGEvxKTXJ2V4hgAH8a42Q4u5vb5AJP7/4S1kshrBQqs=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4q72Mup/nWGLWFmbkJCI3/caPLo0pI/tgA42+Zh5322Dsx1WKe4y9ARKf9sgqCGaw
	 DzYsn//UTZAlpwLTMLtIv67K+nbaxHoyjiCWosRDj8IqunHMO4C4cHMBOAmOMFCNQ3
	 4PFsE6nMHsdzl6DZihWtga02us8VSWxtt6KZi3OW7ukoLbqg2yo8VP/1m5dCWhz+0T
	 y8v+/laNp6X+0ZwV53/LxTqCidcY/YcJ7h+WMaW9FUHKBgZzpJDxeJBd2alAIkkLEe
	 1YiMFfu9vU/9fCUnj4ylwvSDkU1Wxa2yK8DvnTOMBTF0zphh0NAwzo2tCatnR0PopY
	 OzjInn3IB3GhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBAE480DA4;
	Mon,  7 Dec 2026 09:07:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 053A095F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EA9BB605F8
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iCRXQPOWw8bY for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 09:07:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BA2D760619
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1048"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com;
 envelope-from=3axcwawykdxi2c50gcy66y3w.u6405bw3-e09wv-3s530aba.6ac6a3.69y@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=oOIBMFQo
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BA2D760619
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:54 +0000 (UTC)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3b4232374d6so4657264a91.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 01:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796634474; x=1797239274; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XGEvxKTXJ2V4hgAH8a42Q4u5vb5AJP7/4S1kshrBQqs=;
 b=oOIBMFQoPqjxTIsjzPccHuiLNeWc8DYkEjM9Fe7TYg54yi0XQXbBXPALOV8BvyuYsl
 kpicAXPskWBkLuqUJqFdXqVfWR+iRMkajKJmSYrhLKTHg8VVxt59BDzuNrhsbpbCmPtH
 IsCw4BYB2T2pIZ0SgIRgp1nMmxzhEN6NdXXt1Qk9kQ7Gz6DN0epi0r4l02mmLCzLkzV6
 EEBKVGG5egRO2vdXGMczIVGVITrK7OM44/hbII8ftAWDQpZvHVlTnUTRF2qY0SZT6gUA
 EAozGN4gY/YI/3iie3y2bv2eOUdro4CDNp524k9aE9zi/9xsoh69VXGf4C4yCXAsZ20F
 tk8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634474; x=1797239274;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XGEvxKTXJ2V4hgAH8a42Q4u5vb5AJP7/4S1kshrBQqs=;
 b=n4aq8CUjo429/d+zU/FrIpWXSZ0LstTLIa/gNzpjKjgVqDj2QxqbTVdiqVxUz9cwrU
 zw42ICOQ6izVTYcDc8nlO3mCvwBscSNFaBfw9Hsny3ohP6NeqRk8cA6arJNDDP3Hr6oJ
 QGaLpuAytk4oKm9do2AiWSLDAZEXA4wuAwt8novl0aLadPHYgBEGRQ5d6mtQvPw0ccMA
 qg8LJSB29wkQneMcNYlXxQJ4ROEllbwTMvoThPdclcuWhMDFVxX0CYutqYeHUgeKDFcc
 eW0uG+lHX6yas+cz91frc1hOJ6gwx9/kYpwf5DaiG4pdy7cwMaOV2DDssl+NLmbM5T3A
 55nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE9Dgt96yu9hSnY/ptDIrcDFitto1yzHLIdGh2iVIrMAOa+srPyoCeYAm7lvVcNvu5GxM0rPAUdi5fJGzIF6Vw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG0aTNnyueeEK1+SHmZlNdVLCeeNQvyqfvZ6f2+GCuWtftxW8+0
 qx6I3q10kDR3kRudlq28gOcq+tAH61I4A+mgz/mCSm6Or0Bc4ZzPeffLZsokgBI+m1Z4jmY+91c
 yyEm06A==
X-Received: from pjoj16.prod.google.com ([2002:a17:90a:9090:b0:3b3:b733:4d9])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f84:b0:3b0:9e42:b67c
 with SMTP id 98e67ed59e1d1-3b5e069b2b6mr9720526a91.61.1796634473494; Mon, 07
 Dec 2026 01:07:53 -0800 (PST)
Date: Mon,  7 Dec 2026 18:07:18 +0900
In-Reply-To: <20261207090747.2862150-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207090747.2862150-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207090747.2862150-6-kuniyu@google.com>
Subject: [PATCH v3 iwl-next 5/5] idpf: Unmap Rx payload pages above mapped
 threshold under DMA-FQ IOMMU.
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

In splitq mode under an IOMMU DMA-FQ domain, page_pool keeps
every Rx payload page DMA-mapped until it is released back to the
pool.

When running tcp_stream with 100000 flows,

  # tcp_stream -6 --suicide-length=2000 --min-rto=5 --num-threads=256 \
    --test-length=30 --num-flows=100000 --num-ports=20 -B 65536

on the server side, Rx payload pages pinned in socket queues
saturate the 32-bit IOVA window, causing every subsequent DMA
mapping (including Tx in idpf_tx_splitq_frame()) to contend on
alloc_iova(), and perf shows heavy contention with 13.8M dropped
packets:

    21.62%  switchto-defaul  [kernel.kallsyms]   [k] queued_spin_lock_slowpath
            |
            ---queued_spin_lock_slowpath
               _raw_spin_lock_irqsave
               alloc_iova
               alloc_iova_fast
               iommu_dma_alloc_iova
               __iommu_dma_map
               __iommu_dma_map_phys
               iommu_dma_map_phys
               dma_map_phys
               idpf_tx_splitq_frame
               dev_hard_start_xmit
               sch_direct_xmit
               __qdisc_run

  # ethtool -S eth1 | grep -E 'ingress_drop3|rx-hsplit'
     rx-hsplit: 92006
     rx-hsplit_hbo: 393
     ingress_drop3.packets: 488310980   # before neper
     ingress_drop3.bytes: 1989178010650

     rx-hsplit: 27779097
     rx-hsplit_hbo: 611
     ingress_drop3.packets: 502138587   # after neper
     ingress_drop3.bytes: 2046991419840

  # dmesg
  ...
  [ 1291.279869] idpf 0000:01:00.0: Using 56-bit DMA addresses

On the client side, we can see many retransmissions, and the
throughput is 161 Gbps w/ 200G NIC.

  remote_throughput=161031856462

  TcpInSegs                       19235891           0.0
  TcpOutSegs                      225122216          0.0
  TcpRetransSegs                  20767366           0.0

Even with iommu.forcedac=1, IOVA nodes continue accumulating across
the IOMMU rbtree because iova_depot_work_func() drains only one
magazine (127 PFNs) every 100 ms, which still leads to alloc_iova()
soft lockup under heavy churn.

Let's unmap Rx payload pages early in splitq mode once active DMA
mappings exceed a per-queue threshold when XDP is disabled and the
device is DMA-coherent under IOMMU_DOMAIN_DMA_FQ.

Under those conditions, we opt in via page_pool_enable_dma_unmap(),
allocate a per-bufq tracking ring (bufq->buf_dma), and set a new
IDPF_Q_DMA_UNMAP flag on the buffer queue.

Instead of unmapping every page unconditionally, normal page_pool
DMA caching is kept while page_pool_dma_mapped_pages() stays at or
below ring->thresh, avoiding per-page IOMMU map/unmap overhead for
healthy low-flow workloads.

ring->thresh splits a 2G IOVA budget evenly across all buffer queues
of all vports on the adapter, floored above the pages needed to fill
the HW ring and page_pool alloc cache so large multi-queue rings
stay in normal recycling mode while idle.

Once page_pool_dma_mapped_pages() exceeds ring->thresh, new pages
(at offset 0) are tracked with active descriptor refcounts across
sub-page fragments and unmapped via page_pool_dma_unmap_netmem()
once all of their descriptors complete in idpf_rx_splitq_clean().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v3:
  * Estimate num_bufqs from the current vport and num_alloc_vports
    instead of iterating adapter->vports
  * Skip early DMA unmapping on untrusted PCI devices
  * Check return value of page_pool_enable_dma_unmap()

v2:
  * Switch from unconditional DMA unmapping (fq.no_dma_map) to
    threshold-based early unmapping via page_pool_dma_unmap_netmem()
  * Fall back to normal page_pool caching if ring allocation fails
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 216 ++++++++++++++++++--
 drivers/net/ethernet/intel/idpf/idpf_txrx.h |   7 +-
 2 files changed, 207 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index 7f3ee222d6f4..6c9ddd022653 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -3,6 +3,7 @@
 
 #include <linux/dma-mapping.h>
 #include <linux/iommu.h>
+#include <linux/sizes.h>
 
 #include "idpf.h"
 #include "idpf_ptp.h"
@@ -11,6 +12,37 @@
 #include "xsk.h"
 
 #define IDPF_RX_HDR_BUF_SIZE		ALIGN(LIBETH_MAX_HEAD, LIBETH_RX_BUF_STRIDE)
+#define IDPF_RX_DMA_INVALID_ID		U16_MAX
+
+/**
+ * struct idpf_rx_dma_entry - Early-unmap tracker slot for an Rx payload page
+ * @refs: number of active HW descriptors referencing this page
+ * @next_free: index of the next free entry, or %IDPF_RX_DMA_INVALID_ID
+ */
+struct idpf_rx_dma_entry {
+	u16			refs;
+	u16			next_free;
+};
+
+/**
+ * struct idpf_rx_dma_ring - Per-bufq early-unmap tracker for Rx payload pages
+ * @cur_page: most recently tracked netmem page for sub-page frag sharing
+ * @page_ids: per-buf_id tracker slot index, or %IDPF_RX_DMA_INVALID_ID
+ * @cur_id: entry index corresponding to @cur_page, or %IDPF_RX_DMA_INVALID_ID
+ * @free_head: head of the free entry list, or %IDPF_RX_DMA_INVALID_ID
+ * @active: number of tracked entries currently in use
+ * @thresh: page_pool DMA-mapped page threshold above which pages are unmapped
+ * @entries: flexible array of early-unmap slots indexed by tracker ID
+ */
+struct idpf_rx_dma_ring {
+	netmem_ref		cur_page;
+	u16			*page_ids;
+	u16			cur_id;
+	u16			free_head;
+	u16			active;
+	u32			thresh;
+	struct idpf_rx_dma_entry entries[];
+};
 
 #define idpf_tx_buf_next(buf)		(*(u32 *)&(buf)->priv)
 LIBETH_SQE_CHECK_PRIV(u32);
@@ -395,6 +427,49 @@ static void idpf_rx_hdr_buf_rel_all(struct idpf_buf_queue *bufq)
 	bufq->hdr_pp = NULL;
 }
 
+/**
+ * idpf_rx_buf_dma_unmap - Unmap tracked Rx payload page when all descriptors finish
+ * @bufq: buffer queue owning the descriptor
+ * @buf_id: buffer index in @bufq
+ *
+ * Drops the HW descriptor refcount for a tracked page and asks page_pool to
+ * unmap it early once @refs reaches 0.  Must be called from the owning NAPI
+ * poll.
+ */
+static void idpf_rx_buf_dma_unmap(struct idpf_buf_queue *bufq, u32 buf_id)
+{
+	struct idpf_rx_dma_entry *entry;
+	struct idpf_rx_dma_ring *ring;
+	u16 id;
+
+	if (!idpf_queue_has(DMA_UNMAP, bufq))
+		return;
+
+	ring = bufq->buf_dma;
+	if (!ring->active)
+		return;
+
+	id = ring->page_ids[buf_id];
+	if (id == IDPF_RX_DMA_INVALID_ID)
+		return;
+
+	ring->page_ids[buf_id] = IDPF_RX_DMA_INVALID_ID;
+	entry = &ring->entries[id];
+	if (--entry->refs)
+		return;
+
+	page_pool_dma_unmap_netmem(bufq->pp, bufq->buf[buf_id].netmem);
+
+	if (ring->cur_id == id) {
+		ring->cur_id = IDPF_RX_DMA_INVALID_ID;
+		ring->cur_page = 0;
+	}
+
+	entry->next_free = ring->free_head;
+	ring->free_head = id;
+	ring->active--;
+}
+
 /**
  * idpf_rx_buf_rel_bufq - Free all Rx buffer resources for a buffer queue
  * @bufq: queue to be cleaned
@@ -429,6 +504,9 @@ static void idpf_rx_buf_rel_bufq(struct idpf_buf_queue *bufq)
 		idpf_rx_hdr_buf_rel_all(bufq);
 
 	libeth_rx_fq_destroy(&fq);
+	kvfree(bufq->buf_dma);
+	bufq->buf_dma = NULL;
+	idpf_queue_clear(DMA_UNMAP, bufq);
 	bufq->buf = NULL;
 	bufq->pp = NULL;
 }
@@ -629,6 +707,56 @@ static void idpf_post_buf_refill(struct idpf_sw_queue *refillq, u16 buf_id)
 	refillq->next_to_use = nta;
 }
 
+/**
+ * idpf_rx_buf_dma_track - Track Rx payload page for early unmap above threshold
+ * @bufq: buffer queue owning the descriptor
+ * @rx_buf: Rx buffer containing the allocated netmem
+ * @buf_id: buffer index in @bufq
+ *
+ * Increments the descriptor refcount for consecutive frags on an already-tracked
+ * page, or starts tracking a fresh page when page_pool DMA-mapped pages exceed
+ * @ring->thresh.  Must be called from the owning NAPI poll or control path.
+ */
+static void idpf_rx_buf_dma_track(struct idpf_buf_queue *bufq,
+				  const struct libeth_fqe *rx_buf, u32 buf_id)
+{
+	struct idpf_rx_dma_ring *ring = bufq->buf_dma;
+	struct idpf_rx_dma_entry *entry;
+	u16 id;
+
+	if (ring->cur_id != IDPF_RX_DMA_INVALID_ID &&
+	    ring->cur_page == rx_buf->netmem) {
+		id = ring->cur_id;
+		ring->entries[id].refs++;
+		ring->page_ids[buf_id] = id;
+		return;
+	}
+
+	if (rx_buf->offset || page_pool_dma_mapped_pages(bufq->pp) <= ring->thresh) {
+		if (unlikely(ring->cur_id != IDPF_RX_DMA_INVALID_ID)) {
+			ring->cur_id = IDPF_RX_DMA_INVALID_ID;
+			ring->cur_page = 0;
+		}
+		return;
+	}
+
+	id = ring->free_head;
+	if (WARN_ON_ONCE(id == IDPF_RX_DMA_INVALID_ID)) {
+		ring->cur_id = IDPF_RX_DMA_INVALID_ID;
+		ring->cur_page = 0;
+		return;
+	}
+
+	entry = &ring->entries[id];
+	ring->free_head = entry->next_free;
+	ring->active++;
+	entry->refs = 1;
+
+	ring->cur_id = id;
+	ring->cur_page = rx_buf->netmem;
+	ring->page_ids[buf_id] = id;
+}
+
 /**
  * idpf_rx_update_bufq_desc - Update buffer queue descriptor
  * @bufq: Pointer to the buffer queue
@@ -660,23 +788,22 @@ static int idpf_rx_update_bufq_desc(struct idpf_buf_queue *bufq, u32 buf_id,
 	if (idpf_queue_has(HSPLIT_COHERENT, bufq)) {
 		buf_desc->hdr_addr = cpu_to_le64(bufq->hdr_buf_pa +
 						 (dma_addr_t)buf_id * IDPF_RX_HDR_BUF_SIZE);
-		return 0;
-	}
-
-	if (!idpf_queue_has(HSPLIT_EN, bufq))
-		return 0;
-
-	fq.pp = bufq->hdr_pp;
-	fq.fqes = bufq->hdr_buf;
-	fq.truesize = bufq->hdr_truesize;
+	} else if (idpf_queue_has(HSPLIT_EN, bufq)) {
+		fq.pp = bufq->hdr_pp;
+		fq.fqes = bufq->hdr_buf;
+		fq.truesize = bufq->hdr_truesize;
+
+		addr = __libeth_rx_alloc(&fq, buf_id, gfp);
+		if (addr == DMA_MAPPING_ERROR) {
+			idpf_rx_page_rel(&bufq->buf[buf_id]);
+			return -ENOMEM;
+		}
 
-	addr = __libeth_rx_alloc(&fq, buf_id, gfp);
-	if (addr == DMA_MAPPING_ERROR) {
-		idpf_rx_page_rel(&bufq->buf[buf_id]);
-		return -ENOMEM;
+		buf_desc->hdr_addr = cpu_to_le64(addr);
 	}
 
-	buf_desc->hdr_addr = cpu_to_le64(addr);
+	if (idpf_queue_has(DMA_UNMAP, bufq))
+		idpf_rx_buf_dma_track(bufq, &bufq->buf[buf_id], buf_id);
 
 	return 0;
 }
@@ -855,13 +982,15 @@ static void idpf_rx_hdr_buf_alloc_coherent(struct idpf_rxq_group *rx_qgrp,
 static int idpf_rx_bufs_init(struct idpf_buf_queue *bufq,
 			     enum libeth_fqe_type type)
 {
+	struct idpf_vport *vport = bufq->q_vector->vport;
+	struct pci_dev *pdev = vport->adapter->pdev;
 	struct libeth_fq fq = {
 		.truesize	= bufq->truesize,
 		.count		= bufq->desc_count,
 		.type		= type,
 		.buf_len	= IDPF_RX_MAX_BUF_SZ,
 		.hsplit		= idpf_queue_has(HSPLIT_EN, bufq),
-		.xdp		= idpf_xdp_enabled(bufq->q_vector->vport),
+		.xdp		= idpf_xdp_enabled(vport),
 		.nid		= idpf_q_vector_to_mem(bufq->q_vector),
 	};
 	int ret;
@@ -873,6 +1002,62 @@ static int idpf_rx_bufs_init(struct idpf_buf_queue *bufq,
 	if (ret)
 		return ret;
 
+	if (PP_DMA_INDEX_BITS && !fq.xdp && !pdev->untrusted &&
+	    !dma_dev_need_sync(&pdev->dev)) {
+		struct iommu_domain *domain;
+
+		domain = iommu_get_domain_for_dev(&pdev->dev);
+		if (domain && domain->type == IOMMU_DOMAIN_DMA_FQ) {
+			struct idpf_rx_dma_ring *ring;
+			u32 min_thresh, num_bufqs;
+			size_t size;
+
+			size = size_add(struct_size(ring, entries, bufq->desc_count),
+					array_size(sizeof(*ring->page_ids),
+						   bufq->desc_count));
+			ring = kvzalloc_node(size, GFP_KERNEL, fq.nid);
+			if (ring && page_pool_enable_dma_unmap(fq.pp)) {
+				kvfree(ring);
+				ring = NULL;
+			}
+			if (ring) {
+				ring->page_ids =
+					(u16 *)&ring->entries[bufq->desc_count];
+				ring->cur_id = IDPF_RX_DMA_INVALID_ID;
+				ring->free_head = 0;
+				for (u32 i = 0; i < bufq->desc_count; i++) {
+					ring->entries[i].next_free = i + 1;
+					ring->page_ids[i] =
+						IDPF_RX_DMA_INVALID_ID;
+				}
+				ring->entries[bufq->desc_count - 1].next_free =
+					IDPF_RX_DMA_INVALID_ID;
+
+				num_bufqs = vport->dflt_qv_rsrc.num_rxq_grp *
+					    vport->dflt_qv_rsrc.num_bufqs_per_qgrp *
+					    max_t(u32, 1,
+						  READ_ONCE(vport->adapter->num_alloc_vports));
+				num_bufqs = max_t(u32, 1, num_bufqs);
+
+				min_thresh = DIV_ROUND_UP_ULL((u64)bufq->desc_count *
+							      fq.truesize,
+							      PAGE_SIZE << fq.pp->p.order) +
+					     PP_ALLOC_CACHE_SIZE;
+				/* Leave 2G headroom in the 32-bit window
+				 * across all vports, while keeping normal
+				 * caching for pages posted to HW rings.
+				 */
+				ring->thresh = max_t(u32, min_thresh,
+						     (SZ_2G >>
+						      (PAGE_SHIFT + fq.pp->p.order)) /
+						     num_bufqs);
+
+				bufq->buf_dma = ring;
+				idpf_queue_set(DMA_UNMAP, bufq);
+			}
+		}
+	}
+
 	bufq->pp = fq.pp;
 	bufq->buf = fq.fqes;
 	bufq->truesize = fq.truesize;
@@ -3959,6 +4144,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 		buf_id = le16_to_cpu(rx_desc->buf_id);
 
 		rx_buf = &rx_bufq->buf[buf_id];
+		idpf_rx_buf_dma_unmap(rx_bufq, buf_id);
 
 		if (!coherent_hdr && !rx_bufq->hdr_pp)
 			goto payload;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
index 3fad569d27b8..01ccd04dc003 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
@@ -289,6 +289,8 @@ struct idpf_ptype_state {
  * @__IDPF_Q_RSC_EN: enable Receive Side Coalescing on Rx (splitq)
  * @__IDPF_Q_HSPLIT_EN: enable header split on Rx (splitq)
  * @__IDPF_Q_HSPLIT_COHERENT: use coherent DMA buffer for Rx header split
+ * @__IDPF_Q_DMA_UNMAP: unmap Rx payload pages above mapped threshold under
+ *			DMA-FQ IOMMU
  * @__IDPF_Q_PTP: indicates whether the Rx timestamping is enabled for the
  *		  queue
  * @__IDPF_Q_NOIRQ: queue is polling-driven and has no interrupt
@@ -305,6 +307,7 @@ enum idpf_queue_flags_t {
 	__IDPF_Q_RSC_EN,
 	__IDPF_Q_HSPLIT_EN,
 	__IDPF_Q_HSPLIT_COHERENT,
+	__IDPF_Q_DMA_UNMAP,
 	__IDPF_Q_PTP,
 	__IDPF_Q_NOIRQ,
 	__IDPF_Q_XDP,
@@ -751,6 +754,7 @@ libeth_cacheline_set_assert(struct idpf_tx_queue, 64,
  * @pending: number of buffers to refill (Xsk)
  * @hdr_truesize: truesize for buffer headers
  * @truesize: truesize for data buffers
+ * @buf_dma: early-unmap tracker for payload pages under DMA-FQ IOMMU
  * @q_id: Queue id
  * @size: Length of descriptor ring in bytes
  * @dma: Physical address of ring
@@ -798,6 +802,7 @@ struct idpf_buf_queue {
 	u32 pending;
 	u32 hdr_truesize;
 	u32 truesize;
+	struct idpf_rx_dma_ring *buf_dma;
 	__cacheline_group_end_aligned(read_write);
 
 	__cacheline_group_begin_aligned(cold);
@@ -812,7 +817,7 @@ struct idpf_buf_queue {
 	u16 rx_buf_size;
 	__cacheline_group_end_aligned(cold);
 };
-libeth_cacheline_set_assert(struct idpf_buf_queue, 64, 24, 32);
+libeth_cacheline_set_assert(struct idpf_buf_queue, 64, 32, 32);
 
 /**
  * struct idpf_compl_queue - software structure representing a completion queue
-- 
2.56.1.915.g69d5ec7298-goog

