Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884AB606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=K7KVj4DQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYkpKeV9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B4CE40B84;
	Thu, 10 Dec 2026 16:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VvHk1JnOHJSm; Thu, 10 Dec 2026 16:29:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 56FC440C70
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920181;
	b=AHxGwGGeXL90hQjEs0IzwNbVaJzrpNqanjDEqq+A+LxgU5mrKLqaGO9/8nNSvKzW7qm8
	 ZnThQmwXDvTWMTQ5GJEEDJ4SVuMhCeJ5nVrcWbb34kWHQaAkSO5hloCOvJ7VHTQ5uCeOa
	 KH/oTcoJuNG+ntx6FokE+UKvTCPVXbJMcDTOSE54dGlxvEwxjDtR/Joy4HBr09T+oJsUh
	 6OLpEC8yqQdVaKe1AEYR76Em0/JwMclcX+//P1AJhXv8sq7oFYwVncortkJMYzQT0xV0A
	 j27I5cwFWvHxk0PyxdwMIuCahW2fCiZzOkpZYkxmJeE12ktSTl6t30TkabVjbBY3wCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=8dBr08h0c6XpksBWNfGgQcaY/8DORvqQyNlFstxOrwI=;
	b=mY/qLzaHhGJAUyh5F/435kO/v7kp17qScDLgPYcO1NdwLmzyHoHWHD96xmVLyoZz0/z4
	 zD9R23BAIBYUNwVz5i1A3EnOBTa1nADP5cxCkoJi0sS7+/EOkgxb7av8azvP0E5x9MhmF
	 GvSraCYFTsJBlQ9IYC4SXQftwH1yeMR0vD/47lkTSu8ayd3gxGCHO1kNy6BClU/op3qIv
	 jaPh96mxAJwhdHaPRHxGMaaOjDRWvsQ4YBVtLgoN15aFkaknM2jZjDIbAvSu6ypwy7bZ6
	 0XQIOuM1qDKEBUcLOzxjISXHd9QSObmM3bxf1HtYTeSWU0k2UibIVZ8ZmD6m28tdS8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796920181;
	bh=8dBr08h0c6XpksBWNfGgQcaY/8DORvqQyNlFstxOrwI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=K7KVj4DQ81AOWWK2Y3/x/AYtpx1H9pe3qSaLtAS/CJ1pZTgwH8HGRNVX0QKBb3R8i
	 Zu5ZTKSs1TXQqzgVr5mm4IOhvqpDQz8/kioF/NHUl9G3HuFiGXffsqEO9mBeF2e2Bk
	 JQTAW8HAuJK88CXnzN1fjY+rFyO021l4ShjEKBcllrxD36tOHl1/ifbhdylRNMC2eV
	 ej47W5ss5FqB4KSldvTc0kbUQZsGOcO9h6E6uTk888I7qbsWu6WClpdndmNEo9hgg9
	 WS0gZ7a4Ry6uhElsdQUo3N0hUNvCnu95e9mGlYMv6uf39EOL2YLifq79C1n6idM+m7
	 Ah54Du84cttVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56FC440C70;
	Thu, 10 Dec 2026 16:29:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 69F572FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5051F60B01
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aTJdbDk8xLaw for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 16:29:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0C5D860AFC
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=NYkpKeV9
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0C5D860AFC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:29:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B07F962F39;
 Thu, 10 Dec 2026 16:29:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559A31F00936;
 Thu, 10 Dec 2026 16:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796920177;
 bh=8dBr08h0c6XpksBWNfGgQcaY/8DORvqQyNlFstxOrwI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NYkpKeV9fANwAP3nHlelyK1F+16AnzJrrDFct0tTc6+fFvCw07BlmZIgkKiGlopIs
 pJrMgOUALGP2gsCJdHQ9d9U4mu0RMVBT+vCReoJ4d3CTC3QWDVI0kNVNHykAFaLejH
 3PRGambs0kpM1Vs227CZxxKaohusvSG+pxeqBnc4cNffFLTASMuYCW+0tXF9yxXjU/
 RFOs2FhJyAqDCdAh/SgABJktAHUyX5GYgUX0fP+RtmDKicw4sUrtbYu/vcdg1BVs0q
 jmGrsZeocBDtPz0S+Kwm9TyfFQdOvOYT56fOGF45YoG21saMeP6IbwWPk/lFs0I8Cx
 o7kjfV4tW7LBg==
