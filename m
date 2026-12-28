Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF1C606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 03:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Yk11t+03;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQ/wWKrt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F53C605D1;
	Mon, 28 Dec 2026 03:52:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4i21_r80EBRU; Mon, 28 Dec 2026 03:52:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B72D36062A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798429962;
	b=aUeU9t7BQQLHluW/qMVY7s/kYbI4EjxPZJRey+rEL6Q4oGIMzyqr8Qi/RAWZN5Wmr1L0
	 5j9ffllJ7MHMQXlN93umu9qyqt/Cb0JEBLfwwDn7soOxTtCx7HYZqvPUSWQhijv4IyCbC
	 CZLuqzd+Z4BVk4/eZkvP6N7a6qLNSHGGc1LnEn9AcSmAIf0DGGUYzrqMgqXwIEIgWpDKs
	 O3yV2/+mpf+WBidNYQ9agp5zrtvNrJHR41tMhsi78UvlJZHFauMWgNn7odhM4qLYkAOJs
	 ujJA/98dp4cQfFkHiC9wDuqbiK+ogYJesc+vRxt87I52u8Gg4aJ22o6ZU3kCjEnMSmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798429962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=fdyqxDMSdQT/lpIEWRDz4Et20KHDm+Ju3BDzdJ8BLiU=;
	b=G9oDzn7GQ8jIAACZXANeRnP8jGoUiENq9fYJLxR7lL6OU2h0PHk1RHuslcSlmuVdpSNH
	 S/QPmsKbTT2uMl6Dh3O3MwFcB8hczuF6vOKrcVdUR6p1yI3C7WNCPHQ0p7W6xiMq2hXby
	 18NXH+yn7KpfvvZ1IRsyc48/ssgKZdySmXl469UBcfvZnt0YZH2mCpGrWRhFxERNR1k2R
	 ynzrgqqUBCDvipa9m+JoERqLsXKribV+9Rbq45xHjNHPIx2zrtuzlaOlcWfgvUibP5sjD
	 sy8YoP8PmUsmc8roWUSDcqDjjcXpGDf8MXN5vMwlemXoNvsmlzOHfLHinCPJm+/mWTQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798429962;
	bh=fdyqxDMSdQT/lpIEWRDz4Et20KHDm+Ju3BDzdJ8BLiU=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Yk11t+03D3Xn0yQoLIN9qtGSq6qu9hmHj+TN/uVP8J7GtwBFrj4ThcFcxJB3mNflg
	 VOgfbLH6bvoESweRytqIp7yUVmT4unlXHqS4yXT1OKSPoZl+rQiAz58X9Tj2FVAsPZ
	 y50ZapYA7udTkLev3NQan4qkluGzgjrKsd2HqQSmrzJ5XkTMHR4mzRZzJoHqfHCVn3
	 jbwOAf66oX1hMWrF3YvmACS9Lvd6mgnA8YTv9vky+sDZ1lMCJH2JDnog6bis6PupVN
	 TCfvJPbn7MjboFCk5hzdmF6LGdJGf5NMZq2pGT91MTI/vF71gVCctkQQ+4yYygOk9N
	 TH9U5LsuMoNRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B72D36062A;
	Mon, 28 Dec 2026 03:52:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 67E8E43
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 03:52:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 597468085A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 03:52:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cexbxIr8jghh for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 03:52:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 58D688084B
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iQ/wWKrt
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 58D688084B
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 03:52:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A1A734044C;
 Mon, 28 Dec 2026 03:52:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BAF1F000D9;
 Mon, 28 Dec 2026 03:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798429958;
 bh=fdyqxDMSdQT/lpIEWRDz4Et20KHDm+Ju3BDzdJ8BLiU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iQ/wWKrtRZ706tiMdDlbKb/eTLO83cq9aNRDWv++PQ8hxxg93jEIfbHpg41US3bXC
 Ibl19IkYKRrCCuVTiSdoPpqpMPZz6A5hFiGlDSBUya9nNVpbFb5io7E+UP8nKD7lNN
 Minagp9B0/CdNhBA0mFbsf5U5n62HzflD+mQdhKoUhw8GNgW8OjfVmmS9I4Xa8GzCb
 ucqJKcgp0HAksB4EqmVXX0pKUXvp62mcsz5RAxGD84sfF+N7C35utLH75ILgL828/7
 vuTNqAa6GMZarcZ4qexNrC2M7NM8fZeF/qL/ri1G7SKvxvUs1kWAOsNuB2dgY+w8tl
 Bw5pbt3wAJTcw==
