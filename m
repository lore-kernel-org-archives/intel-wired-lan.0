Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8877D606A330
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 21:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gRhLkYP5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtaVGYcN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68DE660AC7;
	Tue,  8 Dec 2026 21:50:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CL9gkW86CMD6; Tue,  8 Dec 2026 21:50:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C82760ACF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796766623;
	b=B/rg48vUN7OVq7/e57BbUYqRM/VWH5qMHQQU1LzFr6tyrx/azgTfwDh+B7dddOpS2dy0
	 eV0GxvTbaXR/6iKVqbp3aWXsTb5GGvXVy0UFGyOs97MrHxgIFaayYqAfcWHrR6DsybE95
	 y6fx1ONlY9UejglvpKU1ifR2P2zf2MdOgcBM5IvcdL8724iqSVx1rftASWgts8rIJi65A
	 j76SuxYNd0U5ZIGcxXOxCDsJRuXmMW7dLVe8uLYoPwjAgDe/yFvXYr5yr3LJYOsh1dWFO
	 MNFtf6IHX1zuflTjZEN7T7AQ4AkrEKq8giaDAdCSsO7AY3xP5e3g/IlqOB+OMV5QamA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796766623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=/xo8WXZV2HFjkva2N3m593hl+BXI5HNe5Y3udGJKnAQ=;
	b=Ug7bQzp2dqXTyux1M5kQwdjXv3IE/KGR8C0KQfhDbz6siUetLoekrk70mT74iGny6jQB
	 0sXhL2tv6aHvFNUDI7/RYM32/8btUfMz71+lQnbyWr/Kpl8hn12+QzT7Tbqn1A58+wlQW
	 2RmShtE6yNP1B9WxpaAMxecCdu8ey0RT4g2AoZ21yzfhB9XLa9GNn1EfspCjMSkiH7tia
	 rU3heMHP0q1p3vnvBjQv2ahun+GS2uWCrWOd/7QEh3EQbIPbmSdpWzYXRuzWIm94CWIIV
	 Ut/RTrVzNvL54X+4md42QCLaAdGgdXtvTDt+9aynUhEdY6NL/9dA2a5OlViSqqG10tw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796766623;
	bh=/xo8WXZV2HFjkva2N3m593hl+BXI5HNe5Y3udGJKnAQ=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=gRhLkYP5NkgF5hVqLpjYVs64t5Oq7yPaRI31sWAEvO9EphJX4i5H2eSDQq2ZvwRfv
	 jOGtokpTsU/HnDSbuNSI9Rz57gvKPWtcgJa70GSO78v+fcTVh7KVYeVDq0S1AREMH1
	 yUoSD+Hxu2tSkjCAR3/sE2SVldni0Tu7EO8k0/pHmG0eK07z/5LLrjVXdbP59BFEmS
	 CUUwse7kVFd5OpQgTudOi0mJOKWZCN0dR7VVWUKRZEFXtuK6Wzb/Cb0gvThWooMB5c
	 0ReHs3FVw6K+Gncu156um40fDAgIUrxRrupRlRna6QkCcrJMkLEHk6sEzPvkPh4KZk
	 LIztNVleVxr2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2C82760ACF;
	Tue,  8 Dec 2026 21:50:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0130825C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E7419400DB
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L57Xj_6IcSQy for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 82F154005E
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DtaVGYcN
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 82F154005E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78B8561302;
 Tue,  8 Dec 2026 21:50:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 030A01F00936;
 Tue,  8 Dec 2026 21:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796766616;
 bh=/xo8WXZV2HFjkva2N3m593hl+BXI5HNe5Y3udGJKnAQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DtaVGYcNdwoUdun0av543nReD97NrQTWZw1L0dbg44CWjX03ZCs2c5uMQ6JokQyIl
 IHdHWxrdY8bovlTWJg94RQZ/OsWcB3aET6VqyObRkoeLIOZ4UCo4mX7Fg2c5AuUqIZ
 f/SdCHDO09MmenqbYSqerMU2AFZ6JmLwBf0qRlLy5gjqzkrtg2yU95t/Io10g0K4OT
 OvQB0DIoMmmakOuc3w18gVPEsue4+QY7mGdPxHs0Z9VEh9vq/w1xq6zIOhKLUjKBqS
 WmpOjfpDccocstGhxoTy/pF8z5tJmw6q8fPbBxjRuzd7cQrAq0CthrhaRccQ02Acm5
 0967pXvbgqa/A==