Message-ID: <sashiko-outbox-261605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v3 2/2] ice: share RSS hash profile IDs between
 PFs
To: "Jakub Ramaseuski" <jramaseu@redhat.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261209162833.2006828-3-jramaseu@redhat.com>
References: <20261209162833.2006828-1-jramaseu@redhat.com>
 <20261209162833.2006828-3-jramaseu@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:29:36 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ice: rss_prof_share enabled for zero-DSN devices in
  ice_adapter_init()
- [Medium] ice: premature or skipped ice_flush_shared_profs() in
  ice_prepare_for_reset()
- [Medium] ice: ice_cfg_tx_topo() triggers CORER without flushing shared
  RSS profiles
- [Medium] ice: ice_cfg_tx_topo() omits ice_flush_shared_profs() on
  CORER reset
--

commit ef383dd4c9d2c9365eb36788c723932a3d20bf74
Author: Jakub Ramaseuski <jramaseu@redhat.com>

ice: share RSS hash profile IDs between PFs

This commit tracks shared RSS hash profile IDs per adapter in struct
ice_adapter so PFs on the same device can join existing firmware profile
IDs instead of allocating separate ones.

> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/n=
et/ethernet/intel/ice/devlink/devlink.c
> index 9851e6140a944..aba28e33eac58 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -460,6 +460,7 @@ static void ice_devlink_reinit_down(struct ice_pf *pf)
>  	ice_vsi_decfg(ice_get_main_vsi(pf));
>  	rtnl_unlock();
>  	ice_deinit_pf(pf);
> +	ice_put_shared_profs(&pf->hw);
>  	ice_deinit_hw(&pf->hw);
>  	ice_deinit_dev(pf);
>  }

[Severity: Medium]
Can stale shared RSS profile entries survive a Tx topology CORER during
devlink reload when a sibling PF is suspended?

ice_devlink_reinit_down() only drops the reloading PF's bits and keeps
pf->adapter attached.  If ice_devlink_reinit_up() then changes the Tx
scheduler topology via ice_init_dev_hw() -> ice_cfg_tx_topo(), that path
issues ice_reset(hw, ICE_RESET_CORER) directly without calling
ice_flush_shared_profs().

Because ice_suspend() frees the OICR IRQ and enters D3hot without calling
ice_put_shared_profs(), a suspended sibling PF never receives the CORER
OICR to flush adapter->rss_profs.  When ice_get_prof_id() later hits those
stale entries, a failed join forces share =3D false without removing
non-colliding entries, while a successful join leaves stale sibling bits in
sp->pfs so ice_drop_shared_prof() will not free the entry.

In addition, ice_probe() calls ice_init_dev_hw() before ice_adapter_get()
sets pf->adapter, so a late-probed PF that triggers a topology CORER also
cannot flush an existing adapter's rss_profs.

[ ... ]

> @@ -1326,6 +1327,7 @@ static int ice_devlink_reinit_up(struct ice_pf *pf)
>  unroll_dev_init:
>  	need_dev_deinit =3D true;
>  unroll_hw_init:
> +	ice_put_shared_profs(&pf->hw);
>  	ice_deinit_hw(&pf->hw);
>  	if (need_dev_deinit)
>  		ice_deinit_dev(pf);

[Severity: Medium]
Should ice_cfg_tx_topo() flush adapter->rss_profs when it triggers a CORER?

During DEVLINK_RELOAD_ACTION_DRIVER_REINIT, ice_devlink_reinit_up() calls
ice_init_dev_hw() -> ice_init_ddp_config() -> ice_init_tx_topology() ->
ice_cfg_tx_topo():

drivers/net/ethernet/intel/ice/ice_ddp.c:ice_cfg_tx_topo() {
	...
	ice_reset(hw, ICE_RESET_CORER);
	ice_check_reset(hw);

reinit_hw:
	/* Since we triggered a CORER, re-initialize hardware */
	ice_deinit_hw(hw);
	...
}

That CORER wipes firmware RSS profile IDs across all PFs without calling
ice_flush_shared_profs().  ice_devlink_reinit_up() immediately continues to
ice_vsi_cfg() -> ice_add_rss_cfg() -> ice_get_prof_id() before active
sibling PFs process the CORER OICR, so the reloading PF attempts
ice_join_prof_id() on profile IDs that were just wiped by the reset.

> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/e=
thernet/intel/ice/ice_adapter.c
> index e45f32a84c868..a2db07a33a6d4 100644
> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c

[ ... ]

> @@ -83,6 +85,14 @@ static int ice_adapter_init(void *priv, void *init_par=
am)
> =20
>  	adapter->phc.use_timecounter =3D ice_adapter_use_timecounter(hw);
> =20
> +	mutex_init(&adapter->rss_prof_lock);
> +	INIT_LIST_HEAD(&adapter->rss_profs);
> +	/* RSS hash profile IDs come from the firmware of a single device.
> +	 * The NACs of E825C may share one ice_adapter, but not the profile IDs.
> +	 */
> +	index =3D ice_adapter_index(pf->pdev);
> +	adapter->rss_prof_share =3D !(index & ICE_ADAPTER_FIXED_INDEX);
> +
>  	return init_srcu_struct(&adapter->ports.srcu);
>  }

[Severity: Medium]
Does this enable rss_prof_share when pci_get_dsn() returns 0?

For non-E825C devices without a PCIe DSN (for example under PCIe
passthrough without PCI_EXT_CAP_ID_DSN), ice_adapter_index() returns 0 and
every such NIC shares the same ice:0 ice_adapter even though each NIC has
independent firmware profile IDs and colliding hw->pf_id values.

With rss_prof_share set to true, a PF on one NIC can join a profile ID
allocated on another NIC and overwrite an unrelated RSS profile on its own
hardware, while colliding BIT(hw->pf_id) bits in sp->pfs let one NIC's
reset or teardown drop entries still tracked by the other.  Gating sharing
on index && !(index & ICE_ADAPTER_FIXED_INDEX) would avoid sharing across
zero-DSN devices.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 04cc3c27a3c5d..b1edcc7689d34 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -604,6 +604,9 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_res=
et_req reset_type)
> =20
>  	/* clear SW filtering DB */
>  	ice_clear_hw_tbls(hw);
> +	/* a CORER, GLOBR or EMPR also clears the profile IDs of the other PFs =
*/
> +	if (reset_type !=3D ICE_RESET_PFR)
> +		ice_flush_shared_profs(hw);
>  	/* disable the VSIs and their queues that are not already DOWN */
>  	set_bit(ICE_VSI_REBUILD_PENDING, ice_get_main_vsi(pf)->state);
>  	ice_pf_dis_all_vsi(pf, false);

[Severity: Medium]
Can ice_flush_shared_profs() be skipped or run too early here?

First, ice_prepare_for_reset() returns immediately when
ICE_PREPARED_FOR_RESET is already set.  During PCI error recovery on a
bonded LAG interface, ice_pci_err_detected() calls
ice_prepare_for_reset(pf, ICE_RESET_PFR) without flushing, and
ice_pci_err_resume() then calls ice_do_reset(pf, ICE_RESET_PFR), which
promotes reset_type to ICE_RESET_CORER.  Both ice_prepare_for_reset() in
ice_do_reset() and the later CORER OICR call in ice_reset_subtask() return
early, so adapter->rss_profs is never flushed before ice_rebuild().

Second, during a normal PF-initiated CORER or GLOBR in ice_do_reset(),
ice_prepare_for_reset() flushes adapter->rss_profs before ice_reset()
triggers the hardware reset:

CPU0 (initiating PF)              CPU1 (sibling PF)
ice_do_reset(pf, ICE_RESET_CORER)
  ice_prepare_for_reset()
    ice_flush_shared_profs()
    ice_pf_dis_all_vsi()
                                  ice_get_prof_id()
                                    list_add(&sp->list, &adapter->rss_profs)
    set_bit(ICE_PREPARED_FOR_RESET)
  ice_reset(hw, ICE_RESET_CORER)
  ...
ice_reset_subtask()
  ice_prepare_for_reset() -> returns early
  ice_rebuild()
    ice_get_prof_id()             <-- joins wiped pre-reset profile ID

Because the initiating PF hits the ICE_PREPARED_FOR_RESET early return on
the incoming OICR without re-flushing, it enters ice_rebuild() while
pre-reset sibling entries are still in adapter->rss_profs and attempts to
join profile IDs that firmware wiped during the reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209162833.2006=
828-1-jramaseu@redhat.com?part=3D2
