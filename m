Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0B7606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 07:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=R9T7Wt49;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2L478ZE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D33C40385;
	Thu, 10 Dec 2026 07:53:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tpsNHqT3hz8h; Thu, 10 Dec 2026 07:53:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B446F40396
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796889189;
	b=cRzB+3E4Z9kT2+xltq860NPIdsX82u9QZIytkPDxataUPHVNN4IWGKgvUxLCm4n/c7AQ
	 i5tXD+Sjd6qrifqaq1B43SDZeFAHt41lrjw/JKYc878DigLF77ybqqob2pAVoBGsRdun7
	 /EAW4sspvo2WgynbuHknhTd3W6et92RVZ9du1GWf9NtuM0qXx9uqohdO4aRZcWEIez/Vj
	 if/3ML6IsGrB0NfX76+t8VNRn29H9jVOBGGNQJLJvCJcDBNI4A0GSLInCqEBzyo1qjoBI
	 xrfHDmOuZ3En1iVJPNYBU8JGhGiVsGiyFrD2BZj/LhH4SrqyeqhxyitPdwG67WSILrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889189;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zb7hTvuNjIoxoZBwUEv7KCO+E/fr+BFHomYnDXiM1g4=;
	b=MF4f92h7DtHMXIHMIDZpKctUS3r4tWpqCQOq5Vz1omdha8/G7ZZ/umhTmSDQpp7WrUl6
	 JwtFr92q3YZV2cmDXdbJHi/ahE8xGDgB/q6evjKuMydkbkCk8StIwfgrN4mJ2nTQZQFl/
	 yPYsakRn6qpD3XADTQ7tYDvOyN6ukRB0Bm7/PwmSRoOn3NuJBcKn2ICKYvdqBTHyx4ZPF
	 6hPJ2cqSnsDoe3SsQ/7cW3MUBTmn4v1VoF63cwPqKNvI13dXnF2+sqMqIeIyGOAnh7Ief
	 fxtm/5Ac05LzFWAMfBfnGjIsC+2HD3QC3LtGGKGIQ8s1x3zFQwfSKGR04ff1nZcy7wg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796889189;
	bh=zb7hTvuNjIoxoZBwUEv7KCO+E/fr+BFHomYnDXiM1g4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R9T7Wt49UZSSH8t1I1G35wG3sFy3JVh1f0Y2+rnfgWwTekhifRNSr5VuEm7cTt6+w
	 xZ6akyA5eCsoXq4YmRFP/Dm99mJXtrruRFfljsvBzRojZlc/82hs6qBHw3W2y9be9+
	 QuG+U5sLH86k9iH2IpEPaR4QbPhWiqxNUqjwJxMW9nbmbU5kukuX+7bGk2dZTbdJqO
	 xoSKIVxHtHLj2j5rx73uWr2LSdMi629FQMg354/ZARoUtaAgd5odOgCBrxdDunEPhW
	 2oHG5O3MTGtsxhxp2m2xvcCJ0bevqCfYEjNHCOrrKO2AEH79uqmghPW5gUD3ljw6xb
	 z/MKzKhzcoupQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B446F40396;
	Thu, 10 Dec 2026 07:53:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 08D89426
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:53:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EE80A40384
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:53:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xX99tWvcyUyk for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 07:53:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 25E2E400FF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=V2L478ZE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25E2E400FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:53:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 771A5409A1;
 Thu, 10 Dec 2026 07:53:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97251F0092B;
 Thu, 10 Dec 2026 07:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796889187;
 bh=zb7hTvuNjIoxoZBwUEv7KCO+E/fr+BFHomYnDXiM1g4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=V2L478ZEpOWfVgx8YRteZKoiKM990BnziuxFB9hac9ZBXVIGvz8PoBp03z0bx3m4C
 DqfoAxYeFLNS/BZj3Y2kMil7thn/PVa/dqD2+femXLhVRV7o80NAlfYtYG0vbi6Q6t
 fn3Y8Mgly3/Ubz7z3xD5Ibze94/WemuQd+hVFuFsJEdnQNk2rMJd95toQBYgrgCTvh
 6xqgTMEUr0EO+5N8CGxXqISjhZbhDavqewX3uvfVjEIdSazIYR2xPn/7wJ0Sa0+6Ag
 jO63Bhl7902QbDxFMsAdz+MuHnrilPikaCCZQyZ4oLdJgnYXqyNyVLlUzfSaTnKJSx
 dXEsmzt54f7fw==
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
 Dragos Tatulea <dtatulea@nvidia.com>,
 Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v7 4/4] xsk: Keep the shared info of zero-copy buffers in
 kernel memory
Date: Thu, 10 Dec 2026 08:52:26 +0100
Message-ID: <20261210075229.2611142-5-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
References: <20261210075229.2611142-1-bjorn@kernel.org>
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

Keep the shared info in the buffer pool, which outlives its buffers and
the queues that point to it. One shared info per pool is enough, as a
pool builds one multi-buffer packet at a time. Buffers carry a flag for
this, set again on every reuse, as drivers may clear it. A free no
longer resets the fragment count, as the pool may be building another
packet by then. The first fragment of a packet sets it.

Multi-buffer pools keep the tailroom they reserved. Handing it to the
device changes buffer sizes, which is left for net-next.

A backport needs the first patch of this series.

Found by an AI code review agent, in its review of another series. Not
triggered at runtime.

Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xdp.h           | 13 +++++++++++++
 include/net/xdp_sock_drv.h  |  8 +++++---
 include/net/xsk_buff_pool.h |  2 ++
 net/xdp/xsk_buff_pool.c     | 13 +++++++++++--
 4 files changed, 31 insertions(+), 5 deletions(-)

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
index a40ad3f90f13..4026d6eaa72f 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -152,7 +152,6 @@ static inline void xsk_buff_free(struct xdp_buff *xdp)
 		xp_free(pos);
 	}
 
-	xdp_get_shared_info_from_buff(xdp)->nr_frags = 0;
 	xdp_buff_clear_frags_flag(xdp);
 out:
 	xp_free(xskb);
@@ -226,8 +225,11 @@ static inline void xsk_buff_set_size(struct xdp_buff *xdp, u32 size)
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
index ac2a188b2839..dd9c9b7470dc 100644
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

