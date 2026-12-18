Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691E1606A337
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VUTh23q/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjQMmcdM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B5CE606C4;
	Fri, 18 Dec 2026 18:44:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lhb11_yxOy-x; Fri, 18 Dec 2026 18:44:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0E27606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797619497;
	b=KX5hHAyUwiP3GnJ2xw6b7DTL9pOpXttv1zThhQ2ROpqP37q5IqvBLkMCXXp+MGRS+9bc
	 N206uQc9PSle2Wb7JQ3coA8lK7uFDls6SCYPk1zMrWWFHBXhkvVh8RwdV9fBHevXPVu0b
	 6OhOz4avG/0LbTLdGzB2bEi+SV/JrpJH/M7YSAoEg3yXZsZieajYq/7iFahQ/3RWxO9fz
	 CBPmb4pRSj5LTezP5wWn5UDghKxT92slplE4BIhQbaQdAomGo7YOOAqagyi+On0jFTgm7
	 fATy9/3BCOCxrmXSdSvv7euSl/I5+bPNIKJz3r9cOphFc2E7ciQeKoknpimeF6W2xsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=EvUExG37ijPtrCYQ77oUPUlEt+mkiQzk194WeeE7WSM=;
	b=mIDIQHV4gqh5OXDI2WDR6dV/JSlN+PTZZyEcYpgvjTsjph4w6HKHBi/FQf4Nga+OEdK4
	 8rJ3KNJvBiaKH1DfAMi7FeRkK4oBtwYa9Rn1NTpy7Hz++Wiu266yaBNWYnxCdiO8SzYTx
	 gShnutFwFM2rZtPAI9IBWOS94JS01eM8BEGXNGHrZSl+mbwG+Go609n07Tpw5gdVeVDhh
	 oxSFkcp9yz/AbTuv5vhPYUq3lxO6BBTWGkbixViAAtT7nIftGQOTZB9ezysbPgL56QIfP
	 rmkHM7fm+wOpKepedrtvQpb1srYT+LY+2ijFEsayGsE4hbLrCpgpJ3HBDUvgAR4G2NQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797619497;
	bh=EvUExG37ijPtrCYQ77oUPUlEt+mkiQzk194WeeE7WSM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=VUTh23q/G+SOgFaJsk17+gaMGeCGjgwoC8I3mi2lVUksCsHN/bBtKIBJUwSGdAcvU
	 32Vf7j8TUGK3JfCBmRFBNXDpTB+L8MrY+0wjCLT3lBpzZbd0iRJQYzY8TJoaFxZUkK
	 cfeQq6gQY2N/itA4wC2SKHtyOerfgh95Abvc3To1aonE4kS3ZrQVDIMJPD+s8qCvMY
	 cxZ+1mFURguTlHJBXIXRPl2rv+FZddhxgxdbTjapfji+JaMklgDT+rB7Y8OyoNjMPF
	 J49QWDPU9YTdXBrmU+GdHJZiZWewEyVTYpm89ZmWQGgn2qQFhFWyyLK2cGCwQNNcfC
	 e6j5aeTUw2k8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0E27606BF;
	Fri, 18 Dec 2026 18:44:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 28D5E9DF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 18:44:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0F0BC40124
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 18:44:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x3pB8HCkzmlJ for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 18:44:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F1B0D40097
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RjQMmcdM
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F1B0D40097
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 18:44:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B76761F6C;
 Fri, 18 Dec 2026 18:44:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF171F000D9;
 Fri, 18 Dec 2026 18:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619492;
 bh=EvUExG37ijPtrCYQ77oUPUlEt+mkiQzk194WeeE7WSM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RjQMmcdMPM/8+BUcIL2b6nQIyLu0s4CaEXM7ZhKMhsiqFdi9O5h4615xt8rCKRSJU
 0+wDmPYW76/FfqEoIIkLWPBrqsyMi3/BfCePZr1FlF1J34m6k9pdqKgV8xhltAAyEj
 U9xo5a69PA9JyllghbkKmXgNqWeIUU2dsNxjwV9vk7zddsv/XgGntzrGi/lzHuEDRY
 /Horx1/s7pOx65OyaJhzRh+QkLyfvZ13hh4q1oHQXol94vdYOr57IKlVigv/g6Gs5l
 4B/5xj8ycikkTaF3Hli/8uQWuAAovvsHOFGsIlNjIeUnZNUqREYnVKtLn7k9tdSGvo
 xv+y04iaU13Vg==
Message-ID: <sashiko-outbox-278435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 9/9] ixgbe: fix cleanup of multi-buffer XDP
 frames on AF_XDP Tx rings
To: "Graeme Smecher" <gsmecher@t0.technology>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261217184316.28888-20-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
 <20261217184316.28888-20-gsmecher@t0.technology>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:44:52 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ixgbe: missing next_to_watch ordering and clear in
  ixgbe_clean_xdp_tx_irq()
--

commit 82ae45e769f520dcc97224be5b31225bf61d4f1d
Author: Graeme Smecher <gsmecher@t0.technology>

ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

