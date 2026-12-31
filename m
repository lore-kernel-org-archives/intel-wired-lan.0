Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE429606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 05:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dHCJ9LoE;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=I5gtdgfn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE3C180B6A;
	Thu, 31 Dec 2026 05:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qwlMh1pPUn-u; Thu, 31 Dec 2026 05:07:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 75B19807B8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798693652;
	b=CmriEB4T0iry0MD0B7SOAXWbEf0MQMMhoLlf8bvM3TwwNA3D5go+12CssF3mSD52yFRG
	 bOXaNS/0jH8t6PrNjSGCWMTXvT84WZI/OWncPFs7N8OL95Lvk2n/oGu1V2os9BdVh/O1A
	 HY1txnC/YzSrWOUgfVITWg4Brj35nWQUhowfs2c0k94U84VuhQAxCHLlH1F/mBNFnEoXZ
	 5tCT8/nRtDrHkGANKsP42tPRlTKHH9Hz5tAyLSZlZX90W6HNGuvtNpolk34++pq4hvRWc
	 3xSGkmXuU7G5acKOMCdE4BXrbGT4Di+EU67Q+N8ubKPLC3l0Q2KNMASTR1oqpbKApXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798693652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5mJPeEAZUO9IsuNWjEQd/2flkQ7Xy6HbJxsVxt5zzFQ=;
	b=k5O3bOsDAfganEjiRhB3C6JQOBonbV1EPzu+siUU9Vlvt+t6pcui3y22/ENBHwo8K35W
	 CRT59Ly4gDwGdC70co06cFnlfRT2gHkx1RYPUZbOdcVFKqInPinzPsfp8cQITjI7rG+GY
	 42tCbWqKgwl8ocSQKAadHDrOJlrfAPQWebGUcHUetllI0ruTTGtK65t4BTfExC0QUhnaF
	 MPNlWqL1RR5agLMqmeovCGpIM1CrAWpWJii693DMaThY9dr3shS+z0abbDu/CkL45qtuk
	 Kh4wHUxGynC1Gnx1I5DGEixy5sCyrsy4LW99s5z10tgr2Q/D/ZT+riFeq9zpDwsefYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798693652;
	bh=5mJPeEAZUO9IsuNWjEQd/2flkQ7Xy6HbJxsVxt5zzFQ=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dHCJ9LoEwW6csk04hu3e4oomaN2tfJtQi481oGdI2A511rst34u/v/eRWHRvRz+jK
	 X1ZnwDjcBPkrFZ4RYgoZdbzz4vMsUJ1qbknINLPzlm6Sc9jEdDH13dxK4NY44eF31P
	 VzLiEG3vJ9rrN6/Y2GV8ZwRtoe4kLaqKbnpTZZNz2zv1aqhmkbzn4xUhpwvyStQIzh
	 WdTgLGBkKh0P93uioo0BlqJR0sggBazsq48OLNonHnLGvCLwM9D1y85mI13AogRgfY
	 6g+ukiInH0zuW+NPmZ9jcOnSLpSOrJCmbhe0o+cu6O4lO+h4HdM6LIQ+0geqgBYkqP
	 m1jL5ASLL+5Mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75B19807B8;
	Thu, 31 Dec 2026 05:07:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B1AA7448
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:07:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 977C040149
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:07:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2tvBkefp4ylu for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 05:07:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4AEC64007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=109.224.244.105
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=109.224.244.105;
 helo=mail-244105.protonmail.ch; envelope-from=lee@jaeyeong.cc;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=jaeyeong.cc
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256
 header.s=protonmail2 header.b=I5gtdgfn
Received: from mail-244105.protonmail.ch (mail-244105.protonmail.ch
 [109.224.244.105])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4AEC64007C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
 s=protonmail2; t=1798693621; x=1798952821;
 bh=5mJPeEAZUO9IsuNWjEQd/2flkQ7Xy6HbJxsVxt5zzFQ=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=I5gtdgfnQ2P04uB+c60SdzuEHasvLB5qU6IquXemrIYN69xz0F6Z6UZ3U3GlwLs+Y
 7ZVPVUqA5xZ0LzXMl1EluHcrdsKk5RZlHWziixH4vKENWvjdU5iSvfISpWVUxeqtaT
 6Cso9LtqEvoiHscszqkQrJSU3qLoy9YAdgtqXM4g2FUsRMVuzwURvpJ7I622XaqQC3
 nh7LwdVFFELxGBKEaBauEyKIhrjdwan0LIkqKBEsxmqu7f+tIesKQ5e7fRKmYncoEP
 pPBsxYtwCfVGiXi0pjDD7T14467quU6pT2ANuPCRsT1EoJ3nw6asb0O5xnR0TU43ly
 qO4Orhw6YW/tg==
