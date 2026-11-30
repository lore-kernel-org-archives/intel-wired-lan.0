Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DF760A3837
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SCM8vbaX;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SCEOb9rk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A44960697;
	Mon, 30 Nov 2026 13:21:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sHW-nfMxXY-V; Mon, 30 Nov 2026 13:21:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21E1E6070F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796044910;
	b=lbVjGg9M8YDMZTNDiwZuXOSt+OVgKHFKpE95G8qrYFm/NNz75PQzuzHSV3+Sp9j6U6gp
	 5b73ONpWhnD6sF/LMQ43b51z0qDIO8ZqmD+SvMq1OWUKZ/8U61T892PQkN25F+yMgM1G3
	 9tcu1n3M3dabwnbCq7r4g3YiIJz+q4eKvcqpfkzgXzogMK/E9EHuyGmlbRnsv7cV4TxLJ
	 cLoMIh8+taqIaMQjVO5Qn/vnlxqFsktknjAYnV9OUJ+M0xktCHtrCwoZDIKMPE22M6SK0
	 o27ruLOY8G+FZGrEk+NS97Ht3L6R9o01hc38d8pEpZQ5WHi3LoVZu0zNsPLjq9x8S7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796044910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=G6R11Ol316bYsUqEx00du5SeeWJ2ngBEngmlQj8ZrHI=;
	b=RRKeCzqBkKPNWYinc6PhIGEBVEptOzaoORJI9oHod97KIC5PzGux7i2uuGgCj0Qwtb2Q
	 7M/M1r1P/Y1fymEGjKNsCj1gvfBLwPdFLGMgsE7/bgbsFWEUKRGpoasboCSb2p3PhE4TG
	 YKWjVcY3U26Lypmixw1iUtRF1zjb2DUbhh+mGaLoEblk03D69x67JM9eZ/cZDYLQw8y6R
	 H+zD4pg+uJhrfFYoE/YD21eRtZyQqxeYJ9g6xa5d1cXO1a3KVvKnaZ8H0xJ3Y3SIc2xEq
	 elrFhDIogJpbW2KV2urri08eq9J8tTRDFxp0ddTcO+56yc0TcaJ+WudKzIt4giDe/XQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796044910;
	bh=G6R11Ol316bYsUqEx00du5SeeWJ2ngBEngmlQj8ZrHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SCM8vbaXGHUvTXywyLsCQAr8NMKa+17Vr0fSa/mWUYPDE323XsCr6np9sdyjosWGG
	 f/yR4552tmKd8rWX/srfDDjDWQdmHSwaevHdXr5agiuGowLjtBTxiJjd2YB19iJ+OR
	 gqqukS4s1M2T5aMzWXUbZeSOSuIJp+RDdASp11s7EiFPMLlSIJffZPsoSfWKF+jvcs
	 b0myYdMNYzH0xieg+CModT1C1D5IaQ9N7DaYAxbNkE1BnQFn+sqQ/vtQlVI0mFKKfl
	 lqGWX0KxJVI1ARXyPoy2JAeU6J2PsWDfsLpNtIv9jPCk7V/K52RpBR/MHAD9QeHEOy
	 GC/JPlv9wL1Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21E1E6070F;
	Mon, 30 Nov 2026 13:21:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 244AED1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:21:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1666D80DF0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:21:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1SHJQq40SUfu for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:21:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 83C0780DEC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=SCEOb9rk
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 83C0780DEC
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796044905;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=G6R11Ol316bYsUqEx00du5SeeWJ2ngBEngmlQj8ZrHI=;
 b=SCEOb9rkFK63EOAOKNYPm8H9VK5h8Uc5c2deaEl0dTeleO5/cCnKelaOfXUSFKDrO/Zyxk
 RqQPseyVtHAKkg8w/x36LxpjXi+FelTg1tCUveRB+CmYRZfXyzfR7DHzHIhBaykreFHIzP
 69i6MKlUEnOCgOxqGI+TPEoB2ZT/98s=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-629-u1jNXqI4OFi0h_qYwoGfVA-1; Mon,
 30 Nov 2026 13:21:41 +0000
