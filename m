Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278D7606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 11:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yk/IM2QU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGAvW4ci
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 02CFC40627;
	Tue, 15 Dec 2026 11:00:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6gPNagVKMHkc; Tue, 15 Dec 2026 11:00:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD14840A8B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797332426;
	b=cj3Qp0sSyCHWLmzSJUxEBMcP1TrqbT+HmE7CAmQSMEZ5yJpfUjES/ZFPZ4hhGAeMWFa0
	 26aQVe2zkb9AfGAYh1tOe0PH5H1BDfrWMrrolHxa4HOvsothnRW8eDTsMxuCbvrqHYFr7
	 9ffHT5KfuktgN/Day06m+02fBfLciBt8I10zaNbg9PAGccR65iOz9svxonRMtOh8l6nIU
	 QMc8smGm4TsPV8PCYFQCTwd5xv5fFzcKe1plkeMLl23Hf1PcewsLD+EekgOfztK1YTgMX
	 nj8iYGGAMdE3DNkZIPP4KXu/B/YGas/cfmmPxOHoCDvycfArknRt1ud24y9b+IQ4njA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797332426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=BDNEb7RPjJVHrsTkcEKSwUbSyzgUWB35MP+su4/OhEk=;
	b=BDSEXNL07rFb3IpaD7eKo+CV1Frx2lA+pOUhzhS6Q9aNshJYZJrujWlvqwLtCq/519JT
	 QFTrZFYAHEV8KWsNJi1uH5ESUrLOcTq232mR+8bk22W20wUATPcRttmxHWoI30p7rgrvO
	 fiUiInzGIP2A7T9AxoAQs23fQYo03i4zvOvqUc9VqRpeCMvGXMe5in7Y3Gz8wHAZd192w
	 UJf6mBrvh54pjYAYr3e1LFqI5b9d9ZkhzQ9uLu42zRJJFFnlbBK4Q0wIAxjyR+WrzoiOe
	 6khGVNF2B9VIBBewcprVcX/RqeKyqrItBS5wTM7jhlUIZXW6ci52FUM2Wfmn9sYbvOw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGAvW4ci;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797332426;
	bh=BDNEb7RPjJVHrsTkcEKSwUbSyzgUWB35MP+su4/OhEk=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=yk/IM2QUZQ5adnoMJkwZ2Se6qt6mpPYf9UQT73GOs/c73Fot1jRytUJIR3LlpQ8DK
	 FM501jQUM/y/Cec2RuHLv6bCKI1AGUIqHQTK68PHsbiII8yi8+LOvaExKGDasbOKOS
	 MGvYR1iYhbInmKGC3RrgOHKcIC9RwZBB2BQxLBN3S7hBuPusDgjsSvdMTYoN+1IG9a
	 q+tYWWq5e845n04tQT1Uujoz7wvBGj29sU9fH8NjZ05naXTGnK7s2f584vRrXbAvkP
	 K6VtJTFE4KJFBNSuk/ZlO9C4RJwnJ7oLKDlN6GbEiUnQfwrg9gZJW6yUS5vpy65Lpr
	 lpFSlPbUuZQMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD14840A8B;
	Tue, 15 Dec 2026 11:00:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2484D364
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 11:00:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 21E9D40A97
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 11:00:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BXPVcuHPeggw for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 11:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CFE3940627
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=JGAvW4ci
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CFE3940627
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 11:00:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9900620F6;
 Tue, 15 Dec 2026 11:00:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DE11F00936;
 Tue, 15 Dec 2026 11:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332421;
 bh=BDNEb7RPjJVHrsTkcEKSwUbSyzgUWB35MP+su4/OhEk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JGAvW4cigfl/4zeavZTaptiQJjZSE0g3vCa30Fw7sYIwAXYXr0cwmTKoBIEUvvjFV
 gtFj/oECJZbpbZzKNPNiWl4CKwCdhJ0iBeGaDZcasolobtVkDd1M5oxvr0nQQdGsox
 hFknN8KrCCp1+sccCpCg+OOYiilO3NfGILhLq/D+OFkUTENXQg2fJ8jGDs7LRC1v47
 ud6uaSX8TToPVZR1lfXLDnnYQgeZLbIuqtYgZMDfgTEJlbITTvTvC5stY0cU/IYmpM
 KF+bpYxd4hFK9BrbwjewXrPRQGXr4b2wcRRJjSHt38haQM+hZ/kd/P2T57CYifUAuQ
 OvhrmmYgJE7wg==
