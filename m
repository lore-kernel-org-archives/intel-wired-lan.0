Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55517606A335
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 13:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=j9Z7almN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LksGQJ3J
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CE9580892;
	Mon, 21 Dec 2026 13:01:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3U8ZF-W-IykO; Mon, 21 Dec 2026 13:01:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04C448085D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797858107;
	b=R9B23jBD2lRq3KwTu4RC3suJiY6uTZb46I2giEevubA3R2Zp+fPhKi1pHCiEBo/Uu2ix
	 RLBlRlzgHMCePVf3HHTNapTznIsgRGbpxX1PGM8gl5o84xW8DfU5U3ikFvrGflSVcg1mE
	 48F1ENqWqp+4p2TjPQAqRTZ38Fw82e8QP0cDMH2UiPwWt7rXgDA5NN7tDuMty0Pr/hjuT
	 L4w9AjTpG0VYDvJEtja0gkL/RdFneGCbv0XztLzV0iznHn5pufvz7vbcPsvLGiTHRgRU/
	 jrvlPOYQj98Eo2ErC8nqwzq1jyK3dw0EOdbxHUhnp40RT/3dJBqFUxB5OY6jdMTQOEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=PFtOcX0mBa6tQQfYUcmYna6pgOlWzN9eyUZdgeWSRoI=;
	b=tbhY49+SXjxgGVYy0uMJI80ri4peVA6OwhlZDyRmn0dSiZvSZ1sspYtHMv03fNgz3DHP
	 oSjgfRu3k/DdFxkMl6RvBMf5yBVgGRWOBSozxzGWzJJYHRDdIZ6/qNp7oMcvctoM9bwy+
	 LgzOrAZTYDhqVky0YEnru2eXVTjwZpbDqm4K9bBMBWrfy7ZWjz8X102nq5oRq+VOWKnvh
	 YCqzxz7kb/5uNOepivgEYGXj79hwCbzFy1iQlL0bISdSzD34ReURr6F9sId+FZhaODQA5
	 dc2qaqKkWrz1j/T2E6rK9JM6JPnJ+kntBXZQJqOsvcPy1HW6s78jkDnhON39aLSk1Aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797858107;
	bh=PFtOcX0mBa6tQQfYUcmYna6pgOlWzN9eyUZdgeWSRoI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=j9Z7almNUr8VfK7oSXPaxZiwF7B3Y6DLqMAM/RoRn1IG1kmp1ea1fgnAPjZlLeY7T
	 T+ZrJMjkLm27y6P3SKUsxtGqZW9y+EbTmsNNuutz1FCl7YTV4UzrX/84uG8oEVVkni
	 +0JtoOcdnMw616wm0qpgkz11yZyokVddFDXtSLrjiDy0r8qQq3b74w/JSVwXkr4uDO
	 LLcRZoHwvAqWPDW1gW4C7jXS4rNhKUUV9hkqvCPXLubCgBL36jCgA6yTstJ8bqjIRY
	 JvC/PK1xhH90Rf+P2ERRuVJSzw1BTgiN3h3i0laZG8yOGdlgUArRbcNi+K+tsiu6TS
	 M9jZ9X9Z7s6yQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04C448085D;
	Mon, 21 Dec 2026 13:01:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B828025C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 13:01:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9D52D40336
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 13:01:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RSYqs5fnX7wW for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 13:01:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5C23740248
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LksGQJ3J
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5C23740248
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 13:01:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6C4FB4101D;
 Mon, 21 Dec 2026 13:01:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34FD81F000DA;
 Mon, 21 Dec 2026 13:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797858103;
 bh=PFtOcX0mBa6tQQfYUcmYna6pgOlWzN9eyUZdgeWSRoI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LksGQJ3JL7U7qOjp8N0uj+h+CtBT6LXc9hdVP3qtQ5G1GZt5ARrBZ4jBYRNHeFynA
 9St2Qle+KnYsFIX9tNTd/2c/qqCKnDKZcs/069nyVUa0CzY8ZTM1gfKwiKG+IEMDSU
 39rc/YB281OuGGlBnO4Nwni9xHrgGTlE4l5TKX/qI4Q3k29MAMBCuo66UgnHGtRAlN
 wyew5TQzYELm2WBZqD6k4WImDexD78Zu96e7vVqeTmtZ9M2AzuMnbOcJ2PDABsPtkk
 fdW0JIaPkj6tScpv+Szill4P17a8EFDvQWzQ+XyhzXcOTmeA3EwhSB9MYKjCyQnvF8
 O8IQnNIzFEBbQ==
