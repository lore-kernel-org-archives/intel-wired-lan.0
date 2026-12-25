Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92569606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 10:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=g+1q1fsS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbTfTMhe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 672FE80DF9;
	Fri, 25 Dec 2026 10:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tIhoDgycZJRD; Fri, 25 Dec 2026 10:58:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8F14080DFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798196335;
	b=UspclIwO4nx6NBI5TL0vTZZay7DDLZlaffThYu1y79Xsp0DbG+uyHiwPObI14HV5LTLm
	 3mCU19kAarY5tSKSkJ0BAFxy77bn0PhJx6Ub2FeOY4mhI9uFShluJhTn2QgrbfbjeAoPF
	 LSsw6UKsLkvr9svx4xyUPLf+3opsEH+V0zRJuftlgPg8c5bFRRw/KOl2jEDEZVMiizdR9
	 MeLlzwJrumtaH6Qndbn/Uv+jPGkdry/aMYHn8LuAzYrmHXmEcECyl7J7e61Mbgx8TnXMc
	 kiqsRBOPeDgtIqKga6vg8QFPkKOKEP4EzbSYUQniMJlSCL8Qt7RGzZktTuykGONMHxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798196335;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=l0HanrfUoSLpUq6T2+ZvXzkqcnX8s7LfEzIFh2l5Hww=;
	b=OEcHRPT6SJ+mX+omNow+aHwNi9PoFK5VSY9h0LlJK/8cY5/zJaMPyIbrwFvXr5VNRrOX
	 o9i8/GOI5FsmcgUqpo/QWPlcLPTVxCq4LZCfEYFmqmdYDj8lQIXl3gLBWM2it29PFs1MJ
	 cRU6uC4gEun5XumVgaT/OtaK8B+uoi1cRfxbASwRbANJ1dCF0d5qpgd0LXJquDahwV4P0
	 KJHWw7FmdFmSRT6ukCuZexh9XDM5/pT7WklGXAA74mFtOzxYuKYjRPfGPTfaN1oD8NKXY
	 0JGXg6pU287gFKjkSLYyLdHmXz5XerXDuNon8oYWaI/Fg5kFG/cFioHmojkmhsWpiTA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798196335;
	bh=l0HanrfUoSLpUq6T2+ZvXzkqcnX8s7LfEzIFh2l5Hww=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=g+1q1fsSuFXIC9dV54sr96lWINk+kYwTrbgfRIYk6W5DgzBg+cr9ZRtmJGt3nWi4h
	 LC/61ILUE7YXrNJwPuMOigHIn5TQvSm6HNQFCXko4nl8VTHVqKYc2S9VI8Os9kGTMQ
	 bUkj5BRceTWt2i3vaoUS4kXwOKzBBIbg6LX/MIrEq7aJhBzfYtpRhgQ6FGepEtWm7O
	 t6XpkSFqTkcwisYc9OxNGbcaATOyEbadjId97GA6w2wQcCM7KU2HZoyasPDZHqixMm
	 6s79ww3zaJg3mpIbl2qUgTyjLrbs3+OAP0kGt0dGSVGO/muL+/8d4VrEOQiebS5HmU
	 XCQhoJNgCYSKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F14080DFA;
	Fri, 25 Dec 2026 10:58:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 643B7330
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 10:58:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 561D96064A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 10:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id we6GjKhLOQp9 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 10:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 44A7660644
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=VbTfTMhe
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 44A7660644
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 10:58:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4353341338;
 Fri, 25 Dec 2026 10:58:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 112FA1F000D9;
 Fri, 25 Dec 2026 10:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798196332;
 bh=l0HanrfUoSLpUq6T2+ZvXzkqcnX8s7LfEzIFh2l5Hww=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VbTfTMheGDdxPR+dDyc83obIs3Kxa3h5i7TEl86B419ZPjJxlFqyvnhlj2dXxDSlN
 KeNzpQYYuxKbDmZtSAgKkKUTh2wtYC6Pf5VyHDy8o/sgivBaVy4N/JlMR3RmsXqF9K
 iZaBFhU9RTC8n9BEF3URhz2BvGTP7dx25/kETGpNLrfDo80lA8hx2ISS2OGam63oAX
 +6rvm9ig+YYtNoVebms1koOzhk13I+9nNoxYOAObDmWb3PlvDgotVV5h/UR4YqJy/o
 v2g8NAyRdXxTZURiGiYgEOGKoLo7Vee/s9x8xOs93ntbpWCjp4eC5RUFKk6OPT9GLd
 fzjIjozelKARg==
