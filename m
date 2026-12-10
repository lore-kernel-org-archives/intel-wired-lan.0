Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56916606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JMsLT0pR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrgAm3ua
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 387E281FCE;
	Thu, 10 Dec 2026 16:29:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LicfKV5NEHvl; Thu, 10 Dec 2026 16:29:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACED681FCF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920156;
	b=KWfU08ejpOsP0HoyH4NFFrGeG/sunT/YFn+/EzJVx9GxtNoyuZ72F+2cWBFkGnXNCdrR
	 w9FFIPr/SmKFWaFr/PN7FvM3lkaOnx5D0qB9rbukCetK3qtt6U4pSJbJ+YNKAO6dhMDV+
	 oB4xs6fEHEBi7z6mDGULmHk6i5jijNI5Ejl4lNVvWd96xLyHbimEw3TNXhCBTP4eh6xeX
	 jnxHBLXrdIl3K+A7EgTehaD9m7VOkIfV5Tp2ES1JkFE2nB4s0MQUC8o52Ym2Cjh4Wdm0r
	 frRBxmlkIo/Vw2LTjkFVeO3txVxzqLWqRKNC5J1Bp984gf+AM8b5kLB79T+MaD5mPoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tFKocVwJ3xoW74S/ma3iwqLYNUCnlQuA76Y7O1BMlN0=;
	b=PkRiu/v2hqpIYEu/6WauuvlFk+RWfkKNy+O92t0k1Svqmo0Hm1S/j74XHLI4MUJY+Ejh
	 RsulFyK/T0grnfRDrkpVo/IiOPO1criIfIyOeGl+p/e3FVvYtHH7vPVcM2/dy9Bn4gi2Q
	 6iBWVRKDjKUGj9BozIqtBvmd1LGAyT1saUDKJHe1i9b2UPXY8D1sG/BYZRRvw0D7iiE15
	 kwsYvALBffLyNlLftXJdbVQTe15ple2guOGHT5x0hxZ3EW0mYRyoEKxzPeIqidOBuFXU7
	 f0l4Src2UciDi9595GdggJqCStZDwVmpPXvsZzzvGm1XrdK9i0DiBqEo9jDSUIrxHJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796920156;
	bh=tFKocVwJ3xoW74S/ma3iwqLYNUCnlQuA76Y7O1BMlN0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JMsLT0pRA4tJpWgKHgQylj8+nLfPpj3IM9uEJF2IN2jDDi0GckocDwOjmmrxWeQMJ
	 2iA7zNbb7OnnVoAW9YI51AYHcA/ZVsIRnekCO6OECUH+w0UwWPSA2j4Pmg6jAP7BM5
	 DaYYs011Hluu9QrV+hQk/0A6eiKz8KTeShL4FrAk03+0/PzejO6lb0MXCpJuJZkq72
	 LmD4ueo5aPjq7GQjxW5EDpETIdvJ9WZ9jLQVIRRd57rzouM8fpvsRQuD+ZhK3KOyuT
	 McAGfCstkZQ7xzCdXLA8x9qkQOj/YrbwPMKm983pvFWWjHXfEsc8eBCdccLj6+gtJH
	 CfIbyAHlP4r7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACED681FCF;
	Thu, 10 Dec 2026 16:29:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96498325
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 87137400BE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TOY4oUHuTuM8 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 16:29:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D2D79400A8
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=JrgAm3ua
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D2D79400A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2948060D14;
 Thu, 10 Dec 2026 16:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543861F00936;
 Thu, 10 Dec 2026 16:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796920152;
 bh=tFKocVwJ3xoW74S/ma3iwqLYNUCnlQuA76Y7O1BMlN0=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=JrgAm3ua0Y3l2/DQktOXdviewc8YfUiIBPoZ/HKBemCo32KmfpH57z7nowF9wNQ1+
 8IhnjfNuogc3UMGf+bWyXz1Mtnq2X+IcGvUdVtbBWYcTcVvRIvz+MTzLosDv+6iB7z
 aZp2erqxwjJIUUuynXzZfHSeK3u4nZ2XP1/5c29LSn0wTRmj67wAx/mCR9JirfGXX0
 BJspaSn4bFo7bhmlqaiDZj6yWiU0gv3Wat2l0Ro7DiQZccqitQKi3j5m62MHbNWLX6
 uExG4XmrLvOzAciCR/lFAxPXNnyCfP2giIiC5JLF8Es6PZwj2/VOOcW1ZgkNie09ns
 v4Gjq7QhQlx9g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 04/11] ice: add USO support for AF_XDP
 zero-copy
In-Reply-To: <20261208120959.1194255-5-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-5-magnus.karlsson@intel.com>
Date: Thu, 10 Dec 2026 17:29:09 +0100
Message-ID: <87ld5xumju.fsf@all.your.base.are.belong.to.us>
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

Magnus Karlsson <magnus.karlsson@intel.com> writes:

> diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ether=
net/intel/ice/ice_xsk.c
> index 0c1ce3e86a45..7d4a09c6da7c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_xsk.c
> +++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
> @@ -153,14 +173,130 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xs=
k_buff_pool *pool, u16 qid)
>  	    qid >=3D vsi->netdev->real_num_tx_queues)
>  		return -EINVAL;
>=20=20
> -	err =3D xsk_pool_dma_map(pool, ice_pf_to_dev(vsi->back),
> -			       ICE_RX_DMA_ATTR);
> -	if (err)
> -		return err;
> +	/* No header slots are allocated then, see ice_xsk_cfg_uso_slots(). The
> +	 * pool flag is left alone, as copy mode is a fallback if this fails.
> +	 */
> +	if (pool->tx_uso_supported &&

Curious here; pool->tx_uso_supported is announced/true if the Tx
headroom is enough in the setup/bind. A user that don't care about USO,
but some other offload will still pay for USO in the driver.

Reserving metaspace is not the same as opting in to USO, right?

Or maybe the cost is minimal? What I'm asking is -- does the user pay
for USO, regardless of use?


Bj=C3=B6rn