Message-ID: <sashiko-outbox-281648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5] ixgbe: E610: force phy link to get down
 when interface is down
To: "Jedrzej Jagielski" <jedrzej.jagielski@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261221121708.1124760-1-jedrzej.jagielski@intel.com>
References: <20261221121708.1124760-1-jedrzej.jagielski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:01:42 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ixgbe: toggling link-down-on-close triggers unnecessary
  ixgbe_reinit_locked()
- [Medium] ixgbe: ixgbe_close() leaves link_up/link_speed stale and
  ignores link-down err
- [Medium] ixgbe: non-copper E610 PHY link re-enabled after reset,
  resume, or EMP reload
- [Medium] ixgbe: TOCTOU race in unlocked E610 ACI PHY config
  read-modify-write paths
- [Medium] ixgbe: E610 __ixgbe_shutdown() keeps PHY link up with
  link-down-on-close
- [Medium] ixgbe: E610 non-copper ixgbe_reset() leaves PHY link up when
  closed
- [Medium] ixgbe: ixgbe_prepare_phy_link_for_wol() leaves copper PHY in
  low-power mode
- [Medium] ixgbe: ixgbe_close() disables PHY link on detached device or
  after error
- [Low] ixgbe: ixgbe_open() error path calls ixgbe_disable_phy_link()
  unguarded
--

commit 0f16190d9b77a1ba1a22c00252237c5628b63a3b
Author: Jedrzej Jagielski <jedrzej.jagielski@intel.com>

ixgbe: E610: force phy link to get down when interface is down

This commit adds an ethtool private flag, link-down-on-close, for E610
devices to disable the PHY link when the interface is closed, makes E610
PHY configuration helpers respect it, and enforces mutual exclusion with
Wake-on-LAN.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c b/drivers/net/=
ethernet/intel/ixgbe/ixgbe_e610.c
> index a6dc214f77715..380c4a878e8ba 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c
> @@ -1822,6 +1822,82 @@ void ixgbe_fc_autoneg_e610(struct ixgbe_hw *hw)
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
Does checking only !netif_running(adapter->netdev) keep the PHY link up
during system suspend and shutdown?

In __ixgbe_shutdown(), netif_device_detach() and ixgbe_close_suspend()
run without clearing __LINK_STATE_START, so netif_running() stays true
throughout suspend and power-off.  On copper E610, set_phy_power(hw,
false) at the end of __ixgbe_shutdown() then actively sets
IXGBE_ACI_PHY_ENA_LINK; on non-copper E610, set_phy_power is NULL and
nothing disables the PHY link before entering D3hot.

> +static void ixgbe_handle_phy_ena_bit(struct ixgbe_hw *hw,
> +				     struct ixgbe_aci_cmd_set_phy_cfg_data *cfg)
> +{
> +	if (ixgbe_is_phy_link_down(hw))
> +		cfg->caps &=3D ~IXGBE_ACI_PHY_ENA_LINK;
> +	else
> +		cfg->caps |=3D IXGBE_ACI_PHY_ENA_LINK;
> +}

[Severity: Medium]
Can a firmware EMP reload or reset re-enable the PHY link on a closed
E610 interface?

