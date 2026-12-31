Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0ED606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 00:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TewmTwms;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgR6aROT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 233EB405DE;
	Thu, 31 Dec 2026 00:26:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TEGhUMgIPzVf; Thu, 31 Dec 2026 00:26:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 57751405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798676808;
	b=Q/8LWZcST+G/iBuli7rSMwwkLs43NNs9tk78950InHhyQZpyCwTrvm2CNZmktfusNJrU
	 HnJnKTbvwRDgHjt+/nCd+V0HPOAKuSskDO0RShgqnvo5HVVxe03wSAIOnQTQTwEeSOnDq
	 Qf1G0JV2z4FiBknavtYxXk1J/Z2L9lo53LwYlzxfCQ5QPDm8qgYZY0Pz2Bun7QV6t2pJw
	 usBOB4GfkayTqyZhbyTZn9MxSoMD/793kvBYYKH9k+eG9J4CB/3c2CIBPzAc0bd6pV+Iq
	 NdGdPxgR7mWmXAcvv8CcXxGxFPXIe0fFSzFMEyX/87cJ9zxf9lEJ3EcfOdD60ioyVrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798676808;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Zdxh8ZQZrrb1lKuABu+AoJIgeHCeIRT3JB6yeMmOjaY=;
	b=F4Oqhdt0kVGpgy1qI3X5ks9x2bxyXvh8s+BB51ThSJzHOjOM95fx1QCbk/05/GXGmLlZ
	 F0da0Zgit8C/r8vrwOh2sEG1XuTEHUHfe+2G6igsnSovfEjA4cViTHOjjXqpYdu/17AGV
	 8hGUVeKj2Tc2tf8MgWPgFcA+KnV2EM3cjV410wt7KpzQ1t3oaqJaInADupBbsNwBL4xlx
	 XGHaw7K+Y40uBd1Xgie1PzhU1lwUQDeSCTDYx1fD0DggOVVvJIyhrlUKkbC8gRwlqMpVE
	 3c1A7sVbDQnSZI2l/EjdqOKm15hoNyQb8B0C3n4ESqOfnV8c8HGv1j3WE3e9d0msjNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798676808;
	bh=Zdxh8ZQZrrb1lKuABu+AoJIgeHCeIRT3JB6yeMmOjaY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TewmTwmsLdRw/bsE6MUus87XX3mYQqViLYe/ketNaqPQaDuoKVM0Gb+PJ9lK+XOOH
	 YxBV25bTAYF9WAq3gAL3e0za2H2p38pX0LDd1q/xeoEct4Zo3Ws+/A0RQERPkUNWwB
	 OtJOR7I/5082N0Tm8eISNcWtLDY35JGEZfXYHkS4tGcPnw2f3x3x8CJBw5xL2h1xvi
	 7LcA8iGbA/r0K6/hrqlVuqU5OkW8t+bFftGlRCS09bA+s1JiPTD4A+hyMtB/bDU+JT
	 pZ4H9mIqC4FtynH4ip80LViNFqkc5CYi4VgfNFyiyux02zkp0efXSz0zHIesWi7vxh
	 MzoS0Wj0bGCbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57751405E2;
	Thu, 31 Dec 2026 00:26:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C4F6C33E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 00:26:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B621980715
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 00:26:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1T9eMWw2L4Wc for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 00:26:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 46DC980702
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=JgR6aROT
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 46DC980702
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 00:26:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D270C43958;
 Thu, 31 Dec 2026 00:26:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022AC1F000DA;
 Thu, 31 Dec 2026 00:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798676801;
 bh=Zdxh8ZQZrrb1lKuABu+AoJIgeHCeIRT3JB6yeMmOjaY=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=JgR6aROTyOoPg0OcIpzOqxve5dlhY9nYMTzxI2RZzPdu+0jQ8p0jIgS/OFLdl90BG
 r81HyQ0O1JrDurfb7KUfux+6u5a9iMCpDylf4CYie4IdzDfDhm0JQcGDbTUiwcrgDy
 gSHBw1PQztBd5eZmSU3laDZXhHnJBIIWYVAhSI2s7GMVjiHHVV2ug4EtBlfd9tmLmK
 vGtHQ6piWlCC2AcbapxhTCOens75Qq/xF4kESQ1okvkq9ED13Bd/T5LVErCi/OdNll
 cU0v4WUOjjCD62qJwaqFn3g1RtiyO0ih1FTY/KSaxUGCeMHmwMZ++ZxiFTKDbDvB8A
 hbGQROyKX0YJA==