Date: Thu, 31 Dec 2026 05:06:55 +0000
To: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net v2] ice: identify the eswitch bridge by its net_device
Message-ID: <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
In-Reply-To: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 63451510408364c38c227fdf47d0637c4afb2882
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The eswitch bridge code stores the bridge ifindex and uses it to enforce
the one-bridge-per-eswitch restriction. Interface indices are local to
a network namespace. Two distinct bridges in different namespaces can
therefore pass this check if their indices match, allowing their ports
to share one driver bridge and its offloaded forwarding state.

Store the bridge net_device and compare it directly when linking or
unlinking ports. Hold a tracked device reference for the lifetime of
the driver bridge and release it during bridge destruction.

Also discard an empty driver bridge when a link request has no eligible
uplink device. That early return otherwise leaves the newly acquired
device reference behind without a port whose removal would release it.

This issue was found with static analysis.

Fixes: f6e8fb55e5af ("ice: Implement basic eswitch bridge setup")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

LLM assistance was used for the patch and commit message.

 .../net/ethernet/intel/ice/ice_eswitch_br.c   | 32 ++++++++++++-------
 .../net/ethernet/intel/ice/ice_eswitch_br.h   |  4 ++-
 2 files changed, 23 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/net/=
ethernet/intel/ice/ice_eswitch_br.c
index 1d8a6b9..6aa635d 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
@@ -1004,11 +1004,13 @@ ice_eswitch_br_deinit(struct ice_esw_br_offloads *b=
r_offloads,
 =09rhashtable_destroy(&bridge->fdb_ht);
=20
 =09br_offloads->bridge =3D NULL;
+=09netdev_put(bridge->netdev, &bridge->netdev_tracker);
 =09kfree(bridge);
 }
=20
 static struct ice_esw_br *
-ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads, int ifindex)
+ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads,
+=09=09    struct net_device *br_netdev)
 {
 =09struct ice_esw_br *bridge;
 =09int err;
@@ -1025,7 +1027,8 @@ ice_eswitch_br_init(struct ice_esw_br_offloads *br_of=
floads, int ifindex)
=20
 =09INIT_LIST_HEAD(&bridge->fdb_list);
 =09bridge->br_offloads =3D br_offloads;
-=09bridge->ifindex =3D ifindex;
+=09bridge->netdev =3D br_netdev;
+=09netdev_hold(br_netdev, &bridge->netdev_tracker, GFP_KERNEL);
 =09bridge->ageing_time =3D clock_t_to_jiffies(BR_DEFAULT_AGEING_TIME);
 =09xa_init(&bridge->ports);
 =09br_offloads->bridge =3D bridge;
@@ -1034,13 +1037,14 @@ ice_eswitch_br_init(struct ice_esw_br_offloads *br_=
offloads, int ifindex)
 }
=20
 static struct ice_esw_br *
