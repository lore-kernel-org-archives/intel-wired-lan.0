Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5EF606A32C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 14:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ED5qzFwE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMF52WeH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 852A280E6D;
	Mon, 14 Dec 2026 14:35:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gLd2R9S129vj; Mon, 14 Dec 2026 14:35:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB03780E6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797258931;
	b=gr8YdBz3iMJMZ/mzexSYxxpcsLAqmpRZx1FWtaBuBm12+ngm+RzBVDhuLiBYBQQwhx6J
	 cquyWeWleGikS3yXWDvA85/YBrjj4+IE1UJVlIOb9reujzC/TGd80FryeJfxazgkvnQaj
	 X0szBTFzkQn+nBFxXjcT9eiF4raSnNPp09e/fYnsOEndqB8UGMXuWBbHYkuG27qCN+kB/
	 mxozbH4iL7u4cHTCueKzQskjoR+GWR888Zqlm/NhhOzbio2ktJyJt3UYJ7+z8Kh9/BDWN
	 DeP13JFPq2TU7F9u9k5NewNWSThZ2gZ+Mx0RmmExtNC9WN3LBoTq3EaP2UFp9YqIGSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797258931;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=/vOLkMjFRmBPg+2fKKXRWYsHpP+p4eG/2g+ppqM5AUU=;
	b=QPc54ZCM/3GIFkfwo7iutooC6OJzQEYn3sj+oFx3I0iFPL9ruE0ZVDDSfD1COqFQhylk
	 tXYfQZ2n4c9E6AjFa3lbNonmbybZOLAe9nCepPaLdK6OuOZOkSO0w3SbkUZDG20zS1vWd
	 9cgZvl1/ZZAmn3ROALnebNfl59hDirFuSMBBdUP/S1xy3XtuqGxzDMOWYt2RbzdkI33vv
	 Akxv7GNrFKcF/Jx0hJ95iAJxtKPve2vL1l/FjCX5dZ/7ZyarwXjIjzLbC0EnBEvYokBMd
	 cbwvdIgIL0jWs4uxS4Ep4VyDHsHl+mgPGqjRyVG1V/hNJG0KSf20s+d//DDTR4X5kbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMF52WeH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797258931;
	bh=/vOLkMjFRmBPg+2fKKXRWYsHpP+p4eG/2g+ppqM5AUU=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ED5qzFwE+cPmPnRTMHte/6mJyyPCw46CB4NZTb1Dx6PUqtFL5XAFv0HZh9qgQkrrp
	 e7WY4IHPWmbyl+egP4MeKF/jNSPmY5vRJVkcgnyZ3ONPH4uvoYZi/YBVBdpU5VGjvj
	 bVzEg6zYCuEAWV6NWNx3edhtpnk2i8xVLcNMrHd/rMCvLjkySs1Lyobe5jUDyxAj3r
	 Ky+ZSI/rBhv2h+dS1T6puoBPcpGUrCubVPkt1JTVnP25mHbySi5wq3alBe/DgQU/wa
	 45JKVAf7Dis3k1XRbB8Q3LXbqhbPDOm+9na2K/kRLytoeAsUK7USAgtHKnupw+yEu7
	 HiZTF7Dou1+dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB03780E6F;
	Mon, 14 Dec 2026 14:35:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 95D0C778
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:35:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7B4CE80E6D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:35:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5m1FEWN0z4IV for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 14:35:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 707A480E6F
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=JMF52WeH
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 707A480E6F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:35:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E4D0F621AE;
 Mon, 14 Dec 2026 14:35:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0F31F00936;
 Mon, 14 Dec 2026 14:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797258926;
 bh=/vOLkMjFRmBPg+2fKKXRWYsHpP+p4eG/2g+ppqM5AUU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JMF52WeHKmMTm3SdDCRC1vuwek/5lJFqMnfh3Z/DUUMAvQ7y4vtn7DkHwYUUW5dIa
 x53O+pEbKgXOkESB0OqU1iT9dUZgN/i+tjyP2E9LQJF+StEK6i+weNTk/tIx5a9trh
 TP2Obi/v/+UM7aYohXKxLjPCjnJHxI4cWAkkgEefTxmuZcvjGhVWr+evjujXO/aIxR
 4aSPoiVzS6iXWL8wWXqsUf6mygcI+hdjx79b1YjBv2oQoAbWng9HbDxfX8S0jajL+s
 zlqWoscdikmSmsqCzJHmyFMtANNSPYYahcfVK0hjUd3PRDZCGvZZoRPBkhXmj41Yzx
 0JNYnUzP13aYw==
