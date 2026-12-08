Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E30606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 21:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mfq+s/sb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrzsnOAJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 358774058B;
	Tue,  8 Dec 2026 21:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1rHQdw-w7h0e; Tue,  8 Dec 2026 21:50:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E6B0740598
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796766624;
	b=imTVQZkaoYbvulH5jZ/9tPopZTtS/3nmxi/LY6pxKJjZVWYIRnXiUeC06ux16v7nBASG
	 Sp09XF9w1PvfwmiwkmHUfpGNuCrs5iIgB+qmYtR6s7cLn4WFrm8QArw4ozH48wrAPNQf5
	 N89mVlJT9sG8klc0rUz6cA0/zXYCux/JgT+kxNQjlVRsjAAm/ceEktRWU6ODwy/yKXq87
	 RSOsCXyy2R8NGB5AVC9izLAD9VEqvjFpIUYljjDSRZdlhLljnUuzHP3BWzYiiXPO2h31Y
	 Rc99/EI2S2uA55IXBuk1IqnZ5aWB7xYwU6bIfLJ1JFJSdDy5gW0XIF8QfLGd5mM+3oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796766624;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=sXfHZizq2ed8hU6+jMRYaq8LYHG2NiQg/+PVc0H1XCs=;
	b=TM7gZruwpZ2qfhDEdN29xd9XcL899ad+P2fBy/AfKADaLjgrfz9D0C00uA7hGQaeXNtl
	 mu7KPWqOZcpazfFw7yC3gI1L0tqg6g6GoT6op3MaH0vprX/jiHa0ipD/4VXEUGnsInJt6
	 T+lijkSsdkMzMCBzZjPpcuZun4+nPmEbBo31GpkYeXlKCTaH1UVwjNJm8h9c3LAkZK8hx
	 8H2iIbpQLaS1NQwSzXn8YkMR03tEMFPnTihuLxNyfezxt2jX9PPwK0Tvt/RfMeKRuw2Zr
	 iNt2wSyiVym+sspyIqF0VD+we3rYIisxqV/UDDjE2BSPd93fERCymiMEfqCVWy1TSyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796766624;
	bh=sXfHZizq2ed8hU6+jMRYaq8LYHG2NiQg/+PVc0H1XCs=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=mfq+s/sbG56s56mQVKYAq5+P7bHrFrsLraCTpyDEfgSF9BJr64WDYu0V81OsoBwhq
	 ZZfr4w/B1mlnxwANMm65WcgmKvyq1yss0QhG8M4za55VwN0w1XVHTHYOCpSINdtUEA
	 SzcpLfFRrjXJBOKJAYru21GRTUWo4m7wv9ZlCR7BB//bCygywjyzavUtIp2HG12hwJ
	 gmIrjVvbJC5Khs8Z8upYuMOwiH85yL7l9dpFLQAFPD7Wg5ZNq/JiqVFjhjwd4NWcEi
	 QMi0ica+yg/QSt1e1mzmAzLM4EN9EIJcpY7pvKWjZ7ITvAfSDDIYaiMT+XdAmSt+V5
	 Sfkjg6FOrEI6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6B0740598;
	Tue,  8 Dec 2026 21:50:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A06F025C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86C9F4005E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQ6LXYARpLo9 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 21:50:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 35699400E7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=nrzsnOAJ
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 35699400E7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E059043CB7;
 Tue,  8 Dec 2026 21:50:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E97C1F00936;
 Tue,  8 Dec 2026 21:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796766616;
 bh=sXfHZizq2ed8hU6+jMRYaq8LYHG2NiQg/+PVc0H1XCs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nrzsnOAJvKTYWZJSffaLdxQAMO2XHiOjlzrt4gq+W2QcKjGT4S0q87CuItOsxCn2d
 7lwuyS+e63LUMQ0VDdTLl3iercMN6fYBRitQJY2+cfC9yrQRsqVK+vfohzb5Mgs1mV
 yN0nvZFGVPgkJzMxG6Pj7CMM24YmtfS0xQCtupxeLVHms0+HrFmx6T6fNi8cI+prOH
 mSviGKEqIFoNJzOrn7iA5NL9p9kGCa/wIaX160NYAgclgkruXChHLJMnHFqQggeaz1
 CshMP2aXVcAFsk7Y60U4Zc47P0lKwDJ5PCAq/bc+8Q+8tvycPweHLBeyp7RtHIldUO
 6k9eSInFa3FIQ==
