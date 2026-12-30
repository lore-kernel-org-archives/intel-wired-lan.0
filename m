Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19028606A685
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 07:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vIEkVNS+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWHV7W6u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E6D4E80795;
	Wed, 30 Dec 2026 07:54:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XyzjMQpd5NW4; Wed, 30 Dec 2026 07:54:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 16733807E5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798617243;
	b=dzv7m4y3COShRzDIwjMktwEt8L6gUK24rLJ7SGCBYKmnXp3vziNtNCEAquPw4ROLmomS
	 tpnwNAbxuWff7NR3SS5LBjsxovVpgoLq2RM1v3xhaex6dZGGQa9Bd6ztJkQKCyQ7XvQ89
	 Z1x0djCDmGkpU46NvBeRr1TSkIpRc3s+WxmZEW0swzFglunzJLZ3NS5SiyRvA1HhlERnM
	 bTxSQpfC9b+wI9nJj+cT26BfuFBCAEGZCsfZ2xKDyJMSmTNqM4ZNWV0dKw1pEosTEaeT7
	 M3CAc422F0X7IrMw+urP8Fs/lIsv16S8odTkw7doQdVsDB/IsZscC93YE/ztD/PWvzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798617243;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=00frTVThdFb8Ea3TM+BfXu4lN/b9DP3wq/X3p3/xgAs=;
	b=IKgkrmfFnnu+smrFjLu84lrR/IrivX2weoRBEZNy5XX3t8552/4LXGN2bcVmio0RQcxN
	 usXkm7meI/JOHNZi2M7lNkqmEdwynai1ibph5iZU1Q1CVlFkOmzXWh3qEhNddi2tUJFsi
	 d8a1wnCYYJV6fZVvHegC0zNfEw97D84cGjyAjcYTa0Nn98vU2ZC+0SOYEBjp3vlCySPnY
	 IUfR7mB8oKdBEqn0onNFDtOfbu2FQe43EThii6YzpNQoZso5u557e0yCwACx5ceSDFQVN
	 wUqkJg/aeMuns603jcTSmfnEsQVr6q5z89KUNpIE4ELsm1RSnXOMzCOL4zyAl6WIpAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWHV7W6u;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798617243;
	bh=00frTVThdFb8Ea3TM+BfXu4lN/b9DP3wq/X3p3/xgAs=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=vIEkVNS+YzeB8oFkJ7KE6tgJ/j0E7lWGDEE9c7T7Y7XhJfKP6xcXaJqquxYRvX6Gt
	 3cPxqGsbgNGeeeikKU8L4/IQMy6xuTHVOZSw/Eh7t6TKLcEc46iOL7paUMfQOz2U9J
	 C3OF9//GTtCTF3/BMM3O85+1Mv05V3nQ75MojQG3Hj1SzEhjxf9FexFQwS9rfhsgpV
	 0gdqiBr2bYGSJ+gosOjJ+pyr9GVEVj2l6zctsIURNwwG8fKjGfyPYEdq0sVF1Y3OQn
	 CX2hsjNKPXTGJk72k95FmH8O7PCYu9UYHYQB2sSEp7/Gnl4yhjTTdVmjMOm4CQJqFD
	 8ex2p8bxjUvGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16733807E5;
	Wed, 30 Dec 2026 07:54:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AF41D32
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:54:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E4D81807E5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dtntx-A_9Ced for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 07:54:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CF21280795
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LWHV7W6u
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CF21280795
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:54:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 925AB6180E;
 Wed, 30 Dec 2026 07:53:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3627D1F000D9;
 Wed, 30 Dec 2026 07:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798617238;
 bh=00frTVThdFb8Ea3TM+BfXu4lN/b9DP3wq/X3p3/xgAs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LWHV7W6uh13ldMbryjgX7b8PnQeZppTb0pNie9jNxooV8lUOmz0hpBSHw3HR8yPDn
 zvv+x7FdtCNdJFA7fNo9GFPN7/+rxbRjIt60ewrsSdwSmAVDT3QC17a9mKvam7i++6
 vd6IiLkKQHky49tDYbiIPgzqaDxZtzpAYzzn3ncyf8BA18I0Gc1qHlEEVCDUHmsCY3
 lADyFO2CFu+Pb8q7WnwgakRoWWrTbYd/xrMyP7ECk2UUdS5NAuIpSyQk8C+O1lF0/Z
 MQHU+T4VutXsqH+4ldcwZtibE06D6dsm7bHRi3Z0MNXyHGfLUU/iTB8GUhSjOYwfHI
 aLz2I18wKkyCw==
