Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52E4606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 08:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Yi+wC4xy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLIjfp9D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DE6640599;
	Wed,  9 Dec 2026 08:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8bN-CxeeGP5q; Wed,  9 Dec 2026 08:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 819D540462
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796803784;
	b=qh/hMZPLteuPTKLL2fSJ1vEfEuXPtDv7N0A3IK0/b2gRBIy7dDaGBig+bLhQsJuck9Nz
	 U2RYm2vvGxxZPvFeAabu+Dmjz2C+An+EPo9UUUW/i9pCYCfflN2bjJj/nua4XPUkp5z20
	 fREyuxYzDUj4IIWIG02DtVPU68u1Vfrm2H0nye0bgiyaE4lVN6l4QvfrbAfwKX0MwGud+
	 CHGGeIpNHoAPiIdoO9RcqJLomXJbk6nAAHwYvZakP5/SzVz8yUFtDHo93uuF4BZxMqy1Q
	 bq6sSTzjp08BiCIpniFoaZD4dSPduoVOLlGjjqprBnxGQ9HQnxxhg/rMsfwx3uLJ3uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796803784;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=yLIG6HVs10dpekWCXRCXf7cHHP+59N/PeHZSwWXC09c=;
	b=Nkmmx/LQR1e9qDK9ka8WokvFWCNmx63wVmB3R/dZAPcxWrOZ7vOQ3/DMIOoaZJVfRzcN
	 pu67r2wKlfSAj5Hpx8UkGxpfiixVYCHCETgZ4rFYvwDZSyYQJJMzflTkoaiSUIZfPp42X
	 WwNXctRd/rGfpxLam5eEKgWv7S2IQ1BmdqtLn5vmKqmphZWaDWRHqg6YV2jENJ2R5tNru
	 azxahgJ55zEj0E9AtkX+v4WGFwvThFzBXM3S17WtnWWL+ypFTJWoMP9+RA7pqJigrL+KE
	 KyIHz879wggnRe77AF3HG5SToGGhMvvq/RgKt+/6+WbYEKb6R7TG818fbYQHMCroZkQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796803784;
	bh=yLIG6HVs10dpekWCXRCXf7cHHP+59N/PeHZSwWXC09c=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Yi+wC4xyhBB+XB5qq1Bb5MfsDWcTqrlD1nFqOdlhbVQKLjj0BkcbzCaH0vvtEccfs
	 iCzt89X9ICnimknthFTWu1+Z8O0KyN63f0FA5JcMwAYwqH2qzKv93mq+x24hkMnrLx
	 hfqKnV+EcxiSvLh8WP4rhoAlmiZjOLzLqlAi8v/bpMy0AavnNEylYoxU+rq0m/WOba
	 RZdUrxuaRCY0hemR0K2q1zhsCe5g+iy0CCDY2tlf+iXMaUEJfaAvqfTXIXzEBbaEhi
	 0fp662XwYE8iPdPX3NhNHpbl7WVu2rlXWWLpnlaq+jpG8CaYFSWv3u4p4duxSdUEcU
	 eKutezDE+E+uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 819D540462;
	Wed,  9 Dec 2026 08:09:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3776C2FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:09:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2778B608A3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:09:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jt-GCTNZkzoj for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 08:09:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB2A260879
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=BLIjfp9D
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB2A260879
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:09:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D46F960242;
 Wed,  9 Dec 2026 08:09:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE1C1F0092B;
 Wed,  9 Dec 2026 08:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796803779;
 bh=yLIG6HVs10dpekWCXRCXf7cHHP+59N/PeHZSwWXC09c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BLIjfp9DF4wnAbrVG2dMpr13TOrZrGU+CB7+mJEPXdKDMeXnwZqQgXvEQz+3xjOqR
 98/WrS1x48pPrDZY0FwuHa8yuwJFgeTdoXeKLOjwplJgKw7KUL31K+P8f+dkLndKyx
 XA5eQVVNDtwkTbmMdbO3fe9gmgCbjVkNtzDliehWmlr868QJOzsJIY5mDHBfyT6k8a
 nsU5gQh3McFJT/qNl58lHbJgEnDC9GxIAT24NY/5izUtOGA1TT1/nWe/+CHcM1IPPL
 Kfe9c5Vf2VUSIqoYEZJRubxS0VdA/1ozd0DogEfrDbbl0PJtn3wCwo3C6H3mQ4XDNG
 w50Swfo7feekw==
