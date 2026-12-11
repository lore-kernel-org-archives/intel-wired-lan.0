Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CF3606A335
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0Z7dZ56K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqvMXaYz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3AD9840BA1;
	Fri, 11 Dec 2026 15:35:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zBFJAofa_Xh7; Fri, 11 Dec 2026 15:35:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A1DB40B6F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797003318;
	b=lReLDzFtHus8maW2JcljPI6DhVKEKkOSdlWat8C8rzMGBmnwW49MxLKin/qSstSxjCMI
	 uXJ7wbNbHAAPgiy5cPLDrKe4B/pzNI2WSGJWfpM2SKyXfiGN17BiNIJGU8WOZhzusFOEL
	 KPMv8dbxeHflCeH3fxfD+dLi7rqaeYStQkeBd+1Co1GB8wcdvQ6CE7yL1H2+1ESbIE/bZ
	 G3/PYLM1uvKx/NpWTBN8NjiL+n4QWnasgAVJVYmktgqA/psj/9+50iqFuK4nHx0oZg+5A
	 KGIaGH7GuEaDqudFG8oo18ERv6k72mWyZA2jWwrvKqHPSiv3xkLy65oCftlhodOnO0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=rUcsZYOZsuhIuQ1hZxylx6Vsf3GJq17Mn4iN0lS2RxU=;
	b=EkWyWNuW0w1Y0W20RyJArHhrAWLDEVHAoc6z6rGHWuURJkQ4J71hvAwK7taSJ85+iXF6
	 JWi878TGfc+ib0ZfWnmShb4ecwe6b1U1iq4xURU2uXIZi6VoJ+KMvlmpyvwg4ZRI9NeoF
	 ltLq+91KPg3uzwECpbgxw5fHCib2uNbLTSs3gSHggrKQi1mtRZV71kH7iqfuCiaHFw0lh
	 2odQaJszRrSPp9gWKE4pJaqsWVVxig7f1kHJggYYRMZ+Y0B0mTQnsQ08pLsEDyKa8jHHC
	 v/+yBWs14zITcRb/jTDNj34P/kGzGtUR9iLN4N9gKYyioMJaU0haCeYT5LdabyfrMsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797003318;
	bh=rUcsZYOZsuhIuQ1hZxylx6Vsf3GJq17Mn4iN0lS2RxU=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=0Z7dZ56KbACiYZr3m42a6wirVDZzO0ATeJ1jdwgJl3y8+YmKYo0M4/YZXJE+pFVTI
	 GpOmPF+6JXR/mVDXpDxJ8HDHFsRJfCzDQZ6qi4YxfsM/g4pkpgselF2mVbfuLk9pkq
	 MGM6H2W52NKVA6gYuH2Gx8rBiIIu3HTAIFZhVJMROLPZDe6pSi3iuv0+hoiIngU8NH
	 AeoL/wWUSU89l48OaWr/Y/Y7FfWeq3Jh8SHxS8fOTKV7zdpLU/beEaDsARVXXpPiC+
	 TuMkOYoWsoglymdM+iYdKZpvONmH0Gb48iB3NSP8xYeLizwmLdr0ZifTIj5lOYiO05
	 Em0WVQIZedfTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A1DB40B6F;
	Fri, 11 Dec 2026 15:35:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D8ECAAF2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C5CFD608A8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s5OVIYh8Ru6z for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECC026061B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WqvMXaYz
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ECC026061B
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 646BC45D45;
 Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275A91F01565;
 Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003313;
 bh=rUcsZYOZsuhIuQ1hZxylx6Vsf3GJq17Mn4iN0lS2RxU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WqvMXaYzVdq5IM1rYpaJT+pjv6zexn3BK728GO/mtWFGdncYsxIly2wyynPPAhmIk
 2dlbANq7moSHdkZy/H2jR9/59lDsTfSLnmZKPnTI2PZBx2t5ErWQs+MlPfpR7of2ob
 Xxjt5qGaDO0iRAvPchyrWT6Ib8tf3WxB3Imp5bNzyFOlUAUoQgIpNLm/SgIbaqH12f
 dMtZNMY1CIgkRkdX1aXWH+gecyCvDte7vraOZtIPoj+Ym4ijBX6qHDj6F2PsXKpjLs
 RroNkm7doRTjUTqtXUpHu5LHbnKAWyPG5uOidErxixzal+vJeJlTRPT4LvTzAX11ti
 +VYHKQaiMbL3g==
Message-ID: <sashiko-outbox-263835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 4/6] igb: keep the stack's Rx queues that still
 have an XSK pool
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-5-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-5-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:35:12 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: igb_set_real_num_queues() reaches into internal
  pool->umem->zc
--

commit 6aa958b46cba7e611130ecfdef399f4bb1faa4cc
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: keep the stack's Rx queues that still have an XSK pool

This commit keeps netdev->real_num_rx_queues high enough to cover any Rx
queue with an active zero-copy XSK pool when igb reduces its queue counts
on resume or VF enable, so the pool can still be disabled.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 739926cf4847d..6800aea1a9beb 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -4128,6 +4128,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
>  	return 0;
>  }
> =20
> +/* ethtool refuses to remove a queue that still has an XSK pool. igb can=
't
> + * refuse when it lowers its queue counts by itself, so keep the stack's=
 Rx
> + * queue instead, or a zero-copy pool couldn't be disabled anymore: lowe=
r the
> + * count once it's gone, at the next open.
> + */
> +static int igb_set_real_num_queues(struct igb_adapter *adapter)
> +{
> +	struct net_device *netdev =3D adapter->netdev;
> +	unsigned int rxq =3D adapter->num_rx_queues;
> +	struct xsk_buff_pool *pool;
> +	unsigned int i;
> +
> +	for (i =3D netdev->real_num_rx_queues; i > rxq; i--) {
> +		pool =3D xsk_get_pool_from_qid(netdev, i - 1);
> +		if (pool && pool->umem->zc) {

[Severity: Low]
Should this check pool->dev instead of pool->umem->zc?

struct xdp_umem is an AF_XDP internal structure, and reaching into
pool->umem->zc couples igb to internal core fields.  igb_xsk_pool()
already checks pool && pool->dev to identify an active zero-copy pool,
which is set and cleared under rtnl_lock() just like
igb_set_real_num_queues().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D4
