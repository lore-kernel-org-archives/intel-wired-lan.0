Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B1F606A322
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Sbv2c+jd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MbsPCT1d
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A08780F3A;
	Mon,  7 Dec 2026 09:07:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zf4L4wjelFqB; Mon,  7 Dec 2026 09:07:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4D0C080F82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796634473;
	b=I1vY1lgLAoPIWusr31scxnQud61asU2pbpQHaGC0WLh4TQXuzNZMec7lQjWAjHlUGHE0
	 Y/gs5ropMBgY9D37O2nFxAFvmv7/4jDDymK0jZM1NbdmBlztOOK/bs/I4CyBi1Hxyjbuq
	 SfklpzuQ5aOdOC+/qu3A9R74UWFofX9y/N6pMiviAVNxYbw/vxjnDiteO3RVdSg7J74d2
	 cRz1oNJi56mcM9aVedPWNHz1hKdZuRy6qnbQS7gRWKyXO94S6U3df0IIVaXozA+NTZ+Sy
	 7wde+3tZ9eL8sLBSW9qRU9og446RwBv9bwQDxQ++8/c7g+vogzbjq6qp5Ewx1NdNVKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796634473;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=B47c1M5S5QlIBYDTt5GnQSYC+c/AK1pmVUuFh9tu5Ec=;
	b=Y2YUxhJ9ahRehT0Wf5i/u56V9YlWP3FMSRIS0LWpO/GIDwJwWTMZUST0xTpj6wVPkBSi
	 xnXPE65koXq0AzwMoZO6p/TXZeZpXIjeRz143awnPIGVAEOUJ8oXtSlps3NVzAeeGFK0R
	 zwcdRSyZp7nmNp98/UQ19tCtSNOB7eYg63O6TB667iwhwlR/NgMOXVXVLGTHcAB5vlpXn
	 hrHtO4dZ0im/MmtT+h2vLBShhK4bK0OoGwez+nJI+Qk96ipMrWm3BD7RhnCOQAsIqyHY3
	 8MVtLrF9jYCYz4TeEXVK2lZ9Z7Akz/KHZC0KRA1/PCYS+jIIMN6iJoCYamoAx3qsDdw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796634473;
	bh=B47c1M5S5QlIBYDTt5GnQSYC+c/AK1pmVUuFh9tu5Ec=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Sbv2c+jdVj3QHOjmHfw/eYJF+F1AASpDGE68y9TGZzD9FHMb0FnU5Ab4ajznMAiB7
	 OFC6kclO8Xe1xJVqbx9KMZ4+/x+Uu4xYqkY5856caFYYDlabfalyL691BkBRJTROTR
	 96PEsAnV4tYzhI5rHTnhlN0lRitL2QAN85mI9tr5cpeygwG/8QHYr4+g5MXiESVogF
	 CYbYlJF6fmS+NZ/LymCkmvL5MKcuva3zCksKHvi3mbH2c2S6Use49H/uFp49CK1/aW
	 +6hMzdJzOhtuPmOOU3gz5fUpaUBNE62GdIihKYJ4FpUfFHDYdVvYailYyKOTDocAHa
	 XZ/dDJ7XVHMEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D0C080F82;
	Mon,  7 Dec 2026 09:07:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DCDA995F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C241140085
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iO5wLzxqV5bm for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 09:07:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E25C940070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com;
 envelope-from=3zxcwawykdw4y81wc8u22uzs.q20w17sz-aw5sr-zo1zw676.26826z.25u@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=MbsPCT1d
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com
 [IPv6:2607:f8b0:4864:20::645])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E25C940070
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:50 +0000 (UTC)
Received: by mail-pl1-x645.google.com with SMTP id
 d9443c01a7336-2f1e7e3d078so21105005ad.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 01:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796634470; x=1797239270; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=B47c1M5S5QlIBYDTt5GnQSYC+c/AK1pmVUuFh9tu5Ec=;
 b=MbsPCT1dCwvVUFlU6/oR7OJZBtOKyrR6uav2h/V83bFZbFNkfF++MzanlxAlvzBiTu
 ZtohonQe9HqNMAydKa1EZyD6cKXskZMlv66aJOFqCpzzAjefefORDG6OqwBGUwKt+EOm
 qD13drjhPPdcRUPsg59oku1nlKU8jIvwrYgtTwg77fBh27vDEgAUHvJMKNYmH3XMXqps
 veGhCTJK9sK08PvpPJS5h1n+JeqOhjFMkfbQSbaS6gI5PM3Lw0MCImp1E/4Z05+g3JDh
 c/9aO0AYqD6vsIkmJs27AOWo3GAef8uk3dg+cHtHgJzFU3OEXKbqtcNeIlDJQ58htd0Q
 H2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634470; x=1797239270;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B47c1M5S5QlIBYDTt5GnQSYC+c/AK1pmVUuFh9tu5Ec=;
 b=CTDnariQHM07hCmkhq108/ZSjoRdC6orwFMwkqEcQX78uGndIwCLyZBisEGNggExYl
 bnclcc3RaQ5lbN/OjkKrU0RD88450PHxTqy5yhR7AhfcoGDqXCaU0JmLUEGXy8OgCCfK
 zYDM4R6QPCoW9MegTBk0MFVv6RLmq8SfI2WI0j5WXY4M4CBup7ZCtLHfQs/YF06ZDtzg
 5pZaA1gHCOt4KF/If+LjMYTg/jwUer+kPXpaCkEan9SFs5bfjC15l+9z16bReNWyxbKZ
 BlmzxeM8FTfNm+eYIrfIoG9QqkFdv2ZKmeEiafaARWU1hUzzG4qrtrIFKzcGwc0XVLmv
 ZJTA==