Subject: Re: [PATCH net] ice: identify the eswitch bridge by its net_device
From: netdev-bot+sashiko@kernel.org
To: lee@jaeyeong.cc
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Thu, 31 Dec 2026 00:26:40 +0000
Message-ID: <179867680056.2435140.17168723246726935367@kernel.org>
In-Reply-To: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
X-sashiko-severity: Critical
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 1 (4) · High: 4 (2) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] ice: UAF in ice_eswitch_br_update() exposed to userns via
  !ice_dev bridge deinit
- [High] ice_eswitch_br_init() now takes a net_device reference on the
  Linux bridge, and only ice_eswitch_br_deinit() drops it.
- [High] If a later NETDEV_CHANGEUPPER notifier rejects a link that ice
  has already accepted, ice keeps the br_port, the driver bridge and now…
- [High] ice: missing Signed-off-by trailer in commit message
- [High] ice: ice_eswitch_br_port_link() rejects unrelated LAGs via
  ice_eswitch_br_get()

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the
  eswitch bridge code never checks that a port belongs to the PF that…
- [Critical] This problem wasn't introduced by this patch, but
  ice_eswitch_br_update() loads br_offloads->bridge and checks it for…
- [Critical] This problem wasn't introduced by this patch, but
  ice_eswitch_update_repr() tests repr->br_port and then writes…
- [Critical] This problem wasn't introduced by this patch, but
  ice_eswitch_update_repr() can change repr->id while the representor is…
- [High] This problem wasn't introduced by this patch, but
  ice_eswitch_br_port_link() calls trace_ice_eswitch_br_port_link() with…
- [High] This problem wasn't introduced by this patch, but
  ice_prepare_for_reset() uses ice_is_eswitch_mode_switchdev() to decide…
- [Medium] This problem wasn't introduced by this patch, but
  ice_eswitch_br_port_link() calls ice_eswitch_br_get() before it checks…

--

ice: identify the eswitch bridge by its net_device

This commit stores the bridge net_device in struct ice_esw_br instead of the
ifindex, so bridges in different network namespaces are no longer confused.
It holds a tracked device reference for the lifetime of the driver bridge.
It also discards an empty driver bridge when a link request has no eligible
uplink device.

> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
> index 1d8a6b95ccda9..6aa635d96aa89 100644
> --- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
> @@ -1004,11 +1004,13 @@ ice_eswitch_br_deinit(struct ice_esw_br_offloads *br_offloads,
>  	rhashtable_destroy(&bridge->fdb_ht);
>  
>  	br_offloads->bridge = NULL;
> +	netdev_put(bridge->netdev, &bridge->netdev_tracker);
>  	kfree(bridge);
>  }

[Severity: Critical]
This isn't a bug introduced by this patch, but can the periodic update worker
use the bridge after this kfree()?

