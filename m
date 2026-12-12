Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA85606A327
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 09:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UlPVO2nj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvzftbiX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43D3940C32;
	Sat, 12 Dec 2026 09:41:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HUQ9n9mSQtT2; Sat, 12 Dec 2026 09:41:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A95840C38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797068465;
	b=bJViqIgK4G7SBeiEfrpx8BtbunCIPtaNTaLfd2j+fRkc9DkUpHITz5h89Uc0wwX5YhW2
	 y40/dBCGmbYN8w5srNCnkeAOwf9sxbE5iK3Aya/DobeDF8iPnpBhtB1ZhTIPHM85lLSvP
	 +iDWF1TMFaLfWOHDH3foY7BqZhV+XUslJMLtlCGJ/mTyOLJ61zsAXcsJ1Yh7wLQM8C2bh
	 Tl8iDHuiulRvnmQwR/i5AmjFIOg6TbQ3W1SUYic+8F/gL2H3FbPR008G4u5OKgiL3tLtF
	 lTvUhMqF+L2rkEBe77kxyTOGhFPur+RRXEns1AbzkGfCvdWHRwhudqtMrPgwI2wEkHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797068465;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=oMY20m2T7RA+kUBWbPhFqMFu/72HJWrp1ReDDHQ6TrY=;
	b=sutoL8DeCZgjEUHtb0pSFujzzt/PbEQ4dspmryu3qlmLDJ7xeMB9wWKNndv10ZqrSqnA
	 DRx7B2XYatPAaKmeM20YBczTevIxWOEPxDx+CwSmLypZMFnk6TU+Fxzu0BN69U6POIIGV
	 KcuWmFCXjzLZHwu43hQpe0u2i6FWVr+OoDnA6r019ZVpRW9QJ8eiqVaXtIeMqLBJIiAFN
	 cuIC3M10G/F6WorS5bOozkRy5kdyu36q2uVPGxiu06ng5EAhdW69ePgXEB2emBe7x1mty
	 0kWMdHuJWCQMSX5iVqC0o0ze84YrQbDYomLaIiVpHLXPTM8FX3vGsRnNg+v/bv2M/rA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797068465;
	bh=oMY20m2T7RA+kUBWbPhFqMFu/72HJWrp1ReDDHQ6TrY=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=UlPVO2nj5SwdsEnfxQ/85+zZykpEiRevpUU4Bnc+1oDnfaz2n1BuOS53zJo3hJa/U
	 T2raoWZwpM3dql4PQU3Ur7Q5l96x1ibx1VD+TusWZu9Ujc1LnqFslGASkfuFazLaep
	 f9/Tvulvo8oicPS1LIdmV7Iqetm45aWvg8GOpUDBIh2L5scypul/rTAYHVCxG3/ktM
	 Qw03nI9wYJkSPV7hx3dx1b9dNaCrx/x/XkYHuQjOqMS00fFeRDphhh6Ba4nlJwDKzx
	 UhFI6IxK+rBvv/T9bItzgrg9n6LjuolHF+qHkTZbH3QmfHFyqXAaM7jn446x85rBIg
	 HjIk7bgxp2mJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A95840C38;
	Sat, 12 Dec 2026 09:41:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 058E2372
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 09:41:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EB14F400CE
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 09:41:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CK_jpY2eaDpR for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 09:41:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1443A4007C
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bvzftbiX
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1443A4007C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 09:41:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 98A8E60E6A;
 Sat, 12 Dec 2026 09:41:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5B51F00936;
 Sat, 12 Dec 2026 09:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797068461;
 bh=oMY20m2T7RA+kUBWbPhFqMFu/72HJWrp1ReDDHQ6TrY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bvzftbiXqG+3oXYhfNp6HjpkHLoUPVLTU3qZiOQSLDeiAFJnqcqvewXOPLrbtBpsv
 02jpewGHYTNqgDb0rzk10s1fc/0fZcb2s4wbg9NyYiKZNQ7A371TL5CuMibIJCNJJp
 QsDURTH2GkhKrmZR7LtSlC//ffpcOtZmuQRaJ4gxmWXyBSFgFRIoJA1VOy/VbaL76t
 3FdK6OsDIl669ub5byR/rgALkTphGU9y/jP3zsLyezjyboYE6G7ewTajIVBuaiBKD7
 /sZiGdDoEEtbeW59W1Qc3NN1Dfp/OU+WblolHdTxi5pNOUBAvHhchadSmoL/llLiXf
 CxWbITZNmyhZg==
Message-ID: <sashiko-outbox-265287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] e100: create the command block pool before
 register_netdev()
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 09:41:00 +0000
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
- [Low] e100: pass unexpanded eth%d name to dma_pool_create() in
  e100_probe()
--

commit 209fa61a0ff8421033ff285e109567cff9e4b241
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

e100: create the command block pool before register_netdev()

This commit moves dma_pool_create() for nic->cbs_pool ahead of
register_netdev() in e100_probe() so e100_open() cannot dereference a
NULL pool if the interface is brought up before probe finishes.

> diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/int=
el/e100.c
> index 29960762e64a8..27232358e65ea 100644
> --- a/drivers/net/ethernet/intel/e100.c
> +++ b/drivers/net/ethernet/intel/e100.c
> @@ -2945,10 +2945,6 @@ static int e100_probe(struct pci_dev *pdev, const =
struct pci_device_id *ent)
>  	pci_pme_active(pdev, false);
> =20
>  	strcpy(netdev->name, "eth%d");
> -	if ((err =3D register_netdev(netdev))) {
> -		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborti=
ng\n");
> -		goto err_out_free;
> -	}
>  	nic->cbs_pool =3D dma_pool_create(netdev->name,
>  			   &nic->pdev->dev,
>  			   nic->params.cbs.max * sizeof(struct cb),
> @@ -2957,6 +2953,11 @@ static int e100_probe(struct pci_dev *pdev, const =
struct pci_device_id *ent)
>  	if (!nic->cbs_pool) {
>  		netif_err(nic, probe, nic->netdev, "Cannot create DMA pool, aborting\n=
");
>  		err =3D -ENOMEM;
> +		goto err_out_free;
> +	}
> +	err =3D register_netdev(netdev);
> +	if (err) {
> +		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborti=
ng\n");
>  		goto err_out_pool;
>  	}

[Severity: Low]
Does this pass the unexpanded "eth%d" template to dma_pool_create()?

Before this change, register_netdev() expanded netdev->name before
dma_pool_create() ran.  Now dma_pool_create_node() copies netdev->name
verbatim with strscpy(), so every probed device gets a pool named
literally "eth%d" in /sys/devices/.../pools.

If dma_pool_create() fails, netif_err() also calls netdev_name(), which
sees '%' in netdev->name and logs "(unnamed net_device)" instead of the
PCI name set earlier in e100_probe().

Moving strcpy(netdev->name, "eth%d") down right before register_netdev()
would keep pci_name(pdev) for both the DMA pool name and the failure log.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211093430.6052=
77-1-yuanfuxie@stu.pku.edu.cn?part=3D1
