Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87978606A335
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4ik0i1uq;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OA9xWSQH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69402406A5;
	Mon,  7 Dec 2026 09:08:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ig87U8OSub0L; Mon,  7 Dec 2026 09:07:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E967406A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796634479;
	b=Me6/D0RtxLflybVEICViK09rYD2YkRkiIcVOuoAxQytezdmSnf19hTI1PKp9F/q725tX
	 82eB4k8DIkuiNk3bTjufUaSBaIAtza1aCedf/wsdrTHazvgs22mf/ZuJCU9pWfbWT/WAa
	 sSLsrfCdzpwIiJydtLdJnpcFe4XQySWg22jzBIXYk5XZ50SRmYEibjlcTsIjiCJExjWPo
	 7IVd9ohqMA4G6Xvksu/fIYm5PwX14EtFLrnRkaUALq1fH7uPTYCMdFkKqeXpwVKp3VkaQ
	 81o3ILUcU6lp2n7jWV6M6jQLubtLE5oSNc8w9UPUpDRQczcqTSkUl6mNeziy86MKVDA==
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
	bh=zBFgCpyK7x7OZzMxkr1aH901h0RrqdyrpeDp7xGTcnk=;
	b=PTEO29It5N3H1PvUdNJcL6xOjJ8+eZdFWbfAFnDESNRnyMRv83LnF1A3/VKRr/8zmF8U
	 QdGkSnjTGdJjX33mP3ctkrcYhd7ltb4SeuXY7BenrIJqj04U4c+LREkzgnUdK1VpzOyiY
	 H1DVZNVygaH0ZZs/Rytns1AT2Cr2Vo22BktqhH6aFA2taayR8Jpz59l5pH5oM1r5dnGtY
	 S5elBzylBYPKXN+IoIi6iJjQMxFliUE3Hb4VZWVcKZ0d+9lXHkPmIb/ih4MZ/SX3ZUwEt
	 1F3D2jsx3SDrXfSe1UDxNEyl6GK2m+M64IoF2zNEvA6DakVUh3kwDRTb3ec38SmBQOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796634479;
	bh=zBFgCpyK7x7OZzMxkr1aH901h0RrqdyrpeDp7xGTcnk=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4ik0i1uqJWUstjSEd8v8Yqe+oJ8NoXzZ6PquShFvYvp3m7K2ETcotG3bXOSD0tHe2
	 dMxm/UieDMaZE9bEF/M8rHtHo/ObIdgxGK7NgdJXnUHHQarJ0sBDAOHjYsx3oafi1r
	 L6KnLbujIqt6786fyJCeDM4VEx43TRUafGaE7hhYJpT9feLwJp5vnwcOYNUghkdjua
	 EMrtXgN3uGhsfKzaJ2PwhEFDwHm+EEidhJalKV8qkk4VKs9hHmNqnFSMcfyhRfMXCJ
	 euVh2P9SgEWmc+dFpbAMu6MANGaB9DtPX3gCoBVCJ1KfAAfBzYqs0m7s6Jk6pvAsSi
	 Tj6if9z/3zjLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E967406A4;
	Mon,  7 Dec 2026 09:07:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 95BD8E0
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86D83606F7
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YnWbRWcw5sXf for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 09:07:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5DA7E605F8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com;
 envelope-from=3ahcwawykdxe1b4zfbx55x2v.t53z4av2-dz8vu-2r42z9a9.59b592.58x@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=OA9xWSQH
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com
 [IPv6:2607:f8b0:4864:20::1045])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5DA7E605F8
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:53 +0000 (UTC)
Received: by mail-pj1-x1045.google.com with SMTP id
 98e67ed59e1d1-3b44bcdb096so3128386a91.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 01:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796634473; x=1797239273; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zBFgCpyK7x7OZzMxkr1aH901h0RrqdyrpeDp7xGTcnk=;
 b=OA9xWSQHKC51i6b+w0ivQdVB8akoBmmHSP8YaGemTCAzidVbivjXt0dYx2CCgIYjtF
 yUb4q21nQW/uA5OvKqNKeRte0VpDCqT8MV9RpW9Rp3Vx1vFsnI53UhX78HnsytuDkJxM
 FjwMDLltiZ4vy/ROwIbeKxsnbge48scAuuji34NP7e4I5CiCQ4OOAh6eE99POIuHcNwh
 hER5kbZXsW4AOhuI8IC+PEnakLbDvMByNUpEiNvleH6Zi0UiF/t67IJy7bH8EKF/vyxO
 Z+VbcjcZZN4qgMWvJsXqgDjtb3MJDt3kB6k8Fw6ZiPXDm83PgL2+cemLBj2tikBda/4Z
 RpQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634473; x=1797239273;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zBFgCpyK7x7OZzMxkr1aH901h0RrqdyrpeDp7xGTcnk=;
 b=URRdbOoTDYPXUhyOJFsms9b1ZlFAwclZ3291Hw4GXI2K0YJFW+IVgXxgZp0+bl7mZk
 UJYi/QgfrZkQkHxaNAfafYYxRtXKgQYV/MC6c/VJ53gTukFkNJUHJCYneXpZHkwE1lrS
 jA5EAR4mFr7+25xeWXJQagRBn8hVXkyauCp09ECBBLvVkcbnHk91UklPrK81nVzGWkco
 R5zCpwC5AI4bGX8Jy0AVS2imFZQNMpeKY+VR/anFAmjvdKuttKxZF74fq2TKhwmb1Gs/
 ebki1utjC5bBmIDppc/3oMF3qFx6DDEyZmLThO8ha1zpXN2Oxq2awT3HTIlcnGUaC7Dh
 3YQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHxg6H8EnAkX6v92sjRhEwV2gdvg44KsBCUkPE4Q7rtvnxBuHibFKQngdAWbZTacYVKjiRorKdocZ7y0zaoDco=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGYiJthbAEfDcQ9TeZ4J6lrbiDcOPL6DQCCeGe0iXIFS24wrpc9
 a80DOBPdTUwoiG222Gnf3YSH8GJaL01MRi1WZD2x9mfVfT9jWjreL3PR9rO9hXX00qOcD3moJNX
 89RuDhA==
