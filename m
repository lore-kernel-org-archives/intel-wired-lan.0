Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F54B606A336
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rRj8YxdS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRYCFlT/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1A506404FF;
	Wed,  9 Dec 2026 12:11:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ye5Xw-Vof0Te; Wed,  9 Dec 2026 12:11:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC7B8404F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796818283;
	b=VNGJreiSqYQrDG+jLvhCiUxJWsgO23QgDU/9ZDSkFSpx+qhkSryHmuXT+5kpcIE03hf3
	 SmljZzna+qJ/o/+Oyjr5dkCxuUkE/wqA6+DjlYZ5goIAzcrhVgcEO4geEHk42EOmUacj4
	 oxe/hC0trCCb78oouYqZYSzcqdL1+h1virrHwWqyl71ALnNpIzgEGUUKGQizcYPsFCCHY
	 Yq8ymQ+Ip8aYuW9FaAxmBUSBrdKp8e/65piq7FDRIe6QQooQDyTZYwhrhcyKNgfbwpeVE
	 iS6zp/Ouknoyd13+SHSFZefRJOmH5GI71EtjJZQkzPiN4F+S4yk9H3mXAJgAVEX77UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818283;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ouyndOl4EgQVQnx2AjltwpwUpkMpACnMndYfg9bhey8=;
	b=TzS1vF66foZkrLkBa9HOOHU9JVq66mUcb+KQlsboLk4oF8Nvbo1GgTj+0uh8JTmiECXa
	 fZnECqw/YYJ46Wy1G7EvOmHiknR5p//i72n26hgfoFPjRG04oEz8b5yjPY64b9KvgwAFN
	 ks/HVYJSCItN0GBhFUqiv4QvG4GzAlmMREyn2s4/c5pV1FxecJu20v2te/O1bw0xz2lwD
	 Nasijq9nAxn1FP50dFRT0XiJPNHUNgthbEjDkAR2n+PyZVMO7iXowoMtbBMt4RqBpDSYT
	 WEpFgusqnhKhytEYJUsPOwZZ8AFs686KxkNfNMt6Ayxbaqj10cSJroqq63MzTJIdEmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796818283;
	bh=ouyndOl4EgQVQnx2AjltwpwUpkMpACnMndYfg9bhey8=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rRj8YxdSLlHa162jDztxkL30AImkw8yV3Lr8ueAFJ4AUMB82IVwnRBNXQnU2mn0XW
	 cJIRPLD6rGUcwZs+48H4wKNLCW3hp0g24LzZAlvOX3MBRxhXVJY+ETlGcIRH7iTtGy
	 +gf/xcUe4EATmOY1yi2Tx8Q7rPw05vWiF5dPdhEzXaQTwUo7lfAxgMNitbIQiq7fmI
	 y1k2mP+Kx+Ze5e9W2fpaM2ZZ+VjXBbWodj2algTcYyTS8BythcG07k0bQX6SOAPQ49
	 DQlnXQl9zjg7oRcTXt/Ij98qASIF139yDuBV4hrZhL/jBGORQhbt5hrzWGGrOJ87Hl
	 WyI/tMz3mE4Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC7B8404F2;
	Wed,  9 Dec 2026 12:11:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BAC6D372
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9CA4740103
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WUcjkdvrsz4t for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 12:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A663940076
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CRYCFlT/
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A663940076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 538C643EBA;
 Wed,  9 Dec 2026 12:11:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240F51F00A04;
 Wed,  9 Dec 2026 12:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818276;
 bh=ouyndOl4EgQVQnx2AjltwpwUpkMpACnMndYfg9bhey8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CRYCFlT/5/cZX+UefRit+KFw1PtA19xH1EaC8hN5sq0aagIfnHjRWtLZaPjH9Nqlq
 LoQW8F9PJ/EpJrwR1olmtL89/1Wp+Q07XjF1rwYkmY4s2hWpyT3Wg3Ld+Wta8UTykK
 qG4rsu8HZAwey7GWVI0JgthXt6fV2nd/1Sen61/Gwi+gxcm2y2+ChSc/LRyAWVu6qY
 6JiS6bNz1gap9X4QZB+DrsGDz2a3tXfzR2N/XrbLdcWHG/hS/gg6/ye4kxceJcdVF+
 tCwKol4YMlP+Sc8VlOjSel4unkfWao6uSeGD5Y7IWBP1mNoQGFZ450pl78PxfZrRBC
 y0EuWbfM2CLxg==
Message-ID: <sashiko-outbox-258689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 01/11] xsk: add USO support for skb path
To: "Magnus Karlsson" <magnus.karlsson@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208120959.1194255-2-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-2-magnus.karlsson@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:11:15 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xsk: copy-mode USO drops packets on gso_partial_features
  devices
