Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4515F606A336
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 07:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TGsQeV8T;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RLWuDkZ4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25ED3408BE;
	Wed,  2 Dec 2026 07:17:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id txKCZ3kbKfaB; Wed,  2 Dec 2026 07:17:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D9D34408C3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195873;
	b=GC/oJKtfDUMla5xlewNMtfNYOC7ZFpvZrQa2TGaV1A0tdpXnv5H8VTJLS6/3exYChKEe
	 C8b2wS9EWjVyiT4Ck0nMZh16zted/Ec2XwEU214wSoSfyH6414UCApfW5ySBHcPsfXiTx
	 lCWyK4ZpJwjLKlJS3TB3jGKge9C/YUHtb4whlbhQrBJSVo2OnNQJptivKOnk03vfLOBit
	 P4qUBz5y9BM9+UwxRVSMvqBe5ixGhSvhVEfvGAimr4iJbZi4rsrxUzf7sIbr2/qGGnpeK
	 Ebek07u7MpF6NGD5Ye5pkP2czWXUT/aUxGK6sXpaZdAGwnBR8+i57TRUtjHRqFN1hWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195873;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PAQCnQyGemj3e+gWd4mz3pq8r5fZBDK6TfwrbAMidk8=;
	b=fG0ruQ8nyatJlB06yTbEMzub8DKQD/8/TzcWCvOR3w8R5f6wnKfhrB99Zq0I/VONnnGC
	 xpdzOtTiuI8Smmiy8Ej1S6ClwmHKgMWOyoJAc640knniRTMhoyuTrOLVjlFji8rTP+UZB
	 UnVc5hUa5qT3AfRGN8DrWv0ETZmDGo6VOryYM/JRLvq2/ystmDIuS7nNWBjPzfbOY6YAi
	 aHziTeQ2y57ysygwOAcig38I/P6L0RycnK8wfmjXpdFFaXVqMe2UgVMNvyt0Ttq/EGqmy
	 Q8jpseOXGjROqKjO+5j6csJf9PyRcZx9hMPDZuJoCbf7T+7XtRzKynPbWx9JVaApitg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RLWuDkZ4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796195873;
	bh=PAQCnQyGemj3e+gWd4mz3pq8r5fZBDK6TfwrbAMidk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TGsQeV8T6ORfzO/J/2s+cJnDF2prOLjaOGIEhI2ZqdqYKW1Wf6B0rkecTotYYCLVp
	 qV+MQ/UKoHSNNmt2yzD1T2Qs9iS15dHQ0JGLuHsJls7cxKBEgC3fQYXDvxw88dL4na
	 Uqidlvc91o/9vpfrdq5TSIcuj5k7scvbu7H4TsKjdm99DXq/T8N46hMoEa3kQaTYh4
	 D6OSYjUF85sl2ERH+rNrg9pUuDfwpduAFbmu4r9LRCxbZCmtTcvwoC2D72HTJt3epf
	 XiFSCpogLuFabVef64GWws/tP4+BkeaPepWDXcamB3IUowMTZ+79mhnIPhZuNvnx9B
	 FdZaEBWFVetqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9D34408C3;
	Wed,  2 Dec 2026 07:17:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 156D2427
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EFF09408CC
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5HrlRzhfmxi8 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 07:17:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 725B2408BE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=RLWuDkZ4
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 725B2408BE
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796195870;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PAQCnQyGemj3e+gWd4mz3pq8r5fZBDK6TfwrbAMidk8=;
 b=RLWuDkZ4pzWHsYnRPAbRAnS6cUNkiBKD2ih0S2GI/gPivZdwDEoSwBPzIhLkvTJOBm5bD6
 wbu/NZp1rphvwSEjfahwSYf3m4jm7d0uikqnxn3/Y15+fMH05v3oqHGzMW8vecP0K8hoZ9
 GJTpzWGa/UirDIrAvmKiTJtVJ5k2rd0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-31-zwRR6zgSPlqSFBnFYNTXcw-1; Wed,
 2 Dec 2026 07:17:13 +0000
X-MC-Unique: zwRR6zgSPlqSFBnFYNTXcw-1
X-Mimecast-MFC-AGG-ID: zwRR6zgSPlqSFBnFYNTXcw_1796195831
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D71F91828B2C; Wed,  2 Dec 2026 07:17:10 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B189A18088A5; Wed,  2 Dec 2026 07:17:04 +0000 (UTC)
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
Subject: [PATCH net v7 3/4] ice: resync uplink filters after a switchdev
 session
