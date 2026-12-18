Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B5B606A333
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pgKawe35;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp7k40C8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19E06410A5;
	Fri, 18 Dec 2026 09:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b8aMp2mGQnsV; Fri, 18 Dec 2026 09:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 729EC41056
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797586065;
	b=cc8IPL/H4EgvIId8A4IvPQlPeaAOZKR59LDx0k2i2Fqa9oPfTcWnnwBNnEjwBYH4hnoQ
	 b8x8XL4aaPGUpIZaeR63GvzBEoo7uMfwUERlTx93Wc9D9UggM7IDwBxXUa4QXaU+HLega
	 b8CbZLwtHn+Hln69TZbgeM489frp4Vs3j9Txe2PaYdV/lbjqIW1te3jTzSLBXxAujUIR2
	 g4zcLyQ9rRQFVkyoEK56ZUwMzinHSgFq9j5ksHRTvZvMhnjCVNYgc81QhOQxheB5GDdsk
	 dUeVvPXcnH4vihBKsgRFe/Ckf+siCSgvT8t0fidWc5/yjgYRu0lHKRYhh9VkXEfJv9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586065;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ySvoMby2CP4l9hklFTHPMyrFkKjxlMy0gsROkH8o7Wk=;
	b=eS5y6PoLxU6tbQ0696Nly9Y0GyyFT6FwUc46FnVtwyBhLNeCmVVjQUIF7ahkz4zjb3Le
	 sNlhA4nwHjYdEwbmp6yYCdi6i3XU9V/XqfJAFfWZC5s+SmgbnlTogw3K3C0YBwUEjpQMg
	 MML28/MJ+ai5lctukwhcIyNOB+GOVOKrbUpfrHddilikEq1g0UIyhZIBwda1AgoWqMrvF
	 0zpNYYJcXNCP3uALqw0xvUidwGr40FPVtsnWsc5mNyPAMemAwke2FGPZH35Q92KDtc38T
	 OsOgJoNJr6DS2Z7So1Uf7HnZblc1bSg+AjXNusCj6mqPvptILH/xgyOIRUvZyJSPkmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797586065;
	bh=ySvoMby2CP4l9hklFTHPMyrFkKjxlMy0gsROkH8o7Wk=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=pgKawe35c7XG1wMVidz1jpftzhVXnHh1DvjcJSDdPTzGKmAQbNKg0weAnGyqxR0O3
	 G0fN+zHeXsQCt8lEY0fRWpHv65MiWgWEr9wIPgN4WFElnRYFpSDjP8V9G18pOkc92f
	 LS51zV1B/qplvSg8Cw4KNFcATVP847eg77o5U2RLxJu7Xk7WehXz7SWfGvM6MdIUf8
	 tL//1DQMKxYsjADtE1BOmjBe/WdUrAOLL2fzOWnlrDJ9GV/PkunIm9m8Vn6u2gUqTI
	 d8d/c43ma5Pix12kdZUqZHwRg5UMKAlSWUx01/DVGZE4JrQi6YCdQxQcBZcOOj9Mbd
	 AtKgQUuSjg4Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 729EC41056;
	Fri, 18 Dec 2026 09:27:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2EFA3F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 206BB402D5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FdE2L3H580dW for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 09:27:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4565F4008F
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Pp7k40C8
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4565F4008F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F300456BD;
 Fri, 18 Dec 2026 09:27:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B4E1F000D9;
 Fri, 18 Dec 2026 09:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586059;
 bh=ySvoMby2CP4l9hklFTHPMyrFkKjxlMy0gsROkH8o7Wk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Pp7k40C8N91lxp0SoCF+vAQtJSCOJkVnZbmDPQsDncgU3Pf1C77i/4FpEw7Ueea+r
 9J6qeZTlCE53QSqh2ZAOKEjOQo8ZiaP2XxOXsGlap4UJ1/ly87QEnM8P9VrMZjTmRh
 nY9AUcXZpVvL5RJ7frQg61ixvQkCc4nPhm+4vrghaoABq/FMQmDby+7CCVrYVQMZ+L
 9hPxtSWCLC86lRRf6bgA0z3h0EW2tv+LUsmBVFXz9DfUl5YwoHBzTJniPsfHAUw2iw
 rwDzwrPXtjj09jUP2calyZh7UKSlzKSyWDVE0KN5/xLtqefGkGG5MWaAfkgjwG7OHJ
 LsjTfh4eihUzg==
Message-ID: <sashiko-outbox-277171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] cxl/pci: Skip HDM decoder checks on PCI state
 restoration failure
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
In-Reply-To: <20261217091617.24097-5-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-5-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:37 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl/pci: cxl_reset_done() skips decoder cleanup and warnings
  on restore error
--

commit 031fd131848e18dfd074c654bc336bb6917761da
Author: Richard Cheng <icheng@nvidia.com>

cxl/pci: Skip HDM decoder checks on PCI state restoration failure

This commit returns early from cxl_reset_done() when PCI state
restoration fails, avoiding MMIO reads of HDM decoder registers on an
inaccessible device.

> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 8911bfde207ad..376bd8f96745b 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -1107,6 +1107,9 @@ static void cxl_reset_done(struct pci_dev *pdev, in=
t restore_status)
>  	struct cxl_memdev *cxlmd =3D cxlds->cxlmd;
>  	struct device *dev =3D &pdev->dev;
> =20
> +	if (restore_status)
> +		return;
> +
>  	/*
>  	 * FLR does not expect to touch the HDM decoders and related
>  	 * registers.  SBR, however, will wipe all device configurations.

[Severity: Medium]
Does returning early here leave CXL_DECODER_F_ENABLE and
CXL_DECODER_F_LOCK stale on active endpoint decoders?

When restore_status is non-zero, cxl_endpoint_decoder_clear_reset_flags()
is skipped.  Later region teardown via cxl_region_decode_reset() ->
cxl_decoder_reset() then still issues readl() and writel() MMIO accesses
to the inaccessible HDM registers for any unlocked enabled decoder.

The early return also skips the dev_crit() warnings and
add_taint(TAINT_USER, LOCKDEP_STILL_OK) when active memory regions are
lost, as well as the software-only DVSEC warning in
__cxl_endpoint_decoder_reset_detected() which performs no MMIO.

Could cxl_reset_done() still inspect software decoder state under
guard(device)(&cxlmd->dev) and clear the reset flags, warn, and taint
when restore_status is non-zero, skipping only the HDM register reads?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D4