X-MC-Unique: u1jNXqI4OFi0h_qYwoGfVA-1
X-Mimecast-MFC-AGG-ID: u1jNXqI4OFi0h_qYwoGfVA_1796044898
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 60E9E195C241; Mon, 30 Nov 2026 13:21:38 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EE1EA1801A73; Mon, 30 Nov 2026 13:21:30 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Ivan Vecera <ivecera@redhat.com>, Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Patryk Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v6 3/4] ice: resync uplink filters after a switchdev
 session
Date: Mon, 30 Nov 2026 14:21:05 +0100
Message-ID: <20261130132107.1177185-4-poros@redhat.com>
In-Reply-To: <20261130132107.1177185-1-poros@redhat.com>
References: <20261130132107.1177185-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: 5HzEajsknf4_BUd1eP-3lYdcjDaehc1ChiN3LZGBBno_1796044898
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A switchdev session leaves the uplink filters out of sync with its
netdev. ice_eswitch_setup_env() removes the multicast promisc rules, and
ice_eswitch_release_env() removes the default VSI (DFLT) Rx rule that a
promiscuous uplink needs. ice_set_rx_mode() ignores the uplink during
the session and nothing syncs it when the session ends, so these rules
are not installed again, and flag changes made meanwhile are lost.

Let the eswitch own the uplink promisc configuration during a session.
While the new ICE_VSI_ESWITCH_UPLINK bit is set, ice_vsi_sync_fltr()
leaves the promisc configuration of the uplink alone. Its address list
filters are still installed again during a session that starts with
the uplink up, an older behavior this patch does not change. When the
session ends, after is_running is cleared, ice_eswitch_resync_uplink()
clears the bit and queues a full filter sync, which programs the uplink
from the netdev flags. As before this patch, nothing retries a failed
promisc step on its own. A full barrier in ice_set_rx_mode() orders the
flag change of its caller before the is_running test, so a change made
while the session ends is not lost.
ice_eswitch_setup_env() drops a filter sync that is still pending, so a
session that a reset creates again does not run the sync queued when
the old one ended. Also subscribe a promiscuous VSI to multicast when it
already holds the DFLT rule, and enable VLAN pruning on every promisc
off, because it can be off without our DFLT rule after a session or
with LAG.

When the driver is removed during a session, the session ends in
ice_remove(), and the sync queued there needs "ice: stop the service
task before the PF is unloaded".

This does not restore the uplink VLAN filters that
ice_eswitch_setup_env() removes, a separate problem that now also shows
when promisc is cleared after a promiscuous session. It does not change
the unicast filter that ice_eswitch_release_env() adds back either,
which is for the permanent MAC address even if the PF uses another one.

Found by AI code review, starting with the Sashiko review of v4, and
reproduced on an E810-C (FW 8.1.1, ICE COMMS package 1.3.55.0) without
kernel changes:

  ip link set $PF promisc on
  devlink dev eswitch set pci/$BDF mode switchdev
  echo 1 > /sys/class/net/$PF/device/sriov_numvfs
  echo 0 > /sys/class/net/$PF/device/sriov_numvfs

after which unknown unicast no longer reaches the PF, and with this
patch it does again. Also tested on that E810-C with promisc changed
before, during and after sessions, allmulti across a session, and PF
resets and driver removal during sessions. LAG and switchdev setup
errors were not tested. No kernel selftests cover this.

Fixes: 1a1c40df2e80 ("ice: set and release switchdev environment")
Fixes: 2571a3fa6251 ("ice: Prohibit rx mode change in switchdev mode")
Fixes: 5c07be96d8b3 ("ice: Avoid setting default Rx VSI twice in switchdev setup")
Fixes: 776fe19953b0 ("ice: block default rule setting on LAG interface")
Signed-off-by: Petr Oros <poros@redhat.com>
---
v6:
- ice_eswitch_setup_env() drops a pending filter sync, so a session that
  a reset creates again does not run the sync queued at the end of the
  old one.