Message-ID: <sashiko-outbox-270442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v4] ixgbe: E610: force phy link to get down
 when interface is down
To: "Jedrzej Jagielski" <jedrzej.jagielski@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215101757.952347-1-jedrzej.jagielski@intel.com>
References: <20261215101757.952347-1-jedrzej.jagielski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:00:19 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ixgbe: ixgbe_prepare_phy_link_for_wol() leaves copper PHY in
  low-power mode
- [Medium] ixgbe: ixgbe_setup_phy_link_e610() skips disabling link when
  phy_type matches
- [Medium] ixgbe: TOCTOU race on IXGBE_ACI_PHY_ENA_LINK in unlocked E610
  PHY config
- [Medium] ixgbe: ixgbe_set_phy_power_e610() returns early before
  updating link bit
- [Medium] ixgbe: toggling link-down-on-close triggers unnecessary
  ixgbe_reinit_locked()
- [Medium] ixgbe: link-down-on-close broken on suspend, resume, AER, and
  reset paths
- [Medium] ixgbe: ixgbe_handle_link_down() leaves link_up and link_speed
  stale on close
- [Medium] ixgbe: ixgbe_close() disables PHY link on detached device or
  after error
- [Low] ixgbe: ixgbe_open() error path calls ixgbe_disable_phy_link()
  unguarded
--

commit 478c7e5c905d87a519db348b8eceaebcf0484e14
Author: Jedrzej Jagielski <jedrzej.jagielski@intel.com>

ixgbe: E610: force phy link to get down when interface is down

This commit adds a "link-down-on-close" ethtool private flag for E610
adapters to disable the PHY link via ACI when the interface is closed,
with mutual exclusion against Wake-on-LAN.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c b/drivers/net/=
ethernet/intel/ixgbe/ixgbe_e610.c
> index 4edb22ac24fde..eba8abaca877a 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
> @@ -1818,6 +1818,73 @@ void ixgbe_fc_autoneg_e610(struct ixgbe_hw *hw)
>  	hw->fc.current_mode =3D hw->fc.requested_mode;
>  }
> =20
> +bool ixgbe_is_phy_link_down(struct ixgbe_hw *hw)
> +{
> +	struct ixgbe_adapter *adapter =3D hw->back;
> +
> +	return (adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE) &&
> +	       !netif_running(adapter->netdev);
> +}

[Severity: Medium]
Can link-down-on-close be bypassed on suspend/shutdown and on offline
reset paths?

__ixgbe_shutdown() detaches the netdev while leaving netif_running()
true and bypasses ixgbe_close().  As a result, set_phy_power(hw, false)
on copper E610 sees ixgbe_is_phy_link_down() return false and sets
IXGBE_ACI_PHY_ENA_LINK, while non-copper E610 never disables the link.

In addition, ixgbe_resume(), ixgbe_io_slot_reset(), and offline
ixgbe_reset() paths do not call ixgbe_disable_phy_link() while closed,
leaving the firmware-default link up on non-copper E610 devices.

[ ... ]