X-Received: from plpw21.prod.google.com ([2002:a17:902:9a95:b0:2f0:4522:d39d])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3990:b0:3b3:b858:cc92
 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr8559527a91.63.1796634472791; Mon, 07
 Dec 2026 01:07:52 -0800 (PST)
Date: Mon,  7 Dec 2026 18:07:17 +0900
In-Reply-To: <20261207090747.2862150-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207090747.2862150-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207090747.2862150-5-kuniyu@google.com>
Subject: [PATCH v3 iwl-next 4/5] page_pool: Allow drivers to unmap DMA before
 returning pages.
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drivers using PP_FLAG_DMA_MAP under an IOMMU DMA-FQ domain keep
every Rx page DMA-mapped until all skbs release their references
back to the page_pool.

When many flows pin pages in socket queues, these mappings can
exhaust the 32-bit IOVA window.

Unmapping every page unconditionally once HW Rx finishes avoids
IOVA exhaustion, but incurs per-page IOMMU map/unmap overhead even
for healthy low-flow workloads whose in-flight pages fit easily
in the 32-bit IOVA space.

Let's allow drivers to unmap DMA before returning pages.

Drivers must opt in via page_pool_enable_dma_unmap() on a
DMA-coherent pool before allocating pages or starting NAPI, which
enables page_pool_dma_early_unmap so the map, recycle, and release
checks incur no overhead when unused.

Drivers can track active DMA mappings via
page_pool_dma_mapped_pages() and unmap pages early via
page_pool_dma_unmap_netmem() once pressure rises.

page_pool_dma_unmap_netmem() calls __page_pool_release_netmem_dma()
to unmap DMA with DMA_ATTR_SKIP_CPU_SYNC, clear dma_addr, and zero
the non-zero DMA index in pp_magic.

If the netmem is still attached as pool->frag_page, it also
detaches it via page_pool_free_frag() so remaining space is not
handed out unmapped.

page_pool_netmem_is_dma_mapped() and __page_pool_release_netmem_dma()
check netmem_get_dma_index() after smp_acquire__after_ctrl_dep().

It guarantees that pp_magic is loaded after page_ref_count() or
pp_ref_count on weakly ordered architectures (just a compiler barrier
on x86) so early-unmapped pages are returned rather than recycled
without repeating unmap.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v3:
  * Add ____cacheline_aligned_in_smp to dma_unmap_cnt
  * Order dma_unmap_cnt before pool teardown with smp_mb__after_atomic()
    and atomic_read_acquire()
  * Return an error code from page_pool_enable_dma_unmap()
