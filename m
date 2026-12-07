Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAA4606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yUaZoU2c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwvSUGwV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E745A40508;
	Mon,  7 Dec 2026 10:24:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6j-JgiPkmzjy; Mon,  7 Dec 2026 10:24:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 571A04050E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796639054;
	b=LPgbNVvIuLxl49n554SaL9OAjIUiXK71ni0QTcItuHHHuuBAb5F4oOOxNH0PLZCmqq4m
	 aJyGbdcc2g8Qoefhi5W0yk/QEzD9e/X1gewXC9K/E3CTB4YWE2LYMwjsD1IV91vitptNX
	 /yVjWx+wf9vsM3qUyIkp2J/CVpOeRRIJZBqeAM2kKKjfzUAwB8aWszOgV4qzFe5zN/+mc
	 uEHMtuPElEPVFwTfTGOYe+uhDxqzhDjSt9p2jBxpdqg0l4c6qz6WXA82bUbi1s9FV/yBF
	 9dwrxSgidi9OErNM68yHXEO754eJeZt3mSzFcFgLw3aanLeOA1gJx2VliRjiRQshcSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796639054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g+Pb/3QpU1Qz1mjBVqNYPQWw+4QVog2uErACnSvTabo=;
	b=dgxOC9ECRQcTYmyKAKINt9xD6fNhUzjRbaOpO0hPD4SYtaZVWLkY+uysS2Na0GY0mG1g
	 MxXhhVhBiGvMu9afJ05jqoj4FHMGQJuvVqGWPyQUebD7HLW165f6va4oGNWkjsUWpbh5w
	 1KJ2T1xnmS5TsdwwN/Y1/5RUxcpF6XBcw5eMXuRgfDSuBGIh+ORHQF6UahgPgXh0DKHjx
	 Cwi+VHF2oHLiu0f3k16A1IABFtyh72VItTLenva0e80JGcM2cwSMWDAZ/l5rZVhnEpzbL
	 EVEyDlLvitt8+jBnUAf26C+jvF5q9ILAW6BNqUvB7QLR9htbEYERcS25+cG088WFMaw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796639054;
	bh=g+Pb/3QpU1Qz1mjBVqNYPQWw+4QVog2uErACnSvTabo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yUaZoU2cVYdmjonJbuNKaWZUUssoSPffiioh5wna6yfAgYjyyN/DmFvbRWv4G2d/c
	 cktjJhiONN7gqoIk/IhtZ0Pl5bYiJYu8A9mC0HwD5Ekx64QWEeluaVQ14hnOmxr1NR
	 lub+q2gkHVIVjcfhWRjvMcwRULD2nZoA77r/lyp7gKQbDGNGGRbllE+vXO/1pnh//U
	 MD48Zbs5E+EPoE3vwxNQkI62eneUpo/VV5cojjEcQNtKeYjmigYBdV9gp0bAmeNcsU
	 s4Jmm0+xompZ5Id4KHOtj8jhAkRCYtLH3g8igsV+abZtnQ1oGuNFT2MfIIHw+i/9Os
	 tf6KmnUyYivjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 571A04050E;
	Mon,  7 Dec 2026 10:24:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F93D25C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:24:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4CCE280C0D
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:24:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NbPuU2wKZTG3 for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 10:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8693F80C76
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nwvSUGwV
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8693F80C76
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:24:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 88394405F9
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:24:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C9C1F0093B;
 Mon,  7 Dec 2026 10:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796639051;
 bh=g+Pb/3QpU1Qz1mjBVqNYPQWw+4QVog2uErACnSvTabo=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=nwvSUGwV4bqF8JTa+gQVluLx7VwD+NtRhEBM/6x97AkulEKGohG4v0bEmMA/xTc48
 1VNnL1aYQh6MADsiyZ4TsoRcYbogVP0JsxmJU3IYyiGGGzCEQ1t1E9cOPRkksEqTjP
 SNA97JLHXin+/WKxJUpphggAgtj2l+elvmPZWUxrjy0cOel2q4AtNcmP8+Q3HDcK+1
 h2x+tQZAoHb4K1ffYH9xpCS3908rNEFfjs+1wAZJytLd5vjys3PRHWFasRuMI91DO6
 fwj/y4RXEpgKuZRj1rnSCYYzN3jAriBWBAJX3iXYaPkbZuHw55Qh5jzar1ELPHZ/TW
 HEGfR8/M/zlpg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v4 5/5] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <sashiko-outbox-251624@kernel.org>