Message-ID: <sashiko-outbox-257560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 5/6] e1000e: add XDP support
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-6-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-6-technoboy85@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:50:16 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] e1000e: e1000_xdp_tx_buff() fails to enforce 17-byte minimum Tx
  packet size
- [High] e1000e: e1000e_poll() calls e1000_clean_rx_irq() and page_pool
  in netpoll
- [High] e1000e: Rx DMA buffer overflow with NETIF_F_RXALL at MTU <=3D
  1500 without XDP
- [High] e1000e: e1000_xdp_setup() deadlocks in napi_disable() on
  detached device
- [Medium] e1000e: non-frags XDP program receives multi-buffer frames
  with NETIF_F_RXALL
- [Medium] e1000e: e1000_xdp_setup() inverts __E1000_RESETTING and
  pm_runtime_get_sync()
- [Medium] e1000e: unconditional txq_trans_cond_update() in
  e1000_xdp_xmit_back()
- [Medium] e1000e: e1000_clean_rx_irq() leaves RXSTMPH latched on
  non-XDP_PASS frames
- [Medium] e1000e: e1000_xdp_tx_buff() lacks descriptor gap for
  e1000_flush_tx_ring()
- [Medium] e1000e: e1000_put_txbuf() hardcodes allow_direct=3Dfalse for
  XDP_TX recycling
--

commit 873b0682375cac5e53163f4aa0316b1d0cc65d48
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: add XDP support

