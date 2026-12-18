Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40503606A68A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zMsqBsT0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqJKgbEr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 230C282141;
	Fri, 18 Dec 2026 09:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V0Ybg8whKAzw; Fri, 18 Dec 2026 09:27:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C93282180
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797586066;
	b=HMLFI2r2Q4h/oXkwp6Y8/nXol4Q/THdBx5CwXxXLWexflNOgB72ifdlKkIQaXAIewAt+
	 /GXomFjxTb76+yoJrPAqkFj2pKQnYMgyJ2hBNB6VLXRqA7LruyLHJmqv1R+51KnkcAgaN
	 lPsrO5ZbfWtQLghHMhWaqE2bO5bc+G2FSBjXoh70p5PQldviYHNk5Ap/Bf7+kBwdE/YLd
	 MeXcAPDBbTaE7g2KPfKs/7/92lTTsSnzm08mhv1fEeOEz5kCFlr+/ier4sp5sn90gjKpb
	 JgYA69q9KFA4IUX65uzL4TpOw0w72bysIEEKpl9f8CzYYvlqRToYGIKbJ9gujhKRaQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=H0snSggd8KEg6EQGueXIRVKBIFeVgLpktBT1teIuVAw=;
	b=CqEma0meDVVkbRhrFU26En4fodow4AelorTMwGW3k2w+FrFg9Na45JGYT5fe+BV2ucRs
	 W3zEs7kaSGj9/glgBKU3OOIGt3FbbMpYY3QvofqkdxjfeI7t0yV/EzYy0FrNDzr+YBETh
	 dNN/vw7TUNp/Gh+Luzx/wYnbPelCMb89DoDHQ4pqm8qZLH0Df79mZikhtK2DoKtX8dYGm
	 qwoDTY7TMEX6g7HxBWPn8tSuhiM6fr9MJMaspIgWEBkuaH6LQQeTnVe55hbI3/qxKvLF3
	 0WsILdiao38cv6kBZ55sonDhpfomu/BwoV8ZMR7czsKJbkxMdbmZ+3IGM93HEX4/W0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797586066;
	bh=H0snSggd8KEg6EQGueXIRVKBIFeVgLpktBT1teIuVAw=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=zMsqBsT0EjBMOjsxnYJOx0IBRyybT1aJcQB4YM8WEStBRnFMIHDcyUD//PppX8JGJ
	 VW+IgKOAl7rI1Wyog50K6gPO5xtg21f4LWv2nnRR7TceaWlySTFxliAFmKqLj8zEUU
	 Fa+V9U5jECre6mmjClcPOp7UCEuTnkUfTb68BC6qYljMHaZUzJzK6Nzhiv8pn1msLT
	 7cY+JgHKsiwXBWqeEv8RnvGVjHpHu4Mmkd1yTruFNbpvnpRYOkmF86BuvdjhZeB/GR
	 vwLLHYkuF/w6lFwwog5gfdwEhK6S0bQB7e12+Fp0D9oCE1TTpwo385XWYaJtTkVTiU
	 5VfMMylwMehkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C93282180;
	Fri, 18 Dec 2026 09:27:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A49011BF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 96522402D5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B7H9Syg80T0w for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 09:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B2A0B4008F
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hqJKgbEr
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B2A0B4008F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A79EE43E64;
 Fri, 18 Dec 2026 09:27:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BA61F000DA;
 Fri, 18 Dec 2026 09:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586061;
 bh=H0snSggd8KEg6EQGueXIRVKBIFeVgLpktBT1teIuVAw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hqJKgbEr4BMZULXeHQaK5n9f44Kqm/SSdMAcZZoKU2zhXc2+uE0mJ9O+m3/fbbGgh
 5t6UOxfeS7HFu09+6BMlcc2SQRriXphMZL7F+l5nZJhjfHseO/Jtq6xb15soxOL9hM
 otEDbwJwV5mTr5PpjCdLFq+WU1C70PBtNZ8p6KQY5wcIDQzi8j1aS8nnll8eiCJuDc
 OtfwGnQYfDQOBY48Sem30hY4/akponEYE3w2bII4Iq3f0kGNUfwJbx8esG/5ru0D3i
 TnSXBNpG5ZczyivaziFcprC/TLput7aqe5JskAmHfKqU/Oym/Q5j5kTCcPoRWhKdwX
 4Ycz0va0nZx9g==
Message-ID: <sashiko-outbox-277173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] scsi: hisi_sas: Handle PCI state restoration
 failure after reset
To: "Richard Cheng" <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
 jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org, karol.wachowski@linux.intel.com,
 andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org,
 jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
 linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-crypto@vger.kernel.org,
 qat-linux@intel.com, dmaengine@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
 newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-7-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-7-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:39 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: hisi_sas: uninitialized rc in hisi_sas_reset_done_v3_hw()
--

commit 5e9ab05644c0fb5d71e04e2ba886d78d304f6245
Author: Richard Cheng <icheng@nvidia.com>

scsi: hisi_sas: Handle PCI state restoration failure after reset

This commit updates hisi_sas_reset_done_v3_hw() to skip controller
reinitialization when PCI state restoration fails and take the existing
failure cleanup path instead.

> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c b/drivers/scsi/hisi_s=
as/hisi_sas_v3_hw.c
> index 15c8b75caa10f..d455b43b6197e 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v3_hw.c
> @@ -5161,11 +5161,12 @@ static void hisi_sas_reset_done_v3_hw(struct pci_=
dev *pdev, int restore_status)
>  	struct device *dev =3D hisi_hba->dev;
>  	int rc;
> =20
> -	hisi_sas_init_mem(hisi_hba);
> -
> -	rc =3D hw_init_v3_hw(hisi_hba);
> +	if (!restore_status) {
> +		hisi_sas_init_mem(hisi_hba);
> +		rc =3D hw_init_v3_hw(hisi_hba);
> +	}
>  	if (rc) {
> -		dev_err(dev, "FLR: hw init failed rc=3D%d\n", rc);
> +		dev_err(dev, "FLR: recovery failed rc=3D%d\n", rc);

[Severity: High]
Is rc left uninitialized when restore_status is non-zero?

When rc happens to be 0 (always under CONFIG_INIT_STACK_ALL_ZERO=3Dy), the
error path is skipped and hisi_sas_controller_reset_done() runs on an
uninitialized controller.  When it is non-zero, dev_err() logs stack
garbage instead of restore_status.

Initializing rc to restore_status would fix both cases and avoid a
-Wmaybe-uninitialized build warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D6
