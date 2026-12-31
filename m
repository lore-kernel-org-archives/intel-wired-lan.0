Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2185606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 05:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=82hZhBip;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=i6eQpj7q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C54BB6071E;
	Thu, 31 Dec 2026 05:06:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id grk9FErghqoR; Thu, 31 Dec 2026 05:06:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 161B760710
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798693599;
	b=blJ3BZCvGIKX7bRvA4LghZVdE7QtKNiOKLr60fCC+HGEAxDqHs4rTFqo+51PHvog2aiS
	 DcvN+NMBrVOtSqqHMWD93+I4573VDy1qvgYgyx7XUPkosK+9F531YHegP8Nqp776Us2SZ
	 T6gDTvlK9dUZGOTuym2zAJ19SsN5atetCM+5ag7yn7MghiDEMmOMrngFQ9Pkqnf/oSYT1
	 ILF+yte4vRFJj/6qYS0B/mWjJKUGeP9SEXvECm7tFroGp5E66pDajdgwQeOGX6fyh+oNg
	 tdWLwVIsDg/tLLx9n6ZJzoOAsp50MKsHcaS6nKeDLtKAgcC5LmRNdT3aRStriZ864gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798693599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KpKdOhIH3MuuH6hFnlw82MW2FkEe84ko9/6BAo966wQ=;
	b=oEvlxGhMyQQ8uKZw313rmTa+IuqyLrZ5JgDgGEJVcFCYHwAiWN9ybulRp6cRfkXf/1bC
	 as+LSldE2hT+Xu8Dj0rWFbJck1tM3wvCiVYFtgOuGjvaM7jfrE6QQ5/PiluzA6nbHfKJ7
	 b3DyKtD/IIEkFnsll3hRi8Rr1/M2qxMlBdtWGg6GCauJZnFdA0gPov0oeLgZI+d7NzLlh
	 aKm8IlG7syfq1AUpF56h8GnootzMbXkBVOExQ8NUsuq48fzmM0WAd8WB6RmLaccHGuzdn
	 x1wqomQkx6g/nzTskWrzeeEvYohht9hGzgf92kLuyEDyXIkSCAkkXeoMdQBB3NIwr0w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=i6eQpj7q;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798693599;
	bh=KpKdOhIH3MuuH6hFnlw82MW2FkEe84ko9/6BAo966wQ=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=82hZhBipl1z+JGIsiqeFf5cDiLDRchk2paPuU+m259LzvjKLSwpwiG27ULncS59dv
	 vYDY8PsR8ob33MAtBtDQaYQl5KcHblRaFRqAF6UzQIoknuAT6w/53k69QIU0UC5IyQ
	 HSFSg1ue8gYC+Wp5lhCID5wGAhmR9yDVCETNahG6e5HijKJ1cYCkkmc4Cba6hsSvMB
	 OEgr/1rUCTIX32YeY4x86H4y32DzmdbpBg4k4/U6TeHyAVhoSr/88AgoYWK0XHfdfF
	 1atJzNwg6ngvMLGPVM5j255UhzfdODmIMqY2cmwkSUFrSRWKh43cYuZWDCK9jtyHkq
	 vr8DmUHc//fCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 161B760710;
	Thu, 31 Dec 2026 05:06:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B12A2E4E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:06:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9DB8760710
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:06:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id reSzj7NroAIs for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 05:06:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 88D65606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.9.206.169
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.9.206.169;
 helo=mail-05.mail-europe.com; envelope-from=lee@jaeyeong.cc;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=jaeyeong.cc
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256
 header.s=protonmail2 header.b=i6eQpj7q
Received: from mail-05.mail-europe.com (mail-05.mail-europe.com [85.9.206.169])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 88D65606D7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
 s=protonmail2; t=1798693585; x=1798952785;
 bh=KpKdOhIH3MuuH6hFnlw82MW2FkEe84ko9/6BAo966wQ=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=i6eQpj7q7Weh2Eo5WPARXw+0SmEO3uYpVC1v6D52TJt0kjCbl8/c2tgLDIw3tYDfl
 mF+q5jgMGNdW+RM9nyV5s268fGCsMve5AOr+EHrUR0zVwTHDqtngoHyxXN9+8KlXfW
 MM1NHN+94X0RC4EjKr1menU0SvAtzhMfFzLL1/YO0Din7AfJC7e1NNHnyfstNo6HVH
 QlkiguwmqmPnotDTVXWfY4L7LcQanSekVgaS9LOQZZXpNAq5t+tyOnMAowxpjClKwH
 q0xOj3fh9r6LWvb6YwE2LgJFPGuQtU4MN6MXzNE4d5O/p1r8R55zyL+PiQwTadx3ag
 nrGzUPCqqH/+Q==