---
 include/net/page_pool/helpers.h |  26 +++++++
 include/net/page_pool/types.h   |  16 +++++
 net/core/page_pool.c            | 124 ++++++++++++++++++++++++++++----
 3 files changed, 154 insertions(+), 12 deletions(-)

diff --git a/include/net/page_pool/helpers.h b/include/net/page_pool/helpers.h
index 28635ce9454e..cabb0eb7442f 100644
--- a/include/net/page_pool/helpers.h
+++ b/include/net/page_pool/helpers.h
@@ -505,6 +505,32 @@ static inline void page_pool_nid_changed(struct page_pool *pool, int new_nid)
 		page_pool_update_nid(pool, new_nid);
 }
 
+/* Calculate distance between two u32 values, valid if distance is below 2^(31)
+ *  https://en.wikipedia.org/wiki/Serial_number_arithmetic#General_Solution
+ */
+static inline s32 page_pool_distance(u32 hold, u32 release)
+{
+	return (s32)(hold - release);
+}
+
+/**
+ * page_pool_dma_mapped_pages() - get approximate number of DMA-mapped pages
+ * @pool: queried page pool
+ *
+ * Counts pages that remain DMA-mapped by @pool, excluding pages already
+ * unmapped early via page_pool_dma_unmap_netmem().  Requires
+ * page_pool_enable_dma_unmap() to be enabled on @pool.
+ *
+ * Return: approximate number of DMA-mapped pages held by @pool.
+ */
+static inline u32 page_pool_dma_mapped_pages(const struct page_pool *pool)
+{
+	u32 unmap_cnt = atomic_read(&pool->dma_unmap_cnt);
+	u32 map_cnt = READ_ONCE(pool->dma_map_cnt);
+
+	return max_t(s32, 0, page_pool_distance(map_cnt, unmap_cnt));
+}
+
 /**
  * page_pool_is_unreadable() - will allocated buffers be unreadable for the CPU
  * @pool: queried page pool
diff --git a/include/net/page_pool/types.h b/include/net/page_pool/types.h
index 5306e34105eb..785852fa9b21 100644
--- a/include/net/page_pool/types.h
+++ b/include/net/page_pool/types.h
@@ -188,6 +188,7 @@ struct page_pool {
 #ifdef CONFIG_PAGE_POOL_STATS
 	bool system:1;			/* This is a global percpu pool */
 #endif
+	bool dma_unmap;			/* Early DMA unmapping enabled */
 
 	__cacheline_group_begin_aligned(frag, PAGE_POOL_FRAG_GROUP_ALIGN);
 	long frag_users;