This commit adds XDP support (XDP_PASS, XDP_DROP, XDP_ABORTED, XDP_TX,
and XDP_REDIRECT, including multi-buffer frames) to e1000e.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 155dc8d323489..9926cd84ce21f 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -664,6 +664,211 @@ static bool e1000_rx_populate_skb(struct sk_buff *s=
kb,

[ ... ]

> +static bool e1000_xdp_tx_buff(struct e1000_ring *tx_ring,
> +			      const struct xdp_buff *xdp)
> +{
> +	struct device *dev =3D &tx_ring->adapter->pdev->dev;
> +	const struct skb_shared_info *sinfo =3D NULL;
> +	u32 i, first, last, nr_frags =3D 0, bytes =3D 0;
> +	struct e1000_buffer *buffer_info;
> +
> +	if (unlikely(xdp_buff_has_frags(xdp))) {
> +		sinfo =3D xdp_get_shared_info_from_buff(xdp);
> +		nr_frags =3D sinfo->nr_frags;
> +	}
> +
> +	if (unlikely(e1000_desc_unused(tx_ring) < nr_frags + 1))
> +		return false;

[Severity: Medium]
Does this descriptor check leave enough room for e1000_flush_tx_ring() on
i219 and newer PCH adapters?

e1000_desc_unused() subtracts 1, so checking < nr_frags + 1 lets XDP_TX
fill the ring to zero unused descriptors, leaving only a single sentinel
slot before next_to_clean (unlike e1000_xmit_frame(), which keeps a +2
descriptor gap).  If the ring stalls and e1000e_down() or e1000e_reset()
runs e1000_flush_tx_ring(), appending the dummy flush descriptor advances
TDT(0) onto TDH(0), so hardware sees an empty ring and ignores the flush.

> +	first =3D tx_ring->next_to_use;
> +	i =3D first;
> +
> +	for (u32 f =3D 0; f <=3D nr_frags; f++) {
> +		netmem_ref netmem;
> +		dma_addr_t dma;
> +		u32 off, len;
> +
> +		if (!f) {
> +			netmem =3D virt_to_netmem(xdp->data);
> +			off =3D offset_in_page(xdp->data);
> +			len =3D xdp->data_end - xdp->data;
> +		} else {
> +			const skb_frag_t *frag =3D &sinfo->frags[f - 1];
> +
> +			netmem =3D skb_frag_netmem(frag);
> +			off =3D skb_frag_off(frag);
> +			len =3D skb_frag_size(frag);
> +		}

[Severity: High]
Can e1000_xdp_tx_buff() submit frames shorter than the 17-byte hardware
minimum?

e1000_configure_tx() sets E1000_TCTL_PSP, which requires at least 17 bytes
before hardware padding and CRC insertion (enforced by skb_put_padto(skb,
17) in e1000_xmit_frame()).  An XDP program can shrink a frame down to
ETH_HLEN (14 bytes) with bpf_xdp_adjust_tail() or bpf_xdp_adjust_head()
before returning XDP_TX, risking malformed transmissions or a Tx unit
hang.

[ ... ]

> +static bool e1000_xdp_xmit_back(struct e1000_adapter *adapter,
> +				const struct xdp_buff *xdp)
> +{
> +	struct netdev_queue *nq =3D netdev_get_tx_queue(adapter->netdev, 0);
> +	bool ret;
> +
> +	/* The Tx ring is shared with the regular transmit path */
> +	__netif_tx_lock(nq, smp_processor_id());
> +	txq_trans_cond_update(nq);
> +	ret =3D e1000_xdp_tx_buff(adapter->tx_ring, xdp);
> +	__netif_tx_unlock(nq);
> +
> +	return ret;
> +}

[Severity: Medium]
Can calling txq_trans_cond_update(nq) unconditionally mask a hardware Tx
hang?

On a Tx hang, e1000_print_hw_hang() stops the queue and relies on
dev_watchdog() to trigger e1000_tx_timeout() and schedule reset_task.
Because txq_trans_cond_update(nq) runs even when e1000_xdp_tx_buff()
returns false on a full ring, incoming XDP_TX traffic keeps refreshing
nq->trans_start and prevents the interface from recovering.  Calling
txq_trans_cond_update(nq) only when ret is true avoids this.

[ ... ]

> @@ -710,10 +918,23 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx=
_ring, int budget)
> =20
>  		/* errors are only valid for DD + EOP descriptors */
>  		if ((staterr & E1000_RXD_STAT_EOP) && likely(xdp->data)) {
> +			u32 act =3D LIBETH_XDP_PASS;
> +
>  			if (unlikely((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
> -				     !(netdev->features & NETIF_F_RXALL)))
> +				     !(netdev->features & NETIF_F_RXALL))) {
>  				libeth_xdp_return_buff_slow(xdp);
> -			else
> +				act =3D LIBETH_XDP_DROP;
> +			} else if (xdp_prog) {
> +				len =3D xdp_get_buff_len(&xdp->base);
> +				act =3D e1000_run_xdp(adapter, xdp, xdp_prog);
> +				if (act !=3D LIBETH_XDP_PASS) {
> +					rs.packets++;
> +					rs.bytes +=3D len;
> +					xdp_act |=3D act;
> +				}
> +			}
> +
> +			if (act =3D=3D LIBETH_XDP_PASS)
>  				libeth_xdp_run_pass(xdp, NULL, &adapter->napi,
>  						    &rs, rx_desc, NULL,
>  						    e1000_rx_populate_skb);

[Severity: Medium]
Does skipping e1000_rx_populate_skb() on non-XDP_PASS frames leave the
hardware Rx timestamp register latched?

e1000e hardware only timestamps one Rx packet at a time until RXSTMPH is
read.  When hardware Rx timestamping is active (for example with
HWTSTAMP_FILTER_ALL), any timestamped frame dropped, transmitted, or
redirected by XDP leaves RXSTMPH latched until e1000_watchdog_task()
clears it 2 to 4 seconds later, starving timestamps for XDP_PASS frames as
well.

[ ... ]

> @@ -763,6 +987,13 @@ static void e1000_put_txbuf(struct e1000_ring *tx_ri=
ng,
>  			dev_consume_skb_any(buffer_info->skb);
>  		buffer_info->skb =3D NULL;
>  	}
> +	if (buffer_info->type =3D=3D E1000_TX_BUF_XDP_TX) {
> +		netmem_ref netmem =3D buffer_info->netmem;
> +
> +		page_pool_put_full_netmem(netmem_get_pp(netmem), netmem, false);
> +		buffer_info->netmem =3D 0;
> +		buffer_info->type =3D E1000_TX_BUF_SKB;
> +	}
>  	buffer_info->time_stamp =3D 0;
>  }

[Severity: Medium]
Should e1000_put_txbuf() allow direct page_pool recycling when called from
e1000_clean_tx_irq()?

e1000e_poll() runs e1000_clean_tx_irq() and e1000_clean_rx_irq() in the
single NAPI context that owns rx_ring->pp, and already skips non-SKB
entries when budget =3D=3D 0.  Hardcoding allow_direct =3D false falls back=
 to
page_pool_napi_local(), which returns false under threaded NAPI,
SO_BUSY_POLL, and CONFIG_PREEMPT_RT, forcing every completed XDP_TX
descriptor onto pool->ring.producer_lock instead of the lockless
pool->alloc.cache.  Passing an allow_direct flag (true from
e1000_clean_tx_irq(), false from e1000_clean_tx_ring()) avoids this.

[ ... ]

> @@ -1000,6 +1238,7 @@ static int e1000_rx_fq_create(struct e1000_ring *rx=
_ring)
>  		.count		=3D rx_ring->count,
>  		.type		=3D LIBETH_FQE_SHORT,
>  		.truesize	=3D PAGE_SIZE,
> +		.xdp		=3D !!READ_ONCE(adapter->xdp_prog),
>  		.nid		=3D NUMA_NO_NODE,
>  	};
>  	u32 len;