Date: Wed,  2 Dec 2026 08:16:39 +0100
Message-ID: <20261202071642.2527605-4-poros@redhat.com>
In-Reply-To: <20261202071642.2527605-1-poros@redhat.com>
References: <20261202071642.2527605-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: POi-Sfb-E36YrmkeMmFlM12XrnoigyUfAEcuBuVvrCU_1796195831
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
while the session ends is not lost. The is_running accesses use
READ_ONCE() and WRITE_ONCE(), they are read locklessly in the Tx path.
ice_vsi_sync_fltr() releases ICE_CFG_BUSY with clear_bit_unlock() now,
like the new sections, so the stores it makes in its section are
ordered before the next one takes the bit.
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
v7:
- The is_running accesses use READ_ONCE() and WRITE_ONCE(), and
  ice_vsi_sync_fltr() releases ICE_CFG_BUSY with clear_bit_unlock(),
  like the new sections.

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

v6: https://lore.kernel.org/all/20261130132107.1177185-4-poros@redhat.com/
v5: https://lore.kernel.org/all/20261127085714.1207361-4-poros@redhat.com/
v4: https://lore.kernel.org/all/20260708125755.706263-3-poros@redhat.com/
v3: https://lore.kernel.org/all/20260701133601.2118382-3-poros@redhat.com/
v2: https://lore.kernel.org/all/20260622113428.2565255-3-poros@redhat.com/
v1: https://lore.kernel.org/all/deef5756e534ef06c12d910c5305d3fd205d30a0.1781786935.git.poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice.h         |  3 +-
 drivers/net/ethernet/intel/ice/ice_eswitch.c | 49 +++++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice_main.c    | 28 +++++++++--
 3 files changed, 72 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c08a..39e261f216b561 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -321,6 +321,7 @@ enum ice_vsi_state {
 	ICE_VSI_MMAC_FLTR_CHANGED,
 	ICE_VSI_PROMISC_CHANGED,
 	ICE_VSI_REBUILD_PENDING,
+	ICE_VSI_ESWITCH_UPLINK,		/* eswitch owns the promisc config */
 	ICE_VSI_STATE_NBITS		/* must be last */
 };
 
@@ -931,7 +932,7 @@ static inline struct ice_vsi *ice_find_vsi(struct ice_pf *pf, u16 vsi_num)
  */
 static inline bool ice_is_switchdev_running(struct ice_pf *pf)
 {
-	return pf->eswitch.is_running;
+	return READ_ONCE(pf->eswitch.is_running);
 }
 
 #define ICE_FD_STAT_CTR_BLOCK_COUNT	256
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
index 44ef1fcfc6e4a5..e91f126bc8a67d 100644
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
 
@@ -312,12 +351,13 @@ static int ice_eswitch_enable_switchdev(struct ice_pf *pf)
 
 	netif_keep_dst(uplink_vsi->netdev);
 
-	pf->eswitch.is_running = true;
+	WRITE_ONCE(pf->eswitch.is_running, true);
 
 	return 0;
 
 err_br_offloads:
 	ice_eswitch_release_env(pf);
+	ice_eswitch_resync_uplink(uplink_vsi);
 	return -ENODEV;
 }
 
@@ -330,7 +370,12 @@ static void ice_eswitch_disable_switchdev(struct ice_pf *pf)
 	ice_eswitch_br_offloads_deinit(pf);
 	ice_eswitch_release_env(pf);
 
-	pf->eswitch.is_running = false;
+	WRITE_ONCE(pf->eswitch.is_running, false);
+
+	/* after is_running is cleared, so no rx mode change is lost, its
+	 * test_and_set_bit() pairs with smp_mb() in ice_set_rx_mode()
+	 */
+	ice_eswitch_resync_uplink(pf->eswitch.uplink_vsi);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index b05eda1bf50ae7..3230ee88fafcba 100644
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
@@ -478,7 +489,7 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
 	set_bit(ICE_VSI_UMAC_FLTR_CHANGED, vsi->state);
 	set_bit(ICE_VSI_MMAC_FLTR_CHANGED, vsi->state);
 exit:
-	clear_bit(ICE_CFG_BUSY, vsi->state);
+	clear_bit_unlock(ICE_CFG_BUSY, vsi->state);
 	return err;
 }
 
@@ -6054,7 +6065,14 @@ static void ice_set_rx_mode(struct net_device *netdev)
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

