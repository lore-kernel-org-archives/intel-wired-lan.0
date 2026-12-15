Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F566606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bRFx/Joq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOzFr9U9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D73B540E89;
	Tue, 15 Dec 2026 23:00:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zwTY4fcVY0Bh; Tue, 15 Dec 2026 23:00:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 040A540E8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797375626;
	b=d/Gg1mXKoPXgpNHoRPZRhNi1moqfUK1CUzxtCpSn+zD9mOM0VzTboMEIsup+1aXHBXPx
	 OFg8Kx/If8TT8o6umyw06FSEke956pd3nkTFM60i7xMxlH5C9xlFHcoaI0738Ecs2Qzyx
	 XwqxFiRjoGyJ8tcp86y/Z+kBrCbTe6NHHwkliirJpMGk2cgnW13sL0o3jyopTRCAYFsNF
	 Iw1wO8mQWyzU2OND2yl3yeEG2aEaApRUH59Ble46Xi5Yh3mpi9SgQiP0bpQEAdpElxABx
	 0+pCVEb9RwfI+XAMo4FrB2mMue5wjCC8vkF/C1cxR+2UGuY0Bt+Iy4RU10MTBhmZgcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797375626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=i34c2Y7S2VuB5Tyu5RgxXGHIRQtEG9+bezFRG3QwCZI=;
	b=oE57mxGbWOtA5LWT7/6In39LtSvWoLfn7noIAI8x+BP8Cw6PP3dmKGRng54h4lpuKyb5
	 +vBRLqSrkEeqIWYKucZ49WDBhkpnaHz0DC6LzE88hSILUeIPWXk0oNqUB21x0ENWPKjma
	 XNgcUgNLumaXPLEtmZRflqNXBI2Ian8nyyNrDteh+Je62/YRagFSh061Z55ymbZdWSznz
	 nLxRIcUTZ/ipcTqNvC+FCj2AmdSHcjQv6UN23RYS6K0HGxFv9whlS0OqdnevAlgcw6ISk
	 VRGiaTE3OFHoLrSGGMjNdJ0gq6LZ4g9RSrIClDrP9A6zgIjYPCIDtzuQwwi4A+686UQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOzFr9U9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797375626;
	bh=i34c2Y7S2VuB5Tyu5RgxXGHIRQtEG9+bezFRG3QwCZI=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=bRFx/JoqscgGqwe5l+ri3oenqZ4DF7zW8/HdIKxV6RGeXEBHcnu+kFeuKOpLTnF00
	 pWm3QgGvbchxExWSKj0sSqjKUNDfxI0HBNRTpCvOSL9XMSmt173XHLcUVQs+HsWwve
	 Azi0EqjMP4i5coCNl/mDFpUZClW/vAnceKrNVBGlbZ3VD2SPxqXkoMM/F5QXYvPOQB
	 Cb8Jn6hCt981O5IBUoZSpTKx7/eTE/pgLwiDEibAAjK/RhOlCZ/611BZDfHjowf8vK
	 2P54mQKx1flO/PfeZUcDkmF4jQCMHDHrtKxLB3VepaK0asJTJhrc/c0YI36oumK2ZK
	 UyD8Toz7sWhaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 040A540E8F;
	Tue, 15 Dec 2026 23:00:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 08092105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:00:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED49440E8F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:00:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 08K3iZGv1U5T for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 23:00:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DEC6D40E89
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HOzFr9U9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DEC6D40E89
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:00:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A75B861151;
 Tue, 15 Dec 2026 23:00:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FCCE1F00936;
 Tue, 15 Dec 2026 23:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797375620;
 bh=i34c2Y7S2VuB5Tyu5RgxXGHIRQtEG9+bezFRG3QwCZI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HOzFr9U9CcmjIM71xmIG2eiZpAmHflftoh7hgr8Eg+ETM7JtKPOO2BS4R9kJu8Q0k
 XLW0EGOA+bN7d6bpnFT9hCcHVHTlSXwirk+taOMsNcR4D6SkdBDsDdkokhccZBdUkH
 +/C7ZXE7Ez4PR/jSECcswajVOdjsX4xnayJ4/+FcGpJUnfgU6l7/7IT7EkdF9zeN/W
 HOF+BZiU50I1wSIqzJA6ydmQJIC9Ykjyvxrk/2GxK77zuXYtoMihcdk8gZO84pj1QD
 KePmhSy1n/qiDDRL4k2chbM9fyXLiQ8GOXDOi2KmIrRcUkw1akQdmiTZJtCbZG/LN3
 KNMNpkmTe2JYA==
