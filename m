Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3771E606A687
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 23:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=W1b+gpjS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9ub4AXy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1564260690;
	Fri, 18 Dec 2026 23:16:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3dGVmicbAWkK; Fri, 18 Dec 2026 23:16:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0D0C06100E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797635787;
	b=TtuJWNhLXRDH0PWChn5OKRVRFZqlqyYsuLz7LQAiQBFd+85BI1ocKJCd+54wmOeulQns
	 XrFg/RpN+fCH6lV2VR7R3e9VTeSmyRDmrpb/ITcowYpzkmDO2c+xhCmY0qtK1iXxYJOYD
	 cVrGuANV3uJ6jwR9VGUV7YbmM8HdTNjBTB2P+qKH1jtbFvkh6YnMdgQBLkjGAbTgV2t5l
	 M9p4QJVFZPZv7TKG6GAvS1AZMuTh8D3lWFLfYMbJvdgFj4878xYf1Hb/o/Ieah71SAscZ
	 8NnXuWqbh0fDv+AKEFNaJJSTBxCD1ke6+mqSBIwHH826fbC9g5yjsFRw5Wjdk8UpAvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635787;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CzPqAUF82iK+OdwcSe1GlWzdM8RNfANyyS2nM5K0U8U=;
	b=bWXIogUplWWsyYQVHDu76sS6Mh17R+4ztb7jd8W3NP1NP/Gyq83LsZp8NUn2t7eACVsa
	 ZytzfXMFiTQPvL9HY5jdMIfgISTjlx6E2/7Hdn5em40QyuaPON8Fzew/ruzkYQqkSEj5G
	 i6TyI6V+u0obFeNTt7QC7xtfwQT/UtLUmF3jikdsc7xRuUcAlB/dutRPbWRGT4Wdh3sb0
	 YiQXNEjdBoRVy8bBiznhmRRo4xSA3CgPkLIn3spku4tIBO2kg0CsuGy0+W1b8oKFPsGZw
	 OcFTeWZ2zdBEG/u9YTEMnQOpkDVuHdMK7ulfas/7yQ1fy6YNYkr9ibaJg3ol5GYibBQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797635787;
	bh=CzPqAUF82iK+OdwcSe1GlWzdM8RNfANyyS2nM5K0U8U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W1b+gpjSb3hMnNUMUUWIfl72tFNoLdzf3ZDPojPc9r1TjjmhXQ5RmJCU5HniQRNMj
	 svEoMdEirU4DF343NSF1KZzcBK/LKJWZ1Dzxdg8rr2OZFz0y87/dQYA9ma3P3VeNaW
	 sx5aVIVfkIZsOAWmSdOzF6nbA/TwmAH3H8bavXguLcL8I3+48cDc1WLu6/LvW7Hvbo
	 kdfbYX4rcfc/hU7Zfa6pxxPoaXIVuEku3BM4ivoxsVJQzn2RjXC9cqXNNxox+yOmlt
	 9v/i8oFAd8O8vAfEiQbVYcGYTVZ8rYIKOoEvyQyov0Hxr93qeTbJOg2x+kPOiSd6wM
	 r0+93mf57jZfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D0C06100E;
	Fri, 18 Dec 2026 23:16:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 445C630A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:16:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 29EB38238E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:16:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zbhKMDCqlFRc for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 23:16:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 14DB582358
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=J9ub4AXy
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 14DB582358
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 23:16:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31A3E403CD;
 Fri, 18 Dec 2026 23:16:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA1A1F000D9;
 Fri, 18 Dec 2026 23:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635783;
 bh=CzPqAUF82iK+OdwcSe1GlWzdM8RNfANyyS2nM5K0U8U=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=J9ub4AXyJqynpQafr72re4vZF04XprkhpAUzZgCg/ohIItI5CtHM5wariAyqUHK00
 vpK1EMshNpt4Mg8J8I8auAhckphpYyNmlxPnOIFfYpaFnvcCJCoVoQ32s9pLzXnyK4
 dxDV85JONv2WCiukwqOmJ+lp74SUxbzazpKwBPumzfpyNnVlcyG/4/yqvc1rT4Ne0s
 m2aZ9FiO7ZNrcYcwI38oT17+qnF5q+32oJXoTneTwWMSmIidzazOiLCQTmpZLbCS/1
 DbZ0fLRvvbrUKewVrZXt7AATHpJ1RVLusujsOpTyZr9Qh2VdO6nkwTRRLE3Al+KOql
 8hrV9pO+vSm7g==
