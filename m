Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBB1606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 13:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NFRPApSK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/Zn6//F
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 656AB40ADB;
	Fri, 11 Dec 2026 13:06:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iCqwgimVjwNR; Fri, 11 Dec 2026 13:05:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A22D40AE1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994359;
	b=VOsrnYIbGMEokfdx4v8EEY6BaCYImXzyfmRSiinYXQjLgUaIio3FsaLD6c2vPu3tSwXI
	 GjitaQ2hRkiTQEcM+XSIX4qEM07e+KUfLT5VTA+UqYgtQb0e+qEQLzOenkZd2KYf7etLl
	 AAzOsXM+X18QMCY/KXLQXzo5eoLAinRYjO5nGQ7ZwGLgGOstSYSyF7RV7syLZxZngv5ra
	 i7Pt1qL2IYH5kkhLUBuVfYYddRK/L4kkk5VPJ9hMUIiT3qoMRI4wN7WAU7kcKql4Gogqa
	 XkWLAsgvhDK59q5GJ63JT6yWLq6BWc23oUwhre13hqLP6whzKKEmcaAeuvNX43W6HYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994359;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=t2u/zrVTXN+4QjXeRfUAZCqtl+Xq4KBAS4Tr+eGH+PQ=;
	b=MMkHawLXYYCV+JtqV/TRZ1jXBV0bI8oUCO8lr6LwBQCjGkhk/fIbZB0A4ByyJ9UKx4M/
	 DcoE5fq0Zv4wWv3jxqegqJun0TWO5Fm8+e8S3dqhflDoKG/oEaNUxly/QjFCUeJHo64z5
	 a6RANu0bFY1Ws7skvD7irx+6CiiSwUornY0G3BF/fUM505WPeKHsQbTJHjani0Fy1XEt+
	 BhjoJe5I0cnz8H+43af6ymDxqSxsBPADDjRMW3bySHGq8We5v0Il8BuAIqsb4o3QK724Z
	 8fy1ncZpPhfQlJfXF7IeidlfY3Mq8stCO2kSRp1IkHzazmx1bWy7Fd2e1ZnfkO96stw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/Zn6//F";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796994359;
	bh=t2u/zrVTXN+4QjXeRfUAZCqtl+Xq4KBAS4Tr+eGH+PQ=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=NFRPApSKK0D7OymYu98gbqVBKkRZPPQSrRx3vTH/6H0HriE3j3MOYYg0dHXkuag3U
	 MJWDxoTfaCCdQQyfaZ0/q0FLZHC2+7Eo8joj5AnLqMM+v/7o3vEopCENXPyWgQin/G
	 s6Yq8jktbzBxKxaPCeuLNzFpQ89wZh7xwNF2FGHoZynmoWcI3Je1Q5FJuWv8K/FhAM
	 mgxPAJFtIqR070Kw/G3PdMQDgbwpMFD9D14WPu1qMqy+RCMjXz3DtUYINxwbim9hBH
	 vdDWkYOV2PeSHNnFhU7nNzkAnOVn1C6eGkwerJzeYXa+ltl1I0P7tKeag5nxru8uQE
	 4UK8JTgb6sVhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A22D40AE1;
	Fri, 11 Dec 2026 13:05:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CDEB111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 13:05:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3EB3740AE1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 13:05:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vUh4ECZYkGHF for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 13:05:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FE5840ADB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=V/Zn6//F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FE5840ADB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 13:05:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 082CD437A3;
 Fri, 11 Dec 2026 13:05:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD72E1F00A17;
 Fri, 11 Dec 2026 13:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796994355;
 bh=t2u/zrVTXN+4QjXeRfUAZCqtl+Xq4KBAS4Tr+eGH+PQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=V/Zn6//FkUzD29+ijRD/Cx9m78PIwqWjR1o96gU35rycFPsWuvLjQ1Jr8iCj+9llg
 CIu7nuJbNLJOmPpIWNkkm/VGMHH3Ozp+olU5uKHHzuaHSBxgbl3FJduDFfrQnjp5Wn
 tAyuMBB7uZpYejgp1G9mUX2QkbxqHRwUXKVbVOFUpwF3UaDVF07WM/fGbmvKZd6Czx
 f4fUph/I0fevAb0rWgzSx3iEOfOhTdXazbqW+yDOKWoyg9rigq1h2wtxxQ4BnrTQ+B
 oibA7H49wqBhbMl/hsX7zClIrzhYgUmH9Etd2W7oBfLI2YR1QRsx7/z/lY0fth6MF7
 r8Dan/pFIX62w==
Message-ID: <sashiko-outbox-263464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2] ice: restore AQ-based Rx LLDP rule after reset
To: "Karen Ostrowska" <karen.ostrowska@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261210130536.1319661-1-karen.ostrowska@intel.com>
References: <20261210130536.1319661-1-karen.ostrowska@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:05:55 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ice: lingering AQ Rx LLDP rule skipped on VF release or FW
  LLDP enable
- [Medium] ice: ice_vsi_cfg_sw_lldp() removes generic LLDP rule when AQ
  bit is clear
- [Medium] ice: ice_rebuild() races with ice_set_priv_flags() on
  ICE_VSI_RX_LLDP_AQ
--

commit f92dec1343fdff01b53cf7931e0299f7b47570bc
Author: Karen Ostrowska <karen.ostrowska@intel.com>

ice: restore AQ-based Rx LLDP rule after reset

This commit tracks AQ-based Rx LLDP rules per VSI with a new
ICE_VSI_RX_LLDP_AQ state bit, uses it to select the removal method, and
restores the PF VSI's AQ rule after reset in ice_rebuild() while clearing
or removing VF rules on reset.

> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ether=
net/intel/ice/ice_lib.c
> index 024d93c64aa98..1240f3af40bda 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c
> @@ -2176,7 +2176,14 @@ void ice_vsi_cfg_sw_lldp(struct ice_vsi *vsi, bool=
 tx, bool create)
>  		status =3D eth_fltr(vsi, ETH_P_LLDP, ICE_FLTR_TX,
>  				  ICE_DROP_PACKET);
>  	} else {
> -		if (!test_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags)) {
> +		bool use_aq;
> +
> +		if (create)
> +			use_aq =3D test_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags);
> +		else
> +			use_aq =3D test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
> +
> +		if (!use_aq) {
>  			status =3D eth_fltr(vsi, ETH_P_LLDP, ICE_FLTR_RX,
>  					  ICE_FWD_TO_VSI);
>  			if (!status || !create)

[Severity: Medium]
Can this remove another VSI's generic ETH_P_LLDP Rx filter when an AQ add
fails?

Suppose the PF VSI has a single-VSI generic Rx LLDP filter and a VF
fallback sets ICE_FLAG_LLDP_AQ_FLTR.  If another trusted VF adds an LLDP
MAC in ice_vf_update_mac_lldp_num() and ice_lldp_fltr_add_remove() fails,
vf->num_mac_lldp stays non-zero while ICE_VSI_RX_LLDP_AQ stays clear.

When that VF later removes its LLDP MAC, !use_aq is true and
ice_vsi_cfg_sw_lldp() calls ice_fltr_remove_eth().  Since
ice_remove_rule_internal() does not check vsi_handle for single-VSI
ICE_FWD_TO_VSI rules, this deletes the PF VSI's active Rx LLDP rule.

Checking vsi_handle in ice_remove_rule_internal(), or tracking per-VSI
generic filter installation, would prevent deleting another VSI's rule.

> @@ -2188,9 +2195,10 @@ void ice_vsi_cfg_sw_lldp(struct ice_vsi *vsi, bool=
 tx, bool create)
>  		}
> =20
>  		status =3D ice_lldp_fltr_add_remove(&pf->hw, vsi, create);
> -		if (!status)
> +		if (!status) {
>  			set_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags);
> -
> +			assign_bit(ICE_VSI_RX_LLDP_AQ, vsi->state, create);
> +		}
>  	}

[Severity: Medium]
Can a failed AQ delete leave a lingering firmware Rx LLDP rule that
ice_cfg_sw_rx_lldp() and ice_vsi_release() skip cleaning up?

ice_vf_update_mac_lldp_num() decrements vf->num_mac_lldp to 0 before
calling ice_vsi_cfg_sw_lldp(vsi, false, false), and ice_vf_clear_counters()
zeroes it before ice_vf_reconfig_vsi().  If ice_lldp_fltr_add_remove()
fails, ICE_VSI_RX_LLDP_AQ stays set while ice_vf_is_lldp_ena(vf) is false.

If the FW LLDP agent is then enabled via ice_cfg_sw_rx_lldp(pf, false) or
the VF is destroyed via ice_vsi_release(), both gate removal on
ice_vf_is_lldp_ena(vf) (and !ICE_FLAG_FW_LLDP_AGENT in ice_vsi_release()),
so they skip the VSI and leave the AQ rule active in firmware.

Checking test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state) in those removal paths
would ensure lingering AQ rules are cleaned up.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 154d24bbf8509..6c6b66820a7d6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7789,6 +7789,12 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>  		goto err_vsi_rebuild;
>  	}
> =20
> +	rtnl_lock();
> +	if (vsi && test_and_clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state) &&
> +	    !test_bit(ICE_FLAG_FW_LLDP_AGENT, pf->flags))
> +		ice_vsi_cfg_sw_lldp(vsi, false, true);
> +	rtnl_unlock();

[Severity: Medium]
Can this race with ice_set_priv_flags() and clear ICE_VSI_RX_LLDP_AQ for a
newly installed post-reset rule?

When the PF netdev is down, DCB is disabled, and eswitch is in legacy mode,
neither ice_prepare_for_reset() nor ice_vsi_rebuild_by_type() acquires
rtnl_lock().  An ethtool call disabling fw-lldp-agent that already passed
netif_device_present() can run concurrently across the reset:

CPU0 (ethtool)                      CPU1 (reset)
rtnl_lock()
netif_device_present() =3D=3D true
ice_set_priv_flags()
                                    ice_prepare_for_reset()
                                      netif_device_detach()
                                      ice_dis_vsi() /* !netif_running */
                                    ...reset & ice_rebuild()...
                                    ice_vsi_rebuild_by_type()
                                    rtnl_lock() /* blocks */
  ice_init_pf_dcb()
    ice_vsi_cfg_sw_lldp(..., true)
      set_bit(ICE_VSI_RX_LLDP_AQ)
rtnl_unlock()
                                    test_and_clear_bit(ICE_VSI_RX_LLDP_AQ)
                                    ice_vsi_cfg_sw_lldp(..., true)
                                      <-- duplicate AQ add

If firmware rejects the duplicate AQ add, ice_vsi_cfg_sw_lldp() skips
setting ICE_VSI_RX_LLDP_AQ, leaving the bit clear while the rule remains
active in hardware.  Later removals then take the generic filter path and
fail, leaking the hardware rule, and future resets skip restoring it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210130536.1319=
661-1-karen.ostrowska@intel.com?part=3D1