Message-ID: <sashiko-outbox-288173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: "Danish Khateeb" <danishkhateeb03@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261224105826.501365-1-danishkhateeb03@gmail.com>
References: <20261224105826.501365-1-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 10:58:51 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] udp: gso: __udp_gso_segment() sets single-seg uh->len on
  non-partial GSO
- [Medium] udp: gso: 16-bit truncation in __udp_gso_segment() corrupts
  >64KB csums
--

commit 9176d504b0057112807433eebbd03e17780bfe38
Author: Danish Khateeb <danishkhateeb03@gmail.com>

udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

This commit updates __udp_gso_segment() so that the UDP checksum of a
GSO_PARTIAL skb covers the entire skb while uh->len stays at one segment,
and adjusts mpnic_tx_lso() to match.

> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95fb1a..5823a8f768f81 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gs=
o_skb,
>  	unsigned int mss;
>  	bool copy_dtor;
>  	__sum16 check;
> +	__be16 oldlen;
>  	int ret =3D 0;
>  	u16 newlen;
> +	u16 len;
> =20
>  	mss =3D skb_shinfo(gso_skb)->gso_size;
>  	if (gso_skb->len <=3D sizeof(*uh) + mss)
> @@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gs=
o_skb,
>  						  ip_hdr(gso_skb)->daddr, 0);
>  	}
> =20
> +	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
> +	 * checksum covers the whole skb.
> +	 */
> +	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
> +		oldlen =3D htons(gso_skb->len);
> +	else
> +		oldlen =3D udp_hdr(gso_skb)->len;
> +
>  	skb_pull(gso_skb, sizeof(*uh));
> =20
>  	/* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gs=
o_skb,
> =20
>  	/* compute checksum adjustment based on old length versus new */
>  	newlen =3D sizeof(*uh) + mss;
> -	check =3D csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	if (skb_is_gso(segs))
> +		mss *=3D skb_shinfo(segs)->gso_segs;
> +	check =3D csum16_add(csum16_sub(uh->check, oldlen),
> +			   htons(sizeof(*uh) + mss));

[Severity: Medium]
Can __udp_gso_segment() leave uh->len at a single segment on a
non-GSO_PARTIAL GSO skb while uh->check covers the whole skb?

When a UDP GRO skb overflows MAX_SKB_FRAGS onto frag_list without
SKB_GSO_FRAGLIST and is segmented for a device without NETIF_F_FRAGLIST
or NETIF_F_GSO_PARTIAL (such as virtio_net), skb_segment() returns GSO
skbs with SKB_GSO_PARTIAL clear.

Because __udp_gso_segment() checks only skb_is_gso() here and in the
trailing segment below, uh->len stays at one segment while uh->check
covers the full length, unlike inet_gso_segment() and ipv6_gso_segment().

If such an skb is re-segmented in __udp_gso_segment(), the SKB_GSO_PARTIAL
check picks udp_hdr(gso_skb)->len for oldlen instead of gso_skb->len,
corrupting every output segment checksum.  Only keeping uh->len at one
segment when SKB_GSO_PARTIAL is also set would keep them consistent.

> @@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gs=
o_skb,
>  	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
>  	 * segment may not be full MSS, account for that in the checksum
>  	 */
> +	len =3D skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_l=
en;
>  	if (!skb_is_gso(seg))
> -		newlen =3D skb_tail_pointer(seg) - skb_transport_header(seg) + seg->da=
ta_len;
> -	check =3D csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +		newlen =3D len;
> +	check =3D csum16_add(csum16_sub(uh->check, oldlen), htons(len));
> =20
>  	udp_set_len_short(uh, newlen);
>  	uh->check =3D check;

[Severity: Medium]
Does 16-bit truncation of the segment length corrupt checksums on UDP
GSO_PARTIAL packets larger than 64 KB?

With BIG TCP on a NIC that puts NETIF_F_GSO_UDP_L4 in gso_partial_features
(such as mlx5), __virtio_net_hdr_to_skb() accepts SKB_GSO_UDP_L4 packets
up to gso_size * UDP_MAX_SEGMENTS, which can exceed 65535 bytes.

Assigning the trailing length to u16 len, passing sizeof(*uh) + mss (after
scaling by gso_segs) to htons(), and setting oldlen =3D htons(gso_skb->len)
all drop the upper 16-bit carry from the ones-complement checksum, causing
those packets to be dropped.

Folding 32-bit lengths with htonl() and csum_add()/csum_fold(), as
tcp_gso_segment() and __skb_udp_tunnel_segment() do, would avoid the
truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224105826.5013=
65-1-danishkhateeb03@gmail.com?part=3D1