Unlike the helpers updated here, ixgbe_setup_fc_e610() does not call
ixgbe_handle_phy_ena_bit(), and ixgbe_devlink_reload_empr_finish() does
not re-disable the PHY link when !netif_running(netdev).  When firmware
reloads its default PHY configuration with IXGBE_ACI_PHY_EN_LINK set on
devlink EMP reload, or on non-copper E610 resume or AER slot reset
where set_phy_power is NULL, the physical link comes back up on a
closed port.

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
low-power mode when WoL is enabled on a closed interface?

Closing a copper E610 interface with link-down-on-close enabled (which
forces WoL off) runs ixgbe_reset() -> ixgbe_set_phy_power_e610(hw,
false), setting IXGBE_ACI_PHY_ENA_LOW_POWER.  If the user then clears
link-down-on-close and enables WoL without re-opening the interface,
this function copies pcaps.caps verbatim without clearing
IXGBE_ACI_PHY_ENA_LOW_POWER (and also returns early if
IXGBE_ACI_PHY_ENA_LINK is already set), which can prevent WoL from
waking the host.

[ ... ]

> @@ -2177,10 +2253,11 @@ int ixgbe_setup_phy_link_e610(struct ixgbe_hw *hw)
>  	phy_type_high &=3D sup_phy_type_high;
>  	pcfg.phy_type_high =3D cpu_to_le64(phy_type_high);
> =20
> +	ixgbe_handle_phy_ena_bit(hw, &pcfg);
> +
>  	if (pcfg.phy_type_high !=3D pcaps.phy_type_high ||
>  	    pcfg.phy_type_low !=3D pcaps.phy_type_low ||
>  	    pcfg.caps !=3D pcaps.caps) {
> -		pcfg.caps |=3D IXGBE_ACI_PHY_ENA_LINK;
>  		pcfg.caps |=3D IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
> =20
>  		err =3D ixgbe_aci_set_phy_cfg(hw, &pcfg);

[Severity: Medium]
Can ixgbe_setup_phy_link_e610() race with ixgbe_close() and commit a
stale IXGBE_ACI_PHY_ENA_LINK bit?

hw->aci.lock only serializes individual ACI commands, not the
get_phy_caps -> modify -> set_phy_cfg sequence, and
ixgbe_service_task() runs ixgbe_check_media_subtask() ->
ixgbe_non_sfp_link_config() -> ixgbe_setup_phy_link_e610() outside
rtnl_lock() without checking __IXGBE_DOWN:

CPU0 (rtnl_lock)                  CPU1 (service_task)
----------------                  -------------------
                                  ixgbe_check_media_subtask()
                                    ixgbe_setup_phy_link_e610()
                                      ixgbe_aci_get_phy_caps(...)
                                      ixgbe_handle_phy_ena_bit(...)
                                        /* netif_running() is true */
ixgbe_close()
  ixgbe_disable_phy_link()
    ixgbe_aci_set_phy_cfg(...)
      /* clears PHY_ENA_LINK */
                                      ixgbe_aci_set_phy_cfg(...)
                                        <-- re-enables PHY link

The reverse ordering can disable the PHY link on a newly opened
interface or after enabling WoL; ixgbe_probe() also calls
hw->mac.ops.setup_eee() after register_netdev() without rtnl_lock().

> @@ -2221,11 +2298,12 @@ int ixgbe_set_phy_power_e610(struct ixgbe_hw *hw,=
 bool on)
>  	else
>  		phy_cfg.caps |=3D IXGBE_ACI_PHY_ENA_LOW_POWER;
> =20
> -	/* PHY is already in requested power mode. */
> +	ixgbe_handle_phy_ena_bit(hw, &phy_cfg);
> +
> +	/* PHY is already in requested power and link state. */
>  	if (phy_caps.caps =3D=3D phy_cfg.caps)
>  		return 0;
> =20
> -	phy_cfg.caps |=3D IXGBE_ACI_PHY_ENA_LINK;
>  	phy_cfg.caps |=3D IXGBE_ACI_PHY_ENA_AUTO_LINK_UPDT;
> =20
>  	return ixgbe_aci_set_phy_cfg(hw, &phy_cfg);

[Severity: Medium]
Does ixgbe_reset() leave the PHY link up on closed non-copper E610
devices?

ixgbe_init_phy_ops_e610() only assigns ixgbe_set_phy_power_e610() for
copper media and sets phy->ops.set_phy_power to NULL for SFP+, fiber,
and backplane devices.  When ixgbe_reset() runs while the interface is
closed (for example in ixgbe_resume(), ixgbe_io_slot_reset(), or
offline ethtool resets), ixgbe_setup_fc_e610() does not clear
IXGBE_ACI_PHY_ENA_LINK and set_phy_power is skipped, leaving the
physical link up.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/n=
et/ethernet/intel/ixgbe/ixgbe_ethtool.c
> index a0fb51ea3e0ff..0b943631b759c 100644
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
Is calling ixgbe_reinit_locked() when only
IXGBE_FLAG2_LINK_DOWN_ON_CLOSE changes unnecessary?

Because ixgbe_reinit_locked() never clears __LINK_STATE_START,
netif_running() stays true throughout the reinit and
ixgbe_is_phy_link_down() always returns false, so no PHY link
configuration actually changes (contrary to the commit message).
Instead, toggling the flag on a running interface causes a link flap,
packet drops, XDP synchronize_rcu() stalls, and a 2-second msleep()
under rtnl_lock() when SR-IOV is enabled; ice_set_priv_flags() toggles
the flag without resetting a running port.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/=
ethernet/intel/ixgbe/ixgbe_main.c
> index 04f12af2cb4ca..87991b98c6db9 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
> @@ -7519,6 +7519,9 @@ int ixgbe_open(struct net_device *netdev)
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
Should this ixgbe_disable_phy_link() call be guarded with
!ixgbe_removed(hw->hw_addr)?

ixgbe_reset() returns early on a removed device, whereas
ixgbe_disable_phy_link() will read 0xFFFFFFFF from IXGBE_PF_HICR, which
ixgbe_aci_send_cmd() treats as LIBIE_AQ_RC_EBUSY and retries three
times with 10 ms sleeps under rtnl_lock().  In addition, because
__LINK_STATE_START is still set until ixgbe_open() returns,
ixgbe_reset() calls set_phy_power(hw, true) on copper E610 and
ixgbe_disable_phy_link() leaves IXGBE_ACI_PHY_ENA_LOW_POWER cleared.

> @@ -7542,6 +7545,20 @@ static void ixgbe_close_suspend(struct ixgbe_adapt=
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
Does calling ixgbe_handle_link_down() from ixgbe_close() leave
adapter->link_up and adapter->link_speed stale?

Clearing adapter->link_up and adapter->link_speed, along with the
if (!netif_carrier_ok(netdev)) guard, stayed in
ixgbe_watchdog_link_is_down().  Because the watchdog and link status
events are stopped while closed, E610 VF link queries
(ixgbe_send_vf_link_status()) and ixgbe_ndo_set_vf_bw() still see the
old link_up and link_speed values, and ixgbe_close() logs "NIC Link is
Down" even if the link was already down or ixgbe_disable_phy_link()
failed.

> @@ -7564,6 +7581,17 @@ int ixgbe_close(struct net_device *netdev)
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

[Severity: Medium]
Should this block stay inside the netif_device_present(netdev) guard
and skip ixgbe_handle_link_down() when ixgbe_disable_phy_link() fails?

Paths such as ixgbe_io_resume() call dev_close() -> ixgbe_close()
before netif_device_attach().  Calling ixgbe_disable_phy_link() on a
detached or offline device reads 0xFFFFFFFF from IXGBE_PF_HICR,
triggering ixgbe_check_remove() and 3x10 ms -EBUSY retries under
rtnl_lock(), and then unconditionally runs ixgbe_handle_link_down()
which logs "NIC Link is Down" right after the error and touches VF
mailbox registers via ixgbe_ping_all_vfs().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221121708.1124=
760-1-jedrzej.jagielski@intel.com?part=3D1
