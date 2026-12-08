Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D6D606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 10:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ltyODms+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE+cLupF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6972180D10;
	Tue,  8 Dec 2026 10:22:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bni5KstzwLYw; Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D08680D34
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796725326;
	b=N4pZgLEEDu9I8W14tzwlFjBssfSjB0WUViQJnJmeHTyAb9IgCC1JXdzHiqq2gHJbdar9
	 P9oF5TiXCu4GU6i4PM2QNwMTiFUtbEcsWli+p3h1B3SmdpkP8Pik+arUmEJId4oZxvCq/
	 ef/YbOEizHdywOjhFtl+7XYkj4072Ku7q4dclYviPoV5r5szLNntcZ3xLCH39ZCrxj8/i
	 YnU+vPYBmOQ06hj4Xs3TsqKwDvSlcmkyrDDnrkK9gegMDYenaOw0w0bDU32AFwuBAMspi
	 XY+O2qoxfJ8VyTC3WH+VL7+/ZFQvPe9jlDDPWln/U0Sv6RJeWdDA1icX1cmDbLwMwzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796725326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=iuG5oHPx6DhFoQK+XdJJsh1Ps5UqwXqPuFUFbAhbgsc=;
	b=fGQje5mrcD9wg4yFUl1ij37EHw4RdivOc9V7qajPdbeCI1AYpTtvu6espD0TUkEH0ee2
	 4rde5ixJzp8c6CucOnXBjZWcme6TR+Sl4HD60oB7oyBs+gpDYpALvr9IwaCwy3E3caLNY
	 3TsGgeVLSJ7xP5gLmezItzL/QQq4xNy4UXyTJOHvbPw7BpZAZonLr0HI8e8QCHYz4LpHj
	 KbbMt9pUCITHWEdx2u6nfdC7sb/I8ikZHcIbmd+ES/rX7ex/WqPtOcVqWf+S3y3HUckNO
	 0GqcxATC4maWmEcnJDoJ9Ycp2W2sLduRRFGaPhJLbZvKVnY3E4DDEUL+VFMOwHL+kfA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE+cLupF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796725326;
	bh=iuG5oHPx6DhFoQK+XdJJsh1Ps5UqwXqPuFUFbAhbgsc=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ltyODms+BoAMsCoqNMn8XCHTdjDuwq2fIOn6Qivunmydu97KWew1yZVAjHyCssoee
	 0K338PtUD7oElx7ahf7m+1+2sWd8mcZNmGTmvgcf0FUEU1+xl6tWrhAAZWkibgM7bf
	 HZNLd/r7GxHT2fFqd0ovH0/iFn43AJ0VbNX6eeSl2V9WpDS/UXx/3nTIyLMpP3jB6D
	 eGpTkH+njRpWfGDJesXaxoeeXjoo69dEm+I854BEzap4pTzdFBL0tZvPWeOLK7fc4p
	 9jHekES1G3zaBMt9HZngQW7UZQVctBjo1tyIU+llo7woUi+MRZ3A0niv+FEJsDp2e5
	 xEqL6VmQVSvQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D08680D34;
	Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DC6E1BF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2060780D10
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g0YAo6UigDFf for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 131AF80D02
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iE+cLupF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 131AF80D02
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19CA143817;
 Tue,  8 Dec 2026 10:22:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D492D1F00936;
 Tue,  8 Dec 2026 10:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725322;
 bh=iuG5oHPx6DhFoQK+XdJJsh1Ps5UqwXqPuFUFbAhbgsc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iE+cLupFHL2bQd/H7mgg5WS2n+VkdC+457JQc2LfZAZ7fKsJTF1u4VG6OWpXlYohu
 SplI8MrKh0H6IoRS2wlXouT64F+addEQ+xftVnrmyumM1ta9IL0sC3I3U5AOkXvgPC
 fTMb7wY4TyjEoMTj5n5m0IaRt9ADqrZFJ2XxHMPwmajxSZLEzHYWqF/UFslDCPhxua
 b86o1xOLe4EXpcXBw5F3b1Il+TuQMZaSvV43ZEwbTcsYvW4D20UgNE4yD1I1AeHcgK
 7xNxTxIL+/SQKRZCvn86xe3Ea+z8Fx//8l+C4L86ll/wS2MlPTzYzdsnhXke/mG4yA
 KegDhZ0icBHlA==