@@ -220,6 +221,7 @@ struct page_pool {
 	 * on a single CPU (see napi_schedule).
 	 */
 	struct pp_alloc_cache alloc ____cacheline_aligned_in_smp;
+	u32 dma_map_cnt;
 
 	/* Data structure for storing recycled pages.
 	 *
@@ -261,6 +263,8 @@ struct page_pool {
 		ktime_t detach_time;
 		u32 id;
 	} user;
+
+	atomic_t dma_unmap_cnt ____cacheline_aligned_in_smp;
 };
 
 struct page *page_pool_alloc_pages(struct page_pool *pool, gfp_t gfp);
@@ -284,6 +288,8 @@ void page_pool_destroy(struct page_pool *pool);
 void page_pool_use_xdp_mem(struct page_pool *pool, void (*disconnect)(void *),
 			   const struct xdp_mem_info *mem);
 void page_pool_put_netmem_bulk(netmem_ref *data, u32 count);
+int page_pool_enable_dma_unmap(struct page_pool *pool);
+void page_pool_dma_unmap_netmem(struct page_pool *pool, netmem_ref netmem);
 #else
 static inline void page_pool_destroy(struct page_pool *pool)
 {
@@ -298,6 +304,16 @@ static inline void page_pool_use_xdp_mem(struct page_pool *pool,
 static inline void page_pool_put_netmem_bulk(netmem_ref *data, u32 count)
 {
 }
+
+static inline int page_pool_enable_dma_unmap(struct page_pool *pool)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void page_pool_dma_unmap_netmem(struct page_pool *pool,
+					      netmem_ref netmem)
+{
+}
 #endif
 
 void page_pool_put_unrefed_netmem(struct page_pool *pool, netmem_ref netmem,
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index d7c88c0b67e5..0d457ffef68e 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -33,6 +33,7 @@
 #include "page_pool_priv.h"
 
 DEFINE_STATIC_KEY_FALSE(page_pool_mem_providers);
+static DEFINE_STATIC_KEY_FALSE(page_pool_dma_early_unmap);
 
 #define DEFER_TIME (msecs_to_jiffies(1000))
 #define DEFER_WARN_INTERVAL (60 * HZ)
@@ -330,6 +331,9 @@ static void page_pool_uninit(struct page_pool *pool)
 		pool->mp_ops->destroy(pool);
 		static_branch_dec(&page_pool_mem_providers);
 	}
+
+	if (pool->dma_unmap)
+		static_branch_dec(&page_pool_dma_early_unmap);
 }
 
 /**
@@ -571,6 +575,10 @@ static bool page_pool_dma_map(struct page_pool *pool, netmem_ref netmem, gfp_t g
 
 	page_pool_dma_sync_for_device(pool, netmem, pool->p.max_len);
 
+	if (static_branch_unlikely(&page_pool_dma_early_unmap) &&
+	    pool->dma_unmap)
+		WRITE_ONCE(pool->dma_map_cnt, pool->dma_map_cnt + 1);
+
 	return true;
 
 unset_failed:
@@ -697,18 +705,16 @@ struct page *page_pool_alloc_pages(struct page_pool *pool, gfp_t gfp)
 }
 EXPORT_SYMBOL(page_pool_alloc_pages);
 
-/* Calculate distance between two u32 values, valid if distance is below 2^(31)
- *  https://en.wikipedia.org/wiki/Serial_number_arithmetic#General_Solution
- */
-#define _distance(a, b)	(s32)((a) - (b))
-
 s32 page_pool_inflight(const struct page_pool *pool, bool strict)
 {
-	u32 release_cnt = atomic_read(&pool->pages_state_release_cnt);
+	/* Pair with smp_mb__after_atomic() in __page_pool_release_netmem_dma()
+	 * so dma_unmap_cnt updates complete before pool teardown.
+	 */
+	u32 release_cnt = atomic_read_acquire(&pool->pages_state_release_cnt);
 	u32 hold_cnt = READ_ONCE(pool->pages_state_hold_cnt);
 	s32 inflight;
 
-	inflight = _distance(hold_cnt, release_cnt);
+	inflight = page_pool_distance(hold_cnt, release_cnt);
 
 	if (strict) {
 		trace_page_pool_release(pool, inflight, hold_cnt, release_cnt);
@@ -752,7 +758,28 @@ static __always_inline void __page_pool_release_netmem_dma(struct page_pool *poo
 	if (!pool->dma_map)
 		return;
 
-	__page_pool_unmap_netmem_dma(pool, netmem);
+	if (static_branch_unlikely(&page_pool_dma_early_unmap) &&
+	    pool->dma_unmap) {
+		/* Pair with page_pool_dma_unmap_netmem() / releasing CPU
+		 * before reading pp_magic in netmem_get_dma_index().
+		 */
+		smp_acquire__after_ctrl_dep();
+
+		if (PP_DMA_INDEX_BITS && !netmem_get_dma_index(netmem))
+			return;
+
+		__page_pool_unmap_netmem_dma(pool, netmem);
+
+		atomic_inc(&pool->dma_unmap_cnt);
+		/* Pair with atomic_read_acquire() in page_pool_inflight()
+		 * so dma_unmap_cnt completes before pages_state_release_cnt
+		 * allows pool teardown.
+		 */
+		smp_mb__after_atomic();
+	} else {
+		__page_pool_unmap_netmem_dma(pool, netmem);
+	}
+
 	page_pool_set_dma_addr_netmem(netmem, 0);
 	if (likely(PP_DMA_INDEX_BITS))
 		netmem_set_dma_index(netmem, 0);
@@ -823,11 +850,28 @@ static bool page_pool_recycle_in_cache(netmem_ref netmem,
 	return true;
 }
 
-static bool __page_pool_page_can_be_recycled(netmem_ref netmem)
+static bool page_pool_netmem_is_dma_mapped(struct page_pool *pool,
+					   netmem_ref netmem)
+{
+	if (!static_branch_unlikely(&page_pool_dma_early_unmap) ||
+	    !pool->dma_unmap)
+		return true;
+
+	/* Pair with page_pool_dma_unmap_netmem() / releasing CPU
+	 * before reading pp_magic in netmem_get_dma_index().
+	 */
+	smp_acquire__after_ctrl_dep();
+
+	return netmem_get_dma_index(netmem) != 0;
+}
+
+static bool __page_pool_page_can_be_recycled(struct page_pool *pool,
+					     netmem_ref netmem)
 {
 	return netmem_is_net_iov(netmem) ||
 	       (page_ref_count(netmem_to_page(netmem)) == 1 &&
-		!page_is_pfmemalloc(netmem_to_page(netmem)));
+		!page_is_pfmemalloc(netmem_to_page(netmem)) &&
+		page_pool_netmem_is_dma_mapped(pool, netmem));
 }
 
 /* If the page refcnt == 1, this will try to recycle the page.
@@ -851,7 +895,7 @@ __page_pool_put_page(struct page_pool *pool, netmem_ref netmem,
 	 * page is NOT reusable when allocated when system is under
 	 * some pressure. (page_is_pfmemalloc)
 	 */
-	if (likely(__page_pool_page_can_be_recycled(netmem))) {
+	if (likely(__page_pool_page_can_be_recycled(pool, netmem))) {
 		/* Read barrier done in page_ref_count / READ_ONCE */
 
 		page_pool_dma_sync_for_device(pool, netmem, dma_sync_size);
@@ -1041,7 +1085,7 @@ static netmem_ref page_pool_drain_frag(struct page_pool *pool,
 	if (likely(page_pool_unref_netmem(netmem, drain_count)))
 		return 0;
 
-	if (__page_pool_page_can_be_recycled(netmem)) {
+	if (__page_pool_page_can_be_recycled(pool, netmem)) {
 		page_pool_dma_sync_for_device(pool, netmem, -1);
 		return netmem;
 	}
@@ -1063,6 +1107,62 @@ static void page_pool_free_frag(struct page_pool *pool)
 	page_pool_return_netmem(pool, netmem);
 }
 
+/**
+ * page_pool_enable_dma_unmap() - enable early DMA unmapping for a pool
+ * @pool: page pool that may call page_pool_dma_unmap_netmem()
+ *
+ * Must be called from sleepable context on a DMA-coherent pool before
+ * allocating pages or starting NAPI polling.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if unsupported, -EBUSY if pages have
+ * already been allocated.
+ */
+int page_pool_enable_dma_unmap(struct page_pool *pool)
+{
+	if (!PP_DMA_INDEX_BITS || !pool->dma_map || pool->mp_ops ||
+	    dma_dev_need_sync(pool->p.dev))
+		return -EOPNOTSUPP;
+
+	if (READ_ONCE(pool->pages_state_hold_cnt))
+		return -EBUSY;
+
+	if (pool->dma_unmap)
+		return 0;
+
+	pool->dma_unmap = true;
+	static_branch_inc(&page_pool_dma_early_unmap);
+
+	return 0;
+}
+EXPORT_SYMBOL(page_pool_enable_dma_unmap);
+
+/**
+ * page_pool_dma_unmap_netmem() - unmap a DMA-mapped netmem early
+ * @pool: page pool owning @netmem
+ * @netmem: network memory reference to unmap
+ *
+ * Unmaps @netmem with %DMA_ATTR_SKIP_CPU_SYNC and clears the stored DMA
+ * address to 0 before it is returned to @pool so long-lived skb queues do
+ * not pin IOMMU IOVAs.  If @netmem is still attached as @pool->frag_page,
+ * clears @pool->frag_page so remaining space is not handed out unmapped.
+ * No-op if dma_dev_need_sync() is true.  Caller must have enabled early
+ * unmapping via page_pool_enable_dma_unmap(), ensure no hardware DMA remains
+ * pending on @netmem (including other fragments of the same page), hold a
+ * reference on @netmem, and run in NAPI/control context.
+ */
+void page_pool_dma_unmap_netmem(struct page_pool *pool, netmem_ref netmem)
+{
+	if (unlikely(!pool->dma_unmap || dma_dev_need_sync(pool->p.dev) ||
+		     netmem_is_net_iov(netmem)))
+		return;
+
+	__page_pool_release_netmem_dma(pool, netmem);
+
+	if (unlikely(pool->frag_page == netmem))
+		page_pool_free_frag(pool);
+}
+EXPORT_SYMBOL(page_pool_dma_unmap_netmem);
+
 netmem_ref page_pool_alloc_frag_netmem(struct page_pool *pool,
 				       unsigned int *offset, unsigned int size,
 				       gfp_t gfp)
-- 
2.56.1.915.g69d5ec7298-goog

