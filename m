Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CA1606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 13:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=atP0CW4c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQc/pTxz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F21206080F;
	Tue, 15 Dec 2026 13:27:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f2feGfBprfgk; Tue, 15 Dec 2026 13:27:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1CD5D60897
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797341251;
	b=eXuuO9R9kTmQiY0Xp3cw1eH3S+JAG7OKbgZwzxCyPgBPF17D+7ZJ5fT9fpbLSL41OnJg
	 Z6lJKL2uA9kbibvqfaFAwGD1ycUiG6kkPL492d2qVNKK1sxO+upWYayXdBCrlW14wlxeF
	 QwJ7ST5wm8vWTuQVO5MVT887oRKgH3YbGukeUPehPxboeCn46fmdK/dUoMJ8sJuDFR+lf
	 muCIj5aMOLiFJ+mNQXGMT6P6YQpfBB4dKQ0L0fhAoUcI62pmoCbTJBdZwjzW4bMrw9fmo
	 9VgjM0Bb+OJjlnvMs98R+HyL2Z+M+99ZY7Yj9zKaN0iDBIhQXDeKtC/vURFvfaN0RUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797341251;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=aGExRA8jpqejwcZBkVD6Pj5jn1M9cWeCax069Xhm4z8=;
	b=l4YVcotZYa+6EbKq8OuBZ7qzvDnOpDjkg4PQJcZqdfMFLPVow9O5Su8p5+LeTkPZYd2t
	 feFbeQTyOFOiQirAIKu12xxbavFyDyV9spgTVUd582TdzAqzrwHWqbrVcmwVmZnEhhoic
	 kJIxz60ydcMyw/BSJ6ygor8qegQvMyuyNgrfexIEnICkujFLsnIiDzNoWswbTsGhOMOYR
	 XqowtyHpubj/pYGrCETDVnK/ZE3autmDqoxihghJGAynsApWGvgQb7/lG9Y0Tb6AFl8wC
	 yDEgO4m3r1XcDU/ljeZFMreNPLeBMPomBKVPjazjWtyORKWwT8ZMt3C5IL/FF67Y4DQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797341251;
	bh=aGExRA8jpqejwcZBkVD6Pj5jn1M9cWeCax069Xhm4z8=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=atP0CW4cJUuX744YJ5sJE+nX/BAc01mLWCMwXfwx9uGNRvuO+KG/JYsEqMqMGpg4T
	 kxdEJwKBSHmyv9LO5lJ0RdhtwBMSHawNO6+qxct1OBMC7jcgKkapG4PsN+k056nHRq
	 9by1CXAN07cy28B7W3vJd3qoq9A5iIMq+vFZ/jpWB2AGDjwnr5twnRcv3OKLK9o0rc
	 IVCJVdvWHiHMlTbV+DZH9gXQK555hk6RSLdO7g6k9/WAu2dcrGgDLv5dCHxd9xMdNl
	 F9B+7eRZRBeq0kewNE7tBfKcOhcWUnjB1NU0w7uhuPMIVUURwO1rlpxPH+aCz6J/Ts
	 BFlJiZ0ipbTUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CD5D60897;
	Tue, 15 Dec 2026 13:27:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 795D8364
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 13:27:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6014D40AD0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 13:27:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yTzfh5jAcwFk for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 13:27:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6147D40AC1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=iQc/pTxz
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6147D40AC1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 13:27:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CBE69457DA;
 Tue, 15 Dec 2026 13:27:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13401F0156B;
 Tue, 15 Dec 2026 13:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797341247;
 bh=aGExRA8jpqejwcZBkVD6Pj5jn1M9cWeCax069Xhm4z8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iQc/pTxzqFUXpNX0m91t+mQ9TVX4pGziPWIBErJQEajfw7uA7jfwba1xPrgF2bCDr
 4GKfM/aFONcuJisYXPHmfM71gXxfvWrFRt1pu1KaxufUOMIAAK1LtGa7WWI3BJ8y1m
 3Wodpl3mZpOFsNh/k7UrZuvu638iaib21yNXYieRbWtnR66ilR3/WjS6RbzdSk5u22
 LKWr2EAYnDWh6vJBrCLxZ+moJCurE4m2fa50FPAzQXA+PuD/XZhX+xiZp+gLUKBoPt
 ABbKL0OzqSIKRWe39bBOYxlhk8XygOaUy7l8lYyprxjawvhZqgKxrMYwVwe260uUox
 e7n6uVMkXTYaQ==