- Full barrier in ice_set_rx_mode() before the is_running test.
- The message no longer counts the address filters among what a session
  leaves uninstalled, it says that the address list filters of a session
  that starts with the uplink up are still installed again and that
  nothing retries a failed promisc step on its own, and it names the
  dependency on patch 1 and the permanent MAC address filter.
- Dropped Ivan's Reviewed-by because of the code changes.
All after the Sashiko reviews of v5.

v5: https://lore.kernel.org/all/20261127085714.1207361-4-poros@redhat.com/
v4: https://lore.kernel.org/all/20260708125755.706263-3-poros@redhat.com/
v3: https://lore.kernel.org/all/20260701133601.2118382-3-poros@redhat.com/
v2: https://lore.kernel.org/all/20260622113428.2565255-3-poros@redhat.com/
v1: https://lore.kernel.org/all/deef5756e534ef06c12d910c5305d3fd205d30a0.1781786935.git.poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice.h         |  1 +
 drivers/net/ethernet/intel/ice/ice_eswitch.c | 45 ++++++++++++++++++++
 drivers/net/ethernet/intel/ice/ice_main.c    | 26 +++++++++--
 3 files changed, 68 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c08a..a1b373e04bab30 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -321,6 +321,7 @@ enum ice_vsi_state {
 	ICE_VSI_MMAC_FLTR_CHANGED,
 	ICE_VSI_PROMISC_CHANGED,
 	ICE_VSI_REBUILD_PENDING,
+	ICE_VSI_ESWITCH_UPLINK,		/* eswitch owns the promisc config */
 	ICE_VSI_STATE_NBITS		/* must be last */
 };
 
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
index 44ef1fcfc6e4a5..e14fc60b6de3c7 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
@@ -10,6 +10,34 @@
 #include "devlink/devlink.h"
 #include "ice_tc_lib.h"
 
+/**
+ * ice_eswitch_resync_uplink - hand the uplink filters back after switchdev
+ * @uplink_vsi: the uplink VSI
+ */
+static void ice_eswitch_resync_uplink(struct ice_vsi *uplink_vsi)
+{
+	struct ice_pf *pf = uplink_vsi->back;
+
+	while (test_and_set_bit(ICE_CFG_BUSY, uplink_vsi->state))
+		usleep_range(1000, 2000);
+
+	/* VLAN changes during the session may have added these */
+	ice_fltr_clear_vlan_vsi_promisc(&pf->hw, uplink_vsi,
+					ICE_MCAST_VLAN_PROMISC_BITS);
+	ice_fltr_clear_vsi_promisc(&pf->hw, uplink_vsi->idx,
+				   ICE_MCAST_PROMISC_BITS, 0);
+	uplink_vsi->current_netdev_flags &= ~IFF_ALLMULTI;
+
+	clear_bit(ICE_VSI_ESWITCH_UPLINK, uplink_vsi->state);
+	set_bit(ICE_VSI_PROMISC_CHANGED, uplink_vsi->state);
+	set_bit(ICE_VSI_UMAC_FLTR_CHANGED, uplink_vsi->state);
+	set_bit(ICE_VSI_MMAC_FLTR_CHANGED, uplink_vsi->state);
+	clear_bit_unlock(ICE_CFG_BUSY, uplink_vsi->state);
+
+	set_bit(ICE_FLAG_FLTR_SYNC, pf->flags);
+	ice_service_task_schedule(pf);
+}
+
 /**
  * ice_eswitch_setup_env - configure eswitch HW filters
  * @pf: pointer to PF struct
@@ -28,6 +56,15 @@ static int ice_eswitch_setup_env(struct ice_pf *pf)
 		if (ice_down(uplink_vsi))
 			return -ENODEV;
 
+	/* the eswitch owns the uplink promisc config until the resync */
+	while (test_and_set_bit(ICE_CFG_BUSY, uplink_vsi->state))
+		usleep_range(1000, 2000);
+	set_bit(ICE_VSI_ESWITCH_UPLINK, uplink_vsi->state);
+	/* drop a pending sync, the address lists are unsynced below */
+	clear_bit(ICE_VSI_UMAC_FLTR_CHANGED, uplink_vsi->state);
+	clear_bit(ICE_VSI_MMAC_FLTR_CHANGED, uplink_vsi->state);
+	clear_bit_unlock(ICE_CFG_BUSY, uplink_vsi->state);
+
 	ice_remove_vsi_fltr(&pf->hw, uplink_vsi->idx);
 	ice_vsi_cfg_sw_lldp(uplink_vsi, true, false);
 
