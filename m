Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976C5606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 05:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yKF+iF/b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5Td+J1e
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E414608C0;
	Fri,  1 Jan 2027 05:44:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 62mpT8YL-QnB; Fri,  1 Jan 2027 05:44:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7B03D608AF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798782288;
	b=M4TDZGo206fQdNizG5EKhGFBN3aStDF8/ixeRdgqRX6mtAIhtbBNegvtzEOFkvoHwyPh
	 P4nPwMGS5QgOtGQi9mqZCJV2rwvlE91kxQ5KE+XnjnCF8rVtK/mDOs31pQ6yp3621tCjb
	 MhspVjIFM7MoTaWM2ot7Be9Gj7JSttHmK4KSiT+kEibr7dTOePWUnuTx6Pfc/RPJXaKCq
	 o8owoDFJ0vcHLxzcFrTuFZV+YrjnV+Bnjh/lqKZ178Agyw260f6U0ApX68CmkWGOjZG/Q
	 oM1kspL1vWBCICW2XwnpWIo4RRTW+WP0/geXKrKxRa3uW0UFKaZekwIKk4VO6qz/rzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798782288;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=tMKojcg4ecv1XXIB70Tg3o1MqJPPF+XLiC/nVo9xtHs=;
	b=cMFm+ztRjtVnXVq4g3MOkCgIi2aWX5+sbQLGIdLF7q6qLYVSl3TeYZb4Lp6OXcKyR0Sr
	 pSW7U124RmMnbsVYWdhrVqTsjgEByRhY5ChNJkq254UGEb/UnIwuFplV4vTvPEJiSdS5U
	 qWhxbG0xnmHrvsP9NroM3Z07kzgXNqnBow/gRUwQnswbIOt96GnwJjAHmZqDzd8pcHgQt
	 I4a4OqsdhmeIX76PBApig/nRJMO/mbB0JQygsg1U0+brY4hKE8SDGtQJMj48r9XMDV6rm
	 TtEIw11EYyYiczKxQFhWbnYTncAfiiB5A+ym56/6D8yvXmYiBw+y1mNRpKZ6l7ssVYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798782288;
	bh=tMKojcg4ecv1XXIB70Tg3o1MqJPPF+XLiC/nVo9xtHs=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=yKF+iF/bwNlViWC1x9tNwxfGTb1qX6Y3I5t57Q7Z7a83jmz9YEXYbUfAuxegd4aH/
	 nmelX8WwYdVuB5PjIGXpcL2FOwJogRxyubBGMwGh95g+Ob7ILrUuF8hIMo6D63xpNl
	 tXj6vMIhPKUNqE5qkjB6Q6xgKDLGe9UWvEGwAMAaJ5HCKQjjF/tNvCJcDBYvAjMQOu
	 pNqKOTRmpVy/nJM0gr6Ej/K9ixB8nOMJs1Q3h+z7cAim/IQP7Sd1VQMgPTqm0BLsih
	 PrwMZGicZ9JIE/s4lX8hyGg+czxjV+iVDEdrVUVTF8e0wQvWCY7bgCybp6qIdhPTAo
	 SwEOjCwsvtCxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B03D608AF;
	Fri,  1 Jan 2027 05:44:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D5CA12E6
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 05:07:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F36A400E2
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 05:07:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N5ZLKq-iecNB for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 05:07:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 352B24007C
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=B5Td+J1e
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 352B24007C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 05:07:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D547B40B67;
 Fri,  1 Jan 2027 05:07:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F5B1F000C4;
 Fri,  1 Jan 2027 05:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798780028;
 bh=tMKojcg4ecv1XXIB70Tg3o1MqJPPF+XLiC/nVo9xtHs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=B5Td+J1e3HCHBLBlIn75qbegB6bsbc4A8f8cRxk/CytUeKDDqFnPNDAwrcWqBYbxt
 V5/BDGrrfl77CQ9TeIUAYt2pXp6soowRcJgiMIoedOsHQGgxRcp/lX9ONEVKFBr4UO
 T68ub+9PYKTRtw7vaOFIs7TVxUsD0dfQv9SuOOtZ0gfq7ZcmkVBy1DbT/xAKS5M6av
 8cSEN6dG7NRA3i6Yo15U0gzqxJR2lK/kU5JmNt1V7M7w9JlLLQkqvvpAoJBDexQSLn
 4aGWbLPv3GhVl7XwTTS27omc+zYcLpz5fNDYSW6k9paS/3YktGqbHZSM2jtpcjQmQy
 vtqIctYNXEdrg==
