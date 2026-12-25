Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0A8606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 06:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XkMU2gLg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldnivk5S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B9A16090B;
	Fri, 25 Dec 2026 06:32:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DI7DnK4y7pvb; Fri, 25 Dec 2026 06:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1B50360868
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798180322;
	b=a9353VByXpWfJ1hbEi9qGB2kFApsFwpmbF1nR9gEM1v37Y57lzC5MnQc8+ACafvytIDb
	 +CA8YPSfinD+dk5jtl0XrBJbJVr7mcdNR+f66XhXFyLXMEV27BWvNqINr7MU/ZkbOOkKQ
	 p//9P7G6ZMqHW+bpjcAJgMR4YbfoSat1pZ8Ja4t7i51rSwBDbP0jXUiCWWOhVDgowR90q
	 5GB+hfLNHW4D2+EWnnMmn66ui+b8cW8xaYadxhTE9iislUG6By4icP27nfvq2gecYARW4
	 JloQjE3wSy9pzx+4T+0kvircjmXz37Qgp2ohkXim5qaZKCzpbdWzLSL7SIlAkiGJrmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798180322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=GMgh6E1+KLMm7mJps1suMHM6sQUNwYqQFiBBnSAlr0Q=;
	b=rtor1slhmwBC0K4illytopxjgUvwpaD8kaaITOVbhJPcu0I7jWYhnW+opXk/KMfrDQ/z
	 BRUh/AhXKC0dGDSFqYK9Ob9WBXSLiewlZS16ylF2uvoV92jYKaal4VscnJS/c1+zUUrC7
	 sPHzrwbyXrR/A9eR06ky/cY/eK1rs07h6FppYSm3eZsgjGyowLi4NwSIqR9Q/RVOofpOE
	 kpqPi4+Yg/RtLBG8WLR9xa9cxlmrLlz28X9aOZbJL13yrOVqpIiON3YZ41y8sB0CqvE5P
	 lJxOkRMBcmAXsw776KnsAawc7vZ09fyy80tYWQKI+qQRzpAG08Xr7okpK7bEPlya+Ng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798180322;
	bh=GMgh6E1+KLMm7mJps1suMHM6sQUNwYqQFiBBnSAlr0Q=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=XkMU2gLgwBImJj9PGFGGlB8epj+YzlhgKwNi37Ntz/z5TKbXytuePeVeIkc6kRzeh
	 qCksTwumL8Zsbwp9O4Z0WpGurSMqlwz48EL3AIBpjguWWUqAdvTQCyWqR1Y4MJ+cNt
	 RV2Zi0K+zvYjykHKWrxHShy+X9AIP8x1nm5oN8GgUvO7WskFQrBViN2C5PE4NwgJRd
	 OlMN2onW97sMXOc+JfhohOZGtSZqcZxnnJAJB9IfpklA22nSfWjrZoeB9xQoLsd9Ae
	 Vxgv/owQsHMn5WfJVR/qTDtiRn9sZ3sDzpk0YaHAALvKkkezeyLWq9suWyeBwtRevp
	 UkM2Gn6sqUTpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B50360868;
	Fri, 25 Dec 2026 06:32:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 20F8DD3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:32:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 12D5840AAB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:32:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y-BMSMnJaWVA for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 06:31:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D814C40659
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ldnivk5S
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D814C40659
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:31:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2CB9B600F0;
 Fri, 25 Dec 2026 06:31:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C75211F000D9;
 Fri, 25 Dec 2026 06:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798180316;
 bh=GMgh6E1+KLMm7mJps1suMHM6sQUNwYqQFiBBnSAlr0Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ldnivk5SFq3Hx8rOXzZi4Ek7I3+hphHj+8egpIOzctpQJFfpQWYCtBpkWx9H9Viag
 3lbevOO+7dZJU8pWcuXURy0xRvFgnyZHSFPBLCy0GR7NvXTy3zozYG1rv6UT2j6Apa
 lWecwSa5eevIDn6ss5E2kTPtovdlmabq9st+jlqlm6tHmzRwCRlCQGYEUsHVp85kAO
 2Px3qoedASRMrV4Zp6UsQj9vAcsUr7NyuA6cP90JXfIDlA4AT956sXYMRNtzj12L64
 lm8Qv9rkcJ2d9SeB8wBYmzSTJeIpFaqGh9cJ7nVr7a0Ua+lABUJQzGi3MP4r9Bw5X3
 PSsmVq9bohTCA==
Message-ID: <sashiko-outbox-287949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 2/3] igc: return -EBUSY from getcrosststamp
 during a reset
To: "Chwee-Lin Choong" <chwee.lin.choong@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261224131856.2169324-3-chwee.lin.choong@intel.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
 <20261224131856.2169324-3-chwee.lin.choong@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 06:31:56 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] igc: ptp_blocked left false on PCI error, offline, and
  disconnect paths