References: <20261204142030.626820-1-bjorn@kernel.org>
 <20261204142030.626820-6-bjorn@kernel.org>
 <sashiko-outbox-251624@kernel.org>
Date: Mon, 07 Dec 2026 11:24:08 +0100
Message-ID: <87cxrdz8vr.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] xsk: order-1 kmalloc demotion on 4K multi-buffer XDP_PASS skb
>   heads
> --
>
> commit 97c565848cf50ed7cfbc3a8831daad9dd6b074f8
> Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>
> xsk: Keep the shared info of zero-copy buffers in kernel memory
>
> This commit moves the skb_shared_info of zero-copy XSK buffers from UMEM
> tailroom into struct xsk_buff_pool and drops the tailroom reservation
> from zero-copy multi-buffer Rx frame sizes.
>
>> diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
>> index a40ad3f90f13c..ec74bf3ffa510 100644
>> --- a/include/net/xdp_sock_drv.h
>> +++ b/include/net/xdp_sock_drv.h
>
> [ ... ]
>
>> @@ -58,18 +53,7 @@ static inline u32 __xsk_pool_get_rx_frame_size(struct=
 xsk_buff_pool *pool)
>>=20=20
>>  static inline u32 xsk_pool_get_rx_frame_size(struct xsk_buff_pool *pool)
>>  {
>> -	u32 frame_size =3D  __xsk_pool_get_rx_frame_size(pool);
>> -	struct xdp_umem *umem =3D pool->umem;
>> -	bool mbuf;
>> -
>> -	/* Reserve tailroom only for zero-copy pools that opted into
>> -	 * multi-buffer. The reserved area is used for skb_shared_info,
>> -	 * matching the XDP core's xdp_data_hard_end() layout.
>> -	 */
>> -	mbuf =3D pool->dev && (umem->flags & XDP_UMEM_SG_FLAG);
>> -	frame_size -=3D xsk_pool_get_tailroom(mbuf);
>> -
>> -	return ALIGN_DOWN(frame_size, 128);
>> +	return ALIGN_DOWN(__xsk_pool_get_rx_frame_size(pool), 128);
>>  }
>
> [Severity: Medium]
> Does removing the tailroom subtraction demote 4 KiB-chunk multi-buffer
> XDP_PASS skb heads to order-1 kmalloc-8k allocations?
>
> With a 4096-byte UMEM chunk and zero headroom, xsk_pool_get_rx_frame_size=
()
> now returns 3840 bytes instead of 3456.  On idpf (libeth_xskfq_create()),
> a multi-buffer XDP_PASS head passes 256 + 3840 =3D 4096 bytes to
> xdp_build_skb_from_zc() -> xdp_zc_alloc_head().
>
> Because SKB_HEAD_ALIGN(4096) is 4416 > PAGE_SIZE (previously 4032),
> xdp_zc_alloc_head() bypasses system_page_pool and falls back to
> __netdev_alloc_skb() -> kmalloc-8k.  i40e_construct_skb_zc() hits the same
> order-1 fallback in napi_alloc_skb() once totalsize reaches 3840.
>
> This doubles skb head memory and truesize from 4 KiB to 8 KiB on every
> multi-buffer XDP_PASS packet, loses per-CPU page recycling, and risks
> GFP_ATOMIC order-1 allocation failures under memory fragmentation.

Yes, and that's on purpose. Single-buffer pools already work like this.
Keeping the tailroom costs 384 bytes of receive space in every buffer of
a multi-buffer pool, and with 2K chunks a 1514 byte frame then needs two
buffers instead of one. XDP_PASS is a slow path, and few AF_XDP users
pass large frames to the stack, so I'd rather keep the receive space.


Bj=C3=B6rn