@@ -77,6 +114,8 @@ static int ice_eswitch_setup_env(struct ice_pf *pf)
 	if (if_running)
 		ice_up(uplink_vsi);
 
+	ice_eswitch_resync_uplink(uplink_vsi);
+
 	return -ENODEV;
 }
 
@@ -318,6 +357,7 @@ static int ice_eswitch_enable_switchdev(struct ice_pf *pf)
 
 err_br_offloads:
 	ice_eswitch_release_env(pf);
+	ice_eswitch_resync_uplink(uplink_vsi);
 	return -ENODEV;
 }
 
@@ -331,6 +371,11 @@ static void ice_eswitch_disable_switchdev(struct ice_pf *pf)
 	ice_eswitch_release_env(pf);
 
 	pf->eswitch.is_running = false;
+
+	/* after is_running is cleared, so no rx mode change is lost, its
+	 * test_and_set_bit() pairs with smp_mb() in ice_set_rx_mode()
+	 */
+	ice_eswitch_resync_uplink(pf->eswitch.uplink_vsi);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 6dede87b78944f..6d3b823d3f815a 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -394,6 +394,10 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
 		}
 	}
 	err = 0;
+	/* the eswitch owns the uplink promisc config during a session */
+	if (test_bit(ICE_VSI_ESWITCH_UPLINK, vsi->state))
+		goto exit;
+
 	/* check for changes in promiscuous modes */
 	if (changed_flags & IFF_ALLMULTI) {
 		if (vsi->current_netdev_flags & IFF_ALLMULTI) {
@@ -438,6 +442,12 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
 						      ICE_MCAST_PROMISC_BITS);
 				if (err)
 					goto out_promisc;
+			} else if (ice_is_vsi_dflt_vsi(vsi)) {
+				/* still the default VSI, so subscribe it */
+				err = ice_set_promisc(vsi,
+						      ICE_MCAST_PROMISC_BITS);
+				if (err)
+					goto out_promisc;
 			}
 		} else {
 			/* Clear Rx filter to remove traffic from wire */
@@ -450,11 +460,12 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
 						IFF_PROMISC;
 					goto out_promisc;
 				}
-				if (vsi->netdev->features &
-				    NETIF_F_HW_VLAN_CTAG_FILTER)
-					vlan_ops->ena_rx_filtering(vsi);
 			}
 
+			/* pruning can be off even without our DFLT rule */
+			if (vsi->netdev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
+				vlan_ops->ena_rx_filtering(vsi);
+
 			/* disable allmulti here, but only if allmulti is not
 			 * still enabled for the netdev
 			 */
@@ -6038,7 +6049,14 @@ static void ice_set_rx_mode(struct net_device *netdev)
 	struct ice_netdev_priv *np = netdev_priv(netdev);
 	struct ice_vsi *vsi = np->vsi;
 
-	if (!vsi || ice_is_switchdev_running(vsi->back))
+	if (!vsi)
+		return;
+
+	/* order the flag change of the caller before the is_running test,
+	 * pairs with test_and_set_bit() in ice_eswitch_resync_uplink()
+	 */
+	smp_mb();
+	if (ice_is_switchdev_running(vsi->back))
 		return;
 
 	/* Set the flags to synchronize filters
-- 
2.56.1

