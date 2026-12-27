Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFBE606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 03:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HsI7bFpf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZzZaWXY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2679140509;
	Sun, 27 Dec 2026 03:26:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WwJVuY9jd1tC; Sun, 27 Dec 2026 03:26:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5F4A040581
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798341986;
	b=cgvjPMFeP5bhIA5KJwTtE4YLU5cxaXhFvylNMSSGdKBluMuxPXnlJpi6he3KeH2cINpw
	 bv7AlSeMHc/BFLZxvujmdbbNbuJJ8e8CKaecM0x7GuIzh+L4PtlQdxe1u26GCwKZ58Rc8
	 w0wE7jfC3HPGGNsxU189LfpQ7E10K29yypPVoOwaDF7rhQfntGGaErVo6FVD8j4MV8D8T
	 SBYQz/eHQh4HNd1Qq7mDkufPqYbwoKkt0j0Ft5iqguhJfMwQST5FIcWP+eCYY/CgON9Y3
	 mNBfHoVsrCG4NcQRG+fi4lE4O44Dkt4aYT85RKiHpvEMPoTqJPRyCAFd/eY20uyC9cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798341986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=S55/CEjrjk1elwft50Oa7gQhoF9XZsQZ+BCbmZRevBM=;
	b=hon/s0rkvIvLZhFlmtEv+yXBg8m8AncQEnLB6sXQD9sFrTQvIY2XzRRpi2WrA829vekK
	 u4H8g0JTKCtU3evGTGTMo/ioePjv5DIioHXBLQNHX8iJ2Y5/iotb+FUmVE6MQJZSv219Q
	 UgXXR8twbc4yvGwNAHE5hYa/ZqYOUcY1x9qzc7nj6Dt6qyjQpxI2UBwf8zyxS6qAwIv7r
	 Avf0aVTUmyemt0rFN8pZaQKQ8PQlk7eg1iRKCvlU2qINDmDAcbjFvNsZjMJLJIuJppuMR
	 0UsV50uLCAJO8YmD6/LxK41Hec0SqFjgCQ2/4RJ3VQc+EmBosw4OsfWoG0zy0KMlpbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZzZaWXY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798341986;
	bh=S55/CEjrjk1elwft50Oa7gQhoF9XZsQZ+BCbmZRevBM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=HsI7bFpfjcG0L0FV8dAvI3f8ycNNSRL6LXRchJgM0wvv+k4gR6iToBvT1tXdI8X9d
	 T/Bm923etN8Tk7F45rIL7k8b2n0ivOqbOWo6/Q86ohnOSV4dWujSwJ4gTaZsobiNQJ
	 GCcHl+mYVSuCgG35uwFgOGRGIcdAXJ1ajlyfK63pTWgT3qPxKu1dmuDsyIWnc8POSq
	 ALXgvmrZOolMvI51DXYlwPQCik7pNevzxIfHwdxJtMNYeset9wKN7iDj+m9VJKKlqh
	 sVMseKkaxcJpjNd6gkqLxogg2F+NUpwwkB7MF7hgs3BdISCBqolQc57Gcet0QHiIci
	 LYID44f2hgusA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F4A040581;
	Sun, 27 Dec 2026 03:26:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 81D1A266
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 03:26:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7375B40581
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 03:26:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DzOuLWnELO7R for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 03:26:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5C97140509
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iZzZaWXY
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5C97140509
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 03:26:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 580F461198;
 Sun, 27 Dec 2026 03:26:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1E9B1F000D9;
 Sun, 27 Dec 2026 03:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798341982;
 bh=S55/CEjrjk1elwft50Oa7gQhoF9XZsQZ+BCbmZRevBM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iZzZaWXYgpY1BMqs/7Uk9axU3dAzjWONnLQ5B0/ToZtjN9Oy+l6YqBoXhMUWBrUaj
 40czR682hwGZX0bklHzF/gEbGsi8H/Q31Ql9+mB8a7KcFWxqAGvHVtSDOmGmyp1YSi
 7mT6PRQQ3XV8U3a4T/eKrI3j9tIjtL7nNKXdUwXRikfeRpH2CmYB5nuE3wI/1NS+vX
 AQA2bbR19UI59535nXS6rmIhet2QwtmvhxlcMpGfqD/qtnYO2b0iRyTABmZInbVo57
 fAVuF/tyG6nIPnjfwHd9BPFoe54eywpXN0qjuyOg7SDvw0/gyCU8hxWSNEjC+1Tlit
 en8ihMaedpvRQ==
Message-ID: <sashiko-outbox-289343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: "Danish Khateeb" <danishkhateeb03@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261226032603.36997-1-danishkhateeb03@gmail.com>
References: <20261226032603.36997-1-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 03:26:21 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] udp: u16 truncation of newlen in __udp_gso_segment() breaks
  >=3D64K GSO length
--

commit 7687f4cd4d18736d740885ca30e39d8925c8d17d
Author: Danish Khateeb <danishkhateeb03@gmail.com>

udp: gso: Fix checksums of tunneled GSO_PARTIAL packets

This commit updates __udp_gso_segment() to compute the UDP pseudo-header
checksum over the full skb length rather than a single segment, and
adjusts mpnic_tx_lso() to match.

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
Can assigning len to u16 newlen silently truncate uh->len on >=3D64K GSO
skbs?

When skb_segment() splits a >64K SKB_GSO_UDP_L4 skb with a frag_list for a
device supporting NETIF_F_GSO_UDP_L4 without NETIF_F_FRAGLIST or
NETIF_F_GSO_PARTIAL, the output GSO skbs have SKB_GSO_PARTIAL clear and
can have len >=3D GRO_LEGACY_MAX_SIZE (65536).

Assigning len to u16 newlen truncates it modulo 65536 before
udp_set_len_short(uh, newlen) is called, which also defeats the
DEBUG_NET_WARN_ON_ONCE() check in udp_set_len_short().

For UDP GSO skbs of 64K or more, uh->len must be 0 so udp_get_len() falls
back to the skb length.  Writing a wrapped non-zero uh->len while
uh->check covers the full 32-bit len causes downstream udp_get_len()
consumers to truncate or drop the packet.

Widening newlen to unsigned int and using udp_set_len(uh, newlen) would
avoid the truncation and encode >=3D64K lengths as 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226032603.3699=
7-1-danishkhateeb03@gmail.com?part=3D1