Message-ID: <sashiko-outbox-270662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] e1000e: clear buffer_info on ring setup failure and
 guard ring free
To: "Ziheng Wei" <zihengw03@163.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261214132621.227871-1-zihengw03@163.com>
References: <20261214132621.227871-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:27:27 +0000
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] e1000e: incomplete diag test open-failure fix leaves close/PM
  crashes
- [Low] e1000e: Fixes tag cites bc7f75fa9788 instead of d5ea45da1f04
--

commit a172b97d3558f9b82658ef66c441e8d72d345a0d
Author: Ziheng Wei <zihengw03@163.com>

> e1000e: clear buffer_info on ring setup failure and guard ring free
>
> In e1000e_setup_tx_resources() and e1000e_setup_rx_resources(), the
> err path vfree()s ring->buffer_info without clearing the pointer to NULL.
> The ethtool offline self-test calls e1000e_open() without checking its
> return value and later calls e1000e_close(), which invokes
> e1000e_free_tx_resources() and e1000e_free_rx_resources(), causing
> use-after-free accesses and a double vfree() on buffer_info (or NULL
> dereference if guarded without checking buffer_info/desc).
>
> Set buffer_info to NULL after vfree() in both setup error paths, and
> guard buffer_info and desc cleanup in e1000e_free_tx_resources() and
> e1000e_free_rx_resources().
>
> Compile-tested only on x86_64.
>
> Fixes: bc7f75fa9788 ("[E1000E]: New pci-express e1000 driver (currently f=
or ICH9 devices only)")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

[Severity: Low]
Should the Fixes: tag cite d5ea45da1f04 ("e1000e: call ndo_stop() instead of
dev_close() when running offline selftest") instead of bc7f75fa9788
("[E1000E]: New pci-express e1000 driver (currently for ICH9 devices only)"=
)?

The original driver used dev_close() and dev_open() in e1000_diag_test(), so
a failed open did not leave IFF_UP set and never triggered a later close on
unallocated rings.  The offline selftest only started calling e1000e_close()
and an unchecked e1000e_open() directly after that later change.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..36714aea8f6ba 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -2463,14 +2465,17 @@ void e1000e_free_tx_resources(struct e1000_ring *=
tx_ring)
>  	struct e1000_adapter *adapter =3D tx_ring->adapter;
>  	struct pci_dev *pdev =3D adapter->pdev;
> =20
> -	e1000_clean_tx_ring(tx_ring);
> -
> -	vfree(tx_ring->buffer_info);
> -	tx_ring->buffer_info =3D NULL;
> +	if (tx_ring->buffer_info) {
> +		e1000_clean_tx_ring(tx_ring);
> +		vfree(tx_ring->buffer_info);
> +		tx_ring->buffer_info =3D NULL;
> +	}
> =20
> -	dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
> -			  tx_ring->dma);
> -	tx_ring->desc =3D NULL;
> +	if (tx_ring->desc) {
> +		dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
> +				  tx_ring->dma);
> +		tx_ring->desc =3D NULL;
> +	}
>  }

[Severity: High]
Does guarding e1000e_free_tx_resources() and e1000e_free_rx_resources()
actually prevent the crash after e1000e_open() fails in e1000_diag_test()?

When e1000e_close() runs later, it calls e1000e_down() before reaching the
ring free helpers.  e1000e_down() calls e1000_clean_tx_ring() and
e1000_clean_rx_ring(), which dereference buffer_info and desc without NULL
checks and trigger an immediate NULL pointer dereference.

Even if !netif_device_present() skips e1000e_down() and e1000_free_irq(),
e1000e_close() still calls napi_disable() on an already-disabled NAPI struc=
t,
spinning forever under rtnl_lock.  Otherwise e1000e_close() also double-fre=
es
IRQs in e1000_free_irq() and warns in cpu_latency_qos_remove_request().

Guarding buffer_info and desc independently is also inconsistent, since
e1000_clean_tx_ring() and e1000_clean_rx_ring() inside the buffer_info bran=
ch
unconditionally memset() ring->desc.

In addition, leaving IFF_UP set and ring->dma stale lets a later e1000e_up()
on PM resume program freed DMA addresses into hardware in
e1000_configure_tx() and e1000_configure_rx().

The lifecycle mismatch needs to be handled in e1000_diag_test() when
e1000e_open() fails rather than only guarding the ring free helpers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214132621.2278=
71-1-zihengw03@163.com?part=3D1
