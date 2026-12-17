Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5983606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 19:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SCNfHQ8H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYyc3VQP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A323B608A8;
	Thu, 17 Dec 2026 19:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U_lYhZZrXcxd; Thu, 17 Dec 2026 19:03:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D18C260ED8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797534220;
	b=BwOdTQuQ/m0I31bcrsvLrSVsqgDbGVffeqYaQHyPnUAcOdW/Z4yKIFqPYPEZ1oOtsNCl
	 W5rAPf4uQBm5+ALu7o9lWPlzwPdpLWyg+veuOjqsZ66+25xLOpmL7VYExeqBXgAxaz/m/
	 SjNlTjN3BT4+Ei09BbKcv4n0+as7Hki2jt3q5bkXenWBoMDDWQ+8skz+WzogH8jkDNiMS
	 Gz599W13uS+2mzFYlNn+aGtQRvDKSOGjspMuRK8qeXkHN5p+Ad7PJRdRkOhdEvSRiT1i1
	 p5d4PVI/f4r989+ZGxvaUCBlDcoslf1GsLB+3iFHM9tQoCmDH+P8/4WJzMnTekHVw4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797534220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ad8pffF2f8l0cqy5G8kjVY3/nlS59dlc5BFuHbcOWNI=;
	b=pMwpT0BgtTP7Tfhhp78/WOZjxS5QatCHxGRKc03l+AUDfympUteDQI4tgdn/EDpj0PtO
	 hmFIO3XeMK/H8Y2G3YgfKai6bH9q/lJAMetpbw/i8OvOHEuRFeRNciI/nPchDzDiOJ2tK
	 Hx6xuS5fJD2eNJ7cOilBbC62Kjj+NtjjgYHTW1OwvFu+aAQWuotwJkz7bT6Zgpqa3LrBN
	 zV/zkqlWwrsc7Jm64O2tZAnap6/Ow9sX2Evh9iKcKpfgOyni1r6TQ5M0uylpJABveqL6O
	 QzqwAZIym7KhGPpGqQ0uTCW4s8147T/f4t308zEfDnnzPDTFWFhTuOuskEj7XZG8HvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797534220;
	bh=ad8pffF2f8l0cqy5G8kjVY3/nlS59dlc5BFuHbcOWNI=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=SCNfHQ8HryeOtW2XkvgKdQGX3+xw23RsY0W4EWTedwmNuLTgpIsnEl1u7ofa2JZPB
	 eLFK4UYJFpXHtvQx6q450IA1HJ0RwLQ9ta1d+K6puHqvjRw/RfNxKnFANStkTHQ9rz
	 mzW2MRvunm8E44tR9xGgLwHfgw4EQVZVc7a4Pw/Pa8n+2hZ/DguVIge4fwB8aTcdnV
	 IJHJIAsHXlHtxSgd0rHwmod+JgUnElF0ZgAEBxMmJnBlR1BbiXxhmoTGufkTAU+B3o
	 8wOmXDXyllZ12PnVcFKoD8PD9IqbXWEUTcHMHu8El37W5r74MONdtU83iQtbd9uDVJ
	 6gdg3hs7KSWJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D18C260ED8;
	Thu, 17 Dec 2026 19:03:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 568CCC6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:03:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 483E88225C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:03:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R_4ye0nZeHWU for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 19:03:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 589738225B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QYyc3VQP
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 589738225B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:03:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81A874039A;
 Thu, 17 Dec 2026 19:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A0A1F000D9;
 Thu, 17 Dec 2026 19:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797534217;
 bh=ad8pffF2f8l0cqy5G8kjVY3/nlS59dlc5BFuHbcOWNI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QYyc3VQPlYNtb1Lb5nRxp1+fil8AfPybb9waURefQS0nZGC0r3TjOd1lpNOb+fhKJ
 FtcQYi9xYa0uaeP/zu2+W9yVo2tak2Q15ytdBUJmT4HR1RaVgtrxLIqPE0tWuX7bbz
 GzY+jLWbpJvOTBV8vrNmiVakgbUv8G+1CHsExA4uYZvn6xNNrWCj/r5Dp8JU7RZrDp
 q6GhBf1bavgQV5D2TV/YZyyZUqznnOHsPhyiwRTXY0lsGvsL9EHUd8nQSFnXSp+D2q
 JNAVW+FLEOXE87JfrLvjITEYQ4ju+oEHRHZSjfxASn4r4pboaVfoJjjzoprgrh1Be8
 fa8hxE6CMpRsQ==
Message-ID: <sashiko-outbox-275979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
To: "Graeme Smecher" <gsmecher@t0.technology>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217184937.29985-2-gsmecher@t0.technology>
References: <20261217184937.29985-2-gsmecher@t0.technology>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 19:03:36 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: uncapped XSK rx_buf_len overflows 7-bit rlan_ctx.dbuf on
  large pages
--

commit 14512a35c49b33dfd80e47afa28184860810eef9
Author: Graeme Smecher <gsmecher@t0.technology>

ice: set the Rx buffer length of AF_XDP rings

This patch sets ring->rx_buf_len from xsk_pool_get_rx_frame_size() in
ice_vsi_cfg_rxq() when an Rx ring is configured with an XSK buffer pool.

> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethe=
rnet/intel/ice/ice_base.c
> index 3c44e112acf96..d4cf021e0fa20 100644
> --- a/drivers/net/ethernet/intel/ice/ice_base.c
> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
> @@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>  		if (ring->xsk_pool) {
>  			u32 frag_size =3D
>  				xsk_pool_get_rx_frag_step(ring->xsk_pool);
> +
> +			ring->rx_buf_len =3D
> +				xsk_pool_get_rx_frame_size(ring->xsk_pool);
>  			err =3D __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>  						 ring->q_index,
>  						 ring->q_vector->napi.napi_id,

[Severity: Medium]
Can this overflow the 7-bit rlan_ctx.dbuf field on kernels with 64KB pages?

xdp_umem_reg() allows chunk sizes up to PAGE_SIZE, so on 64KB-page kernels
xsk_pool_get_rx_frame_size() can return 16384 or more (e.g. 32512 for a
32KB chunk).  ice_setup_rx_ctx() divides ring->rx_buf_len by 128 into u8
rlan_ctx.dbuf, which ice_pack_rxq_ctx() packs into a 7-bit field (max 127).

Values of 16384 or larger trigger a WARN() in __pack() and truncate the
programmed buffer size, and at 32768 the u8 rlan_ctx.dbuf silently wraps
to 0 while rlan_ctx.rxmax stays 9728.

Clamping ring->rx_buf_len to LIBIE_MAX_RX_BUF_LEN, matching
ice_rxq_pp_create(), avoids both the bitfield overflow and exceeding the
hardware single-descriptor limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184937.2998=
5-2-gsmecher@t0.technology?part=3D1