-ice_eswitch_br_get(struct ice_esw_br_offloads *br_offloads, int ifindex,
+ice_eswitch_br_get(struct ice_esw_br_offloads *br_offloads,
+=09=09   struct net_device *br_netdev,
 =09=09   struct netlink_ext_ack *extack)
 {
 =09struct ice_esw_br *bridge =3D br_offloads->bridge;
=20
 =09if (bridge) {
-=09=09if (bridge->ifindex !=3D ifindex) {
+=09=09if (bridge->netdev !=3D br_netdev) {
 =09=09=09NL_SET_ERR_MSG_MOD(extack,
 =09=09=09=09=09   "Only one bridge is supported per eswitch");
 =09=09=09return ERR_PTR(-EOPNOTSUPP);
@@ -1049,7 +1053,7 @@ ice_eswitch_br_get(struct ice_esw_br_offloads *br_off=
loads, int ifindex,
 =09}
=20
 =09/* Create the bridge if it doesn't exist yet */
-=09bridge =3D ice_eswitch_br_init(br_offloads, ifindex);
+=09bridge =3D ice_eswitch_br_init(br_offloads, br_netdev);
 =09if (IS_ERR(bridge))
 =09=09NL_SET_ERR_MSG_MOD(extack, "Failed to init the bridge");
=20
@@ -1069,7 +1073,8 @@ ice_eswitch_br_verify_deinit(struct ice_esw_br_offloa=
ds *br_offloads,
=20
 static int
 ice_eswitch_br_port_unlink(struct ice_esw_br_offloads *br_offloads,
-=09=09=09   struct net_device *dev, int ifindex,
+=09=09=09   struct net_device *dev,
+=09=09=09   struct net_device *br_netdev,
 =09=09=09   struct netlink_ext_ack *extack)
 {
 =09struct ice_esw_br_port *br_port =3D ice_eswitch_br_netdev_to_port(dev);
@@ -1081,7 +1086,7 @@ ice_eswitch_br_port_unlink(struct ice_esw_br_offloads=
 *br_offloads,
 =09=09return -EINVAL;
 =09}
=20
-=09if (br_port->bridge->ifindex !=3D ifindex) {
+=09if (br_port->bridge->netdev !=3D br_netdev) {
 =09=09NL_SET_ERR_MSG_MOD(extack,
 =09=09=09=09   "Port representor is attached to another bridge");
 =09=09return -EINVAL;
@@ -1098,7 +1103,8 @@ ice_eswitch_br_port_unlink(struct ice_esw_br_offloads=
 *br_offloads,
=20
 static int
 ice_eswitch_br_port_link(struct ice_esw_br_offloads *br_offloads,
-=09=09=09 struct net_device *dev, int ifindex,
+=09=09=09 struct net_device *dev,
+=09=09=09 struct net_device *br_netdev,
 =09=09=09 struct netlink_ext_ack *extack)
 {
 =09struct ice_esw_br *bridge;
@@ -1110,7 +1116,7 @@ ice_eswitch_br_port_link(struct ice_esw_br_offloads *=
br_offloads,
 =09=09return -EINVAL;
 =09}
=20
-=09bridge =3D ice_eswitch_br_get(br_offloads, ifindex, extack);
+=09bridge =3D ice_eswitch_br_get(br_offloads, br_netdev, extack);
 =09if (IS_ERR(bridge))
 =09=09return PTR_ERR(bridge);
=20
@@ -1128,8 +1134,10 @@ ice_eswitch_br_port_link(struct ice_esw_br_offloads =
*br_offloads,
 =09=09else
 =09=09=09ice_dev =3D dev;
=20
-=09=09if (!ice_dev)
+=09=09if (!ice_dev) {
+=09=09=09ice_eswitch_br_verify_deinit(br_offloads, bridge);
 =09=09=09return 0;
+=09=09}
=20
 =09=09pf =3D ice_netdev_to_pf(ice_dev);
=20
@@ -1170,10 +1178,10 @@ ice_eswitch_br_port_changeupper(struct notifier_blo=
ck *nb, void *ptr)
=20
 =09if (info->linking)
 =09=09return ice_eswitch_br_port_link(br_offloads, dev,
-=09=09=09=09=09=09upper->ifindex, extack);
+=09=09=09=09=09=09upper, extack);
 =09else
 =09=09return ice_eswitch_br_port_unlink(br_offloads, dev,
-=09=09=09=09=09=09  upper->ifindex, extack);
+=09=09=09=09=09=09  upper, extack);
 }
=20
 static int
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.h b/drivers/net/=
ethernet/intel/ice/ice_eswitch_br.h
index 66a2c80..d832634 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.h
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.h
@@ -4,6 +4,7 @@
 #ifndef _ICE_ESWITCH_BR_H_
 #define _ICE_ESWITCH_BR_H_
=20
+#include <linux/netdevice.h>
 #include <linux/rhashtable.h>
 #include <linux/workqueue.h>
=20
@@ -61,7 +62,8 @@ struct ice_esw_br {
 =09struct rhashtable fdb_ht;
 =09struct list_head fdb_list;
=20
-=09int ifindex;
+=09struct net_device *netdev;
+=09netdevice_tracker netdev_tracker;
 =09u32 flags;
 =09unsigned long ageing_time;
 };