- [Medium] igc: igc_ptp_reset() clears ptp_blocked when called during
  runtime suspend
- [Low] igc: ptp_blocked left false in igc_ptp_init() before probe
  igc_reset()
--

commit 6e8c1bae2bb05c6e16f639846b57934303c41577
Author: Chwee-Lin Choong <chwee.lin.choong@intel.com>

igc: return -EBUSY from getcrosststamp during a reset

This commit adds a ptp_blocked flag set before hardware resets and when
PTM is stopped, and cleared in igc_ptp_reset(), so
igc_ptp_getcrosststamp() returns -EBUSY instead of timing out while the
PHC is unusable.

> diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ether=
net/intel/igc/igc_ptp.c
> index 986295323fb58..35eb30f2b4c81 100644
> --- a/drivers/net/ethernet/intel/igc/igc_ptp.c
> +++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
> @@ -1107,10 +1107,17 @@ static int igc_ptp_getcrosststamp(struct ptp_cloc=
k_info *ptp,
>  	/* This blocks until any in progress PTM transactions complete */
>  	mutex_lock(&adapter->ptm_lock);
> =20
> +	/* Let the caller retry until igc_ptp_reset() has restored the PHC */
> +	if (adapter->ptp_blocked) {
> +		ret =3D -EBUSY;
> +		goto unlock;
> +	}
> +

[Severity: Low]
Is adapter->ptp_blocked left false during igc_probe() between
ptp_clock_register() and the initial igc_reset()?

igc_probe() resets the controller, then calls igc_ptp_init() to register
the PHC device before calling igc_reset().  Since adapter->ptp_blocked
starts out false, a PTP_SYS_OFFSET_PRECISE call arriving in that window
triggers PTM while IGC_PTM_CTRL_EN is still clear and fails with
-ETIMEDOUT instead of -EBUSY.

Initializing adapter->ptp_blocked =3D true in igc_ptp_init() before
ptp_clock_register() would close this window until igc_ptp_reset()
completes.

[ ... ]

> @@ -1263,6 +1271,10 @@ static void igc_ptm_stop(struct igc_adapter *adapt=
er)
>  	ctrl &=3D ~IGC_PTM_CTRL_EN;
> =20
>  	wr32(IGC_PTM_CTRL, ctrl);
> +	/* PTM stays off until igc_ptp_reset() re-enables it */
> +	spin_lock_irqsave(&adapter->tmreg_lock, flags);
> +	adapter->ptp_blocked =3D true;
> +	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
>  	mutex_unlock(&adapter->ptm_lock);
>  }

[Severity: Medium]
Can adapter->ptp_blocked remain false on PCI disconnect and error paths
because it is only set inside igc_ptm_stop()?

igc_ptp_suspend() skips igc_ptm_stop() when pci_device_is_present() is
false, leaving adapter->ptp_blocked false on hot-unplug.  It also stays
false in igc_io_error_detected() on permanent PCI failure or when
disabling a downed device, and igc_ptp_reset() clears it even if detached.

While adapter->ptp_blocked is false on an offline or disabled device,
igc_phc_get_syncdevicetime() reads 0xffffffff from IGC_PTM_STAT, which
satisfies IGC_PTM_STAT_VALID and returns bogus all-ones timestamps
instead of -EBUSY.

Setting adapter->ptp_blocked =3D true unconditionally in igc_ptp_suspend()
and igc_io_error_detected(), and keeping it set in igc_ptp_reset() when
the device is not present or detached, would prevent offline MMIO reads.

[ ... ]

> @@ -1386,6 +1419,7 @@ void igc_ptp_reset(struct igc_adapter *adapter)
>  				 ktime_to_ns(ktime_get_real()));
>  	}
>  out:
> +	adapter->ptp_blocked =3D false;
>  	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
> =20
>  	mutex_unlock(&adapter->ptm_lock);

[Severity: Medium]
Can igc_ptp_reset() clear adapter->ptp_blocked while the device is still
runtime suspended?

If a downed igc interface is enslaved to a bond and runtime-suspends,
__igc_shutdown() detaches the netdev, sets adapter->ptp_blocked =3D true,
and disables the PCI device.  Deleting the bond then calls
bond_uninit() -> __bond_release_one() -> __netif_set_mtu().

__netif_set_mtu() bypasses netif_set_mtu_ext()'s netif_device_present()
check and invokes igc_change_mtu(), which calls igc_reset() without
resuming the device.  igc_ptp_reset() then clears adapter->ptp_blocked
while the NIC remains in D3.

Subsequent igc_ptp_getcrosststamp() calls bypass -EBUSY; if igc_rd32()
has nulled hw->hw_addr on 0xffffffff reads in D3,
igc_phc_get_syncdevicetime() reads 0xffffffff from IGC_PTM_STAT
(satisfying IGC_PTM_STAT_VALID) and returns bogus timestamps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224131856.2169=
324-1-chwee.lin.choong@intel.com?part=3D2
