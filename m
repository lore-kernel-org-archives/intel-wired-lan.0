Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D97606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 07:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cxhM5L05;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOd2wy6x
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39458605F1;
	Mon, 28 Dec 2026 07:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a7IXwAUzpGXV; Mon, 28 Dec 2026 07:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3DBAE60640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798442711;
	b=FXWENheLB4EJFFJdFH9TTXsz7do5XTbIIhENFA29Eu9wwHpFxghgTLv7tBv6JzYl71mX
	 PTsAXuGjbdZONwsXHxqYJyGWLj7o/fN05GN8/ziBVGNw8eZFR4hoQp33hnWtKL13RDYIU
	 EoT75EBxmZevZhaRJ414yrhC7dRtjBcAiLx0bGfb8gHotw9eLQR2i84neETGxULLWYXXn
	 uNmUW5jcuInlJRTYz/Nps5EjNe09g1NYvj7SDcDlk7AlPwiodwwLAUsWK+o/3YGsuOamh
	 /by7u641tPWq/csOHiYp2Kllu10xDmqvCGInaK2yg2ddKss0Zlaco2T0GQ9oWc33KGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798442711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=17CnAAiA2puBt6O+Y8z1am5WXVlwhmvvXWYTmqnsbNs=;
	b=IXcY8NvxmUc4NANn2ks4pc88+0qts+N++MXprl0LAShSVaKqxoRNP1XaGgtg87n2to+Q
	 tN8QelMIx82VHRRATPLy+JIVoeeP9dZGOKlRjS/cifbh4qGvuBPfeNGEAH5Ifehf0QUYa
	 rbcg+jXIdVW0l+fbKALV1pRJVONDUwpIkIm7QfpTX5MRGCKy1yVN4M+Gs6UqqE2oFoXH0
	 qJjHKeexD7VWtSSYubl6+h6nSR/QIdir0tTF9hq3JqR7JDQZJPsXesiu0MqBKoO0iMh+w
	 CCQxObfneCdvnAnbqQOZhf6/FhXIUDrm4aHsLKoEkNItCJGKfMpMS9B30/pdFeI3Hgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOd2wy6x;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798442711;
	bh=17CnAAiA2puBt6O+Y8z1am5WXVlwhmvvXWYTmqnsbNs=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=cxhM5L05UXpBkejCVnhutsOAVf5kZTS+L/Q1iO3gT3B6JhnQJQoqt2ibGkbxa1MXr
	 UQ9sfN4z5gbQJNuaqugLEUTalLC2cv68ECeNEesxnBOcPkOP+03sGivA3ALyhQVvaa
	 aOh0pxdfee6YMGfDb7oIghHj2NdGU41uITSnF0eBiRFN7dNZxgoiqRw5S+/EQBsST1
	 FAwqoTTdJg5J7/cgQUS0XP5BpGWi/4zpTPkxt0nUZ09r74qEAHVVoEkT1UnDwj+biB
	 sqi56x1FYNk0kS4JTEjH39vkcfYFon87DqIGjdWwue8XnJKj+I3vpM27brg0I/xblK
	 5KYta7rAEUhdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3DBAE60640;
	Mon, 28 Dec 2026 07:25:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F7637AA
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:25:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 163456062A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:25:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8fx_A0QDJEB9 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 07:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CCAEA605D5
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iOd2wy6x
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CCAEA605D5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:25:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D2DA761193;
 Mon, 28 Dec 2026 07:25:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7744E1F000D9;
 Mon, 28 Dec 2026 07:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798442705;
 bh=17CnAAiA2puBt6O+Y8z1am5WXVlwhmvvXWYTmqnsbNs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iOd2wy6xl51BAWICWw81gJzx33ag7PLAc3m4Ld3+f4YR8HO7u5+Su/kGY8C49viOY
 5An7QqtfBsK0yL8aMPTTlLqnc7ac6c9h639yXF1BXhif1Ja71w7FFn5s1AYeKXfDPy
 2ILZ5B8EOG0RerSeqBi2f50zOjELA0w4yyAn3mrdCGEv5PFWnlHy7iiX6QifPaqjqC
 0WudJ9Ckg+ab7pewmaVnuMYXWycKkRYhh9ZiqZWkA/dHIWVkrAKGwH2CI/Jg0rQKRE
 qp0ANRUeynrtKo5PQhczGj5ui4yuyvCPFsAu4FyK76v2R5s/5NAys5feKBMU6HZZcM
 zwk44mAWw/gmQ==
Message-ID: <sashiko-outbox-290110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] ice: identify the eswitch bridge by its net_device
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 07:25:05 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ice: UAF in ice_eswitch_br_update() exposed to userns via
  !ice_dev bridge deinit
- [High] ice: missing Signed-off-by trailer in commit message
- [High] ice: ice_eswitch_br_port_link() rejects unrelated LAGs via
  ice_eswitch_br_get()
