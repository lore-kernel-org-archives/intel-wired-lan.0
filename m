Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE309606A33B
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zS6Kd7pf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UP4EXt3y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E63E80DB5;
	Sat, 12 Dec 2026 15:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AAYg0r1JOBn0; Sat, 12 Dec 2026 15:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5427580D01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088301;
	b=evOqKPpKhk6qzeVzA7KiZM347yFjLVeki4rPZjrxzyfcAVQgvhdJ6b62mS6AolB0Cy3P
	 GnIg8rvhLYiwhqeSJpmpW7C5mBGrl40U7qxwIfssAMz/vAFWFO1IuygxXGYUt02/qheYi
	 cdqiyiBvPxMhiVdLmlX0sXLv/7zBfPHUSWFJvX2shFCHrgpQ/NV3tjHqvXvysLalmKzYf
	 96rHkkvGK1y6+8YHR3vjIXG0qbU8/SgqFBp3MY+MIc+TyE3kS87ii4YnJsBEzhj389HBu
	 hB3FQREj0KdyvD/zq+ZVfTanu4x63G2b020OedaY3uif17oIyW1SfpO/fDfcGWFTP1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cTTO4HJVMAIxpHgpzYEmlN6Y3CGZ4kj8pFyJJXzkkVQ=;
	b=BPHU1KAE3rUEiYDtwR3POaXtwfDUvmbWXeQ87w9G+gSNMg+MFDVAJm9WB/pmowm1/99I
	 AvNo27CpCxh75L8YbKBhlgSzkvsZsh3Jzgophf8qsdcCzoP+bgtu7d63w5TMGccmIafcd
	 WNx/nnmtjFC+lvm6fxb4VOsgSCE8z1KT96DLIwU7QBVDYF4J0be7syOkkMxmfMhLN7Fwm
	 pVY89KvxaLVAWF3TxWWj/OC49nUfI8XOC7FhquNwUicTHUOUHovI2b4QNQPdi8j1XYa3D
	 odq9oTzt4C2/cglC/oKSkYDOAPp/oiXnE2OnNWvuSqbX66y7Q1kJYERsXLtLPQ9wNPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088301;
	bh=cTTO4HJVMAIxpHgpzYEmlN6Y3CGZ4kj8pFyJJXzkkVQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zS6Kd7pfF2ku8/QvQh3WKgWtCoiPtqG3JJSkM8h+mnaIO9CHvPZzX1BL+08VUHKJh
	 VC43ChMwlOX5XzIdJb33hu17Ht12kLGRhn64f1UQ2rhjE4g16ltXYlrHSZzS8aZgRG
	 Xa6DrJpUITiyLpno1oDOyCWGAvDmaf0rPGnBr5dBhBBxH53ts7A7oEFwyDyDHGZ+SS
	 RgWDP3zE1hjvY35gzsqmXsL9ydfqkV5nLIepQqhW/LLkXFi7+gWNO0qpxEMLvPDRzk
	 +hzujTwyEGW+I2j3vIL3yCGoLQq4o6znMtF95Gvg0MlklkUag9je1VaD9b4hpe5MLp
	 cEjOU3xKLsOIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5427580D01;
	Sat, 12 Dec 2026 15:11:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CB73325
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4EA9D400C2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mVVvD5-3eWsc for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C011340098
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=UP4EXt3y
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C011340098
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5CE3560F05;
 Sat, 12 Dec 2026 15:11:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7241F00936;
 Sat, 12 Dec 2026 15:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088296;
 bh=cTTO4HJVMAIxpHgpzYEmlN6Y3CGZ4kj8pFyJJXzkkVQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=UP4EXt3ySEhoa99NuvOAhXEx4ZzMgahGwJ2F1fQ1enf1jWixeGKOFNgb6SbXtt2CX
 6in7j/gRV71Pc5TF6elThw41AzXvR9puoVyjtXcnk+RJ0FfTe2foTP4wSpOk7qqzSg
 APJ6hkaRL5TvrkGg52ZHcZeUqqP88q5U6G+8DnzTHgX0wmHhLtnr9Fc+YKUixMTmUc
 lJSOT1gTli1+wDxeg50K1jxb/v2wtM8JBnZuN26it1RwoLGg0H/SVtxVIoRnLPLU6C
 Q1C9QvnQCCvbIVShkgP0UfFYMMv+0hqp7A8Wq1XEGkuOphiu0if2Uv7sx8rge49Rjs
 JTHWMMSHYVMLw==
