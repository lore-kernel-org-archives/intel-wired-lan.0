Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BF5606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 06:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BiYzJMha;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPTE05fm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BC589606CF;
	Wed,  9 Dec 2026 06:59:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N0s6tPBwAq-Z; Wed,  9 Dec 2026 06:59:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E38536084E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796799586;
	b=QNiyJdLCtjHupABnXr8Dfa5S7b7iX0T22rwP1Epz/4UfC9fxrpgYRJ6ftUcSEQziBQR6
	 UAHwTCGczWvj4TTzAbV2E067RfRPbAQVMYGrP/ILlw/4XE4EO0LqRKizktLz3QCHaZFfv
	 oO7igGYuUJgW19X42PK2+d7C9XCYN2iSOQNxB9F8WaPnobX5SS7MTAbjU1X3Kn8ayMzxY
	 b7HQleqb/HvTaHdnTugo3YhmCfvWzUQCNxzWozs7lnT6wc+Onmd2EULvMa9qRogaQvK9z
	 wH5RYGFpI++Bw0kQrryj3OIZDgtviiik356ozsaqMOqM7s9UdZkBOOe3onAzZwk6cpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796799586;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8Kpu+11Hx86Y3qs0NJR7YlRclHqhQKcONAHfKmvx1G4=;
	b=IE5OqTX+cJs66U/LNMUGEWjKiGrupM0r7iUYLDbEjmCkpt5VYD1y455UlDAW0u29PkdQ
	 D642li2j/vNld4dIv6SWOW9GlF4Qo9lE+2aJTW2/+XpVCqPDgxqPN49XrbpxLtWF6+iOh
	 hiFHcNQ7Dir80qX3xmf34zZSQrqqPo0aBrkOAhOdO2uoE5/QaTemp7uaLugkef5+wZ/TC
	 BE5TifukJ32GWwlT0Q81eFLvy5SeU0KxjIdNZmsRkLyDTXMYoETuxwmHuc20nlJaTV6Bj
	 lAF14ujpdGYtuOd7MepR2ESf5vbQGGO+I6gGjwvsKotsWsOD9yF94ti3LImyJJXV48g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796799585;
	bh=8Kpu+11Hx86Y3qs0NJR7YlRclHqhQKcONAHfKmvx1G4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BiYzJMha+7q7m01ChICHAoPCR5ZNMVoyylkaTWNFQ9xZb8no1DF/yta+65bt7yaEc
	 tt0dklq+ky+K6m7YBeXOzScBg38FjUef/jiEjJ0zLiME3bcGVAXOu5U0LX1Ejl8Bh0
	 gBFzwVnZOzHRKLFyC0fn5gw31Q3zX3T5aEHvqF1UD6dYu8Q2yuQKm6l8K8rcztpbaX
	 zrjuHbZOpqfRWa1oKybbTmiJgoAiOgvdpXEDN8Z0v+/1L5H4wJaSHfXU9MuvoP41gv
	 bRvVbDkiyQkG6QZst799QCv0iQ5hgBSOGR0ciFtdgN3Z2w4vD0ADfqj9lqETC38hL6
	 rNOetcUjRHTFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E38536084E;
	Wed,  9 Dec 2026 06:59:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CD76395F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B36B240525
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rw10EGrzR7i0 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 06:59:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0A9C40422
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CPTE05fm
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C0A9C40422
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8461F6021C;
 Wed,  9 Dec 2026 06:59:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C651F0092B;
 Wed,  9 Dec 2026 06:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796799581;
 bh=8Kpu+11Hx86Y3qs0NJR7YlRclHqhQKcONAHfKmvx1G4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CPTE05fmhkWSka6dldFsZbzmUcCbYMZUAfd4z0X1crY7e/Z345nHB/ScW8TY83v8C
 i3a8za27t4e8pn8XmdzSXUCTtase8GipXKFNlJMqflaqRQYOsTUjsd9MG54xueWLeX
 +uuOMq2QoRF2oqlopl8Ua0bpQarsZGNzNL7S3rL9noQDhB6579IaR54q07QVqMcCR1
 Wzfg5bIMtVxMlU85B//LFUoWk/iOlcJupQ0kvEM7y5jSd43CeKjPiJgxCkel9+hcET
 BVXc9uTKIQSSa2gdhVMJHerEh1Lj0BXuNZkIN88jRiiTzPcO1yqqpjD5j2kanBUf0v
 f7iOytPt+f4sg==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org,
 =?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Dragos Tatulea <dtatulea@nvidia.com>
Subject: [PATCH net v6 4/4] xsk: Keep the shared info of zero-copy buffers in
 kernel memory
Date: Wed,  9 Dec 2026 07:59:02 +0100
Message-ID: <20261209065904.1420738-5-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209065904.1420738-1-bjorn@kernel.org>
References: <20261209065904.1420738-1-bjorn@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

A multi-buffer packet received in zero copy keeps its shared info, the
fragment list and its count, in the tailroom of the UMEM chunk of its
head. Userspace may write the UMEM at any time. A forged page, offset
and length of a fragment make xdp_copy_frags_from_zc() copy kernel
memory at an address userspace picks into an skb, and
bpf_xdp_frags_increase_tail() clear memory there. A forged count makes
the next fragment land up to 4 KB past the chunk. This needs
CAP_NET_RAW in the user namespace of the netns, a zero-copy device and
a socket bound with XDP_USE_SG.

