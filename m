Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DD3606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 14:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GfIltdXP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4WQJcuc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A41560671;
	Thu, 10 Dec 2026 14:33:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f15lA9topqj4; Thu, 10 Dec 2026 14:33:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9E01F60684
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796913218;
	b=CWEP8tA3+EeCaqi17pb1j4Z6NRa4aSNLW01g1hhsxpfTBPJvWLuSV5fSQndN2dhLecSK
	 7upl3WQXLJm3aiGN42siBHtVLwVXQNv9fjE/xy1jW8rpUvGaA1/YYZzjmlHMdfU5Odo5Q
	 tmPzvAi+EZswrtQptFLgPtLVed8+H3q41xJB1ajiGjtqyBvMZqbPXDrLNiAQe4McUsfwg
	 JIwN1Ze5VJ+yz8h0PIuxrmtzI318kXYz5sbjH3aoHyILgqKaarJG+TSH+GcHhnLVfAbYO
	 JA+IYzSfT25AaPUa/i5sc9YcVn2Ps9AXbbDwyTUeMchZZ11Eodq3p2VYKGgv/J0ZxhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=KBdYCxzrcUoLPGu09QSsK/++trVPhgHpvGZnfbnZpRk=;
	b=AW/HkifHUKhL5iO+4F1oCBngtaou6SA6xHNItqszz7xXoWKvg9T7SeY+HPx7jwez68M+
	 S0MbFgD7gIeO095nok8LuNcCVe2xxFJxOPmLLD1nWJVqM8HEGlOXk75myYuP9HKcc5iEN
	 GhyS6nLyms9DQIZqDgTJ+wlFvTH1/V3eAd3iD03K2QBVRK/Qr6+18CLGXWtjGREETTfZV
	 9pURMUzCztfvSUsZeP/UtYo4svQ/PiYNDvbiizBTPCce5oOmg0aw8ZYsMbr6YWtT1DR0c
	 l6bhCoQnzt/DOJBhonuo+P5CrdDoo8z0H4VjlRlyr1Sftsphcehr+gxuUNl9CRtZ5lg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796913218;
	bh=KBdYCxzrcUoLPGu09QSsK/++trVPhgHpvGZnfbnZpRk=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=GfIltdXPpLTONcrg8o9qxX7pFgzGqGDOhQawmHfpLIC6s/mw4+s0oXoeDdyRGDK/n
	 8IbUqY37pqDLp2XF02NlVEhN9RjtpBXuypwTarcfdBQuhycT95biHdapgFysAngsDw
	 e03EGepmYfZwI9XnPqQUdwurkWY18TZmQ8JcIjk6rPg6ubCwxeUhZ+5Xch+7bgfjNR
	 qVK4folJU+uxAEarqu+IaLkPVEg9rrd+6LorcH7786nK2TYR2RRteFev53ozm+ZJcZ
	 KZWwkYKD7mcBIXV304X2ppMFAnBjtQ3J0yRPca/M/zmBVn5rOQYFZdR3owmLBRJMnh
	 7SAhl7xqydOsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E01F60684;
	Thu, 10 Dec 2026 14:33:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 37039317
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28B0882016
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id znHNqWg7Y7Pl for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C5E182015
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=R4WQJcuc
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4C5E182015
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 583FE453F8;
 Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE1D1F00A04;
 Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796913215;
 bh=KBdYCxzrcUoLPGu09QSsK/++trVPhgHpvGZnfbnZpRk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R4WQJcucj1CV3vjUgdg34pGRkKvgFvOKkztXYzT8BdknFdKG+B+qmcPa+VFfa8pbt
 DgXx7HDKQhyMeWvgvbODSVpV1gDo6t+xOvYM+bEzpPcaAqgZBGgUmzUt7OCpfGUTfp
 4xFoqbBqmxY+LdI1wyngI/JocbEEM2CnWfgH5EFu7CRHRqr3EsH/tY+vNF+bhHrJbk
 iIFPchX6jUatkBumFduCTKD9676tGE/j7VQA59QRarkw0yAT3NRI2vRh9Tcm8iNM+P
 V4b8F2vS4hS0zmZxpOwLamsD66nirJSdjeSEChouGdWTtnhOfbqGAaA5pq+UE5Ja6z
 8y5oWp2pmguKQ==
Message-ID: <sashiko-outbox-261290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core
 or global reset
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-2-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:33:34 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ice: udp_tunnel_nic_reset_ntf() runs too late in ice_rebuild()
- [Medium] ice: use-after-free of vsi->netdev in ice_rebuild() racing
  with ice_unload()