Message-ID: <sashiko-outbox-268707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to
 decouple the IPv4 stack
To: "Fernando Fernandez Mancera" <fmancera@suse.de>
Cc: linux-rdma@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 mptcp@lists.linux.dev, linux-security-module@vger.kernel.org,
 marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com,
 sven@narfation.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:35:25 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: quic: IP_QUIC selects NET_UDP_TUNNEL without depending
  on IPV4
- [Low] ipv6: unnecessary CONFIG_IPV4 dependency on IPV6_ILA and
  IPV6_MROUTE
--

commit 9646b458fe0f2f3102fc434e25acce388f9d036d
Author: Fernando Fernandez Mancera <fmancera@suse.de>

ipv4: introduce CONFIG_IPV4 to decouple the IPv4 stack

This commit introduces the CONFIG_IPV4 Kconfig symbol (defaulting to y) to
begin decoupling the IPv4 stack from core INET, moves IPv4-specific
objects in net/ipv4/Makefile under obj-$(CONFIG_IPV4), and adds IPV4
dependencies to networking features, drivers, and filesystems across the
tree.

[ ... ]

> diff --git a/net/ipv4/Kconfig b/net/ipv4/Kconfig
> index 3545fb0a045b3..f34e31f06c7fc 100644
> --- a/net/ipv4/Kconfig
> +++ b/net/ipv4/Kconfig

[ ... ]

> @@ -315,11 +324,13 @@ config NET_IPVTI
> =20
>  config NET_UDP_TUNNEL
>  	tristate
> +	depends on IPV4
>  	select NET_IP_TUNNEL
>  	default n

[Severity: Medium]
Should IP_QUIC in net/quic/Kconfig also depend on IPV4?

IP_QUIC selects NET_UDP_TUNNEL while only depending on INET and IPV6.
Once CONFIG_IPV4 can be disabled, enabling IP_QUIC with IPV4=3Dn causes
Kconfig unmet direct dependency warnings for NET_UDP_TUNNEL and
NET_IP_TUNNEL.

It also forces ip_tunnel.o and udp_tunnel.o into an IPv4-disabled build
even though net/quic/family.c relies on IPv4 routing and tunnel xmit
helpers such as ip_route_output_flow() and udp_tunnel_xmit_skb().

[ ... ]

> diff --git a/net/ipv6/Kconfig b/net/ipv6/Kconfig
> index c3806c6ac96f9..f83efc1505cc4 100644
> --- a/net/ipv6/Kconfig
> +++ b/net/ipv6/Kconfig

[ ... ]

> @@ -119,6 +123,7 @@ config IPV6_MIP6
> =20
>  config IPV6_ILA
>  	tristate "IPv6: Identifier Locator Addressing (ILA)"
> +	depends on IPV4
>  	depends on NETFILTER
>  	select DST_CACHE
>  	select LWTUNNEL

[ ... ]

> @@ -256,7 +265,7 @@ config IPV6_SUBTREES
> =20
>  config IPV6_MROUTE
>  	bool "IPv6: multicast routing"
> -	depends on IPV6
> +	depends on IPV4 && IPV6
>  	select IP_MROUTE_COMMON
>  	help
>  	  Support for IPv6 multicast forwarding.

[Severity: Low]
Do IPV6_ILA and IPV6_MROUTE need to depend on IPV4?

Neither net/ipv6/ila/* nor net/ipv6/ip6mr.c (with IP_MROUTE_COMMON in
net/ipv4/ipmr_base.c) uses symbols gated by obj-$(CONFIG_IPV4).

Keeping these dependencies prevents IPv6-only (CONFIG_IPV4=3Dn) builds from
enabling IPv6 ILA or IPv6 multicast routing (including
IPV6_MROUTE_MULTIPLE_TABLES and IPV6_PIMSM_V2).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142444.4623=
-1-fmancera@suse.de?part=3D1
