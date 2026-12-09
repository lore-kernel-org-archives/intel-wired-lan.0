Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5AC606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 06:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HU4yq+KK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTSqxdFT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B73E1606CF;
	Wed,  9 Dec 2026 06:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NLx9qwhtxDUk; Wed,  9 Dec 2026 06:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DB67F607DC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796799571;
	b=MpUdTEXllK6JjROlpcf369+dYHqRX0/K1uxwvhaEi/Ih8s57ASsrp1btfblVFhG/0vVj
	 HrHd8sgNDbVKokWXrqFHyhTdmsbNKHBbg0dm+o7oHx8zPZugmCuajwNp5MQj731WAUXEX
	 fQo0XQVYAC6956fmXCFOKNU27dSLpRhU/z0KteggUHj1uus+5k1iJI15/pKuEyvybOWfW
	 lcR5O9+pz9WOXBm0U8SzQ+RQ1lbhaiqhSmYG+ht7gqw8a8ktgbLARlt1crni41PWdRnOz
	 gfa3lBvCP0jLGuVns8hkguxPzc7Acw03Fej2TKAEQYlMSdysZiHkpgp7uJXFRNC51Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796799571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fkerKqX44wKV/tzLgyXclSMecoCoyVvb0PtpBxpCE1I=;
	b=Fb4Az9IsIHx9PEGaA96dEORK5MFJ6ZHJPH3C9xcJ2R3ChnkZtBG3b4UmcOo49V/2BTZ+
	 zBZQHReAFOg4u8fv23i517fMQX01A5r2s2R3T0QznSLccI/GDgZtxuWpsmThwDcMqAvtt
	 aeicNDMn7NWe+g+CRgxy5MEyalWgnjwsaBJm93nOS/hQZCW2xTYYCF/1nQAxz5rKmBTnB
	 FMlNyTXD2kMzXiyMlHkTvf+zikI8ObWzj1I6ImSyHrxfDUex+qQj4mFM63KP34/KNfQpo
	 kduEyMN+pK4vVFuK135XA+eAyIr8+4z6GOdRactfFTmNrbTwORtsmgBkvZZTnzp8OtA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796799571;
	bh=fkerKqX44wKV/tzLgyXclSMecoCoyVvb0PtpBxpCE1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HU4yq+KKBqrS+BQ9G/UN5L6yMgUGsnZHAOrPfuN9x9UrGP0JpOL9iMLZvl9PCmP2N
	 6OkegYLg9MzYPi5pSoKmO/+MFyqJRyMR+jOd412IpRXHJ+jgK6M9qiD2cn/ifAOhnB
	 P/iScyMgv+acc8kYQ8bPbmednJSscxSuCvrnq/WlV3hNn2reRwN0tS/5gKvh8aXBmz
	 vJNLMMzWhdmFVO2hFeCs1gh2yYZjsnoaQ4KSO/S+dzjRVYOVfatlS3iCDBKoWGtzJP
	 zSsZl+L/V053tbbfq3/11LJrbwMaOv1fJWuXxtwO8kx6HCRLFSD44/ZpsSunGPDh4G
	 Dssp+UY7tIgpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB67F607DC;
	Wed,  9 Dec 2026 06:59:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F95595F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8144640079
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wyaWI8baWMfB for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 06:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 76FF140076
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=XTSqxdFT
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 76FF140076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0338C6021C;
 Wed,  9 Dec 2026 06:59:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8C71F00936;
 Wed,  9 Dec 2026 06:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796799567;
 bh=fkerKqX44wKV/tzLgyXclSMecoCoyVvb0PtpBxpCE1I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=XTSqxdFTbfVgbDGjo/U2QRbLa0l4jw/FQVYWrZzYXnMBGhvqax3F61U3fi3MxPuOp
 L0ahCWIMHNXpwn5wkH7CAHE83T0ODExDP2bOBXmmNJCuU21qkHNBC8l6IN3B7gQ4rK
 CGK9Zy7XALJdMwGI/SM4IqUHikNwcI8wTOezLGseiFD3oBurY/OjqinP8MGJBD0iDu
 X2b+X+9lHCMzQpQM9CTZEYSBBgQYLYdzVMPQzn50+TIGPkDq8ucDz69tFmyqypz1Lm
 h5n0Y+AMLgIgwYzPYpP0FOtGnJrl0tV9CWSjgUpCS0IxcQ0zsn6RleWJAiCj242x5y
 vVJsXI0jeU/IA==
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
Subject: [PATCH net v6 2/4] xdp: Size zero-copy skbs from the data,
 not the frame size