- [Medium] ice: rtnl_lock() in ice_rebuild() deadlocks with
  ice_dcbnl_devreset()
--

commit c6c0ecfa6e50a7e39b366e6d2d7e6d15910f6c47
Author: Petr Oros <poros@redhat.com>

ice: replay UDP tunnel ports after a core or global reset

This commit calls udp_tunnel_nic_reset_ntf() under rtnl_lock() in
ice_rebuild() for non-PFR resets when not in Safe Mode, so offloaded
VXLAN and GENEVE ports are reprogrammed after the DDP package is
reloaded.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e79355..536251abb84e0 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>  	if (vsi && vsi->netdev)
>  		netif_device_attach(vsi->netdev);
> =20
> +	if (vsi && reset_type !=3D ICE_RESET_PFR && !ice_is_safe_mode(pf)) {
> +		struct net_device *netdev;
> +
> +		/* The netdev can be unregistered while this waits for RTNL,
> +		 * so look it up only once the lock is held.
> +		 */
> +		rtnl_lock();
> +		netdev =3D vsi->netdev;
> +		if (netdev)
> +			udp_tunnel_nic_reset_ntf(netdev);
> +		rtnl_unlock();
> +	}

[Severity: High]
Does calling udp_tunnel_nic_reset_ntf() here run too late in
ice_rebuild()?

On a non-PFR reset, ice_load_pkg() clears hw->tnl before
ice_vsi_rebuild_by_type(pf, ICE_VSI_PF).  With any VXLAN or GENEVE
switch rule present, ice_replay_vsi() -> ice_fill_adv_packet_tun()
returns -EIO and aborts ice_rebuild() before reaching this call.

ice_fdir_replay_fltrs() also skips ICE_FD_HW_SEG_TUN while hw->tnl is
empty, leaving tunneled Flow Director rules missing in hardware until
later deletion tries to remove them.  Enabling Rx before restoring
boost TCAM entries also opens a window without inner-header RSS.

Replaying UDP tunnel ports before ice_vsi_rebuild_by_type(pf,
ICE_VSI_PF), once control queues and the DDP package are ready, would
avoid these failures.

[Severity: Medium]
Can reading vsi->netdev under rtnl_lock() still hit a use-after-free
when racing with ice_unload()?

ice_devlink_reinit_down() calls ice_unload() before ice_deinit_dev()
stops ice_service_task.  ice_unregister_netdev() drops rtnl_lock() with
vsi->netdev still set, and ice_decfg_netdev() then calls free_netdev()
without RTNL before clearing vsi->netdev:

CPU0 (ice_service_task)           CPU1 (devlink reload)
ice_rebuild()                     ice_devlink_reinit_down()
                                    ice_unload()
                                      ice_unregister_netdev()
  rtnl_lock()  /* waits */              unregister_netdev()
                                          ...
                                          rtnl_unlock()
  /* acquires rtnl_lock */            ice_decfg_netdev()
  netdev =3D vsi->netdev                  free_netdev(vsi->netdev)
  udp_tunnel_nic_reset_ntf(...)
    dev->udp_tunnel_nic_info  <-- use-after-free
                                        vsi->netdev =3D NULL

Once unregister_netdev() sets reg_state to NETREG_UNREGISTERED,
free_netdev() frees the net_device without taking RTNL, so
__udp_tunnel_nic_reset_ntf() can dereference freed memory.

[Severity: Medium]
Can taking rtnl_lock() unconditionally in ice_rebuild() deadlock with
ice_dcbnl_devreset()?

ice_reset_subtask() clears the reset-in-progress bits only after
ice_rebuild() returns.  RTM_SETDCB handlers run under rtnl_lock() even
when the interface is down, and ice_dcbnl_devreset() loops indefinitely
waiting for ice_is_reset_in_progress(pf->state) to clear:

CPU0 (ice_service_task)         CPU1 (RTM_SETDCB)
ice_reset_subtask()             dcb_doit()
  /* ICE_RESET_OICR_RECV set */   rtnl_lock()
  ice_rebuild()                   ice_dcbnl_setets()
    ...                             ice_pf_dcb_cfg()
                                    ice_dcbnl_devreset()
                                      while (ice_is_reset_in_progress())
                                        usleep_range(...)  <-- spins forever
    rtnl_lock()  <-- blocks forever

This deadlocks rtnl_mutex system-wide until reboot, and newly exposes
administratively down interfaces where ice_rebuild() did not previously
take rtnl_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143152.1367=
868-1-poros@redhat.com?part=3D1