Message-ID: <sashiko-outbox-258302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 1/2] ice: restore DDP state during PFR recovery
To: "Aaron Ma" <aaron.ma@canonical.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208080908.109246-1-aaron.ma@canonical.com>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 08:09:39 +0000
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
- [Medium] ice: setting ICE_DOWN before service task stop latches
  ICE_NEEDS_RESTART
- [Medium] ice: ice_rebuild() nests rtnl_lock() under
  adapter->rebuild_lock
- [Medium] ice: udp_tunnel_nic_reset_ntf() on PFR drops pending tunnel
  port deletions
--

commit 79dfefae34201a14bda162804c10db5692cce7ac
Author: Aaron Ma <aaron.ma@canonical.com>

ice: restore DDP state during PFR recovery

This commit serializes PF configuration clearing, DDP package reload,
and UDP tunnel replay across PFs with a per-adapter rebuild_lock, and
restores DDP package, DVM recipe, and UDP tunnel state during PFR
recovery.  It also guards netdev access under rtnl_lock() during
rebuild and stops the service task earlier in teardown paths.

> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/n=
et/ethernet/intel/ice/devlink/devlink.c
> index 9eafe7d577326..31e65c3c63a13 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -455,6 +455,8 @@ ice_devlink_reload_empr_start(struct ice_pf *pf,
>  static void ice_devlink_reinit_down(struct ice_pf *pf)
>  {
>  	/* No need to take devl_lock, it's already taken by devlink API */
> +	set_bit(ICE_DOWN, pf->state);
> +	ice_service_task_stop(pf);
>  	ice_unload(pf);

[Severity: Medium]
Can setting ICE_DOWN before ice_service_task_stop() permanently latch
ICE_NEEDS_RESTART across a devlink driver_reinit?

CPU0                                CPU1 (pf->serv_task)
----                                --------------------
                                    ice_reset_subtask()
                                      ice_do_reset(pf, ICE_RESET_PFR)
ice_devlink_reinit_down()
  set_bit(ICE_DOWN, pf->state)
  ice_service_task_stop()
    cancel_work_sync(&pf->serv_task)
                                      ice_rebuild()
                                        test_bit(ICE_DOWN, pf->state)
                                        set_bit(ICE_NEEDS_RESTART, ...)
                                        <-- permanently latched

Because devlink driver_reinit reuses the same struct ice_pf across
ice_devlink_reinit_down() and ice_devlink_reinit_up(), and
ICE_NEEDS_RESTART is never cleared anywhere in the driver, the interface
stays broken after reload succeeds: ice_open_internal() fails with -EIO
and ice_service_task_schedule() refuses to run pf->serv_task until the
module is reloaded.  Stopping the service task before setting ICE_DOWN
avoids the race.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e79355..14934e6a2d8bb 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -7684,21 +7742,37 @@ static void ice_rebuild(struct ice_pf *pf, enum i=
ce_reset_req reset_type)
>  		goto err_init_ctrlq;
>  	}
> =20
> +	mutex_lock(&pf->adapter->rebuild_lock);
> +	err =3D ice_clear_pf_cfg(hw);
> +	if (err)
> +		dev_err(dev, "clear PF configuration failed %d\n", err);
> +
>  	/* if DDP was previously loaded successfully */
> -	if (!ice_is_safe_mode(pf)) {
> -		/* reload the SW DB of filter tables */
> +	if (!err && !ice_is_safe_mode(pf)) {
>  		if (reset_type =3D=3D ICE_RESET_PFR)
> -			ice_fill_blk_tbls(hw);
> +			err =3D ice_reload_pkg_pfr(pf);
>  		else
>  			/* Reload DDP Package after CORER/GLOBR reset */
>  			ice_load_pkg(NULL, pf);
> -	}
> =20
> -	err =3D ice_clear_pf_cfg(hw);
> -	if (err) {
> -		dev_err(dev, "clear PF configuration failed %d\n", err);
> -		goto err_init_ctrlq;
> +		if (!err && !ice_is_safe_mode(pf)) {
> +			rtnl_lock();
> +			if (vsi && vsi->netdev &&
> +			    vsi->netdev->reg_state =3D=3D NETREG_REGISTERED) {
> +				u16 i;
> +
> +				mutex_lock(&hw->tnl_lock);
> +				for (i =3D 0; i < hw->tnl.count; i++)
> +					hw->tnl.tbl[i].port =3D 0;
> +				mutex_unlock(&hw->tnl_lock);
> +				udp_tunnel_nic_reset_ntf(vsi->netdev);

[Severity: Medium]
Can calling udp_tunnel_nic_reset_ntf() after a PFR drop pending UDP
tunnel port deletions when the DDP package remained loaded?

On a runtime PFR (such as an ethtool reset or Tx timeout),
ice_reload_pkg_pfr() sees ICE_DDP_PKG_SAME_VERSION_ALREADY_LOADED and
hardware Boost TCAM tunnel entries are not cleared.  Because
udp_tunnel_nic runs port deletions asynchronously on
udp_tunnel_nic_workqueue (retrying on rtnl_trylock() contention or
AdminQ shutdown during reset), a deletion can still be pending with
use_cnt =3D=3D 0 when ice_rebuild() runs.

__udp_tunnel_nic_reset_ntf() strips UDP_TUNNEL_NIC_ENTRY_DEL and
UDP_TUNNEL_NIC_ENTRY_OP_FAIL and skips entries with use_cnt =3D=3D 0
without calling ice_destroy_tunnel(), leaving the deleted UDP port
programmed in the Rx/Tx parser Boost TCAM while software treats the
slot as free.  Non-tunnel UDP traffic on that port will then be
misparsed until the slot is overwritten or a CORER/GLOBR reloads the
package.  Restoring active Boost TCAM tunnel entries to their default
boost_entry templates before zeroing hw->tnl.tbl[i].port when the
package was not freshly downloaded would keep hardware and software in
sync.

> +			}
> +			rtnl_unlock();
> +		}
>  	}
> +	mutex_unlock(&pf->adapter->rebuild_lock);

[Severity: Medium]
Can nesting rtnl_lock() under pf->adapter->rebuild_lock deadlock global
rtnl_lock() across PFs during a multi-PF reset?

CPU0 (RTM_SETDCB PF1)      CPU1 (PF0 rebuild)       CPU2 (PF1 rebuild)
---------------------      ------------------       ------------------
rtnl_lock()
ice_dcbnl_setets()
  ice_dcbnl_devreset()
    while (reset_in_prog)
      usleep_range(...)
                           mutex_lock(&rebuild_lock)
                           rtnl_lock() <-- blocks
                                                    mutex_lock(&rebuild_loc=
k)
                                                      <-- blocks; PF1 reset
                                                          never completes

ice_dcbnl_devreset() loops unboundedly while
ice_is_reset_in_progress(pf->state) is true under rtnl_lock(), and the
reset bits are not cleared until ice_rebuild() returns.  Releasing
adapter->rebuild_lock before taking rtnl_lock() breaks this cross-PF
cycle and avoids stalling sibling PFs' DDP reloads behind host-wide
RTNL contention (such as ice_change_mtu() sleeping under rtnl_lock()
while waiting for reset completion).

Separately, moving rtnl_lock() ahead of netif_running() in
ice_ena_vsi() and adding unconditional rtnl_lock() calls in
ice_rebuild() also exposes a single-PF deadlock with
ice_dcbnl_devreset() on admin-down 1-TC interfaces that previously did
not take rtnl_lock() during rebuild.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080908.1092=
46-1-aaron.ma@canonical.com?part=3D1