> +int ixgbe_prepare_phy_link_for_wol(struct ixgbe_hw *hw)
> +{
> +	struct ixgbe_aci_cmd_get_phy_caps_data pcaps =3D {};
> +	struct ixgbe_aci_cmd_set_phy_cfg_data pcfg =3D {};
> +	struct ixgbe_adapter *adapter =3D hw->back;
> +	int err;
> +
> +	if (adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE)
> +		return -ENOLINK;
> +
> +	err =3D ixgbe_aci_get_phy_caps(hw, false, IXGBE_ACI_REPORT_ACTIVE_CFG,
> +				     &pcaps);
> +	if (err)
> +		return err;
> +
> +	if (pcaps.caps & IXGBE_ACI_PHY_ENA_LINK)
> +		return 0;
> +
> +	ixgbe_copy_phy_caps_to_cfg(&pcaps, &pcfg);
> +
> +	pcfg.caps |=3D IXGBE_ACI_PHY_ENA_LINK | IXGBE_ACI_PHY_ENA_AUTO_LINK_UPD=
T;
> +
> +	return ixgbe_aci_set_phy_cfg(hw, &pcfg);
> +}

[Severity: Medium]
Does ixgbe_prepare_phy_link_for_wol() leave copper E610 PHYs in
low-power mode?

Closing a copper E610 interface without WoL calls
ixgbe_set_phy_power_e610(hw, false) in ixgbe_reset(), setting
IXGBE_ACI_PHY_ENA_LOW_POWER.

If link-down-on-close is then cleared and WoL is enabled while the
interface stays closed, this function preserves
IXGBE_ACI_PHY_ENA_LOW_POWER (and returns early when
IXGBE_ACI_PHY_ENA_LINK is already set), so WoL fails to wake the port.

[ ... ]

