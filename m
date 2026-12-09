Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AE7606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fjKW1Fmb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXtx9EY3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1326D404F4;
	Wed,  9 Dec 2026 12:11:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id olzluQj8BRFI; Wed,  9 Dec 2026 12:11:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 12ADD40434
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796818282;
	b=dDI5UNmPiE1hi6u+vEiVPdnuC6k/a5UR9YizljJmJBj+JsQ7CoEnYfNQfAXWM7cc1RSU
	 33ulXziuzrQb6Az+Y/t2khs89BaARw/8BWyV6a1Bdi57LtVUsf4kYnB2H+zxnp+FYLHIo
	 48UfpIaX2lDp5WHn89w0E+6nu4+lG99xVZkvTr7/U5k6SLhexy3GEEVelk+rjpHL/tOYZ
	 Qkv5JUV4Fs+pgXnniMaTaQZyYdzr5VyQS6y5oB481qjCvBLimVSBmDGpzyLl1/JipDjHF
	 zt1K3Y/kZgxeSUFXdqY5RDzdCAwYG/f+LmbjAJLfJ/kcxDfFO3LiD22RWwmCSjT3d4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=/T/G/CaUn0ROoydZ00sDrk72JifMbVcjTGVqCg1jwYQ=;
	b=qvoynB9MghUYm2uoHiBsqjCose73wnPLG5BYL3au7WaCHqzAJhTbsIOd07AbR1OGfZlL
	 yP9XO7gMGkDvOIs3O6jCoiu/rhT2Kv6N2r49AFWNQ7lEFVYjoyzxMjZ0YKSb2TpH2Gccw
	 uskPqJz3jSJZybSiBYoVpuooZ74LQry25G9SRo7yvuwzmEjGKvwqcSZMhEsFT3LcU9ar0
	 X2lbrpVoMThO7vnFqkonc3cYW5qVbnjC1+dIJ5jhaQHrOEWaqEABZe8RCI6XefHbIe46k
	 y3tXdX5THyTedKnCylN0UEEEdiylX4TueaqATi2V+hRYYoC1qtldXyOkIikGoWh5n3Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796818282;
	bh=/T/G/CaUn0ROoydZ00sDrk72JifMbVcjTGVqCg1jwYQ=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=fjKW1FmbCWtFNdruTAro3sNr6QrTALJtlRrC5kf3P1K+knZCO1FF0h9qMJ7Jo2zlC
	 D9sASnVGEAYBDyK6R6eq9u3yA4r51CUGz8+fTpUp5KVV7UFh4WvTvs0OINwe/zK4zE
	 TO9WIomjWJhraFOIekqzomJxGZHW2XQ6B0MS6GA2joT17SNLv12Gr2t67aJ48cpHEv
	 YuZV1/wSMA82bOKoaStMyzjmr6fFYse6LdOVMB0M4iBvDIf87Qk1Q8mJj7c9rivXOl
	 yKubjnu2IyVarfM22VNCHihNUvAgcNiYpTURqqy4idrgENpQhy8IoE7ewfXA/YCl02
	 XVCUkAfjW850g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12ADD40434;
	Wed,  9 Dec 2026 12:11:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DC994DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1AC1B6084E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6YYwnYbLoKZf for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 12:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03522607C5
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dXtx9EY3
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 03522607C5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 158D561DA3;
 Wed,  9 Dec 2026 12:11:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5BA1F00A04;
 Wed,  9 Dec 2026 12:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818276;
 bh=/T/G/CaUn0ROoydZ00sDrk72JifMbVcjTGVqCg1jwYQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dXtx9EY38EMCyYDhc1cQP0VavUWN3dyA1odgF9lZcMubM+OjMBmfhOnJUsPU7/DpY
 tDDkFJbQZihMxLU7xOhSVU2vZ+xnVrgKFoHnTKjOryNH2asl7G/2DhurNsiwxsxPZN
 Qd+lmK2ZTABT4o00HV08EiqV9NVitxiIZ0dfShmw8FUfhZmluZVKWkgPbeuozIp7R3
 RAXJEa5F4hSbOVa17QjS1a59bHYNzVd6kii9CkuYj8HtB8Fjh2+9OotFvYyaw1UhV0
 nDgOWhTtT3j/pFm9ZfGeJTWa0RMUXiWbqZ9NlMhmZINCIQ632FabG19xRg0ytyBMnK
 frZTE5R2CFXmA==