Message-ID: <sashiko-outbox-256166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core
 or global reset
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-2-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-2-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:22:01 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ice: udp_tunnel_nic_reset_ntf() runs too late in ice_rebuild()
- [Medium] ice: missing ice_is_safe_mode() check before
  udp_tunnel_nic_reset_ntf()
- [Medium] ice: call udp_tunnel_nic_reset_ntf() without rtnl_lock() in
  ice_rebuild()
--

commit 7e1cda5798cb9d63b2de43803d6cbe92ac65c5ab
Author: Petr Oros <poros@redhat.com>

ice: replay UDP tunnel ports after a core or global reset

This commit calls udp_tunnel_nic_reset_ntf() in ice_rebuild() for non-PF
resets so offloaded VXLAN and GENEVE ports are reprogrammed after the DDP
package is reloaded.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e79355..b32b532ec3017 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7799,8 +7799,11 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>  		ice_rebuild_arfs(pf);
>  	}
> =20
> -	if (vsi && vsi->netdev)
> +	if (vsi && vsi->netdev) {
>  		netif_device_attach(vsi->netdev);
> +		if (reset_type !=3D ICE_RESET_PFR)
> +			udp_tunnel_nic_reset_ntf(vsi->netdev);
> +	}

[Severity: High]
Is udp_tunnel_nic_reset_ntf() called too late in ice_rebuild()?

Earlier in ice_rebuild(), ice_load_pkg(NULL, pf) clears hw->tnl via
ice_init_pkg_hints().  ice_vsi_rebuild_by_type() then replays advanced
switch rules via ice_replay_vsi() -> ice_add_adv_rule() ->
ice_fill_adv_packet_tun().

If any VXLAN or GENEVE rule is present, ice_fill_adv_packet_tun() sees no
open tunnel port and returns -EIO, aborting ice_rebuild() and leaving the
interface down until driver reload.

In addition, ice_fdir_replay_fltrs() -> ice_fdir_write_all_fltr() silently
skips tunneled Flow Director filters while hw->tnl is empty, and
ice_ena_vsi() enables the PF VSI before boost TCAM entries are restored.

Replaying tunnel ports before ice_vsi_rebuild_by_type() once control queues
and the DDP package are ready would avoid these ordering problems.

[Severity: Medium]
Should this check !ice_is_safe_mode(pf) before calling
udp_tunnel_nic_reset_ntf()?

If ice_load_pkg(NULL, pf) fails during a non-PF rebuild, it clears
ICE_FLAG_ADV_FEATURES to enter Safe Mode and returns without aborting
ice_rebuild().  Because the PF originally probed in normal mode,
vsi->netdev->udp_tunnel_nic is still non-NULL.

Calling udp_tunnel_nic_reset_ntf() then runs ice_udp_tunnel_set_port() ->
ice_create_tunnel() -> ice_update_pkg() in Safe Mode, causing spurious -EIO
errors or sending boost TCAM updates from a rejected package against another
PF's active DDP package.

[Severity: Medium]
Can calling udp_tunnel_nic_reset_ntf() without rtnl_lock() trigger a
use-after-free on dev->udp_tunnel_nic?

Commit 1ead7501094c ("udp_tunnel: remove rtnl_lock dependency") added
utn->lock for table updates, but rtnl_lock() still protects the lifetime of
dev->udp_tunnel_nic and udp_tunnel_nic_ops.  ice_rebuild() runs from
ice_service_task() without rtnl_lock(), so it can race with teardown:

CPU0 (ice_service_task)           CPU1 (rmmod udp_tunnel / ice_unload)
ice_rebuild()                     udp_tunnel_nic_unregister()
                                    /* holds rtnl_lock() */
                                    udp_tunnel_nic_unlock(dev)
  __udp_tunnel_nic_reset_ntf()
    utn =3D dev->udp_tunnel_nic
                                    cancel_delayed_work_sync(&utn->work)
                                    udp_tunnel_nic_free(utn)
                                    dev->udp_tunnel_nic =3D NULL
    mutex_lock(&utn->lock)  <-- use-after-free

Without rtnl_lock(), udp_tunnel_nic_reset_ntf() also races with
udp_tunnel_nic_cleanup_module() clearing udp_tunnel_nic_ops on module
unload, which can dereference NULL or jump into unmapped module memory.

Wrapping udp_tunnel_nic_reset_ntf() with rtnl_lock()/rtnl_unlock() avoids
both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D1
