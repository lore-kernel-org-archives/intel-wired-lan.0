Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01813606A33C
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WmpsgUuR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGfkDgLc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D77FF41048;
	Fri, 18 Dec 2026 09:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xbDu21hJ9L3C; Fri, 18 Dec 2026 09:27:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 17B62410A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797586067;
	b=nRNe0t6khTJ4JPRMUkxL02k1K0q1asItthhZIUPRR3xOsQ0yYBI32lQD+gxA1vVNkcVS
	 Dm1KaPCJIsSwrNZz/GE9oXIxVpYnx60yDCWOS/eJ7mF/TllaoBGeWzn+GiAAXx1JygwVj
	 cpyrLmbMvo5z7xqsbmcEbhrmNkWlSNbRgEBOXnRbBWmV3O+jboE+nCjYCncs37EXEqI7R
	 5Pdvd18umjx9JK6ZVxHcJdVUB7Q+7tTufwJHJg6Q7vHMdtO79wU08D/LOGVUL19ylTKYg
	 YuplLaTgOkGj7Rb6Pv2UKnbv1RZ8Jfqrq24J/4Vq/LyJgrgd5sisieCOPWR8FqKZoUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=;
	b=ghRT0YZDBYvYS1I9WM31Z/mDw0bNy3f20dfIOkiEf/nHFqEWNx3WgFITGo8druHws3+P
	 wk7YibeVN8NzD1mQM5z2txfRSuqMbQeE1DCL3cVDzuFI8DHEGD5BlpnYPs0JhUvOnL31u
	 tjXG8vQNVwXCMDUkp5duJKiOkceFm9Gs7XpGHbfcgk+AaBxU0gYc8YVsVKsGsJ9iu0D0v
	 rKD4eFkty8egJXSaLFoMyn8Gk2t3hH26u4Wenkiu+h9xMifhdrHSbypMQbsmehVOmnDhM
	 YlxnUjI72bT2RbEWnoc6fcIlqwQXycyPXEe0i1IYl1LWIogQYiEsrkaKe1JI5kb7dYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797586067;
	bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=WmpsgUuRJ4oMiAKysyRN/OwazB1pDBzQaj5H3V07Y+WneGfDQ5LQH0nWYj7LjSuoT
	 VGyE4oZrybQ17d1FsRNqlCiqvTRbYiSpaJIVxIHh7wQXvCISJupkYNNGuY0L3hFMz0
	 xEeLer7IG4e2Yma3K3zZNIpOZcI4ULoaj4quKZcTEpu54dyxSbGUqlWwmU68LLKy+H
	 nmKEo8BSIqU7xX9wbjz4NfRDo3TFIFFttBCbP8R76zMPuB7ZmtlzcePfZUMr7Rt9b1
	 B/IqbfXZE705RaNLeVKtmdiHtxBwbf6VrfUEIAgRo2Jv5QT3PfTnqOtenyUBsq5Hr/
	 g5r1dqzcSqdBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17B62410A4;
	Fri, 18 Dec 2026 09:27:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 49BC1F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3B820402D5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wYMvgtjjpJ3F for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 09:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 530264008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=QGfkDgLc
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 530264008F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E57886241F;
 Fri, 18 Dec 2026 09:27:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7251F000D9;
 Fri, 18 Dec 2026 09:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586063;
 bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QGfkDgLcxGgGQ0xcl4gI5yNA6Y5xtDLJ8BD/ZcoGfiqa1jLEtpxQDvmh2b7u8oAzp
 N3Zs3EE+3+pDxQz/EF3DJjB1dJS2hxd+roHUf0Px/JFLFQIk8bjV0wFmWG9SluNHxN
 IdQYqtdCoc5RKcS/LIVDae3lgRu0ERqwcL2H6Y/aQgmmTgZLSWZBay1DAJyFO+AYd1
 Mrh37ELmlXo5PD8iZpJ+n200YIk8JzLsAtFbroiW3t/AABbon8DUr17O5ULEY9JmCG
 z5FOWj/coaDGmidneF1/lKepHh1TubgJBztcnvD/z5lRgc4k9PA22nxPH+EoyVvwDj
 ZwLJLLqQZ/7Cg==
Message-ID: <sashiko-outbox-277174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] accel/qaic: Skip MHI restart on PCI state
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
In-Reply-To: <20261217091617.24097-8-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-8-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:41 +0000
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
- [Medium] accel/qaic: early return in qaic_pm_resume() unbalances
  pcim_enable_device()
--

commit a91b31748a238c50b63a8b76b0701c6c8ba9693d
Author: Richard Cheng <icheng@nvidia.com>

accel/qaic: Skip MHI restart on PCI state restoration failure

This commit skips restarting MHI in qaic_pci_reset_done() when PCI state
restoration fails, and returns early from qaic_pm_resume() if
pci_restore_state() fails.

> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 52ac1b906171c..383f2b1d2eb31 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c

[ ... ]

> @@ -754,18 +755,20 @@ static int qaic_pm_suspend(struct device *dev)
>  static int qaic_pm_resume(struct device *dev)
>  {
>  	struct qaic_device *qdev =3D pci_get_drvdata(to_pci_dev(dev));
> -	int ret, restore_status;
> +	int ret;
> =20
>  	dev_dbg(dev, "Resuming..\n");
>  	pci_set_power_state(qdev->pdev, PCI_D0);
> -	restore_status =3D pci_restore_state(qdev->pdev);
> +	ret =3D pci_restore_state(qdev->pdev);
> +	if (ret)
> +		return ret;
>  	ret =3D pci_enable_device(qdev->pdev);

[Severity: Medium]
Does this early return leave pdev->enable_cnt unbalanced?

init_pci() enables the device with pcim_enable_device() without pinning it,
and qaic_pm_suspend() calls pci_disable_device(), dropping pdev->enable_cnt
to 0.  Returning early here skips pci_enable_device() while the driver stays
bound.

When the device is later unbound or removed, devres runs
pcim_disable_device(), which calls pci_disable_device() unconditionally,
triggering the "disabling already-disabled device" warning and underflowing
enable_cnt to -1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D7