Message-ID: <sashiko-outbox-294508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] ice: identify the eswitch bridge by its net_device
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
 <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 05:07:08 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ice: UAF in ice_eswitch_br_update() exposed to userns via
  !ice_dev deinit
- [High] ice: leaked netdev_hold() on bridge->netdev hangs
  unregister_netdevice()
- [High] ice: ice_eswitch_br_port_link() rejects unrelated LAGs with
  -EOPNOTSUPP
--

commit 5ad2bf9b95192b158c6b0bcdf9aabfda03bc331d
Author: Jaeyeong Lee <lee@jaeyeong.cc>

ice: identify the eswitch bridge by its net_device

This commit replaces the bridge ifindex stored in struct ice_esw_br with a
tracked net_device pointer so bridges in different network namespaces with
matching ifindices cannot collide.  It also cleans up an empty driver bridge
on the early return when a link request has no eligible uplink device.

> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/ne=
t/ethernet/intel/ice/ice_eswitch_br.c
> index 1d8a6b95ccda9..6aa635d96aa89 100644
> --- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
> @@ -1004,11 +1004,13 @@ ice_eswitch_br_deinit(struct ice_esw_br_offloads =
*br_offloads,
>  	rhashtable_destroy(&bridge->fdb_ht);
> =20
>  	br_offloads->bridge =3D NULL;
> +	netdev_put(bridge->netdev, &bridge->netdev_tracker);
>  	kfree(bridge);
>  }
> =20
>  static struct ice_esw_br *
> -ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads, int ifindex)
> +ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads,
> +		    struct net_device *br_netdev)
>  {
>  	struct ice_esw_br *bridge;
>  	int err;
> @@ -1025,7 +1027,8 @@ ice_eswitch_br_init(struct ice_esw_br_offloads *br_=
offloads, int ifindex)
> =20
>  	INIT_LIST_HEAD(&bridge->fdb_list);
>  	bridge->br_offloads =3D br_offloads;
> -	bridge->ifindex =3D ifindex;
> +	bridge->netdev =3D br_netdev;
> +	netdev_hold(br_netdev, &bridge->netdev_tracker, GFP_KERNEL);
>  	bridge->ageing_time =3D clock_t_to_jiffies(BR_DEFAULT_AGEING_TIME);
>  	xa_init(&bridge->ports);
>  	br_offloads->bridge =3D bridge;

[Severity: High]
Can taking netdev_hold() on br_netdev without handling NETDEV_UNREGISTER
leak the reference and hang unregister_netdevice()?

The only matching netdev_put() is in ice_eswitch_br_deinit(), which only
runs when bridge->ports becomes empty during unlink or on full switchdev
teardown, and ice_eswitch_br_port_event() ignores NETDEV_UNREGISTER.

For example, if a switchdev ice PF is enslaved to a LAG master, the LAG
master is enslaved to br0, and the PF is then detached from the LAG,
ice_eswitch_br_port_changeupper() ignores that event because the upper is
not a bridge.  When the LAG is later unlinked or br0 is deleted,
ice_eswitch_br_netdev_to_port() -> ice_eswitch_br_get_uplink_from_lag()
returns NULL, so ice_eswitch_br_port_unlink() returns -EINVAL without
destroying the bridge.

unregister_netdevice() on br0 then loops forever in
netdev_wait_allrefs_any(), hanging bridge deletion and stalling
cleanup_net while repeatedly taking rtnl_lock() and calling rcu_barrier().
Handling NETDEV_UNREGISTER (and LAG lower detachment) to tear down the
bridge, or avoiding netdev_hold() altogether under rtnl_lock(), would
prevent the hang.

[ ... ]

> @@ -1110,7 +1116,7 @@ ice_eswitch_br_port_link(struct ice_esw_br_offloads=
 *br_offloads,
>  		return -EINVAL;
>  	}
> =20
> -	bridge =3D ice_eswitch_br_get(br_offloads, ifindex, extack);
> +	bridge =3D ice_eswitch_br_get(br_offloads, br_netdev, extack);
>  	if (IS_ERR(bridge))
>  		return PTR_ERR(bridge);

[Severity: High]
Should ice_dev be resolved before calling ice_eswitch_br_get() so
unrelated LAG masters are not rejected with -EOPNOTSUPP?

br_offloads->netdev_nb listens on the global netdev_chain and
ice_eswitch_br_is_dev_valid() accepts any LAG master in any network
namespace.  When an ice switchdev bridge already exists on the host,
enslaving an unrelated bond or team device to a bridge in another
namespace with a matching ifindex used to pass ice_eswitch_br_get() and
return 0 at the !ice_dev check, but now fails with -EOPNOTSUPP and leaks
the host driver's extack message across namespaces.

When no switchdev bridge exists yet, calling ice_eswitch_br_get() first
also allocates and tears down a transient ice_esw_br on every unrelated LAG
enslavement and can spuriously fail it with -ENOMEM.

> @@ -1128,8 +1134,10 @@ ice_eswitch_br_port_link(struct ice_esw_br_offload=
s *br_offloads,
>  		else
>  			ice_dev =3D dev;
> =20
> -		if (!ice_dev)
> +		if (!ice_dev) {
> +			ice_eswitch_br_verify_deinit(br_offloads, bridge);
>  			return 0;
> +		}
> =20
>  		pf =3D ice_netdev_to_pf(ice_dev);

[Severity: Critical]
Can freeing the transient bridge on this path expose a use-after-free of
bridge in ice_eswitch_br_update() to unprivileged users?

ice_eswitch_br_update() loads br_offloads->bridge before acquiring
rtnl_lock() and then dereferences bridge->fdb_list without re-reading it:

drivers/net/ethernet/intel/ice/ice_eswitch_br.c:ice_eswitch_br_update() {
	struct ice_esw_br *bridge =3D br_offloads->bridge;
	struct ice_esw_br_fdb_entry *entry, *tmp;

	if (!bridge)
		return;

	rtnl_lock();
	list_for_each_entry_safe(entry, tmp, &bridge->fdb_list, list) {
...
}

Previously the !ice_dev return did not free the bridge, so an unprivileged
user in a private user and network namespace could not trigger
ice_eswitch_br_deinit().  With ice_eswitch_br_verify_deinit() added here,
repeatedly enslaving an empty bond to a bridge in a user namespace
allocates, publishes, and frees bridge in a loop while
ice_eswitch_br_update_work() runs every second:

CPU0 (kworker)                    CPU1 (userns RTM_SETLINK)
ice_eswitch_br_update()           ice_eswitch_br_port_link()
                                    rtnl_lock()  (held by caller)
                                    ice_eswitch_br_init()
                                      br_offloads->bridge =3D bridge;
  bridge =3D br_offloads->bridge;
  if (!bridge) ...
                                    if (!ice_dev)
                                      ice_eswitch_br_deinit()
                                        br_offloads->bridge =3D NULL;
                                        kfree(bridge);
                                    rtnl_unlock()
  rtnl_lock()
  list_for_each_entry_safe(...,
    &bridge->fdb_list, ...)  <-- use-after-free

CPU0 then traverses freed slab memory via bridge->fdb_list, which can
crash the kernel or corrupt memory.  Acquiring rtnl_lock() before reading
br_offloads->bridge in ice_eswitch_br_update(), in addition to resolving
ice_dev before ice_eswitch_br_get(), would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231.bug111.v2.=
signoff.c9cfbdb65dc6e0df@jaeyeong.cc?part=3D1