Subject: Re: [PATCH net-next v2 04/11] ice: add USO support for AF_XDP
 zero-copy
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:34 +0000
Message-ID: <179708829472.3148.4207928813479479278@kernel.org>
In-Reply-To: <20261208120959.1194255-5-magnus.karlsson@intel.com>
References: <20261208120959.1194255-5-magnus.karlsson@intel.com>
X-sashiko-severity: High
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch frees and reallocates the USO header slots on one XDP
  Tx ring, but the queue-pair path stops and cleans a different ring.
- [Medium] ice: USO slots allocated on shared XDP ring when num_q_vectors
  < num_rxq
- [Low] The kernel-doc for ICE_TX_BUF_XSK_DROP in enum ice_tx_buf_type
  (drivers/net/ethernet/intel/ice/ice_txrx.h:87) does not match how…
- [Low] ice: misaligned odd USO header slots in ice_xsk_cfg_uso_slots()

--

ice: add USO support for AF_XDP zero-copy

This adds UDP Segmentation Offload for AF_XDP zero-copy Tx in ice. Packet
headers are copied into per-ring DMA-mapped header slots before they are
handed to the NIC. Batches with Tx metadata go through a new per-packet
path, which builds context, header and data descriptors and tracks their
completions in tx_buf[].

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
> index 432da05c48c08..e19929b37e110 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -833,16 +833,24 @@ static inline void ice_rx_xsk_pool(struct ice_rx_ring *ring)

[ ... ]