Message-ID: <sashiko-outbox-258690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy
 drivers
To: "Magnus Karlsson" <magnus.karlsson@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208120959.1194255-3-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:11:16 +0000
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
- [Medium] xsk: xsk_tx_metadata_request() fails to reject
  XDP_TXMD_FLAGS_USO
- [Medium] xsk: unaligned header accesses from odd USO offsets in
  xsk_tx_uso_parse()
--

commit 586c110aa4df282e72393c2e824dbed4b428212b
Author: Magnus Karlsson <magnus.karlsson@intel.com>

xsk: add USO support for zero-copy drivers

This commit adds AF_XDP UDP Segmentation Offload (USO) support for zero-copy
drivers via a new tmo_supports_uso flag, the tx-uso-zc netdev feature bit,
and helpers to parse, validate, prepare, and account USO requests.

> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index b0dd5a5cd19b5..820f92eee5565 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
[ ... ]
> @@ -252,6 +253,13 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>  		goto err_unreg_pool;
>  	}
> =20
> +	/* The driver may look at the flag in ndo_bpf, so it needs the
> +	 * zero-copy value by then.
> +	 */
> +	if (!netdev->xsk_tx_metadata_ops ||
> +	    !netdev->xsk_tx_metadata_ops->tmo_supports_uso)
> +		pool->tx_uso_supported =3D false;

[Severity: Medium]
Does keeping pool->tx_uso_supported true in zero-copy mode cause
xsk_tx_metadata_request() to accept XDP_TXMD_FLAGS_USO?

xsk_tx_metadata_request() only validates metadata through
xsk_buff_valid_tx_metadata(), which allows XDP_TXMD_FLAGS_USO whenever
pool->tx_uso_supported is set:

include/net/xdp_sock_drv.h:xsk_tx_metadata_request() {
    ...
	if (unlikely(!xsk_buff_valid_tx_metadata(pool, meta, &flags))) {
		*pmeta =3D NULL;
		return; /* no way to signal the error to the user */
	}
    ...
}

If a driver with tmo_supports_uso falls back to xsk_tx_metadata_request() in
a configuration where it cannot offer USO, xsk_tx_metadata_request() will
dispatch checksum, timestamp, or launch-time callbacks on an unvalidated,
unsegmented USO frame instead of ignoring the metadata as documented in
xsk-tx-metadata.rst.  The same happens if userspace concurrently sets
XDP_TXMD_FLAGS_USO in shared UMEM after xsk_tx_uso_parse() returns 0 and
before xsk_tx_metadata_request() re-reads meta->flags.

Should xsk_tx_metadata_request() explicitly reject flags & XDP_TXMD_FLAGS_U=
SO?

[ ... ]

> diff --git a/net/xdp/xsk_tx_uso.c b/net/xdp/xsk_tx_uso.c
> index d64c40e93e53f..66e4f4cea6d32 100644
> --- a/net/xdp/xsk_tx_uso.c
> +++ b/net/xdp/xsk_tx_uso.c
[ ... ]
> +	if (!meta->request.segment_size ||
> +	    meta->request.segment_size =3D=3D GSO_BY_FRAGS ||
> +	    meta->request.network_offset < ETH_HLEN ||
> +	    meta->request.csum_start <=3D meta->request.network_offset ||
> +	    meta->request.csum_offset !=3D offsetof(struct udphdr, check))
> +		return -EINVAL;

[Severity: Medium]
Can an odd request.network_offset from userspace cause unaligned 16-bit
header accesses in xsk_tx_uso_validate() and xsk_tx_uso_prepare_headers()?

xsk_tx_uso_parse() accepts odd network_offset and csum_start values (such as
15 and 35 for IPv4), then copies the frame into the driver-supplied header
buffer.  xsk_tx_uso_validate() and xsk_tx_uso_prepare_headers() then perform
direct 16-bit reads and writes on uh->len, iph->tot_len, iph->check,
ip6h->payload_len, and uh->check at those odd offsets.  On strict-alignment
architectures this triggers alignment faults or trap-and-emulate stalls on
the TX path, and triggers CONFIG_UBSAN_ALIGNMENT errors everywhere.

Should xsk_tx_uso_parse() reject odd network_offset values (or use
get_unaligned()/put_unaligned() in the header helpers)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120959.1194=
255-1-magnus.karlsson@intel.com?part=3D2
