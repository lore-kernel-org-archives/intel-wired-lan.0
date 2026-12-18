Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0A2606A68A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VkJPwhjE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRHoNqPt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57FF282134;
	Fri, 18 Dec 2026 09:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2F9jyJ6_xhBP; Fri, 18 Dec 2026 09:27:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5700082130
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797586064;
	b=gW9lKdAJEF+cGL1z+fz1EtojCkiHlXpwOBvXm7zmM6aESoZZqbMRSVrp3AeH77A19WLz
	 jIXut+P1RYFze+YXRAbZQgjAbOTh6nsdl5MPvalUtm8DrJJW+CiynHg8kc9yxvepUxtIz
	 5033Qa7qeQFvr80qxVl6pOV+uElwlxwyC5s3JgkkhqrcBuXc25EQNuXmNuVsgdxpy7N4K
	 OJ0vBaf082R6+vA8z7a8Px9JVBKWuhNdt9fgsMFxfpONLnztsebBs5FklI6dl1PqQv0QV
	 b9WzMaS4av3CL2+pClJrqiI6OHW5F2ArrJLKdDY38Z7wns4iEx4hZGCkUF01TLD5teQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=IEE5oFR1/g4IrBr6ga43Y1fT5l3/6AbmB6XCDrky3cs=;
	b=pSMFdkQKPtum3rRlxR49YGae1eY67m8DKuLbpvO2CHLrBo4I81AoL9awLxhzM7Uftqj8
	 gvsaq18NtSYPYu5F3jHUx/cjYYlB1ebCjugO0QEALjnAs7zUkVnpAXUxrutjsQIQdSj1O
	 y69gdcOIb7HQ/6A1eA7PCM2r6OnW0l31N2SmrkE90NdnUNuibA5uk1SUvjrTezTu0aMUQ
	 rU5iVvtTosye1oaWmPDQvZUkE5V6omaOqT5jxI+DdwY6P04auYHSSqu7fFQDjji6Z52+T
	 MAa6s+Sh0XWNiJIQvQw+FIMmV2a2ViCp6CM19mFzSgJzs3v5xksw9M9WiHvSlLK1U7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797586064;
	bh=IEE5oFR1/g4IrBr6ga43Y1fT5l3/6AbmB6XCDrky3cs=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=VkJPwhjENpC9YtHT/YJojxkb9rJjgCAnqpLk0Ks1I/T/eirZ0x9hgvHnnBq0Dmqry
	 HdwBnYUSqNwy3VDrBzoiP7/r4kaNQkYFNWtOfnmOrKOy2A0fXzbgm6WoVIqspHlIXB
	 psK1dNUB7lxWHhbxQS+LQLlwyOWYrPxkIvZRuXMTjBriwVKjZaGUGftml4COZgAHPK
	 xkNOZvnZTNDT72dmMQnaY0+G+qy7UdkXC3bgUSlFe/jP9xwCDrjsIPzfq5yLjETEDt
	 HOtaUK6P2WD4sDZlZZVuiaTOP14KimML51sTtvSLAbLv+YIsesPIaiFMkEwAlPYmFu
	 76QceyQQoXiZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5700082130;
	Fri, 18 Dec 2026 09:27:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 628FE1BF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4843C41048
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gwCgGBUDUzu2 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 09:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3726940D45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dRHoNqPt
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3726940D45
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:27:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD7B262432;
 Fri, 18 Dec 2026 09:27:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57771F000D9;
 Fri, 18 Dec 2026 09:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586057;
 bh=IEE5oFR1/g4IrBr6ga43Y1fT5l3/6AbmB6XCDrky3cs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dRHoNqPtJsHRMh/H/QUqREVOeFI4Lz4jE6WMW8/NoPvgWEQVXC93sCp6VWaatglJ1
 f0fLFX41ivuSOgBoH23Y/mF2n2dinxzUWP94GyuWSZkDcT9F8JId/migC+kyb0t6oA
 5flC3NKnCGxsR0SUzR/3nuw4ASgoBPlLAGCrti173fnCeLpcK4vYRtJ17CLckZ2QJ5
 6dxOT5I5+KpfQM/w/sSrwJ3wtPp0n20hRLBv6LsDEtgJApnfzNzTQuS6z+/fNYZIZC
 eCztg3lj+sRzEWtBRZ9Wx5vbFCPAYN7ZIpRO8Q7ATC2I/fkcAwj4sN7MTE3tY11Pnh
 Qyn9gh6g9p4Rg==
Message-ID: <sashiko-outbox-277168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:35 +0000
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
- [Low] PCI: Spurious pci_warn() in pci_restore_state() for disconnected
  devices
--

commit eb6181175f4663e78ed58298aacdb51192284a93
Author: Richard Cheng <icheng@nvidia.com>

PCI: Report inaccessible devices during state restoration

This commit changes pci_restore_state() to check whether config space is
accessible before and after restoring state, returning -EIO if either
check fails.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..ef274cd4e48c5 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -1880,9 +1880,19 @@ static void pci_restore_config_space(struct pci_de=
v *pdev)
>  /**
>   * pci_restore_state - Restore the saved state of a PCI device
>   * @dev: PCI device that we're dealing with
> + *
> + * Return: -EIO if config space appears inaccessible before or after
> + * restoration, or 0 otherwise.
>   */
> -void pci_restore_state(struct pci_dev *dev)
> +int pci_restore_state(struct pci_dev *dev)
>  {
> +	int ret =3D 0;
> +
> +	if (!pci_dev_config_accessible(dev, "restore state")) {
> +		ret =3D -EIO;
> +		goto out;
> +	}

[Severity: Low]
Will this log spurious pci_warn() messages for devices that are already
known to be disconnected?

During surprise removal, pciehp_unconfigure_device() marks downstream
devices disconnected.  Unbinding a runtime-suspended device calls
pci_pm_default_resume_early() via pm_runtime_get_sync(), which invokes
pci_restore_state() even after pci_power_up() returns -EIO.

Since pci_read_config_dword() synthesizes ~0 for disconnected devices,
pci_dev_config_accessible() logs a warning on every expected unplug,
regressing commit 299fad413367 ("PCI/PM: Skip resuming to D0 if device
is disconnected").

Checking pci_dev_is_disconnected(dev) before pci_dev_config_accessible()
would return -EIO silently for already-disconnected devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D1