This commit updates AF_XDP Tx ring cleanup to wait for the last descriptor =
of
a multi-buffer XDP frame and unmap all of its fragments before returning the
frame.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/e=
thernet/intel/ixgbe/ixgbe_xsk.c
> index 37ca74862331d..ac46a71f4105d 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> @@ -446,14 +446,34 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ri=
ng, unsigned int budget)
>  	return !!budget && work_done;
>  }
> =20
> -static void ixgbe_clean_xdp_tx_buffer(struct ixgbe_ring *tx_ring,
> -				      struct ixgbe_tx_buffer *tx_bi)
> +/* Unmap and free the XDP frame that starts at ntc. Returns the index of=
 the
> + * descriptor after the frame.
> + */
> +static u16 ixgbe_clean_xdp_tx_frame(struct ixgbe_ring *tx_ring, u16 ntc)
>  {
> -	xdp_return_frame(tx_bi->xdpf);
> -	dma_unmap_single(tx_ring->dev,
> -			 dma_unmap_addr(tx_bi, dma),
> -			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
> -	dma_unmap_len_set(tx_bi, len, 0);
> +	struct ixgbe_tx_buffer *tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +	union ixgbe_adv_tx_desc *eop_desc =3D tx_bi->next_to_watch;
> +	struct xdp_frame *xdpf =3D tx_bi->xdpf;
> +	union ixgbe_adv_tx_desc *tx_desc;
> +
> +	tx_bi->xdpf =3D NULL;
> +
> +	do {
> +		tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +		tx_desc =3D IXGBE_TX_DESC(tx_ring, ntc);
> +
> +		dma_unmap_single(tx_ring->dev,
> +				 dma_unmap_addr(tx_bi, dma),
> +				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
> +		dma_unmap_len_set(tx_bi, len, 0);
> +
> +		if (++ntc =3D=3D tx_ring->count)
> +			ntc =3D 0;
> +	} while (tx_desc !=3D eop_desc);
> +
> +	xdp_return_frame(xdpf);
> +
> +	return ntc;
>  }
> =20
>  bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
> @@ -462,38 +482,32 @@ bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *=
q_vector,
>  	u16 ntc =3D tx_ring->next_to_clean, ntu =3D tx_ring->next_to_use;
>  	unsigned int total_packets =3D 0, total_bytes =3D 0;
>  	struct xsk_buff_pool *pool =3D tx_ring->xsk_pool;
> -	union ixgbe_adv_tx_desc *tx_desc;
> +	union ixgbe_adv_tx_desc *eop_desc;
>  	struct ixgbe_tx_buffer *tx_bi;
>  	u32 xsk_frames =3D 0;
> =20
> -	tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> -	tx_desc =3D IXGBE_TX_DESC(tx_ring, ntc);
> -
>  	while (ntc !=3D ntu) {
> -		if (!(tx_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
> +		tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +
> +		/* Only the last descriptor of an XDP frame has the RS bit */
> +		eop_desc =3D tx_bi->xdpf ? tx_bi->next_to_watch :
> +					 IXGBE_TX_DESC(tx_ring, ntc);
> +		if (!(eop_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
>  			break;
> =20
>  		total_bytes +=3D tx_bi->bytecount;
>  		total_packets +=3D tx_bi->gso_segs;
> =20
> -		if (tx_bi->xdpf)
> -			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
> -		else
> +		if (tx_bi->xdpf) {
> +			ntc =3D ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
> +		} else {
>  			xsk_frames++;
> -
> -		tx_bi->xdpf =3D NULL;
> -
> -		tx_bi++;
> -		tx_desc++;
> -		ntc++;
> -		if (unlikely(ntc =3D=3D tx_ring->count)) {
> -			ntc =3D 0;
> -			tx_bi =3D tx_ring->tx_buffer_info;
> -			tx_desc =3D IXGBE_TX_DESC(tx_ring, 0);
> +			if (unlikely(++ntc =3D=3D tx_ring->count))
> +				ntc =3D 0;
>  		}

[Severity: High]
Can ixgbe_clean_xdp_tx_irq() dereference a NULL or stale tx_bi->next_to_wat=
ch
when XDP transmit and NAPI poll run on different CPUs?

ixgbe_clean_xdp_tx_irq() never takes tx_ring->tx_lock, and
ixgbe_xmit_xdp_ring() puts smp_wmb() before both tx_head->next_to_watch and
ring->next_to_use with nothing ordering them.  With a plain load of
tx_ring->next_to_use here, CPU1 can see next_to_use and xdpf first:

CPU0 (ixgbe_xdp_xmit)             CPU1 (ixgbe_poll)
ixgbe_xmit_xdp_ring()
  tx_head->xdpf =3D xdpf
  smp_wmb()
  /* stores reordered */
  ring->next_to_use =3D index
                                  ixgbe_clean_xdp_tx_irq()
                                    ntu =3D tx_ring->next_to_use
                                    eop_desc =3D tx_bi->next_to_watch
                                    eop_desc->wb.status  <-- NULL deref
  tx_head->next_to_watch =3D tx_desc

On a freshly initialized slot, eop_desc is NULL and dereferencing
eop_desc->wb.status oopses immediately.

On a reused slot, ixgbe_clean_xdp_tx_frame() never clears
tx_bi->next_to_watch.  A stale pointer whose DD bit is still set triggers
premature DMA unmap and xdp_return_frame() while hardware still owns the
buffers, and advances ntc past ntu so the cleanup loop wraps the ring.

ixgbe_clean_xdp_tx_irq() also reads tx_bi->xdpf twice without READ_ONCE(),
and ixgbe_clean_xdp_tx_frame() reloads tx_bi->next_to_watch instead of
reusing eop_desc.

Pairing smp_store_release(&ring->next_to_use, index) in ixgbe_xmit_xdp_ring=
()
with smp_load_acquire(&tx_ring->next_to_use) in ixgbe_clean_xdp_tx_irq(),
passing the loaded eop_desc to ixgbe_clean_xdp_tx_frame(), and clearing
tx_bi->next_to_watch to NULL there should prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184316.2888=
8-11-gsmecher@t0.technology?part=3D9