- [Medium] xsk: unaligned 16-bit header loads in xsk_tx_uso_validate()
--

commit ab03da8d46faf567df38b433a019be0528497630
Author: Magnus Karlsson <magnus.karlsson@intel.com>

xsk: add USO support for skb path

This commit adds UDP Segmentation Offload (USO) support to the AF_XDP Tx
metadata uAPI and implements it for the copy-mode skb transmit path.  It
introduces a shared header validator in net/xdp/xsk_tx_uso.c and converts
valid multi-segment requests into SKB_GSO_UDP_L4 skbs.

[ ... ]

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 48a835e535188..31658ab9d0240 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c

[ ... ]

> @@ -971,28 +977,97 @@ static void xsk_drop_skb(struct sk_buff *skb)
>  	xs->skb =3D NULL;
>  }
> =20
> +static int xsk_skb_uso(struct sk_buff *skb)
> +{

[ ... ]

> +	skb_shinfo(skb)->gso_segs =3D uso.gso_segs;
> +	if (netif_needs_gso(skb, netif_skb_features(skb)))
> +		return -EOPNOTSUPP;
> +
> +	return 0;
> +}

[Severity: Medium]
Does this reject multi-segment USO packets on devices that advertise
NETIF_F_GSO_UDP_L4 via gso_partial_features?

xsk_skb_metadata() sets gso_type to SKB_GSO_UDP_L4 without SKB_GSO_PARTIAL.
In gso_features_check(), netif_skb_features() strips dev->gso_partial_featu=
res
whenever SKB_GSO_PARTIAL is not set, so netif_needs_gso() returns true and
xsk_skb_uso() drops every multi-segment USO packet into tx_invalid_descs on
drivers such as mlx5 and atlantic.

This also contradicts Documentation/networking/xsk-tx-metadata.rst, which
instructs userspace to query tx-udp-segmentation via ethtool to check
copy-mode USO support.

[ ... ]

> diff --git a/net/xdp/xsk_tx_uso.c b/net/xdp/xsk_tx_uso.c
> new file mode 100644
> index 0000000000000..d64c40e93e53f
> --- /dev/null
> +++ b/net/xdp/xsk_tx_uso.c
> @@ -0,0 +1,79 @@

[ ... ]

> +	/* The UDP lengths only depend on the offsets, so check them first. */
> +	udp_len =3D uso->len - thoff;
> +	uh =3D header + thoff;
> +	if (udp_len > U16_MAX || ntohs(uh->len) !=3D udp_len)
> +		return -EINVAL;
> +
> +	network_len =3D uso->len - nhoff;
> +	switch (((const struct iphdr *)(header + nhoff))->version) {
> +	case 4: {
> +		const struct iphdr *iph =3D header + nhoff;
> +
> +		if (thoff - nhoff < sizeof(*iph) ||
> +		    iph->ihl < 5 || iph->ihl * 4 !=3D thoff - nhoff ||
> +		    ip_is_fragment(iph) ||
> +		    ntohs(iph->tot_len) !=3D network_len)
> +			return -EINVAL;
> +		protocol =3D htons(ETH_P_IP);
> +		uso->l4_protocol =3D iph->protocol;
> +		break;
> +	}
> +	case 6: {
> +		const struct ipv6hdr *ip6h =3D header + nhoff;
> +
> +		if (thoff - nhoff !=3D sizeof(*ip6h) ||
> +		    ntohs(ip6h->payload_len) !=3D network_len - sizeof(*ip6h))
> +			return -EINVAL;

[Severity: Medium]
Can these 16-bit header loads fault on strict-alignment architectures?

xsk_skb_metadata() accepts arbitrary byte offsets for network_offset and
csum_start from userspace without checking alignment, and xsk_skb_uso() cal=
ls
xsk_tx_uso_validate() on even-aligned skb->data before __vlan_get_protocol()
verifies framing.  Passing odd offsets such as network_offset =3D 15 and
csum_start =3D 35 performs unaligned 16-bit loads on uh->len, iph->frag_off,
iph->tot_len, and ip6h->payload_len.

On strict-alignment architectures without kernel unaligned-access emulation
(such as OpenRISC or ARC), a local user in a user and network namespace can
oops the kernel with a single malformed Tx descriptor; other strict-alignme=
nt
architectures take alignment traps or trigger CONFIG_UBSAN_ALIGNMENT warnin=
gs.
Using get_unaligned_be16() or rejecting unaligned offsets before dereferenc=
ing
the headers would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120959.1194=
255-1-magnus.karlsson@intel.com?part=3D1