[Severity: High]
Can e1000_rx_fq_create() overflow the Rx DMA buffer when NETIF_F_RXALL is
enabled at MTU <=3D 1500 without an XDP program?

With fq.xdp false and netdev->mtu <=3D ETH_DATA_LEN, e1000_rx_fq_create()
sets fq.buf_len to 1536, so libeth_rx_page_pool_params() computes
fq.truesize =3D 2048 and packs two buffers per 4 KB page with
LIBETH_SKB_HEADROOM at the start of each half.  Because e1000_setup_rctl()
always programs 2 KB descriptors (E1000_RCTL_SZ_2048) and sets
E1000_RCTL_SBP for NETIF_F_RXALL, an oversized frame (> 1662 bytes) can
DMA up to 2048 bytes into a slot, overwriting skb_shared_info and spilling
64-66 bytes into the next buffer or past the end of the page.  Using
E1000_RX_BUFFER_LEN when NETIF_F_RXALL is set prevents this.

[ ... ]

> @@ -1986,7 +2225,7 @@ static int e1000e_poll(struct napi_struct *napi, in=
t budget)
> =20
>  	adapter =3D netdev_priv(poll_dev);
> =20
> -	tx_cleaned =3D e1000_clean_tx_irq(adapter->tx_ring);
> +	tx_cleaned =3D e1000_clean_tx_irq(adapter->tx_ring, budget);
> =20
>  	work_done =3D e1000_clean_rx_irq(adapter->rx_ring, budget);

[Severity: High]
Can e1000e_poll() still invoke page_pool allocation from netpoll when
budget =3D=3D 0?

Even though the Rx loop does not execute when budget =3D=3D 0,
e1000_clean_rx_irq() still calls e1000_alloc_rx_buffers() whenever any Rx
descriptors are unused (for instance after a prior allocation failure),
which reaches page_pool_register_dma_index().  Because netpoll_send_skb()
polls NAPI with hardirqs disabled and potentially outside softirq, that
calls xa_alloc_bh() with IRQs off, triggering WARN_ON_ONCE(irqs_disabled())
or deadlocking on pool->dma_mapped.xa_lock.  Returning 0 right after
e1000_clean_tx_irq() when !budget avoids this.