Message-ID: <sashiko-outbox-257559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 4/6] e1000e: use libeth for Rx buffer
 management
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-5-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-5-technoboy85@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:50:15 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] e1000e: DMA buffer overflow in e1000_rx_fq_create() with
  NETIF_F_RXALL
- [High] e1000e: unbounded NAPI loop in e1000_clean_rx_irq() on error
  frames
- [High] e1000e: double e1000e_up() leaks page_pool and crashes
  e1000_clean_rx_ring()
- [High] e1000e: e1000e_poll() enters page_pool alloc under netpoll with
  budget 0
- [Medium] e1000e: e1000e_up() ignores e1000_configure() failure and
  kills Rx
- [Medium] e1000e: use-after-free of rx_fqes in e1000e_dump() during
  e1000e_down()
- [Low] e1000e: raw kernel pointer logged via %016lX in e1000e_dump()
- [Low] e1000e: obsolete rx_dma_failed counter never incremented
--

commit f7c546e4fc046444a26718e8acc0c76f80263db6
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: use libeth for Rx buffer management

This patch replaces the standard and jumbo Rx paths in e1000e with a
single libeth-based Rx routine backed by a page_pool, removes the
copybreak module parameter, and programs the hardware for 2 KB Rx
buffers unconditionally.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 391ff8f91ab58..155dc8d323489 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -348,12 +349,14 @@ static void e1000e_dump(struct e1000_adapter *adapt=
er)
>  	 *   +------------------------------------------------------+
>  	 *   63       48 47    32 31            20 19               0
>  	 */
> -	pr_info("RWB[desc]      [cs ipid    mrq] [vt   ln xe  xs] [bi->skb] <--=
 Ext (Write-Back) format\n");
> +	pr_info("RWB[desc]      [cs ipid    mrq] [vt   ln xe  xs] <-- Ext (Writ=
e-Back) format\n");
> =20
>  	for (i =3D 0; i < rx_ring->count; i++) {
> +		unsigned long netmem =3D 0;
>  		const char *next_desc;
> =20
> -		buffer_info =3D &rx_ring->buffer_info[i];
> +		if (rx_ring->rx_fqes)
> +			netmem =3D (__force unsigned long)rx_ring->rx_fqes[i].netmem;
>  		rx_desc =3D E1000_RX_DESC_EXT(*rx_ring, i);
>  		u1 =3D (struct my_u1 *)rx_desc;
>  		staterr =3D le32_to_cpu(rx_desc->wb.upper.status_error);
> @@ -367,27 +370,17 @@ static void e1000e_dump(struct e1000_adapter *adapt=
er)
> =20
>  		if (staterr & E1000_RXD_STAT_DD) {
>  			/* Descriptor Done */
> -			pr_info("%s[0x%03X]     %016llX %016llX ---------------- %p%s\n",
> +			pr_info("%s[0x%03X]     %016llX %016llX%s\n",
>  				"RWB", i,
>  				(unsigned long long)le64_to_cpu(u1->a),
>  				(unsigned long long)le64_to_cpu(u1->b),
> -				buffer_info->skb, next_desc);
> +				next_desc);
>  		} else {
> -			pr_info("%s[0x%03X]     %016llX %016llX %016llX %p%s\n",
> +			pr_info("%s[0x%03X]     %016llX %016llX %016lX%s\n",
>  				"R  ", i,
>  				(unsigned long long)le64_to_cpu(u1->a),
>  				(unsigned long long)le64_to_cpu(u1->b),
> -				(unsigned long long)buffer_info->dma,
> -				buffer_info->skb, next_desc);
> +				netmem, next_desc);

[Severity: Low]
Does printing netmem with %016lX leak raw kernel pointers into dmesg?
For host-page page_pool buffers, netmem_ref is a raw struct page pointer,
so casting it to unsigned long bypasses %p pointer hashing.  Printing it
with %p or logging the DMA address instead avoids exposing raw kernel
addresses.

[ ... ]

> +		addr =3D libeth_rx_alloc(&fq, ntu);
> +		if (addr =3D=3D DMA_MAPPING_ERROR) {
>  			/* Better luck next round */
>  			adapter->alloc_rx_buff_failed++;
>  			break;
>  		}

[Severity: Low]
Is adapter->rx_dma_failed now dead code?  With libeth_rx_alloc(), both
allocation and DMA mapping failures increment alloc_rx_buff_failed, so
rx_dma_failed in struct e1000_adapter and ethtool -S
(e1000_gstrings_stats) is never incremented anymore and can be removed.

[ ... ]

> +	while (likely(rs.packets < budget)) {
> +		union e1000_rx_desc_extended *rx_desc;
> +		u32 staterr, len;
> =20
> -		e1000_rx_hash(netdev, rx_desc->wb.lower.hi_dword.rss, skb);
> +		rx_desc =3D E1000_RX_DESC_EXT(*rx_ring, ntc);
> +		staterr =3D le32_to_cpu(rx_desc->wb.upper.status_error);
> +		if (!(staterr & E1000_RXD_STAT_DD))
> +			break;
> =20
> -		e1000_receive_skb(adapter, netdev, skb, staterr,
> -				  rx_desc->wb.upper.vlan);
> +		/* read descriptor and rx buffer after status DD */
> +		dma_rmb();
> +
> +		len =3D le16_to_cpu(rx_desc->wb.upper.length);
> +		if (unlikely(strip_fcs) && (staterr & E1000_RXD_STAT_EOP))
> +			len =3D e1000_rx_strip_fcs(xdp, len);
> +
> +		libeth_xdp_process_buff(xdp, &rx_ring->rx_fqes[ntc], len);
> +
> +		if (unlikely(++ntc =3D=3D rx_ring->count))
> +			ntc =3D 0;
> +		cleaned_count++;
> +
> +		/* errors are only valid for DD + EOP descriptors */
> +		if ((staterr & E1000_RXD_STAT_EOP) && likely(xdp->data)) {
> +			if (unlikely((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
> +				     !(netdev->features & NETIF_F_RXALL)))
> +				libeth_xdp_return_buff_slow(xdp);
> +			else
> +				libeth_xdp_run_pass(xdp, NULL, &adapter->napi,
> +						    &rs, rx_desc, NULL,
> +						    e1000_rx_populate_skb);
> +		}
> =20
> -next_desc:
>  		rx_desc->wb.upper.status_error &=3D cpu_to_le32(~0xFF);
> =20
>  		/* return some buffers to hardware, one at a time is too slow */
>  		if (cleaned_count >=3D E1000_RX_BUFFER_WRITE) {
> -			adapter->alloc_rx_buf(rx_ring, cleaned_count,
> -					      GFP_ATOMIC);
> +			e1000_alloc_rx_buffers(rx_ring, cleaned_count);
>  			cleaned_count =3D 0;
>  		}
> -
> -		/* use prefetched values */
> -		rx_desc =3D next_rxd;
> -		buffer_info =3D next_buffer;
> -
> -		staterr =3D le32_to_cpu(rx_desc->wb.upper.status_error);
>  	}

[Severity: High]
Can e1000_clean_rx_irq() spin indefinitely in NAPI softirq on a stream of
errored frames?

The loop only terminates when rs.packets reaches budget or a descriptor
lacks E1000_RXD_STAT_DD, and rs.packets is only incremented inside
libeth_xdp_run_pass().  Frames dropped for E1000_RXDEXT_ERR_FRAME_ERR_MASK
(or empty descriptors after e1000_rx_strip_fcs()) do not advance
rs.packets, while e1000_alloc_rx_buffers() refills hardware descriptors
inside the loop every E1000_RX_BUFFER_WRITE descriptors.  Under a steady
stream of bad frames from the network or a faulty link, hardware keeps
writing back DD descriptors and the CPU never leaves NAPI, causing RCU
stalls and soft lockups.  Accounting dropped descriptors against the
budget or deferring refill until after the loop would bound each poll.

[ ... ]

> +static int e1000_rx_fq_create(struct e1000_ring *rx_ring)
>  {
>  	struct e1000_adapter *adapter =3D rx_ring->adapter;
>  	struct net_device *netdev =3D adapter->netdev;
> +	struct libeth_fq fq =3D {
> +		.count		=3D rx_ring->count,
> +		.type		=3D LIBETH_FQE_SHORT,
> +		.truesize	=3D PAGE_SIZE,
> +		.nid		=3D NUMA_NO_NODE,
> +	};
> +	u32 len;
> +	int err;
> =20
> -		e1000_rx_hash(netdev, rx_desc->wb.lower.hi_dword.rss, skb);
> +	if (netdev->mtu > ETH_DATA_LEN)
> +		len =3D E1000_RX_BUFFER_LEN;
> +	else
> +		len =3D VLAN_ETH_FRAME_LEN + ETH_FCS_LEN;
> =20
> -		/* probably a little skewed due to removing CRC */
> -		total_rx_bytes +=3D skb->len;
> -		total_rx_packets++;
> +	/* the smallest buffer able to hold len bytes, up to a page */
> +	fq.buf_len =3D ALIGN(len, LIBETH_RX_BUF_STRIDE);

[Severity: High]
Can hardware DMA overflow the Rx buffer when NETIF_F_RXALL is enabled at
standard MTU?

e1000_setup_rctl() unconditionally programs 2048-byte Rx descriptors
(E1000_RCTL_SZ_2048) and sets E1000_RCTL_SBP when NETIF_F_RXALL is active,
which lets the MAC DMA up to 2048 bytes per descriptor even when
E1000_RCTL_LPE is clear.  Because e1000_rx_fq_create() only checks
netdev->mtu > ETH_DATA_LEN, it picks fq.buf_len =3D 1536 and
libeth_rx_page_pool_params() packs two 2048-byte slots per 4 KB page.

With pp->offset headroom (64 or 66 bytes) and skb_shared_info at the end
of each slot, a 2048-byte DMA write from an oversized Ethernet frame
overwrites skb_shared_info and spills up to 66 bytes into the neighboring
slot or past the end of the 4 KB page.  Selecting E1000_RX_BUFFER_LEN when
netdev->features & NETIF_F_RXALL is set avoids the overflow.

[ ... ]

> +	err =3D __xdp_rxq_info_reg(&rx_ring->xdp_rxq, netdev, 0,
> +				 adapter->napi.napi_id, fq.truesize);
> +	if (err)
> +		goto err_destroy;
> =20
> -		/* return some buffers to hardware, one at a time is too slow */
> -		if (unlikely(cleaned_count >=3D E1000_RX_BUFFER_WRITE)) {
> -			adapter->alloc_rx_buf(rx_ring, cleaned_count,
> -					      GFP_ATOMIC);
> -			cleaned_count =3D 0;
> -		}
> +	xdp_rxq_info_attach_page_pool(&rx_ring->xdp_rxq, fq.pp);
> =20
> -		/* use prefetched values */
> -		rx_desc =3D next_rxd;
> -		buffer_info =3D next_buffer;
> +	rx_ring->pp =3D fq.pp;
> +	rx_ring->rx_fqes =3D fq.fqes;
> +	rx_ring->truesize =3D fq.truesize;

[Severity: High]
Can a second e1000e_up() without an intervening e1000e_down() leak the
existing page_pool and trigger a NULL pointer dereference in
e1000_clean_rx_ring()?

When an open interface has no link, e1000e_pm_runtime_suspend() calls
e1000e_down() while IFF_UP remains set.  Calling e1000_set_features() (or
other ethtool callbacks that do not call pm_runtime_get_sync()) while
RPM_SUSPENDED invokes e1000e_reinit_locked() -> e1000e_up(), creating
rx_ring->pp and rx_ring->rx_fqes and filling count - 1 descriptors.

When the device later runtime-resumes, e1000e_pm_runtime_resume() sees
IFF_UP and calls e1000e_up() again: e1000_rx_fq_create() overwrites
rx_ring->pp and rx_ring->rx_fqes with a fresh zeroed array (leaking the
old pool, fqes, and mapped pages, and triggering the WARN in
__xdp_rxq_info_reg()).  Because next_to_use is still count - 1 and
next_to_clean is 0, e1000_desc_unused() returns 0, leaving the new rx_fqes
entries zeroed so the next e1000_clean_rx_ring() passes netmem =3D=3D 0 to
libeth_rx_recycle_slow() -> netmem_get_pp(0) and crashes.

[ ... ]

> +		xdp_rxq_info_detach_mem_model(&rx_ring->xdp_rxq);
> +		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
> +
> +		libeth_rx_fq_destroy(&fq);
> +		rx_ring->rx_fqes =3D NULL;
> +		rx_ring->pp =3D NULL;
>  	}

[Severity: Medium]
Can e1000_clean_rx_ring() free rx_ring->rx_fqes while e1000e_dump() is
reading it from print_hang_task?

e1000_print_hw_hang() runs on system_wq without rtnl_lock() and
e1000e_down() does not call cancel_work_sync(&adapter->print_hang_task).
Previously e1000_clean_rx_ring() kept rx_ring->buffer_info allocated, but
libeth_rx_fq_destroy() now kvfrees rx_ring->rx_fqes on every e1000e_down()
before clearing the pointer:

CPU0                              CPU1
e1000_print_hw_hang()             e1000e_down()
  ...                               ...
  e1000e_dump()                     e1000_clean_rx_ring()
    if (rx_ring->rx_fqes)             libeth_rx_fq_destroy(&fq)
                                        kvfree(fq->fqes)
      rx_ring->rx_fqes[i].netmem  <-- use-after-free
                                      rx_ring->rx_fqes =3D NULL

With NETIF_MSG_HW and NETIF_MSG_RX_STATUS enabled, a Tx hang racing with
reset_task or interface reconfiguration can read freed memory in
e1000e_dump().  Cancelling print_hang_task in e1000e_down() before
e1000_clean_rx_ring() would prevent the race.

[ ... ]

> @@ -2264,13 +1982,13 @@ static int e1000e_poll(struct napi_struct *napi, =
int budget)
>  						     napi);
>  	struct e1000_hw *hw =3D &adapter->hw;
>  	struct net_device *poll_dev =3D adapter->netdev;
> -	int tx_cleaned, work_done =3D 0;
> +	int tx_cleaned, work_done;
> =20
>  	adapter =3D netdev_priv(poll_dev);
> =20
>  	tx_cleaned =3D e1000_clean_tx_irq(adapter->tx_ring);
> =20
> -	adapter->clean_rx(adapter->rx_ring, &work_done, budget);
> +	work_done =3D e1000_clean_rx_irq(adapter->rx_ring, budget);
> =20
>  	if (!tx_cleaned || work_done =3D=3D budget)
>  		return budget;

[Severity: High]
Can e1000e_poll() enter page_pool allocation with IRQs disabled when
netpoll calls it with budget =3D=3D 0?

netpoll_send_skb() disables local IRQs and calls napi->poll(napi, 0) to
clean Tx only.  e1000e_poll() still calls e1000_clean_rx_irq(rx_ring, 0),
which skips the descriptor loop but still calls e1000_alloc_rx_buffers()
when e1000_desc_unused(rx_ring) is non-zero.

Because libeth_rx_fq_create() enables PP_FLAG_DMA_MAP, slow-path
allocation in libeth_rx_alloc() reaches page_pool_register_dma_index(),
which uses BH-only locking (xa_alloc_bh() / xa_alloc()) on
pool->dma_mapped.xa_lock.  From process context with IRQs disabled this
triggers WARN_ON_ONCE(in_irq() || irqs_disabled()) in
__local_bh_enable_ip(), and from hardirq netconsole it can self-deadlock:

__page_pool_unmap_netmem_dma()
  xa_cmpxchg_bh(&pool->dma_mapped, ...)
  <hardirq>
    netpoll_send_skb()
      ...
        e1000e_poll(napi, 0)
          e1000_clean_rx_irq(rx_ring, 0)
            e1000_alloc_rx_buffers()
              ...
                page_pool_register_dma_index()
                  xa_alloc_bh(&pool->dma_mapped, ...)  <-- deadlock

Skipping e1000_clean_rx_irq() when budget =3D=3D 0 avoids touching page_pool
under netpoll.

[ ... ]

> @@ -3783,7 +3485,8 @@ static void e1000e_trigger_lsc(struct e1000_adapter=
 *adapter)
>  void e1000e_up(struct e1000_adapter *adapter)
>  {
>  	/* hardware has been reset, we need to reload some things */
> -	e1000_configure(adapter);
> +	if (e1000_configure(adapter))
> +		e_err("Unable to allocate the Rx buffers\n");
> =20
>  	clear_bit(__E1000_DOWN, &adapter->state);

[Severity: Medium]
If e1000_configure() fails in e1000e_up(), does the interface stay up
with Rx permanently broken?

e1000_configure() now allocates the page_pool, rx_fqes, and xdp_rxq
after enabling hardware Rx.  When e1000_rx_fq_create() fails (for
example on -ENOMEM during e1000_change_mtu() or e1000_set_ringparam()),
e1000e_up() logs the error but still clears __E1000_DOWN, enables NAPI
and IRQs, and callers return 0 to userspace.  Because rx_ring->rx_fqes
remains NULL, e1000_alloc_rx_buffers() returns early on every poll and
nothing ever retries e1000_rx_fq_create(), leaving Rx wedged until an
administrative down/up cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D4
