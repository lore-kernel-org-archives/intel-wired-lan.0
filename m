Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C11606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 21:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Il8tt97k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERR8ZL0l
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C85D340708;
	Fri,  1 Jan 2027 21:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6SOblwZStuuN; Fri,  1 Jan 2027 21:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DFC4F4071C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798837826;
	b=N0smApjs9bKCTBMQ2ROT1z3+teutPGFLbwfICuveKAUlr1rsBA47endNHV1WM3RaJb6F
	 b/WBeuUSugM7ywnxv2k9XqXt+qXfNLNxp2EbcrYv85ec/uFE82m4gw/qHQDes4oQp8iu1
	 T5TI+E71DELT6pgf81A/4wYDmH32iEBvUWS4gLV2gnI2aDHfa2Xe1QSk8wppleVKyL8AN
	 L4m4Vg5j80HbD3rpYTTVedWybajyHdqdoeV/UPWuFf/QV/tWiyqL23uD6+KBWQ1uoBpti
	 T32uHbZJLbvD0J7HNIqoYS2gde7yDc4cpXTbkOFLJ0khTRScNbSQgLq0hORWTUsiV3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798837826;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=u6SFEYZPsjG+V3bnMBriZTzktGnuVvWHmd6WwW2y57k=;
	b=MP9MoVbmW/4yKivDgd3h4SzU7NEsqyOXS2MKhNRr4NE6OxVdoiGoazJq93Q3ligEmbJB
	 Wpam8ePUxsNqDNtzFKjt1jT5hfVCDc/vDc0u013cQgN7WpXI+CwO1iOnrBtxuIG4e/OCg
	 Ix6bLWbZmN4LQCco/1acPhbiNcB1apBSd+7JPEaaaNvikAWKXGNtynXLa1KJb4d0vRqwI
	 2Y7TQ1cNGogyBTQbLVfUt0Hp1LsRzkE0RUhy8wjwTKIIMnn1EIthiT6bTzvtK9weVEFxA
	 ADQZ02mc3jrZS9GKzos0MkzL2pnOE/YsMAdsul7UtcE+bkr/R4zdiTXTEjXzIdbPUXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERR8ZL0l;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798837825;
	bh=u6SFEYZPsjG+V3bnMBriZTzktGnuVvWHmd6WwW2y57k=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Il8tt97ku/8+Fc10DkAKvHhI0C2tttaqz5lesuKJ7NwvrW7wOkb7lXjFmlEf7xzuW
	 KbGOq4edqBSfdjY0bIFk4Yo7n6VnTmbb4MA9LeyCUTVvi2QR3Icfc5HSs97VIv5OLj
	 xy3+77sEjYwaKJL/ieMag5pCuLNPTOgZezwhOIrCnpJqlAH8VFIub2uXdc67+uaWXQ
	 1n7CQEsJ50d8EOu0Z2mn6KkFIQoyL1wSn19ppO3fYmLdfGfyDkgmKQ8fsSiIK5I9mW
	 Bj4usFCNiM3w00NBaBpb/kokR4KGWgGigL/ADtZuR4DpNbmmGGfT8NUZZxWfKVDABO
	 USUyEVreeNP1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFC4F4071C;
	Fri,  1 Jan 2027 21:10:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D8DDBD5D
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 21:10:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BE3604071C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 21:10:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BXb7RDGrO51X for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 21:10:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BDD1C40708
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ERR8ZL0l
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BDD1C40708
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 21:10:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 992B943768;
 Fri,  1 Jan 2027 21:10:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 694661F000C4;
 Fri,  1 Jan 2027 21:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798837821;
 bh=u6SFEYZPsjG+V3bnMBriZTzktGnuVvWHmd6WwW2y57k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ERR8ZL0lszN6LD2bzJdBhsJceukooZATYo3CrfRsplmsSz+hTYxi95lAvnpEHC9Ad
 MIMfPDtntZt8GqE1LjlVhyHD5Dg4ZWiJ00XZanYJH1H3w76/VPYqcWmS0ymBOHNntJ
 K8LpMM2bp9kambMBy6xpNsGKHK/JYiC3Zn5HkVVcgLBcIip4kOF1JM9aRwwMSOtaj2
 T+6zj0UZG/14SaBfOVLspOICHpJMqVrqgYDWuvvcJPesp0pEAlWvrnOS6YTJup1Z9M
 ghW6SBlBDskV7d9esQfmr3Mo72Y/mHLpzZf/o8QNYA8QSLqqlSoTtpQ9qpd/t18V4d
 QWCC4yiajTU1w==