X-Forwarded-Encrypted: i=1;
 AL+hErHiG5SXcFtNFyjQ1hT9L02q6bZktnkwP7WIlwv+vQfgAy+nYIjtow9X3odIlOKh/wQTLpPNfJrYSvkvD1WfZLg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGKBLkyJVabJ41YvZhyAarq0R2y/LDRUCzckutprEfYXFQLuAIe
 Yry7qxwvNp8lmpi8kfyA0Qjfs6gFpb1mZi9yKgJqiD2KojVJlzbzNdmEl73yFtSJJaVaUFO3+he
 KoZ5N1Q==
X-Received: from plbjy5.prod.google.com ([2002:a17:903:42c5:b0:2e9:4bb7:2719])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3888:b0:2f0:25ea:8fa7
 with SMTP id d9443c01a7336-2f1ba192e63mr100214905ad.38.1796634469699; Mon, 07
 Dec 2026 01:07:49 -0800 (PST)
Date: Mon,  7 Dec 2026 18:07:13 +0900
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207090747.2862150-1-kuniyu@google.com>
Subject: [PATCH v3 iwl-next 0/5] idpf: Avoid IOVA exhaustion under DMA-FQ
 IOMMU.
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under an IOMMU DMA-FQ domain, page_pool keeps Rx pages DMA-mapped
until they are returned to the pool.

With many concurrent TCP flows, packets waiting in receive and
out-of-order queues during retransmissions pin thousands to
millions of payload pages in sockets, exhausting the 32-bit IOVA
space and causing alloc_iova() contention and Rx drops.

When running tcp_stream with 100000 flows,

  # tcp_stream -6 --suicide-length=2000 --min-rto=5 --num-threads=256 \
    --test-length=30 --num-flows=100000 --num-ports=20 -B 65536

on the server side, Rx payload pages pinned in socket queues saturate
the 32-bit IOVA window, causing every subsequent DMA mapping (including
Tx in idpf_tx_splitq_frame()) to contend on alloc_iova(), and perf
shows heavy contention with 13.8M dropped packets:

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
  [ 1291.279869] idpf 0000:01:00.0: Using 56-bit DMA addresses

On the client side, we can see many retransmissions, and the
throughput is 161 Gbps w/ 200G NIC.

  remote_throughput=161031856462

  TcpInSegs                       19235891           0.0
  TcpOutSegs                      225122216          0.0
  TcpRetransSegs                  20767366           0.0