Keep the shared info in the buffer pool, which outlives its buffers
and the queues that point to it. One shared info per pool is enough,
as a pool builds one multi-buffer packet at a time. Buffers carry a
flag for this, set again on every reuse, as drivers may clear it.

Multi-buffer pools keep the tailroom they reserved. Handing it to the
device changes buffer sizes, which is left for net-next.

A backport needs the first patch of this series.

Found by an AI code review agent, in its review of another series. Not
triggered at runtime.

Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xdp.h           | 13 +++++++++++++
 include/net/xdp_sock_drv.h  |  7 +++++--
 include/net/xsk_buff_pool.h |  2 ++
 net/xdp/xsk_buff_pool.c     | 13 +++++++++++--
 4 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index 07231adfb5f8..d0269a995b16 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -65,6 +65,10 @@ struct xdp_rxq_info {
 	u32 reg_state;
 	struct xdp_mem_info mem;
 	u32 frag_size;
+	/* Shared info of buffers with %XDP_FLAGS_SINFO_EXT, in the XSk buffer
+	 * pool, set by xsk_pool_set_rxq_info().
+	 */
+	struct skb_shared_info *ext_sinfo;
 } ____cacheline_aligned; /* perf critical, avoid false-sharing */
 
 struct xdp_txq_info {
@@ -81,6 +85,12 @@ enum xdp_buff_flags {
 	 * XDP program is not attached.
 	 */
 	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
+	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
+	 * the frame, as userspace may write the frame. The pool builds one
+	 * such buffer at a time, so a consumer that uses the shared info
+	 * later must copy what it needs.
+	 */
+	XDP_FLAGS_SINFO_EXT		= BIT(3),
 };
 
 struct xdp_buff {
@@ -189,6 +199,9 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
 static inline struct skb_shared_info *
 xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
 {
+	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
+		return READ_ONCE(xdp->rxq)->ext_sinfo;
+
 	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
 }
 
diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index a40ad3f90f13..af38cb1d8731 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -226,8 +226,11 @@ static inline void xsk_buff_set_size(struct xdp_buff *xdp, u32 size)
 	xdp->data = xdp->data_hard_start + XDP_PACKET_HEADROOM;
 	xdp->data_meta = xdp->data;
 	xdp->data_end = xdp->data + size;
-	/* Frags flag is cleared when the frags of a head are released */
-	xdp->flags &= XDP_FLAGS_HAS_FRAGS;
+	/* Frags flag is cleared when the frags of a head are released. The
+	 * shared info stays in the pool, see xp_set_rxq_info(), also for a
+	 * buffer whose flags a driver cleared.
+	 */
+	xdp->flags = (xdp->flags & XDP_FLAGS_HAS_FRAGS) | XDP_FLAGS_SINFO_EXT;
 }
 
 static inline dma_addr_t xsk_buff_raw_get_dma(struct xsk_buff_pool *pool,
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 02e89350faf9..ef4bbf7f66b9 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -95,6 +95,8 @@ struct xsk_buff_pool {
 	 * destructor callback.
 	 */
 	spinlock_t cq_prod_lock;
+	/* Own cache lines, as zero-copy multi-buffer Rx writes it per packet */
+	struct skb_shared_info sinfo ____cacheline_aligned_in_smp;
 	struct xdp_buff_xsk *free_heads[];
 };
 
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5ec092f7cb6f..a7d23548fb9d 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -107,6 +107,7 @@ struct xsk_buff_pool *xp_create_and_assign_umem(struct xdp_sock *xs,
 		xskb = &pool->heads[i];
 		xskb->pool = pool;
 		xskb->xdp.frame_sz = umem->chunk_size - umem->headroom;
+		xskb->xdp.flags = XDP_FLAGS_SINFO_EXT;
 		INIT_LIST_HEAD(&xskb->list_node);
 		if (pool->unaligned)
 			pool->free_heads[i] = xskb;
@@ -125,8 +126,15 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
 {
 	u32 i;
 
+	/* Userspace may write the UMEM, so keep the shared info in the
+	 * pool. A NAPI may still run on the buffers, so publish the shared
+	 * info first.
+	 */
+	rxq->ext_sinfo = &pool->sinfo;
+	/* Pairs with READ_ONCE(xdp->rxq) in xdp_get_shared_info_from_buff() */
+	smp_wmb();
 	for (i = 0; i < pool->heads_cnt; i++)
-		pool->heads[i].xdp.rxq = rxq;
+		WRITE_ONCE(pool->heads[i].xdp.rxq, rxq);
 }
 EXPORT_SYMBOL(xp_set_rxq_info);
 
@@ -629,7 +637,8 @@ struct xdp_buff *xp_alloc(struct xsk_buff_pool *pool)
 
 	xskb->xdp.data = xskb->xdp.data_hard_start + XDP_PACKET_HEADROOM;
 	xskb->xdp.data_meta = xskb->xdp.data;
-	xskb->xdp.flags &= XDP_FLAGS_HAS_FRAGS;
+	xskb->xdp.flags = (xskb->xdp.flags & XDP_FLAGS_HAS_FRAGS) |
+			  XDP_FLAGS_SINFO_EXT;
 
 	if (pool->dev)
 		xp_dma_sync_for_device(pool, xskb->dma, pool->frame_len);
-- 
2.56.1