Message-ID: <sashiko-outbox-295031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 2/2] ice: persist bridge port VLAN across VF resets
To: "Ellie Ford" <ellie@t4t.net>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261231210928.37289-3-ellie@t4t.net>
References: <20261231210928.37289-1-ellie@t4t.net>
 <20261231210928.37289-3-ellie@t4t.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 21:10:21 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ice: ice_eswitch_cfg_vsi() wipes persisted bridge PVID filter
  on VF reset
- [Medium] ice: vf->port_vlan_info conflict with ndo_set_vf_vlan and
  ndo_get_vf_config
- [Medium] ice: bridge PVID clear fails del_vlan after VF reset
- [Medium] ice: missing VF readiness check under cfg_lock in
  ice_eswitch_br_set_pvid()
--

commit 6906c689340fa5d42cbdc13974d8557492a3ae76
Author: Ellie Ford <ellie@t4t.net>

ice: persist bridge port VLAN across VF resets

This commit records the bridge port VLAN in vf->port_vlan_info under
vf->cfg_lock in ice_eswitch_br_set_pvid() and clears it in
ice_eswitch_br_clear_pvid() so VF resets preserve the port VLAN.

> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/ne=
t/ethernet/intel/ice/ice_eswitch_br.c
> index 6d07c15ba9d82..2967d41b0a1d2 100644
> --- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c

[ ... ]

> @@ -619,6 +626,11 @@ ice_eswitch_br_clear_pvid(struct ice_esw_br_port *po=
rt)
> =20
>  	ice_vf_vsi_disable_port_vlan(port->vsi);
> =20
> +	if (vf) {
> +		vf->port_vlan_info =3D ICE_VLAN(0, 0, 0);
> +		mutex_unlock(&vf->cfg_lock);
> +	}
> +
>  	port->pvid =3D 0;
>  }

[Severity: Medium]
Does ice_eswitch_br_clear_pvid() fail to delete the PVID hardware filter
after a VF reset?

During a VF reset, ice_vsi_init_vlan_ops() resets both VLAN ops tables to
ops_unsupported, and ice_vf_vsi_init_vlan_ops() then takes
ice_port_vlan_on() because ice_vf_is_port_vlan_ena(vf) is now true.
Neither ice_port_vlan_on() nor ice_vf_vsi_init_vlan_ops() assigns del_vlan
on the compatibility VLAN ops, leaving it set to op_unsupported_vlan_arg()
(-EOPNOTSUPP).

Because ice_eswitch_br_clear_pvid() calls vlan_ops->del_vlan() before
ice_vf_vsi_disable_port_vlan() restores ice_vsi_del_vlan() and ignores the
return value, removing the PVID after a VF reset silently leaves the
hardware VLAN filter installed and vsi->num_vlan out of sync.

Also, ice_vf_rebuild_host_vlan_cfg() runs set_port_vlan() before
ena_rx_filtering(), so clear_port_vlan() later restores a vsi->vlan_info
snapshot without ICE_AQ_VSI_SW_FLAG_RX_VLAN_PRUNE_ENA, dropping
ICE_FLAG_VF_VLAN_PRUNING.

[ ... ]

> @@ -674,21 +687,38 @@ ice_eswitch_br_set_pvid(struct ice_esw_br_port *por=
t,
>  		return -EEXIST;
>  	}
> =20
> +	if (port->vsi->type =3D=3D ICE_VSI_VF)
> +		vf =3D port->vsi->vf;
> +
> +	if (vf)
> +		mutex_lock(&vf->cfg_lock);