> @@ -2167,6 +2238,12 @@ int ixgbe_setup_phy_link_e610(struct ixgbe_hw *hw)
>  		phy_type_high |=3D IXGBE_PHY_TYPE_HIGH_10G_USXGMII;
>  	}
> =20
> +	/* If IXGBE_ACI_PHY_ENA_LINK has been explicitly disabled that means
> +	 * we need to force PHY link UP state during PHY link setup
> +	 */
> +	force_on_required =3D !ixgbe_is_phy_link_down(hw) &&
> +			    !(pcfg.caps & IXGBE_ACI_PHY_ENA_LINK);
> +
>  	/* Mask the set values to avoid requesting unsupported link types. */
>  	phy_type_low &=3D sup_phy_type_low;
>  	pcfg.phy_type_low =3D cpu_to_le64(phy_type_low);
> @@ -2175,8 +2252,11 @@ int ixgbe_setup_phy_link_e610(struct ixgbe_hw *hw)
> =20
>  	if (pcfg.phy_type_high !=3D pcaps.phy_type_high ||
>  	    pcfg.phy_type_low !=3D pcaps.phy_type_low ||
> -	    pcfg.caps !=3D pcaps.caps) {
> -		pcfg.caps |=3D IXGBE_ACI_PHY_ENA_LINK;
> +	    pcfg.caps !=3D pcaps.caps || force_on_required) {

[Severity: Medium]
Can ixgbe_setup_phy_link_e610() skip disabling the PHY link when
phy_type_low and phy_type_high already match active firmware caps?

pcfg.caps is copied from pcaps.caps and unmodified before the check, and
force_on_required only covers enabling the link.

When a transceiver is reinserted while closed with link-down-on-close
enabled, firmware re-enables IXGBE_ACI_PHY_ENA_LINK and
ixgbe_check_media_subtask() calls here, skipping ixgbe_aci_set_phy_cfg()
and leaving the link up.

Updating IXGBE_ACI_PHY_ENA_LINK in pcfg.caps before the comparison would
handle both transitions symmetrically via pcfg.caps !=3D pcaps.caps.

> +		if (ixgbe_is_phy_link_down(hw))
> +			pcfg.caps &=3D ~IXGBE_ACI_PHY_ENA_LINK;
> +		else
> +			pcfg.caps |=3D IXGBE_ACI_PHY_ENA_LINK;
>  		pcfg.caps |=3D IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
> =20
>  		err =3D ixgbe_aci_set_phy_cfg(hw, &pcfg);

[Severity: Medium]
Is there a TOCTOU race on IXGBE_ACI_PHY_ENA_LINK between unlocked E610
PHY configuration paths and interface open/close?

hw->aci.lock only serializes individual ACI commands, not the
get_phy_caps/set_phy_cfg read-modify-write.  In ixgbe_service_task(),
ixgbe_check_media_subtask() runs before rtnl_lock() is acquired and does
not synchronize with ixgbe_close() or ixgbe_open():

CPU0 (rtnl_lock)                     CPU1 (ixgbe_service_task)
                                     ixgbe_check_media_subtask()
                                       ...
                                       ixgbe_setup_phy_link_e610()
                                         ixgbe_aci_get_phy_caps()
                                         ixgbe_is_phy_link_down() =3D=3D fa=
lse
                                         pcfg.caps |=3D ENA_LINK
__dev_close_many()
  clear __LINK_STATE_START
  ixgbe_close()
    ixgbe_disable_phy_link()
                                         ixgbe_aci_set_phy_cfg(&pcfg)
                                           <-- re-enables PHY link

The reverse interleaving can also disable the link on a newly opened
interface, and ixgbe_probe() (setup_eee after register_netdev()) and
__ixgbe_shutdown() (set_phy_power after rtnl_unlock()) perform the same
unlocked read-modify-write.

[ ... ]

> @@ -2221,7 +2301,10 @@ int ixgbe_set_phy_power_e610(struct ixgbe_hw *hw, =
bool on)
>  	if (phy_caps.caps =3D=3D phy_cfg.caps)
>  		return 0;
> =20
> -	phy_cfg.caps |=3D IXGBE_ACI_PHY_ENA_LINK;
> +	if (ixgbe_is_phy_link_down(hw))
> +		phy_cfg.caps &=3D ~IXGBE_ACI_PHY_ENA_LINK;
> +	else
> +		phy_cfg.caps |=3D IXGBE_ACI_PHY_ENA_LINK;
>  	phy_cfg.caps |=3D IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
> =20
>  	return ixgbe_aci_set_phy_cfg(hw, &phy_cfg);

[Severity: Medium]
Does the early return when phy_caps.caps =3D=3D phy_cfg.caps skip updating
IXGBE_ACI_PHY_ENA_LINK?

If a closed copper E610 port is already in low-power mode with the link
enabled, enabling link-down-on-close and triggering ixgbe_reset() hits
this early return and leaves the link up.  Updating
IXGBE_ACI_PHY_ENA_LINK before the comparison would cover both bits.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/n=
et/ethernet/intel/ixgbe/ixgbe_ethtool.c
> index 5197b07ab9b68..ccc049178010e 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c

[ ... ]

> @@ -3840,6 +3857,19 @@ static int ixgbe_set_priv_flags(struct net_device =
*netdev, u32 priv_flags)
>  	if (priv_flags & IXGBE_PRIV_FLAGS_VF_IPSEC_EN)
>  		flags2 |=3D IXGBE_FLAG2_VF_IPSEC_ENABLED;
> =20
> +	flags2 &=3D ~IXGBE_FLAG2_LINK_DOWN_ON_CLOSE;
> +	if (priv_flags & IXGBE_PRIV_LINK_DOWN_ON_CLOSE) {
> +		if (adapter->hw.mac.type !=3D ixgbe_mac_e610) {
> +			e_info(probe, "Cannot set private flags: Feature supported only for E=
610 devices\n");
> +			return -EOPNOTSUPP;
> +		}
> +		if (adapter->wol) {
> +			e_info(probe, "Cannot enable link-down-on-close while Wake-on-LAN is =
enabled\n");
> +			return -EBUSY;
> +		}
> +		flags2 |=3D IXGBE_FLAG2_LINK_DOWN_ON_CLOSE;
> +	}
> +
>  	flags2 &=3D ~IXGBE_FLAG2_AUTO_DISABLE_VF;

[Severity: Medium]
Should toggling IXGBE_FLAG2_LINK_DOWN_ON_CLOSE avoid calling
ixgbe_reinit_locked() at the end of ixgbe_set_priv_flags()?

Because link-down-on-close only affects closed interfaces, falling
through to ixgbe_reinit_locked() on a running port unnecessarily flaps
the link, drops in-flight traffic, resets VFs, and sleeps 2 seconds
under rtnl_lock() when SR-IOV is enabled.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/=
ethernet/intel/ixgbe/ixgbe_main.c
> index d44e0f909c3bd..6c49e693c454f 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> @@ -7487,6 +7487,9 @@ int ixgbe_open(struct net_device *netdev)
>  	ixgbe_free_all_tx_resources(adapter);
>  err_setup_tx:
>  	ixgbe_reset(adapter);
> +	/* ixgbe_reset() may have re-enabled the link */
> +	if ((adapter->flags2 & IXGBE_FLAG2_LINK_DOWN_ON_CLOSE))
> +		ixgbe_disable_phy_link(hw);
> =20
>  	return err;
>  }

[Severity: Low]
Should this check !ixgbe_removed(hw->hw_addr) before calling
ixgbe_disable_phy_link(hw)?

Unlike ixgbe_reset(), ixgbe_disable_phy_link() does not bail out on a
removed device, so an all-ones read of IXGBE_PF_HICR is treated as
-EBUSY and triggers 3x10ms ACI retries under rtnl_lock().

Also, because netif_running() is still true during ndo_open() unwind,
ixgbe_reset() calls set_phy_power(hw, true) on copper E610 ports and
ixgbe_disable_phy_link() leaves low-power mode cleared.

> @@ -7510,6 +7513,20 @@ static void ixgbe_close_suspend(struct ixgbe_adapt=
er *adapter)
>  	ixgbe_free_all_rx_resources(adapter);
>  }
> =20
> +static void ixgbe_handle_link_down(struct ixgbe_adapter *adapter)
> +{
> +	struct net_device *netdev =3D adapter->netdev;
> +
> +	if (test_bit(__IXGBE_PTP_RUNNING, &adapter->state))
> +		ixgbe_ptp_start_cyclecounter(adapter);
> +
> +	e_info(drv, "NIC Link is Down\n");
> +	netif_carrier_off(netdev);
> +
> +	/* ping all the active vfs to let them know link has changed */
> +	ixgbe_ping_all_vfs(adapter);
> +}

[Severity: Medium]
Does ixgbe_handle_link_down() leave adapter->link_up and
adapter->link_speed stale when called from ixgbe_close()?

Those fields are still only cleared in ixgbe_watchdog_link_is_down(),
and the watchdog does not run while closed to refresh them.
ixgbe_send_vf_link_status() then reports the old link-up state and speed
to VFs, and ixgbe_ndo_set_vf_bw() also acts on the stale link state.

> @@ -7532,6 +7549,17 @@ int ixgbe_close(struct net_device *netdev)
> =20
>  	ixgbe_fdir_filter_exit(adapter);
> =20
> +	/* internal close/open cycles keep netif_running() true */
> +	if (ixgbe_is_phy_link_down(&adapter->hw)) {
> +		int err;
> +
> +		err =3D ixgbe_disable_phy_link(&adapter->hw);
> +		if (err)
> +			e_err(drv, "Cannot set PHY link down\n");
> +
> +		ixgbe_handle_link_down(adapter);
> +	}
> +
>  	ixgbe_release_hw_control(adapter);
> =20
>  	return 0;

[Severity: Medium]
Should this block be guarded by netif_device_present(netdev), and should
ixgbe_handle_link_down() be skipped when ixgbe_disable_phy_link() fails?

When ixgbe_close() runs on a suspended or detached device (for example
after __ixgbe_shutdown() or on an ixgbe_io_resume() error), the ACI MMIO
read returns 0xFFFFFFFF, which can falsely trigger ixgbe_remove_adapter()
and stall for 3x10ms in -EBUSY retries under rtnl_lock().

Calling ixgbe_handle_link_down() on error also logs "NIC Link is Down"
and pings VFs even though disabling the PHY link failed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215101757.9523=
47-1-jedrzej.jagielski@intel.com?part=3D1