ice_eswitch_br_update() in ice_eswitch_br.c loads the pointer before taking
RTNL and does not reload it afterwards:

	struct ice_esw_br *bridge = br_offloads->bridge;
	...
	if (!bridge)
		return;

	rtnl_lock();
	list_for_each_entry_safe(entry, tmp, &bridge->fdb_list, list) {

If the worker sleeps in rtnl_lock() while another CPU removes the last port:

CPU1
ice_eswitch_br_update()
   bridge = br_offloads->bridge;
   rtnl_lock();  <- waits

CPU2, holding RTNL
ice_eswitch_br_port_unlink()
   ice_eswitch_br_verify_deinit()
      ice_eswitch_br_deinit()
         kfree(bridge);

then CPU1 walks bridge->fdb_list in freed memory. The link and unlink paths
do not cancel update_work, only ice_eswitch_br_offloads_deinit() does.

The empty bridge teardown added to ice_eswitch_br_port_link() is another way
to reach the same kfree(). Could ice_eswitch_br_update() load
br_offloads->bridge after rtnl_lock() instead?

[ ... ]

> @@ -1025,7 +1027,8 @@ ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads, int ifindex)
>  
>  	INIT_LIST_HEAD(&bridge->fdb_list);
>  	bridge->br_offloads = br_offloads;
> -	bridge->ifindex = ifindex;
> +	bridge->netdev = br_netdev;
> +	netdev_hold(br_netdev, &bridge->netdev_tracker, GFP_KERNEL);

[Severity: High]
Can this new reference on the bridge net_device be left behind when the ice
uplink leaves a bond before the bond leaves the bridge?

Consider this sequence:

1. A bond containing a switchdev-mode ice PF is added to br0. This sets
   pf->br_port and calls netdev_hold() on br0.

2. The PF is released from the bond. The upper device in that event is the
   bond, so ice_eswitch_br_port_changeupper() in ice_eswitch_br.c ignores it:

	if (!netif_is_bridge_master(upper))
		return 0;

3. The bond is removed from br0, or br0 is deleted. The lookup in
   ice_eswitch_br_netdev_to_port() uses the bond's current lower devices, so
   it no longer finds the PF, and ice_eswitch_br_port_unlink() returns early:

	if (!br_port) {
		NL_SET_ERR_MSG_MOD(extack,
				   "Port representor is not attached to any bridge");
		return -EINVAL;
	}

ice_eswitch_br_port_deinit() and ice_eswitch_br_verify_deinit() are then
skipped, and __netdev_upper_dev_unlink() discards the notifier error, so
nothing retries the cleanup.

ice_eswitch_br_port_event() handles only NETDEV_CHANGEUPPER, so
NETDEV_UNREGISTER does not drop the reference either. Would deleting br0 then
wait in netdev_wait_allrefs_any() until switchdev is torn down?

If this happens during network namespace teardown, cleanup_net() would wait
there while holding pernet_ops_rwsem. ice_eswitch_br_offloads_deinit() calls
unregister_netdevice_notifier(), which needs the same rwsem for write, so
could tearing down switchdev still release the reference?

The stale port state was there before this patch, but the pinned net_device
and the resulting wait are new. The commit message describes avoiding a
reference left "without a port whose removal would release it", but only the
link side appears to be covered.