- [High] ice: leaked netdev_hold() on bridge->netdev hangs
  unregister_netdevice()
--

commit 2d2d67c641b266c21860bf07f7b5423078ed91ff
Author: Jaeyeong Lee <lee@jaeyeong.cc>

> ice: identify the eswitch bridge by its net_device
>
> The eswitch bridge code stores the bridge ifindex and uses it to enforce
> the one-bridge-per-eswitch restriction. Interface indices are local to
> a network namespace. Two distinct bridges in different namespaces can
> therefore pass this check if their indices match, allowing their ports
> to share one driver bridge and its offloaded forwarding state.
>
> Store the bridge net_device and compare it directly when linking or
> unlinking ports. Hold a tracked device reference for the lifetime of
> the driver bridge and release it during bridge destruction.
>
> Also discard an empty driver bridge when a link request has no eligible
> uplink device. That early return otherwise leaves the newly acquired
> device reference behind without a port whose removal would release it.
>
> This issue was found with static analysis.
>
> Fixes: f6e8fb55e5af ("ice: Implement basic eswitch bridge setup")

[Severity: High]
This commit is missing a Signed-off-by trailer.

> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/ne=
t/ethernet/intel/ice/ice_eswitch_br.c
> index 1d8a6b95ccda9..6aa635d96aa89 100644
> --- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c

[ ... ]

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
Can this leak the netdev_hold() reference on br_netdev and hang
unregister_netdevice()?

If a switchdev ice PF is enslaved to a bond and that bond is added to a
bridge, ice_eswitch_br_init() holds a reference on br_netdev.  Detaching
the PF from the bond emits NETDEV_CHANGEUPPER for the bond upper, which
ice_eswitch_br_port_changeupper() ignores.  When the bond is later
unlinked or the bridge is deleted, ice_eswitch_br_get_uplink_from_lag()
returns NULL, so ice_eswitch_br_port_unlink() returns -EINVAL without
calling ice_eswitch_br_deinit().

Because ice_eswitch_br_port_event() ignores NETDEV_UNREGISTER,
netdev_wait_allrefs_any() will loop forever waiting for the leaked
reference to drop, hanging bridge deletion and cleanup_net.  Handling
NETDEV_UNREGISTER in ice_eswitch_br_port_event() to tear down the bridge
would allow unregistration to complete.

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
Can calling ice_eswitch_br_get() before checking for an ice uplink reject
unrelated LAG devices across all network namespaces?

ice_eswitch_br_is_dev_valid() accepts any LAG master in any namespace.
Once an ice switchdev bridge exists, comparing bridge->netdev !=3D br_netdev
fails enslaving any unrelated bond or team device to another bridge with
-EOPNOTSUPP (including cross-namespace bridges whose ifindex previously
matched) and exposes the host extack message across namespaces.  When no
bridge exists yet, it also transiently allocates and frees ice_esw_br,
which can fail unrelated LAG enslavement with -ENOMEM.

Resolving ice_dev and returning 0 when !ice_dev before calling
ice_eswitch_br_get() avoids both problems.

[ ... ]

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
Does freeing bridge on the !ice_dev path expose a use-after-free on
br_offloads->bridge in ice_eswitch_br_update()?

With a host ice PF in switchdev mode and no active bridge, an unprivileged
user in a user and network namespace can create an empty bond and a bridge
and repeatedly enslave the bond.  Each attempt publishes
br_offloads->bridge in ice_eswitch_br_init() and immediately frees it here
under rtnl_lock(), while ice_eswitch_br_update() reads br_offloads->bridge
before taking rtnl_lock():

drivers/net/ethernet/intel/ice/ice_eswitch_br.c:ice_eswitch_br_update() {
	struct ice_esw_br *bridge =3D br_offloads->bridge;
	struct ice_esw_br_fdb_entry *entry, *tmp;

	if (!bridge)
		return;

	rtnl_lock();
	list_for_each_entry_safe(entry, tmp, &bridge->fdb_list, list) {
    ...
}

CPU0 (update_work)                CPU1 (userns RTM_SETLINK)
                                  rtnl_lock()
                                  ice_eswitch_br_port_link()
                                    ice_eswitch_br_init()
                                      br_offloads->bridge =3D bridge
ice_eswitch_br_update()
  bridge =3D br_offloads->bridge
  rtnl_lock() (blocks)
                                    /* !ice_dev */
                                    ice_eswitch_br_verify_deinit()
                                      ice_eswitch_br_deinit()
                                        br_offloads->bridge =3D NULL
                                        kfree(bridge)
                                  rtnl_unlock()
  (acquires rtnl_lock)
  list_for_each_entry_safe(...,
      &bridge->fdb_list, ...)  <-- use-after-free

Acquiring rtnl_lock() before reading br_offloads->bridge in
ice_eswitch_br_update(), in addition to checking ice_dev before
ice_eswitch_br_get(), closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227.bug111.29b=
ea53652b66aca@jaeyeong.cc?part=3D1