Date: Thu, 31 Dec 2026 05:06:20 +0000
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
Subject: [PATCH net v2] ixgbe: match redirect targets by net_device identity
Message-ID: <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
In-Reply-To: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: fcaa736fc299b3fb4cfaa3607ca266ed7ae6e6e9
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

parse_tc_actions() obtains the redirect target net_device, but passes
only its ifindex to handle_redirect_action(). The latter compares that
number with the driver's VF devices and offloaded macvlan devices.

A VF moved to another network namespace can have the same ifindex as
an unrelated redirect target. The comparison can then select that VF's
hardware queue for traffic intended for the target device.

Pass the target net_device through the lookup and compare device
pointers in both the VF and macvlan paths. This also avoids dereferencing
a NULL driver-data pointer when a VF has no bound driver. The pointer
is used only during the existing action lookup and is not retained.

This issue was found with static analysis.

Fixes: 947f8a455232 ("ixgbe: Add support for redirect action to cls_u32 off=
loads")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

LLM assistance was used for the patch and commit message.

 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/et=
hernet/intel/ixgbe/ixgbe_main.c
index 9ab5336..3143ec7 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -10058,8 +10058,8 @@ static int ixgbe_configure_clsu32_del_hnode(struct =
ixgbe_adapter *adapter,
 #ifdef CONFIG_NET_CLS_ACT
 struct upper_walk_data {
 =09struct ixgbe_adapter *adapter;
+=09struct net_device *target;
 =09u64 action;
-=09int ifindex;
 =09u8 queue;
 };
=20
@@ -10070,12 +10070,10 @@ static int get_macvlan_queue(struct net_device *u=
pper,
 =09=09struct ixgbe_fwd_adapter *vadapter =3D macvlan_accel_priv(upper);
 =09=09struct ixgbe_adapter *adapter;
 =09=09struct upper_walk_data *data;
-=09=09int ifindex;
=20
 =09=09data =3D (struct upper_walk_data *)priv->data;
-=09=09ifindex =3D data->ifindex;
 =09=09adapter =3D data->adapter;
-=09=09if (vadapter && upper->ifindex =3D=3D ifindex) {
+=09=09if (vadapter && upper =3D=3D data->target) {
 =09=09=09data->queue =3D adapter->rx_ring[vadapter->rx_base_queue]->reg_id=
x;
 =09=09=09data->action =3D data->queue;
 =09=09=09return 1;
@@ -10085,7 +10083,8 @@ static int get_macvlan_queue(struct net_device *upp=
er,
 =09return 0;
 }
=20
-static int handle_redirect_action(struct ixgbe_adapter *adapter, int ifind=
ex,
+static int handle_redirect_action(struct ixgbe_adapter *adapter,
+=09=09=09=09  struct net_device *target,
 =09=09=09=09  u8 *queue, u64 *action)
 {
 =09struct ixgbe_ring_feature *vmdq =3D &adapter->ring_feature[RING_F_VMDQ]=
;
@@ -10097,7 +10096,7 @@ static int handle_redirect_action(struct ixgbe_adap=
ter *adapter, int ifindex,
 =09/* redirect to a SRIOV VF */
 =09for (vf =3D 0; vf < num_vfs; ++vf) {
 =09=09upper =3D pci_get_drvdata(adapter->vfinfo[vf].vfdev);
-=09=09if (upper->ifindex =3D=3D ifindex) {
+=09=09if (upper =3D=3D target) {
 =09=09=09*queue =3D vf * __ALIGN_MASK(1, ~vmdq->mask);
 =09=09=09*action =3D vf + 1;
 =09=09=09*action <<=3D ETHTOOL_RX_FLOW_SPEC_RING_VF_OFF;
@@ -10107,7 +10106,7 @@ static int handle_redirect_action(struct ixgbe_adap=
ter *adapter, int ifindex,
=20
 =09/* redirect to a offloaded macvlan netdev */
 =09data.adapter =3D adapter;
-=09data.ifindex =3D ifindex;
+=09data.target =3D target;
 =09data.action =3D 0;
 =09data.queue =3D 0;
 =09priv.data =3D (void *)&data;
@@ -10145,7 +10144,7 @@ static int parse_tc_actions(struct ixgbe_adapter *a=
dapter,
=20
 =09=09=09if (!dev)
 =09=09=09=09return -EINVAL;
-=09=09=09return handle_redirect_action(adapter, dev->ifindex,
+=09=09=09return handle_redirect_action(adapter, dev,
 =09=09=09=09=09=09      queue, action);
 =09=09}
=20

