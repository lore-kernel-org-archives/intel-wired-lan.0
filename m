Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EA0606A323
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 07:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HaPC1W4p;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=klwm3T8P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3645B80BA6;
	Sun, 27 Dec 2026 07:24:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t6wkXI09VlqB; Sun, 27 Dec 2026 07:24:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ECFB480B49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798356298;
	b=mEOG38uhbj/AEjLbhSVJvzdrUelI5WrNeTuyx6YVlc1cd9nlL2qfdysuHGmqpdpPVWjg
	 OWBflKAjCEuL63mag+itdqLkgh6Qfxst+jBA3tlKyAuHs5qnnp5EEG9JAwIeOvYjP2ZmM
	 LGMuiflGih1/uYn+LVs13E6qiKYcGnSLa+I5CSn8jIK9zTwMu91NzahncK84hNcrfnAyw
	 wdqu2o8aZn410P85FRi5yRarRXaPDqvx0tjXliJ6Pr5wenAsI+k9Uac45emKnFak5OgKK
	 E8BA/6WLn8WR5D7cYeyijJzz4osmaYSBg2gnpyXJFlXrUYHD3l7ARRIQqIcQv2zf6pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798356298;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:Feedback-ID:
	 X-Pm-Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+OQ48OL91yjz5NKYNEPAFvGUi/5EDFpO/x5Wz3QgGM0=;
	b=NLrz582WG9VEe+/f6s3FqWuLo56XxQ2vpDgABf0rjBlKUCN/ABQdmAlitrE/dilGGt31
	 Fe0Dt4pnSXBLqd1t1RG0JSVKbH2EHeyN7rahxdSKhGYs+NAlvf9/qDTZSKK9Qn7HBvYHm
	 WZA0aus1fhoMs60LnZtzBOUN1H+vNxvonmgY4wnq9Z9MoE4jdgqQhTFYwWHs/JgnrCizt
	 ZBRGMY5jcFUfPc8beqrvLfmDbeBL45o9CKttMxfdVHnSzko73BbuTbl/NZpryoEM5w0m4
	 b8W3XFiXDb9DA5x/ppr2NtspYYst2q8/XoSx/rgbg+6Fn+WK8a5+p8dqQ1WgrDZf2lg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798356298;
	bh=+OQ48OL91yjz5NKYNEPAFvGUi/5EDFpO/x5Wz3QgGM0=;
	h=Date:To:From:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HaPC1W4pTixpDsGFessi2P7zbkBMySwvSuOX77M/CV7G/fc279gT4LlDNZ/vhtmH2
	 +J+rRKQa6HbM8wHY+udSmSXBlYVFd2rpy3wnDZ24a99aZqoctMjxKaeORYMg0vgb5c
	 0NEtUGHDRFL2Ujhr4iQhpgzztv6HtCVHf8kZxyWafjN+9UM0BThq4/Gsc/+YjwgfC2
	 FPZ0emxNaeNgOKpTFm42sD/yvsKf0rAUbsHciUSm7/pYroUp7tmUNGOxBVazTDJFOj
	 4BVkAuFrG23gdQdibgppVbpd97T5ASHY1kLolVr6BXNbCLt4KbciyCD9jsJGaHliy0
	 xxg13brCd26Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ECFB480B49;
	Sun, 27 Dec 2026 07:24:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D5BCA0F
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:24:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D9274054E
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:24:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H51l8F85pi2J for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 07:24:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CE6E04052A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=79.135.106.109
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=79.135.106.109;
 helo=mail-106109.protonmail.ch; envelope-from=lee@jaeyeong.cc;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=jaeyeong.cc
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256
 header.s=protonmail2 header.b=klwm3T8P
Received: from mail-106109.protonmail.ch (mail-106109.protonmail.ch
 [79.135.106.109])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE6E04052A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
 s=protonmail2; t=1798356280; x=1798615480;
 bh=+OQ48OL91yjz5NKYNEPAFvGUi/5EDFpO/x5Wz3QgGM0=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=klwm3T8PEiu4jBpkavEf9GkIu+s0rNyWWJBnNAmxCmPZYfRkXxMV2zclemn1B2WuG
 KCKY+QrpG/hdRiPWsdVdraRmaIhbCy2VfL4qilH6xP4wgbOZg9Skm4Q02RViddRLBT
 1YAgn7bOm7j0WIZpq0itsLzpUg1I0g5j6ww4HbVFfxorooPftg8Uzsfc641a11Eola
 jWiVwhRr7uMlCynHIlC1OvxVdeAO005tBuZtGHuZ/Hq68bRNT079PII+fCzEJ7BSx6
 lNC2BLT0UfJLL+qYRiZpvpECTxqePk40CzBJCoLf6U394h87RG+k8DMLA9PWo0d/9L
 x4wahePSC0S5w==
Date: Sun, 27 Dec 2026 07:24:32 +0000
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
Subject: [PATCH net] ixgbe: match redirect targets by net_device identity
Message-ID: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: a3d491b580cf3c981dea2792d79b30e5c3dca510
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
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
---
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