Message-ID: <sashiko-outbox-292445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2] igc: enable 100Mbps link in D3 if partner
 is not 10Mbps-capable
To: "Dima Ruinskiy" <dima.ruinskiy@intel.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261230074104.1191843-1-dima.ruinskiy@intel.com>
References: <20261230074104.1191843-1-dima.ruinskiy@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 07:53:57 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] igc: igc_configure_low_power_link_up() overrides NVM and
  manageability PHPM
- [Medium] igc: igc_phy_supports_10mbps() under rtnl_lock() stalls on
  offline PCIe device
--

commit 8b4d29107afcf746e0421ac02215711a37f2b7a7
Author: Dima Ruinskiy <dima.ruinskiy@intel.com>

igc: enable 100Mbps link in D3 if partner is not 10Mbps-capable

This commit queries whether both ends of the link advertise 10 Mbps during
suspend and clears IGC_I225_PHPM_DIS_100_D3 so Wake-on-LAN can link at
100 Mbps with switches that do not support 10 Mbps.

Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-202610=
12/057767.html
Link: https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-202612=
21/060219.html

> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethe=
rnet/intel/igc/igc_main.c
> index 53f76aedc1333..36cb66019b951 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -7470,6 +7470,22 @@ static void igc_remove(struct pci_dev *pdev)
>  	pci_disable_device(pdev);
>  }
> =20
> +static void igc_configure_low_power_link_up(struct igc_hw *hw,
> +					    bool disable_100m)
> +{
> +	u32 phpm;
> +
> +	phpm =3D rd32(IGC_I225_PHPM);
> +	phpm |=3D IGC_I225_PHPM_DIS_1000_D3 | IGC_I225_PHPM_DIS_2500_D3;
> +
> +	if (disable_100m)
> +		phpm |=3D IGC_I225_PHPM_DIS_100_D3;
> +	else
> +		phpm &=3D ~IGC_I225_PHPM_DIS_100_D3;
> +
> +	wr32(IGC_I225_PHPM, phpm);
> +}

[Severity: Medium]
Should igc_configure_low_power_link_up() unconditionally set
IGC_I225_PHPM_DIS_1000_D3 and IGC_I225_PHPM_DIS_2500_D3?

Previously igc never wrote IGC_I225_PHPM, preserving the NVM or firmware D3
speed policy.  Forcing those bits on breaks Wake-on-LAN on platforms whose
NVM enables 1 Gbps or 2.5 Gbps in D3, and the commit message only describes
clearing IGC_I225_PHPM_DIS_100_D3 when 10 Mbps is unsupported.

This helper also writes IGC_I225_PHPM without checking igc_check_reset_bloc=
k()
or igc_enable_mng_pass_thru(), unlike igc_power_down_phy_copper_base() and
igc_setup_link(), so it can alter PHY D3 settings even when manageability
firmware owns the PHY.

[ ... ]

> @@ -7478,11 +7494,16 @@ static int __igc_shutdown(struct pci_dev *pdev, b=
ool *enable_wake,
>  	u32 wufc =3D runtime ? IGC_WUFC_LNKC : adapter->wol;
>  	struct igc_hw *hw =3D &adapter->hw;
>  	u32 ctrl, rctl, status;
> -	bool wake;
> +	bool wake, supports_10m;
> =20
>  	rtnl_lock();
>  	netif_device_detach(netdev);
> =20
> +	/* Check if both ends of the link support 10 Mbps mode.
> +	 * Needs to be done before possible PHY reset in __igc_close().
> +	 */
> +	supports_10m =3D igc_phy_supports_10mbps(hw);

[Severity: Medium]
Can calling igc_phy_supports_10mbps() here stall rtnl_lock() for seconds on=
 an
offline PCIe device?

When the device is surprise-removed (for example, unplugging a Thunderbolt
dock), rd32(IGC_SWSM) returns ~0U and igc_phy_supports_10mbps() reaches
igc_get_hw_semaphore_i225() via igc_read_phy_reg_gpy() ->
igc_acquire_phy_base() -> igc_acquire_swfw_sync_i225().

igc_get_hw_semaphore_i225() loops hw->nvm.word_size + 1 times calling
usleep_range(500, 600) twice via clear_semaphore_once, stalling global
rtnl_lock() for up to ~36 seconds and blocking all network control-plane
operations.

Even on a present device, this performs up to four PHY semaphore and MDIC
reads under rtnl_lock() when wake is disabled and supports_10m is discarded.
Guarding the query with pci_device_is_present(pdev) and skipping it when
!(wufc || adapter->en_mng_pt) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230074104.1191=
843-1-dima.ruinskiy@intel.com?part=3D1