[Severity: Medium]
Should ice_eswitch_br_set_pvid() call ice_check_vf_ready_for_cfg_locked(vf)
after acquiring vf->cfg_lock?

CPU0                            CPU1
ice_reset_all_vfs()
  set ICE_VF_DIS
  ice_trigger_vf_reset(...)
    clear ICE_VF_STATE_INIT
                                ice_eswitch_br_set_pvid()
                                  mutex_lock(&vf->cfg_lock)
                                  set_port_vlan()  <-- resetting VSI
                                  vf->port_vlan_info =3D port_vlan
  ice_eswitch_detach_vf()

Sibling vf->cfg_lock callers such as ice_set_vf_port_vlan() reject disabled
or uninitialized VFs via ice_check_vf_ready_for_cfg_locked(vf).  Without
that check, ice_eswitch_br_set_pvid() can issue AdminQ port-VLAN commands
and write vf->port_vlan_info on a VF that is mid-reset or left deconfigured
after a failed ice_vf_reconfig_vsi().

>  	ice_vf_vsi_enable_port_vlan(port->vsi);
> =20
>  	vlan_ops =3D ice_get_compat_vsi_vlan_ops(port->vsi);
>  	err =3D vlan_ops->set_port_vlan(port->vsi, &port_vlan);
>  	if (err)
> -		return err;
> +		goto err_unlock;
> =20
>  	err =3D vlan_ops->add_vlan(port->vsi, &port_vlan);
>  	if (err)
> -		return err;
> +		goto err_unlock;
> +
> +	if (vf) {
> +		vf->port_vlan_info =3D port_vlan;
> +		mutex_unlock(&vf->cfg_lock);
> +	}

[Severity: High]
Doesn't ice_eswitch_cfg_vsi() wipe out the rebuilt PVID filter on a VF
reset?

During ice_reset_vf(), ice_vf_post_vsi_rebuild() ->
ice_vf_rebuild_host_vlan_cfg() programs the port VLAN context with
ICE_AQ_VSI_SW_FLAG_RX_VLAN_PRUNE_ENA and installs the PVID
ICE_SW_LKUP_VLAN switch filter (incrementing vsi->num_vlan).  Immediately
afterward, ice_reset_vf() calls ice_eswitch_update_repr() ->
ice_eswitch_cfg_vsi(), which unconditionally runs ice_remove_vsi_fltr()
(deleting all ICE_SW_LKUP_VLAN filters for the VSI without decrementing
vsi->num_vlan) and then installs VLAN 0 via ice_vsi_add_vlan_zero().

Because nothing restores the PVID filter afterward, any single-VF reset
(including a guest-triggered VIRTCHNL_OP_RESET_VF) leaves hardware Rx VLAN
pruning enabled with only VLAN 0 filters, dropping incoming PVID-tagged
frames for the VF and leaving vsi->num_vlan desynchronized.

[Severity: Medium]
Can storing the bridge PVID in vf->port_vlan_info conflict with
ndo_set_vf_vlan and ndo_get_vf_config?

vf->port_vlan_info is the backing state for ice_set_vf_port_vlan()
(ndo_set_vf_vlan), which remains callable in switchdev mode without
checking or updating port->pvid.

If ndo_set_vf_vlan already configured a port VLAN, ice_eswitch_br_set_pvid()
ignores ice_vf_is_port_vlan_ena(vf) and calls set_port_vlan() again,
overwriting the saved vsi->vlan_info with already-port-VLAN-enabled flags
and leaking the prior VLAN filter; a later ice_eswitch_br_clear_pvid() then
zeroes vf->port_vlan_info and restores that corrupted context.  Conversely,
calling ndo_set_vf_vlan after a bridge PVID is set overwrites
vf->port_vlan_info and resets the VF while port->pvid stays stale.

Also, ice_get_vf_cfg() exposes vf->port_vlan_info directly via
IFLA_VF_VLAN, so ip link show on the PF now reports bridge-managed PVIDs as
SR-IOV VF port VLANs, which is an undisclosed UAPI change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231210928.3728=
9-1-ellie@t4t.net?part=3D2