This series fixes the issue by using a coherent DMA buffer for
fixed-size Rx headers and allowing page_pool pages to be unmapped
early in idpf once active DMA mappings exceed a per-queue threshold:

Patch 1 refactors idpf_rx_post_buf_desc() to reuse
idpf_rx_update_bufq_desc() ahead of the DMA changes.

Patch 2 allocates a coherent DMA buffer array per buffer queue
for Rx header split when an IOMMU DMA domain is active on a
DMA-coherent device without XDP, copying headers into napi_alloc_skb()
to avoid header page pinning and per-packet IOMMU mapping churn.

Patches 3-4 annotate concurrent accesses around pp_magic and add
opt-in page_pool early DMA unmapping (page_pool_enable_dma_unmap(),
page_pool_dma_mapped_pages(), and page_pool_dma_unmap_netmem()).

Patch 5 enables early DMA unmapping for idpf Rx payload queues
without XDP on DMA-coherent devices under IOMMU_DOMAIN_DMA_FQ.
Normal page_pool DMA caching is kept while active mappings remain
at or below a per-queue threshold (splitting a 2G IOVA budget
across all vports), and pages above the threshold are unmapped once
their descriptors complete.

With this series on the same 100k-flow workload, server-side Rx
drops fall from 13.8M to ~460K (steady state), client retransmissions
drop by ~8x (from 20.8M to ~2.5M), throughput recovers from 161 Gbps
to 177 Gbps mean with zero 56-bit DMA fallback, and single-flow
same-CPU tcp_stream (1 queue) shows no regression (97.35 Gbps vs
97.35 Gbps baseline, compared to 68.49 Gbps / -29.6% with v1).

Note: Two pre-existing Rx header split overflow fixes (in
idpf_rx_hsplit_wa() and idpf_rx_rsc()) are sent separately to
iwl-net:

  https://lore.kernel.org/intel-wired-lan/20261207025251.1774574-1-kuniyu@google.com/


Changes:
  v3:
    * Patch 2
      * Clear HSPLIT_COHERENT on bufq and rxq when releasing queues
    * Patch 4
      * Add ____cacheline_aligned_in_smp to dma_unmap_cnt
      * Order dma_unmap_cnt before pool teardown with smp_mb__after_atomic()
        and atomic_read_acquire()
      * Return an error code from page_pool_enable_dma_unmap()
    * Patch 5
      * Estimate num_bufqs from the current vport and num_alloc_vports
        instead of iterating adapter->vports
      * Skip early DMA unmapping on untrusted PCI devices
      * Check return value of page_pool_enable_dma_unmap()

  v2: https://lore.kernel.org/intel-wired-lan/20261205125237.2290932-1-kuniyu@google.com/
    * Replace v1's unconditional DMA unmapping (page_pool
      dma_sync_for_cpu and libeth fq.no_dma_map patches, which
      regressed single-flow throughput by ~30%) with opt-in
      page_pool early DMA unmapping (patches 3-4) and
      threshold-based unmapping in idpf (patch 5)
    * Coalesce contiguous payload frags and count dropped EOP
      frames against NAPI budget in idpf_rx_splitq_clean_skb()
      (patch 2)

  v1: https://lore.kernel.org/intel-wired-lan/20261202065737.207610-1-kuniyu@google.com/


Kuniyuki Iwashima (5):
  idpf: Reuse idpf_rx_update_bufq_desc() in idpf_rx_post_buf_desc().
  idpf: Use coherent DMA buffer for Rx header split without XDP.
  netmem: Annotate data-races around pp_magic.
  page_pool: Allow drivers to unmap DMA before returning pages.
  idpf: Unmap Rx payload pages above mapped threshold under DMA-FQ
    IOMMU.

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 579 +++++++++++++++++---
 drivers/net/ethernet/intel/idpf/idpf_txrx.h |  29 +-
 include/linux/mm.h                          |   4 +-
 include/net/page_pool/helpers.h             |  26 +
 include/net/page_pool/types.h               |  16 +
 net/core/netmem_priv.h                      |   8 +-
 net/core/page_pool.c                        | 124 ++++-
 7 files changed, 676 insertions(+), 110 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