>  	bridge->ageing_time = clock_t_to_jiffies(BR_DEFAULT_AGEING_TIME);
>  	xa_init(&bridge->ports);
>  	br_offloads->bridge = bridge;
> @@ -1034,13 +1037,14 @@ ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads, int ifindex)
>  }
>  
>  static struct ice_esw_br *
> -ice_eswitch_br_get(struct ice_esw_br_offloads *br_offloads, int ifindex,
> +ice_eswitch_br_get(struct ice_esw_br_offloads *br_offloads,
> +		   struct net_device *br_netdev,
>  		   struct netlink_ext_ack *extack)
>  {
>  	struct ice_esw_br *bridge = br_offloads->bridge;

[Severity: High]
This is a pre-existing issue not introduced by this patch, but is
br_offloads->bridge also read in the reset path when br_offloads is NULL?

ice_prepare_for_reset() in ice_main.c relies on the configured mode only:

	if (ice_is_eswitch_mode_switchdev(pf)) {
		rtnl_lock();
		ice_eswitch_br_fdb_flush(pf->eswitch.br_offloads->bridge);
		rtnl_unlock();
	}

ice_eswitch_mode_set() sets pf->eswitch_mode without allocating br_offloads.
The allocation happens only when the first representor is attached, through
ice_eswitch_attach()->ice_eswitch_enable_switchdev(). It is freed again when
the last representor is detached, while the mode stays switchdev.

Does any reset in switchdev mode with no representors then dereference a NULL
br_offloads with RTNL held? The NULL check in ice_eswitch_br_fdb_flush()
covers only the bridge argument, which is computed after the faulting load.

Could br_offloads be checked after rtnl_lock() here?

[ ... ]

> @@ -1081,7 +1086,7 @@ ice_eswitch_br_port_unlink(struct ice_esw_br_offloads *br_offloads,
>  		return -EINVAL;
>  	}
>  
> -	if (br_port->bridge->ifindex != ifindex) {
> +	if (br_port->bridge->netdev != br_netdev) {
>  		NL_SET_ERR_MSG_MOD(extack,
>  				   "Port representor is attached to another bridge");
>  		return -EINVAL;

[Severity: Critical]
This isn't a bug introduced by this patch, but can a VF reset race with this
unlink path and write into a freed ice_esw_br_port?

ice_eswitch_update_repr() in ice_eswitch.c does an unlocked check and write:

	if (repr->br_port)
		repr->br_port->vsi = vsi;

It is reached without RTNL from the service task:

ice_process_vflr_event()
   ice_reset_vf()
      ice_eswitch_update_repr()

The unlink path clears repr->br_port and frees the port under RTNL in
ice_eswitch_br_port_deinit(), and the two paths share no lock.

If the unlink runs between the check and the write, the store goes to freed
memory, or faults on NULL if the pointer is reloaded. What prevents that
interleaving?

[Severity: Critical]
This is a pre-existing issue not introduced by this patch, but does unlinking
a representor leave repr->br_port dangling if its ID changed while it was a
bridge port?

ice_eswitch_update_repr() in ice_eswitch.c can change repr->id, but it does
not update repr->br_port->repr_id:

	if (repr->id != vsi->vsi_num) {
		xa_erase(&pf->eswitch.reprs, repr->id);
		repr->id = vsi->vsi_num;

ice_eswitch_br_port_deinit() then looks up the representor by the old ID:

		struct ice_repr *repr =
			ice_repr_get(vsi->back, br_port->repr_id);

		if (repr)
			repr->br_port = NULL;

When that lookup misses, repr->br_port stays set and br_port is freed.

The subfunction flow seems to reach this in normal use:

1. The SF is created, and its representor gets ID 0 because the VSI has no
   hardware number yet.
2. The representor is added to a bridge, which records repr_id 0.
3. The SF is activated, and ice_sf_dev_probe()->ice_eswitch_update_repr()
   changes the ID to the non-zero VSI number.
4. The representor leaves the bridge. br_port is freed, but repr->br_port is
   not cleared.
5. The SF is deactivated and activated again, and ice_eswitch_update_repr()
   writes repr->br_port->vsi into freed memory.

After step 4 the representor would also be refused by any bridge, since the
dangling pointer makes it look attached. Should br_port->repr_id be updated
together with repr->id?

[ ... ]

> @@ -1110,7 +1116,7 @@ ice_eswitch_br_port_link(struct ice_esw_br_offloads *br_offloads,
>  		return -EINVAL;
>  	}
>  
> -	bridge = ice_eswitch_br_get(br_offloads, ifindex, extack);
> +	bridge = ice_eswitch_br_get(br_offloads, br_netdev, extack);

[Severity: High]
Should ice_eswitch_br_get() be called before we know that the LAG has an
ice uplink?

The notifier registered by ice_eswitch_br_offloads_init() sees
NETDEV_CHANGEUPPER events from every network namespace, and
ice_eswitch_br_is_dev_valid() accepts any LAG master. A bond or team
with no ice members therefore gets here, and the lookup in
ice_eswitch_br_get_uplink_from_lag() only happens afterwards.

If the eswitch already has a bridge, ice_eswitch_br_get() fails for any
other bridge:

	if (bridge->netdev != br_netdev) {
		NL_SET_ERR_MSG_MOD(extack,
				   "Only one bridge is supported per eswitch");
		return ERR_PTR(-EOPNOTSUPP);
	}

__netdev_upper_dev_link() then rolls back the join, so an unrelated bond
cannot be added to an unrelated bridge. This includes bonds and bridges
inside a container, where the extack message also reveals that the host
has an offloaded switchdev bridge.

The ordering problem was there before this patch, but the pointer
comparison extends it to bridges in other namespaces whose ifindex
happens to match. Those used to pass the check and reach the !ice_dev
return 0.

If the eswitch has no bridge yet, the same link allocates a struct
ice_esw_br, initializes fdb_ht and takes a reference on br_netdev, only
to undo it all in the !ice_dev branch. An allocation failure there also
fails the unrelated join with -ENOMEM.

Could ice_eswitch_br_port_link() resolve ice_dev first and return 0 when
there is none, before calling ice_eswitch_br_get()? The new
ice_eswitch_br_verify_deinit() call in the !ice_dev branch would then
not be needed.

[Severity: High]
What releases the bridge reference taken here if a later NETDEV_CHANGEUPPER
notifier rejects the link?

The driver can trigger this itself when two PFs have switchdev running. Each
PF registers a global notifier in ice_eswitch_br_offloads_init(), and
ice_eswitch_br_port_changeupper() does not check which eswitch owns the port.

For 'ip link set <repr> master br0':

first PF's notifier
   ice_eswitch_br_port_link()
      creates the driver bridge, holds br0, sets repr->br_port

second PF's notifier
   ice_eswitch_br_port_link()
      sees repr->br_port set and returns -EINVAL:

	if (ice_eswitch_br_netdev_to_port(dev)) {
		NL_SET_ERR_MSG_MOD(extack,
				   "Port is already attached to the bridge");
		return -EINVAL;
	}

__netdev_upper_dev_link() then rolls back the adjacency without sending an
unlink event, and br_add_if() goes to err5, which skips
netdev_upper_dev_unlink().

The representor is not a port of br0 as far as the core is concerned, so
deleting br0 sends no unlink event for it. Does unregistering br0 then wait
for the reference until switchdev is torn down?

The missing ownership check and missing rollback handling were there before
this patch, but holding the net_device across that state is new.

>  	if (IS_ERR(bridge))
>  		return PTR_ERR(bridge);
>  
> @@ -1128,8 +1134,10 @@ ice_eswitch_br_port_link(struct ice_esw_br_offloads *br_offloads,
>  		else
>  			ice_dev = dev;
>  
> -		if (!ice_dev)
> +		if (!ice_dev) {
> +			ice_eswitch_br_verify_deinit(br_offloads, bridge);
>  			return 0;
> +		}

[Severity: Critical]
Does this new teardown let an unprivileged user trigger a use-after-free
in ice_eswitch_br_update()?

ice_eswitch_br_update() in ice_eswitch_br.c loads the bridge pointer
before taking RTNL and does not reload it afterwards:

	struct ice_esw_br *bridge = br_offloads->bridge;
	...
	if (!bridge)
		return;

	rtnl_lock();
	list_for_each_entry_safe(entry, tmp, &bridge->fdb_list, list) {

That unlocked load was there before this patch. However, linking a LAG
with no ice uplink used to leave the new driver bridge allocated. Now,
when no driver bridge exists yet, each such link publishes one in
ice_eswitch_br_init() and frees it again here:

CPU1, holding RTNL
ice_eswitch_br_port_link()
   ice_eswitch_br_get()
      ice_eswitch_br_init()
         br_offloads->bridge = bridge;

CPU0
ice_eswitch_br_update()
   bridge = br_offloads->bridge;
   rtnl_lock();  <- waits

CPU1, still in ice_eswitch_br_port_link()
   ice_eswitch_br_verify_deinit()
      ice_eswitch_br_deinit()
         kfree(bridge);

Once CPU1 drops RTNL, CPU0 walks bridge->fdb_list in freed memory and
can act on whatever FDB entries it appears to find there.

The netdevice notifier is global and ice_eswitch_br_is_dev_valid()
accepts every LAG master. A user with CAP_NET_ADMIN only in their own
user and network namespace can therefore create a bridge and an empty
bond, then enslave and release the bond in a loop. The window is narrow,
but it can be retried at will while the PF is in switchdev mode with no
offloaded bridge.

Could ice_eswitch_br_update() take rtnl_lock() before it loads
br_offloads->bridge? Resolving ice_dev before ice_eswitch_br_get() would
also stop unrelated bonds from creating a driver bridge at all, but the
worker would still need fixing for the normal unlink path.

[Severity: Medium]
This isn't a bug introduced by this patch, but is this branch reachable for an
unrelated bond when an ice eswitch bridge is already active?

ice_eswitch_br_is_dev_valid() accepts every LAG master, and
ice_eswitch_br_port_link() calls ice_eswitch_br_get() before it checks for an
ice uplink. Adding a bond with no ice members to any other bridge then fails
with -EOPNOTSUPP ("Only one bridge is supported per eswitch"), and
__netdev_upper_dev_link() rolls back the join.

The new pointer comparison widens this slightly. A bridge in another namespace
with a matching ifindex used to get past the check and reach this return 0,
and it is now rejected too.

Could ice_dev be resolved before calling ice_eswitch_br_get()? That would also
make the ice_eswitch_br_verify_deinit() call added here unnecessary.

>  
>  		pf = ice_netdev_to_pf(ice_dev);
>  

[Severity: Critical]
This is a pre-existing issue not introduced by this patch, but should this pf
be compared with br_offloads->pf before it is used?

Each PF with switchdev running registers a global notifier that accepts any
ice netdev or representor. If PF0 has switchdev running and PF1 has never
enabled it, adding PF1's netdev to a bridge makes PF0's notifier call
ice_eswitch_br_uplink_port_init() in ice_eswitch_br.c with PF1:

	struct ice_vsi *vsi = pf->eswitch.uplink_vsi;
	...
	br_port->vsi = vsi;
	br_port->vsi_idx = br_port->vsi->idx;

uplink_vsi is assigned only in ice_eswitch_enable_switchdev(), so for PF1 it
is NULL. Does this fault with RTNL held?

If PF1 had switchdev running earlier, uplink_vsi is stale because it is never
cleared. PF1's port can then join PF0's driver bridge, and rules are
programmed on PF0's hardware using a VSI handle local to PF1.

When the VSI indices collide, xa_insert() returns -EBUSY and the error path
runs this in ice_eswitch_br_port_deinit():

	xa_erase(&bridge->ports, br_port->vsi_idx);

That removes PF0's own entry. If it was the only port,
ice_eswitch_br_verify_deinit() frees the bridge while PF0's br_port->bridge
still points to it. Would a later unlink of PF0 then use the freed bridge?

[Severity: High]
This isn't a bug introduced by this patch, but can the trace calls in
ice_eswitch_br_port_link() dereference a NULL br_port when port init fails?

Both branches in ice_eswitch_br.c trace before err is checked:

		err = ice_eswitch_br_vf_repr_port_init(bridge, repr);
		trace_ice_eswitch_br_port_link(repr->br_port);
	...
		err = ice_eswitch_br_uplink_port_init(bridge, pf);
		trace_ice_eswitch_br_port_link(pf->br_port);

The ice_esw_br_port_template event class in ice_trace.h reads port->vsi_idx
and port->type unconditionally.

br_port is NULL if ice_eswitch_br_port_init() returns -ENOMEM. It is also NULL
if xa_insert() fails, since ice_eswitch_br_port_deinit() resets it. With the
tracepoint enabled, either failure would oops with RTNL held.

Could the trace calls move after the error check?

[ ... ]

[Severity: High]
This isn't a problem with the code itself, but the commit message has no
Signed-off-by trailer. The tag block ends at the Fixes: line.

Documentation/process/submitting-patches.rst requires the submitter to
certify the Developer's Certificate of Origin with a Signed-off-by line,
and the patch cannot be applied without one. Nobody else can add it on
your behalf.

Could you resend with your Signed-off-by placed above the --- separator,
so that it is kept when the patch is applied?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227.bug111.29bea53652b66aca%40jaeyeong.cc