Message-ID: <sashiko-outbox-289962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: "Danish Khateeb" <danishkhateeb03@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261227035219.91079-1-danishkhateeb03@gmail.com>
References: <20261227035219.91079-1-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 03:52:38 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] udp: u16 newlen truncates >=3D64K length in __udp_gso_segment()
--

commit 7272ae0f875c16ea7d1a9577601d93c9709627be
Author: Danish Khateeb <danishkhateeb03@gmail.com>

udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

This commit changes __udp_gso_segment() to compute the UDP checksum over
the full segment length using gso_skb->len instead of uh->len, and
restores full-length uh->len for non-GSO_PARTIAL GSO skbs.  It also
adjusts mpnic_tx_lso() to use the payload length instead of udph->len.

> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95fb1a..efd69bf2836a7 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso=
_skb,
>  	unsigned int sum_truesize =3D 0;
>  	struct sk_buff *segs, *seg;
>  	struct udphdr *uh;
> -	unsigned int mss;
> +	unsigned int mss, len;
>  	bool copy_dtor;
> +	__wsum partial;
>  	__sum16 check;
>  	int ret =3D 0;
>  	u16 newlen;

[ ... ]

> @@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gs=
o_skb,
> =20
>  	/* compute checksum adjustment based on old length versus new */
>  	newlen =3D sizeof(*uh) + mss;
> -	check =3D csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	if (skb_is_gso(segs))
> +		mss *=3D skb_shinfo(segs)->gso_segs;
> +	len =3D sizeof(*uh) + mss;
> +	if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
> +		newlen =3D len;
> +	check =3D ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
> =20
>  	for (;;) {
>  		if (copy_dtor) {
> @@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gs=
o_skb,
>  	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
>  	 * segment may not be full MSS, account for that in the checksum
>  	 */
> -	if (!skb_is_gso(seg))
> -		newlen =3D skb_tail_pointer(seg) - skb_transport_header(seg) + seg->da=
ta_len;
> -	check =3D csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	len =3D skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_l=
en;
> +	if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
> +		newlen =3D len;
> +	check =3D ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
> =20
>  	udp_set_len_short(uh, newlen);
>  	uh->check =3D check;

[Severity: Medium]
Can assigning len to u16 newlen silently truncate uh->len when a
non-SKB_GSO_PARTIAL GSO segment is 64K or larger?

This is reachable in-tree when virtnet_skb_append_frag() builds a >64K
SKB_GSO_UDP_L4 skb with a frag_list and forwards it to a macvlan over a
lower device without NETIF_F_FRAGLIST and with tso_max_size > 65536.
skb_segment() splits it into non-SKB_GSO_PARTIAL GSO skbs over 64K.

Narrowing len to u16 wraps newlen modulo 65536 before udp_set_len_short(),
writing a truncated non-zero uh->len while uh->check covers the 32-bit len
and bypassing DEBUG_NET_WARN_ON_ONCE().  Downstream udp_get_len() readers
such as udp_rcv() then see the wrapped length instead of 0 and drop it.

Widening newlen to unsigned int and calling udp_set_len() instead of
udp_set_len_short() would preserve the >=3D 64K encoding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227035219.9107=
9-1-danishkhateeb03@gmail.com?part=3D1