Date: Wed,  9 Dec 2026 07:59:00 +0100
Message-ID: <20261209065904.1420738-3-bjorn@kernel.org>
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

xdp_build_skb_from_zc() gives the skb head the frame size of the XSk
buffer, with the skb shared info at its end. Only multi-buffer pools
reserve tailroom, so a device may fill a single-buffer XSk frame to its
end. Packet data then overwrites the whole shared info of the new skb,
320 bytes on x86_64, its flags, frag list and destructor_arg included.
With 2K chunks, no UMEM headroom and the default MTU, a 1514 byte frame
that XDP passes on ice, idpf or gve needs 256 + 1514 + 320 = 2090 bytes
and gets 2048, and the sender controls the first 48 bytes.

The copies of the head and the fragments also round the length up to
16 bytes, and read and write past the data, with 4K chunks past the
end of the page.

Size the head from the data, and copy the exact length. Heads larger
than a page come from kmalloc, not the page pool.

Found again by an AI code review agent, and the 2K case by reading the
code. Reproduced out of tree, with a test module and the AF_XDP
page-pool RFC on fbnic in QEMU.

Reported-by: Clément Lecigne <clecigne@google.com>
Link: https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/
Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 net/core/xdp.c | 40 ++++++++++++++++++++++++++++------------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd649..33a6740b411f 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -709,7 +709,7 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
 		}
 
 		memcpy(page_address(page) + offset, skb_frag_address(frag),
-		       LARGEST_ALIGN(len));
+		       len);
 		__skb_fill_page_desc_noacc(sinfo, i, page, offset, len);
 
 		tsize += truesize;
@@ -723,6 +723,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
 	return true;
 }
 
+static struct sk_buff *xdp_zc_alloc_head(struct page_pool *pp,
+					 struct net_device *dev, u32 size)
+{
+	u32 truesize = SKB_HEAD_ALIGN(size);
+	struct sk_buff *skb;
+	void *data;
+
+	if (truesize > PAGE_SIZE)
+		return __netdev_alloc_skb(dev, size, GFP_ATOMIC | __GFP_NOWARN);
+
+	data = page_pool_dev_alloc_va(pp, &truesize);
+	if (unlikely(!data))
+		return NULL;
+
+	skb = napi_build_skb(data, truesize);
+	if (unlikely(!skb))
+		page_pool_free_va(pp, data, true);
+
+	return skb;
+}
+
 /**
  * xdp_build_skb_from_zc - create an skb from XSk &xdp_buff
  * @xdp: source XSk buff
@@ -730,7 +751,8 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
  * Similar to xdp_build_skb_from_buff(), but for XSk frames. Allocate an skb
  * head, new buffer for the head, copy the data and initialize the skb fields.
  * If there are frags, allocate new buffers for them and copy.
- * Buffers are allocated from the system percpu pools to try recycling them.
+ * Buffers are allocated from the system percpu pools to try recycling them,
+ * except a head that does not fit into a page.
  * If new skb was built successfully, @xdp is returned to XSk pool's freelist.
  * On error, it remains untouched and the caller must take care of this.
  *
@@ -738,33 +760,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
  */
 struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
 {
+	u32 size = xdp->data_end - xdp->data_hard_start;
 	const struct xdp_rxq_info *rxq = xdp->rxq;
 	u32 len = xdp->data_end - xdp->data_meta;
-	u32 truesize = xdp->frame_sz;
 	struct sk_buff *skb = NULL;
 	struct page_pool *pp;
 	int metalen;
-	void *data;
 
 	if (!IS_ENABLED(CONFIG_PAGE_POOL))
 		return NULL;
 
 	local_lock_nested_bh(&system_page_pool.bh_lock);
 	pp = this_cpu_read(system_page_pool.pool);
-	data = page_pool_dev_alloc_va(pp, &truesize);
-	if (unlikely(!data))
-		goto out;
 
-	skb = napi_build_skb(data, truesize);
-	if (unlikely(!skb)) {
-		page_pool_free_va(pp, data, true);
+	skb = xdp_zc_alloc_head(pp, rxq->dev, size);
+	if (unlikely(!skb))
 		goto out;
-	}
 
 	skb_mark_for_recycle(skb);
 	skb_reserve(skb, xdp->data_meta - xdp->data_hard_start);
 
-	memcpy(__skb_put(skb, len), xdp->data_meta, LARGEST_ALIGN(len));
+	memcpy(__skb_put(skb, len), xdp->data_meta, len);
 
 	metalen = xdp->data - xdp->data_meta;
 	if (metalen > 0) {
-- 
2.56.1