Message-ID: <sashiko-outbox-271558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] xdp: make room for skb_shared_info in
 xdp_build_skb_from_zc()
To: "Aaron Ahmed" <aarnahmd@amazon.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261214225959.31720-1-aarnahmd@amazon.com>
References: <20261214225959.31720-1-aarnahmd@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:00:19 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xdp: xdp_build_skb_from_zc() drops valid frames over
  PAGE_SIZE
- [Medium] xdp: xdp_build_skb_from_zc() demotes 1500B frames to
  full-page allocs
--

commit b5a59419eb7aa043480741442c645071da138ae1
Author: Aaron Ahmed <aarnahmd@amazon.com>

xdp: make room for skb_shared_info in xdp_build_skb_from_zc()

This commit expands the buffer size allocated in xdp_build_skb_from_zc()
to ensure the headroom, copied packet data, and struct skb_shared_info
all fit, returning NULL if the resulting size exceeds PAGE_SIZE.

> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd6493..dc421a61db3a0 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -740,15 +740,22 @@ struct sk_buff *xdp_build_skb_from_zc(struct xdp_bu=
ff *xdp)
>  {
>  	const struct xdp_rxq_info *rxq =3D xdp->rxq;
>  	u32 len =3D xdp->data_end - xdp->data_meta;
> -	u32 truesize =3D xdp->frame_sz;
>  	struct sk_buff *skb =3D NULL;
>  	struct page_pool *pp;
> +	u32 truesize;
>  	int metalen;
>  	void *data;
> =20
>  	if (!IS_ENABLED(CONFIG_PAGE_POOL))
>  		return NULL;
> =20
> +	/* frame_sz leaves no room for skb_shared_info, make sure it fits */
> +	truesize =3D max_t(u32, xdp->frame_sz,
> +			 SKB_HEAD_ALIGN(xdp->data_meta - xdp->data_hard_start +
> +					LARGEST_ALIGN(len)));

[Severity: Medium]
Does preserving the full XDP headroom here force standard 1500-byte MTU
frames into full-page allocations?

With 256 bytes of XDP_PACKET_HEADROOM and a 1514-byte Ethernet frame,
truesize becomes 2112 bytes, exceeding PAGE_SIZE / 2.  Because
system_page_pool uses order-0 pages, page_pool_alloc_netmem() promotes
the allocation to a full 4096-byte page instead of two buffers per page.

That halves the pool's effective packet capacity and nearly doubles
skb->truesize for socket receive accounting.  Since the bytes before
xdp->data_meta are never copied, reserving NET_SKB_PAD instead of the
full XDP headroom keeps MTU 1500 frames at 1920 bytes.

> +	if (unlikely(truesize > PAGE_SIZE))
> +		return NULL;

[Severity: Medium]
Will this drop valid AF_XDP zero-copy frames when using 4096-byte UMEM
chunks?

Single-buffer zero-copy pools reserve no tailroom, allowing frames up
to 3840 bytes in a 4096-byte chunk via xsk_pool_get_rx_frame_size().
With 256 bytes of headroom and 320 bytes of skb_shared_info, any frame
over 3520 bytes exceeds PAGE_SIZE and is dropped by the caller.

Falling back to __alloc_skb() when the required buffer exceeds
PAGE_SIZE, as napi_alloc_skb() does, would avoid dropping these frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214225959.3172=
0-1-aarnahmd@amazon.com?part=3D1