[ ... ]

> @@ -6575,6 +6821,60 @@ static int e1000_set_features(struct net_device *n=
etdev,

[ ... ]

> +static int e1000_xdp_setup(struct net_device *netdev, struct netdev_bpf =
*bpf)
> +{
> +	struct e1000_adapter *adapter =3D netdev_priv(netdev);
> +	struct bpf_prog *prog =3D bpf->prog, *old_prog;
> +	bool running =3D netif_running(netdev);
> +	bool need_reset;

[Severity: High]
Can e1000_xdp_setup() deadlock in napi_disable() when the device is
detached?

After a PCI error, e1000e_pm_freeze() detaches the device, brings it down
with e1000e_down(adapter, false) (which calls napi_disable()), frees IRQs,
and releases rtnl_lock() while netif_running(netdev) remains true.
Attaching or detaching an XDP program without checking
netif_device_present(netdev) calls e1000e_down(adapter, true) ->
napi_disable() a second time, spinning forever in napi_disable_locked()
under rtnl_lock().

> +	/* with jumbo frames enabled, a frame can span multiple buffers */
> +	if (prog && !prog->aux->xdp_has_frags && netdev->mtu > ETH_DATA_LEN) {
> +		NL_SET_ERR_MSG_MOD(bpf->extack,
> +				   "MTU too large for an XDP program without frags support");
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Can a non-frags XDP program receive multi-buffer frames when NETIF_F_RXALL
is enabled at MTU <=3D 1500?

e1000_setup_rctl() sets E1000_RCTL_SBP with 2 KB descriptors when
NETIF_F_RXALL is enabled, so hardware can store oversized frames (> 2048
bytes) across multiple descriptors even with MTU <=3D 1500.  Because
e1000_clean_rx_irq() does not drop frame errors under NETIF_F_RXALL and
e1000_set_features() allows toggling NETIF_F_RXALL on with an XDP program
attached, those fragmented frames reach a non-frags XDP program that
expects a linear packet.

> +	/* the Rx buffers need to be reallocated with the XDP headroom */
> +	need_reset =3D !!prog !=3D !!adapter->xdp_prog;
> +
> +	if (need_reset && running) {
> +		while (test_and_set_bit(__E1000_RESETTING, &adapter->state))
> +			usleep_range(1000, 1100);
> +		pm_runtime_get_sync(netdev->dev.parent);
> +		e1000e_down(adapter, true);
> +	}

[Severity: Medium]
Does setting __E1000_RESETTING before pm_runtime_get_sync() invert the
wait order with e1000e_pm_runtime_suspend()?

e1000e_pm_runtime_suspend() can run without rtnl_lock() while IFF_UP (when
there is no link) and waits for __E1000_RESETTING to clear while
pm_runtime_get_sync() waits for RPM_SUSPENDING to finish:

CPU0                                CPU1
e1000_xdp_setup()                   e1000e_pm_runtime_suspend()
  set __E1000_RESETTING               /* status =3D=3D RPM_SUSPENDING */
  pm_runtime_get_sync()               while (test_bit(__E1000_RESETTING))
    rpm_resume()                        usleep_range(...)  /* times out */
      /* waits on RPM_SUSPENDING */   WARN_ON(__E1000_RESETTING)
                                      e1000e_down(adapter, false)

After ~250ms, runtime suspend times out with a WARN_ON() splat and downs
the interface while __E1000_RESETTING is held.  Because
pm_runtime_get_sync()'s return value is also ignored, a subsequent runtime
resume failure leaves e1000_xdp_setup() calling e1000e_down(adapter, true)
on an already-downed device and deadlocking in napi_disable().  Calling
pm_runtime_get_sync() (and checking its return value) before setting
__E1000_RESETTING, and pm_runtime_put_sync() after clearing it, avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D5