> + * The ring must be stopped, as its USO header slots are matched to the pool.
> + * If they cannot be allocated, the ring keeps the pool without USO.
>   */
>  static inline void ice_tx_xsk_pool(struct ice_vsi *vsi, u16 qid)
>  {
> +	struct xsk_buff_pool *pool;
>  	struct ice_tx_ring *ring;
>
>  	ring = vsi->rx_rings[qid]->xdp_ring;
>  	if (!ring)
>  		return;
>
> -	WRITE_ONCE(ring->xsk_pool, ice_get_xp_from_qid(vsi, qid));
> +	pool = ice_get_xp_from_qid(vsi, qid);
> +	if (ice_xsk_cfg_uso_slots(ring, pool))

[Severity: High]
The kernel-doc above says the ring must be stopped. On the queue-pair
path, is that actually true for rx_rings[qid]->xdp_ring?

ice_qp_dis() and ice_qp_clean_rings() stop and clean vsi->xdp_rings[q_idx]:

ice_qp_clean_rings()
    if (vsi->xdp_rings)
        ice_clean_tx_ring(vsi->xdp_rings[q_idx]);

ice_qp_ena()->ice_tx_xsk_pool(), however, works on
vsi->rx_rings[q_idx]->xdp_ring, which comes from ice_xdp_ring_from_qid():

    q_vector = vsi->rx_rings[qid]->q_vector;
    ice_for_each_tx_ring(ring, q_vector->tx)
        if (ice_ring_is_xdp(ring))
            return ring;

There can be more XDP rings than q_vectors. One case is num_xdp_txq ==
num_possible_cpus() together with ethtool -L combined N where N is below
the CPU count. Another is a system with more possible CPUs than online
CPUs. In both cases ice_map_xdp_rings() puts several XDP rings on each
vector.

For example, with 16 possible CPUs and 4 channels, rx_rings[0]->xdp_ring
is xdp_rings[3], but ice_qp_dis(0) handles xdp_rings[0].

On unbind, once the pool has been DMA unmapped, the sequence would be:

ice_qp_ena(0)
  ice_tx_xsk_pool(vsi, 0)
    pool = ice_get_xp_from_qid() -> NULL
    ice_xsk_cfg_uso_slots(xdp_rings[3], NULL)
      ice_xsk_free_uso_slots()
        dma_free_noncoherent() on the header pages
        xsk_uso_pages = NULL, xsk_uso_slots_per_page = 0

Nothing stopped or cleaned xdp_rings[3]. Its tx_buf[] can still hold
ICE_TX_BUF_XSK_USO, XSK_DESC and XSK_DROP entries, and its
xsk_uso_active stays non-zero.

Can the device still fetch descriptors that point into the freed header
pages at this point?

Suppose a pool without USO is bound later, for example one with
tx_metadata_len below 16. No slots are allocated for it. The leftover
xsk_uso_active then forces ice_xmit_zc()->ice_clean_xdp_irq_zc() into the
per-buffer walk. When ice_clean_xsk_buf() reaches a stale XSK_USO entry,
it calls:

ice_xsk_uso_slot()
    *offset = slot % ring->xsk_uso_slots_per_page *
              ring->xsk_uso_slot_stride;
    return &ring->xsk_uso_pages[slot / ring->xsk_uso_slots_per_page];

Would this divide by zero and then index a NULL xsk_uso_pages from NAPI
context?

The mismatch between ice_qp_dis() and rx_rings[q]->xdp_ring was already
there before this patch, but it only left completions stale. Freeing the
header slots on a ring that was never cleaned is new here.

> +		netdev_warn(vsi->netdev,
> +			    "Failed to allocate USO header buffers, USO requests on queue %u are ignored\n",
> +			    qid);
> +	WRITE_ONCE(ring->xsk_pool, pool);
>  }

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.h b/drivers/net/ethernet/intel/ice/ice_txrx.h
> index 5e517f2193798..1e604fbb2b565 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx.h
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx.h
> @@ -76,13 +76,17 @@
>
>  /**
>   * enum ice_tx_buf_type - type of &ice_tx_buf to act on Tx completion

[ ... ]

>   * @ICE_TX_BUF_XSK_TX: &xdp_buff on XSk queue, xsk_buff_free(), stats
> + * @ICE_TX_BUF_XSK_USO: XSk USO context, sync header slot for the CPU
> + * @ICE_TX_BUF_XSK_DROP: XSk frame whose completions differ from its descriptor
> + *                       count, from dropped frames or split buffers

[Severity: Low]
This isn't a bug, but this description of ICE_TX_BUF_XSK_DROP doesn't
match how ice_xsk_xmit_descs() uses it. That function also marks the last
descriptor of every non-USO packet on the metadata path:

    if (unlikely(split) || !uso) {
        ...
        ring->tx_buf[last].type = ICE_TX_BUF_XSK_DROP;
        ring->xsk_uso_active++;
    }

For a packet that is transmitted and not split, nothing is dropped, and
its completion count equals its descriptor count.

Could the kernel-doc also say that this type is used to force the cleanup
walk to reset the XSK_DESC entries?

> + * @ICE_TX_BUF_XSK_DESC: XSk metadata-path frame, @xsk_completions completions
>   */

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
> --- a/drivers/net/ethernet/intel/ice/ice_xsk.c
> +++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
> @@ -153,14 +173,130 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
>  	    qid >= vsi->netdev->real_num_tx_queues)
>  		return -EINVAL;
>  
> -	err = xsk_pool_dma_map(pool, ice_pf_to_dev(vsi->back),
> -			       ICE_RX_DMA_ATTR);
> -	if (err)
> -		return err;
> +	/* No header slots are allocated then, see ice_xsk_cfg_uso_slots(). The
> +	 * pool flag is left alone, as copy mode is a fallback if this fails.
> +	 */
> +	if (pool->tx_uso_supported &&
> +	    !ice_xsk_uso_ring_fits(vsi, vsi->num_tx_desc, pool))
> +		netdev_warn(vsi->netdev, "Tx ring too small for USO with %u byte chunks, USO requests on queue %u are ignored\n",
> +			    pool->chunk_size, qid);
> +
> +	/* Allocate the header slots before the pool is DMA mapped and can be
> +	 * published to the rings, so that a failure leaves them without it.
> +	 * Without XDP rings, rx_ring->xdp_ring is stale, and the slots are
> +	 * allocated when the XDP rings are set up. A program can be attached
> +	 * without them while a reset is pending, so check for the rings.
> +	 */
> +	xdp_ring = vsi->xdp_rings ? vsi->rx_rings[qid]->xdp_ring : NULL;
> +	if (xdp_ring) {
> +		err = ice_xsk_cfg_uso_slots(xdp_ring, pool);
> +		if (err)
> +			return err;
> +	}
> +
> +	err = xsk_pool_dma_map(pool, ice_pf_to_dev(vsi->back), ICE_RX_DMA_ATTR);
> +	if (err && xdp_ring)
> +		ice_xsk_cfg_uso_slots(xdp_ring, NULL);
> +	return err;
> +}
> +
> +/**
> + * ice_xsk_free_uso_slots - free the USO header slots of an XDP Tx ring
> + * @ring: XDP Tx ring without outstanding descriptors
> + */
> +void ice_xsk_free_uso_slots(struct ice_tx_ring *ring)
> +{
> +	u32 i;
> +
> +	if (!ring->xsk_uso_pages)
> +		return;
> +
> +	for (i = 0; i < ring->xsk_uso_nr_pages; i++) {
> +		struct ice_xsk_uso_page *page = &ring->xsk_uso_pages[i];
> +
> +		if (page->addr)
> +			dma_free_noncoherent(ring->dev, PAGE_SIZE, page->addr,
> +					     page->dma, DMA_TO_DEVICE);
> +	}
> +	kfree(ring->xsk_uso_pages);
> +	ring->xsk_uso_pages = NULL;
> +	ring->xsk_uso_nr_pages = 0;
> +	ring->xsk_uso_slots_per_page = 0;
> +	ring->xsk_uso_slot_stride = 0;
> +}
> +
> +/**
> + * ice_xsk_cfg_uso_slots - match the USO header slots of a ring to its pool
> + * @ring: XDP Tx ring without outstanding descriptors
> + * @pool: buffer pool bound to the ring, or NULL
> + *
> + * Header slots are only needed when USO requests can be submitted. They
> + * belong to the ring, one per two descriptors, and are freed with it. They
> + * are allocated in single pages to avoid a large contiguous allocation.
> + *
> + * Return: 0 on success, -ENOMEM on allocation failure.
> + */
> +int ice_xsk_cfg_uso_slots(struct ice_tx_ring *ring, struct xsk_buff_pool *pool)
> +{
> +	u32 stride = ALIGN(NET_IP_ALIGN + XSK_TX_USO_MAX_HEADER,

[Severity: Low]
Some architectures keep NET_IP_ALIGN at 2 and do not define
ARCH_DMA_MINALIGN. There dma_get_cache_alignment() returns 1, so this
stride works out to 258 bytes.

ice_xsk_uso_slot() places slot n of a page at n * 258, which is 2 mod
4 for every odd slot. After the NET_IP_ALIGN pad is added, the header
copy on those slots starts 4-byte aligned. The IP header that follows
a 14-byte Ethernet header then lands at 2 mod 4. That is the
misalignment NET_IP_ALIGN is meant to avoid. Even slots are fine, so
only every other USO packet is affected.

xsk_tx_uso_parse() and xsk_tx_uso_prepare_headers() then access the
copied headers through struct iphdr and struct ipv6hdr pointers at
that address. UBSAN alignment checking will flag this. On
strict-alignment CPUs it can also trap if the compiler merges adjacent
field accesses into a wider load or store.

Would rounding the stride up to at least 4 bytes, or to something like
SMP_CACHE_BYTES, keep every slot at the same alignment as slot 0?

> +			   dma_get_cache_alignment());
> +	u32 per_page = PAGE_SIZE / stride;
> +	u32 nr_pages = DIV_ROUND_UP(ring->count / 2, per_page);
> +	u32 i;
> +
> +	/* With fewer XDP rings than CPUs, queues share XDP rings and so would
> +	 * share their slots. USO requests are then ignored, as by drivers
> +	 * without USO support. The same goes for a Tx ring too small for a
> +	 * maximum-size USO packet.
> +	 */
> +	if (!pool || !pool->tx_uso_supported ||
> +	    ring->vsi->num_xdp_txq < num_possible_cpus() ||
> +	    !ice_xsk_uso_ring_fits(ring->vsi, ring->count, pool)) {
> +		ice_xsk_free_uso_slots(ring);
> +		return 0;
> +	}
> +	if (ring->xsk_uso_pages && ring->xsk_uso_nr_pages == nr_pages)
> +		return 0;
> +
> +	ice_xsk_free_uso_slots(ring);
> +	ring->xsk_uso_pages = kcalloc(nr_pages, sizeof(*ring->xsk_uso_pages),
> +				      GFP_KERNEL);
> +	if (!ring->xsk_uso_pages)
> +		return -ENOMEM;
> +	ring->xsk_uso_nr_pages = nr_pages;
> +
> +	for (i = 0; i < nr_pages; i++) {
> +		struct ice_xsk_uso_page *page = &ring->xsk_uso_pages[i];
> +
> +		page->addr = dma_alloc_noncoherent(ring->dev, PAGE_SIZE,
> +						   &page->dma, DMA_TO_DEVICE,
> +						   GFP_KERNEL);
> +		if (!page->addr) {
> +			ice_xsk_free_uso_slots(ring);
> +			return -ENOMEM;
> +		}
> +	}
> +	ring->xsk_uso_slot_stride = stride;
> +	ring->xsk_uso_slots_per_page = per_page;
>  
>  	return 0;
>  }
>  
> +/* Every USO packet takes a context and a header descriptor, so in-flight
> + * context descriptors are never adjacent and, as the ring size is even, half
> + * the context index is a unique header slot. Return the page and set the slot
> + * offset within it.
> + */
> +static struct ice_xsk_uso_page *
> +ice_xsk_uso_slot(const struct ice_tx_ring *ring, u16 ctx_idx, u32 *offset)
> +{
> +	u32 slot = ctx_idx >> 1;
> +
> +	*offset = slot % ring->xsk_uso_slots_per_page *
> +		  ring->xsk_uso_slot_stride;
> +	return &ring->xsk_uso_pages[slot / ring->xsk_uso_slots_per_page];
> +}
> +
>  /**
>   * ice_realloc_rx_xdp_bufs - reallocate for either XSK or normal buffer
>   * @rx_ring: Rx ring

[Severity: Medium]
Does num_xdp_txq == num_possible_cpus() actually guarantee that this
XDP ring belongs to a single queue?

ice_vsi_alloc_q_vectors() can return with fewer vectors than it was
asked for. If an allocation fails partway, it sets vsi->num_q_vectors
to the number it got and returns 0. ice_vsi_map_rings_to_vectors()
then puts several Rx rings on the same q_vector. For each of them,
ice_xdp_ring_from_qid() returns the first XDP ring on
rx_rings[qid]->q_vector->tx.

So two Rx queues on one vector get the same xdp_ring. Meanwhile
num_xdp_txq still equals num_possible_cpus(), and this check passes.

In that case one queue allocates the slots and its sibling can tear
them down. Any of these on the other queue ends in
ice_xsk_cfg_uso_slots() freeing xsk_uso_pages:

  - binding a pool without USO
  - a failed xsk_pool_dma_map() in ice_xsk_pool_enable()
  - an unbind

The first queue may still have USO context and header descriptors in
flight on that ring when this happens. ice_qp_dis() for the sibling
stops vsi->xdp_rings[q_idx], which need not be the shared ring, so
nothing quiesces the ring before dma_free_noncoherent() runs.

Two queues sharing one ring->xsk_pool was already broken before this
patch. Freeing the header pages under in-flight descriptors is new
here.

Should this condition also cover vsi->num_q_vectors < vsi->num_rxq? Or
should it check more directly that rx_rings[qid]->xdp_ring is not
shared with another queue?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