Subject: Re: [PATCH net] xdp: make room for skb_shared_info in
 xdp_build_skb_from_zc()
From: netdev-bot+sashiko@kernel.org
To: aarnahmd@amazon.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, horms@kernel.org,
 willemb@google.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, lorenz@monogon.tech, netdev@vger.kernel.org,
 bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 23:16:21 +0000
Message-ID: <179763578148.3147.6585555328964728132@kernel.org>
In-Reply-To: <20261214225959.31720-1-aarnahmd@amazon.com>
References: <20261214225959.31720-1-aarnahmd@amazon.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (1) · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix is incomplete and adds a drop path that the commit
  message does not mention.

Pre-existing issues:
- [Critical] The frag copy in xdp_copy_frags_from_zc() (net/core/xdp.c,
  called from xdp_build_skb_from_zc()) can write up to 8 bytes past the…
- [High] The linear copy in xdp_build_skb_from_zc() (net/core/xdp.c line
  774, `memcpy(__skb_put(skb, len), xdp->data_meta,…

--

xdp: make room for skb_shared_info in xdp_build_skb_from_zc()

This patch changes how xdp_build_skb_from_zc() sizes the skb head. The
headroom, the rounded-up packet copy and struct skb_shared_info now all
fit, where the old code used xdp->frame_sz directly. If the required size
is larger than PAGE_SIZE, the function now returns NULL.

Closes: https://lore.kernel.org/all/20260512152658.2818805-1-lorenz@monogon.tech/

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd6493..dc421a61db3a0 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -740,15 +740,22 @@ struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)

[ ... ]

> +	/* frame_sz leaves no room for skb_shared_info, make sure it fits */
> +	truesize = max_t(u32, xdp->frame_sz,
> +			 SKB_HEAD_ALIGN(xdp->data_meta - xdp->data_hard_start +
> +					LARGEST_ALIGN(len)));
> +	if (unlikely(truesize > PAGE_SIZE))
> +		return NULL;

[Severity: Medium]
Will this new check always drop some valid single-buffer frames?

The commit message says "growing the buffer if needed", but the head can
only grow up to PAGE_SIZE here.

For a pool without XDP_UMEM_SG_FLAG, xsk_pool_get_rx_frame_size()
reserves no tailroom:

include/net/xdp_sock_drv.h:xsk_pool_get_rx_frame_size() {
    ...
	mbuf = pool->dev && (umem->flags & XDP_UMEM_SG_FLAG);
	frame_size -= xsk_pool_get_tailroom(mbuf);

	return ALIGN_DOWN(frame_size, 128);
}

With 4K chunks and umem headroom 0 this gives
ALIGN_DOWN(4096 - 256, 128) = 3840, so the NIC can fill data up to the
end of the chunk.

Take any head where 256 + LARGEST_ALIGN(len) is more than 3776 (len above
roughly 3520 on x86-64). For those, SKB_HEAD_ALIGN() is larger than 4096,
and every such XDP_PASS frame now returns NULL.

One way to hit this is ice with a frags-capable XDP program, a non-SG
UMEM and an MTU above roughly 3500. ice_xdp_setup_prog() only limits
non-frags programs to ICE_RXBUF_3072.

The callers treat the NULL as an allocation failure.
ice_clean_rx_irq_zc() frees the buffer and increments rx_buf_failed:

	skb = xdp_build_skb_from_zc(first);
	if (!skb) {
		xsk_buff_free(first);
		first = NULL;

		ice_stats_inc(rx_ring->ring_stats, rx_buf_failed);

gve_rx_xsk_dqo() returns -ENOMEM, and libeth drops the frame without
reporting it.

Before this patch these frames overwrote skb_shared_info. The patch turns
that memory corruption into a drop, but the frames still never reach the
stack. A smaller skb headroom would not help, since
NET_SKB_PAD + 3840 + 320 is still more than 4096.

Could the part that does not fit go into a page_pool frag (the
xdp_copy_frags_from_zc() machinery already exists), or could a larger
head be used? At a minimum, since this is tagged for stable, could the
commit message say that such frames are now dropped?

>  	local_lock_nested_bh(&system_page_pool.bh_lock);
>  	pp = this_cpu_read(system_page_pool.pool);
>  	data = page_pool_dev_alloc_va(pp, &truesize);

[Severity: High]
This is a pre-existing issue, but this patch only enlarges the
destination of the linear copy further down in xdp_build_skb_from_zc().
The source side is unchanged:

net/core/xdp.c:xdp_build_skb_from_zc() {
    ...
	memcpy(__skb_put(skb, len), xdp->data_meta, LARGEST_ALIGN(len));
    ...
}

The UMEM source is only guaranteed to hold len bytes past data_meta. Can
this read up to __LARGEST_ALIGN - 1 bytes past xdp->data_end, and past
the end of the chunk?

For non-SG pools with 2K chunks and umem headroom 0, rx_frame_size is
ALIGN_DOWN(2048 - 256, 128) = 1792. A received frame can therefore end
exactly at the chunk end.

If the XDP program moves data_meta or data off 16-byte alignment, the
rounded-up read goes past the chunk end:

  bpf_xdp_adjust_meta() with metalen 4: data_meta = chunk + 252,
  len = 1796 and LARGEST_ALIGN(len) = 1808. The read ends at
  chunk + 2060.

  bpf_xdp_adjust_head() pulling 14 bytes: the read ends 14 bytes past
  the chunk.

xdp_umem_addr_map() maps the UMEM with vmap(), which puts a guard page
after the mapping:

	umem->addrs = vmap(pages, nr_pages, VM_MAP, PAGE_KERNEL);

If the frame is in the last chunk of the UMEM, would the over-read fault
on that guard page in NAPI softirq context? Unaligned-chunk mode also
lets userspace place a chunk that ends exactly at the end of the UMEM.

This configuration still reaches the memcpy after this patch, because
truesize = SKB_HEAD_ALIGN(252 + 1808) = 2432, which is below PAGE_SIZE.

[Severity: Critical]
This isn't a bug introduced by this patch, but xdp_copy_frags_from_zc()
has the same problem of copying more than was allocated. It is called
from xdp_build_skb_from_zc(), and the patch does not change it:

net/core/xdp.c:xdp_copy_frags_from_zc() {
    ...
		u32 len = skb_frag_size(frag);
		u32 offset, truesize = len;
		struct page *page;

		page = page_pool_dev_alloc(pp, &offset, &truesize);
    ...
		memcpy(page_address(page) + offset, skb_frag_address(frag),
		       LARGEST_ALIGN(len));
    ...
}

page_pool_alloc_frag_netmem() rounds the size only to
max(dma_get_cache_alignment(), __alignof__(struct skb_shared_info)):

	size = ALIGN(size, max_t(unsigned int, dma_get_cache_alignment(),
				 __alignof__(struct skb_shared_info)));
	*offset = pool->frag_offset;

	if (netmem && *offset + size > max_size) {

On x86-64 that rounding is to 8. dma_get_cache_alignment() returns 1
there, because x86 does not define ARCH_HAS_DMA_MINALIGN. __LARGEST_ALIGN
is 16.

So a frag at offset 8 mod 16 whose rounded length is 8 mod 16 can end
exactly at 4096. LARGEST_ALIGN(len) then copies 8 more bytes into the
next physical page.

For example, take a 4K-chunk SG UMEM with rx_frame_size 3456. Heads and
middle frags take full pages, so only last frags share the per-CPU system
pool frag page.

Four XDP_PASS packets on one CPU with last frags of 1096, 1000, 1000 and
1000 bytes land at offsets 0, 1096, 2096 and 3096. Since 3096 + 1000 ==
4096 is not greater than 4096, the fourth allocation is accepted. Its
memcpy writes bytes 3096..4104.

The 8 extra bytes come from the UMEM past the frag, which userspace
controls. This code came in with 560d958c6c68, the same commit as the
head sizing fixed here.

Can this memcpy() write past the end of the frag page into the next
physical page?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214225959.31720-1-aarnahmd%40amazon.com
