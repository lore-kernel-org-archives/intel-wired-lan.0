Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9EA606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3EBtnjEB;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8cvatn+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0013C41026;
	Fri, 18 Dec 2026 14:00:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l9QT2-watvwo; Fri, 18 Dec 2026 14:00:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A92914104A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602425;
	b=Zcc6rfIVDH5D79AKaoWUnkEFkVIxuMSAOvsA5ZLP/f/1l5c1t4gn3FijySy0mMJOZVg7
	 LUwJZN0lKb12+uf4cBu7dv5NTcj5Owuz9RkL2SqGKbfZnsRymgfHmRcU1gym+MW058UnW
	 9Ju9maMf2uWScPHzDzqkAYE8PgKpn30yu1SUhsjZ58TnrfhbvEcysmOVVpx0HY21JQ+Ml
	 9raLV/B7vhXnLW0uNLWvGyRguLqpuAikJVDAunnDiw61c4V9FDtmGZmMR6oPUIiTdHqBM
	 DJbPCN5aDz+Re0NaLkq4T6rhl7VmubF15bYHLuTZ5NiYyiDnuNuzIgN0R3vKbD2QBYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5ky755bG7N5+AhaOptR8rcmy4MMuPBqp5tCmuk8WXpY=;
	b=LX2sDe15vHgiM+gzKUsdhxCO5sXUFYer1096nPXnsQiI6VvBzqXO4BtNaH+EapvxxiGw
	 yo7RY0x/2cQ9WM2bMhJUu/jdDsDWC1UcZRV/hyAgdqrz5CQLSf7Ea0EHpFuWngL3LK50D
	 mmJrm773S1bxSG7l2wKGp2xeIdLTeKGM2+Dg6yMGeWN5W+AL229XmmVXTjy/LmOwgTvRY
	 pYPb8QzLoGaAjC7E0XWJ8gUiysZ4UM3+6hFe8m/pXJLGUi8WQUnvXytTr2q9siFfHCd45
	 zvGIvh6gYFY2obV0ub9hEubUpYi9da9QUDqEDNyapcvzs0UatLyUWPMVxWGDetXD0pg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602425;
	bh=5ky755bG7N5+AhaOptR8rcmy4MMuPBqp5tCmuk8WXpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3EBtnjEBrcH7XGV3tqVmXNH4zYbQjzxpLW26rRmEWPePoDopm96dPy03xZp6XoI7P
	 sshPJIr3ivbIFvVxt2GehtZZfHepWtqZ5Nqtyx9aDFI94s8niK7apgiSIIgxnEj4hM
	 78/yIXboum4KmUQ3VtXfQI1tILq1QTh8tW9cQTzNF0oNyhkhUtNzqbime6nrB/3hbP
	 aXI0uW0xrkYho0Cl+oft1vlrfyvbW7Udf+VANr24V7o/ATQvvscJgF3TUhUXt6GQWY
	 dGfykyNBwPqjTHOSVjS99Kp1uCn+xuy7YIII/Zt/qJ0VA9LDRmmZPEY61O9J79FiU9
	 40p5cHl8ZVa5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A92914104A;
	Fri, 18 Dec 2026 14:00:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4981C364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3BB1B606FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vRpvev5FeJDg for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:00:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FDEA60884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=L8cvatn+
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0FDEA60884
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602420; x=1829138420;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5ky755bG7N5+AhaOptR8rcmy4MMuPBqp5tCmuk8WXpY=;
 b=L8cvatn+Fwxo4I6+jnb0lG40e5dkQKsW2lJg2PabNvSTJRYireHy7MnX
 hKC/iE7L3R93IWCRB9tF93cFP4zu1aJYwXCbVAmcr2Pt/gMqaReCluvzL
 S4uUAPYmHNawTVlYLGfKqw1Xyax+rAu+C/PYZ7emsVC8gjHLrY+kI7cGm
 Zr9L/+6iJ4VzVRceOAUStc5iuHXkhw4OCBq6GtiAG8bWsUnIQtO9g6vrP
 yQMygFag6gjbWo6tsAlBvkPfXs/osTHms9aZnh69Qg1zB+B5DzS/DW0bJ
 djK90zUP72Ap1LxJuuIZZMjOW13kJoNhjR/Loo5PUXUTuuDzoTGwoJCOC A==;
X-CSE-ConnectionGUID: 6hXLTooxSiCy0MerYRGH6Q==
X-CSE-MsgGUID: rD1jRcdDThG4m6zPul9WrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6680439"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680439"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:00:19 -0800
X-CSE-ConnectionGUID: ZF+7PJDzTeuAc54C738C7A==
X-CSE-MsgGUID: 30Sp2+b2S2G0TyekYKZ3eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18510036"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 06:00:15 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 714B3312C0;
 Fri, 18 Dec 2026 14:00:13 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Lukasz Czapnik <lukasz.czapnik@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v7 13/13] ice: use ACL for ntuple rules that conflict
 with FDir
Date: Fri, 18 Dec 2026 15:00:20 +0100
Message-ID: <20261218140021.20529-14-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Czapnik <lukasz.czapnik@intel.com>

Flow Director keeps a single input set per flow type, so a full-mask
ntuple rule whose input set differs from the one already in use fails,
even though ACL could hold it. So far only partial-mask rules are
offloaded to ACL.

For tcp4, udp4, sctp4 and ip4 rules, build the flow segment and compare
it with the input set Flow Director uses for that flow type, by ethtool
rules or by aRFS. If they differ, or Flow Director is disabled, offload
the rule to ACL. Move the IP flow segment setup into a helper shared
with ice_cfg_fdir_xtrct_seq(). As with partial-mask rules, flex byte
(user-def) rules are rejected, and so are rules that overlap an existing
rule of the same flow type, since ACL does not follow ethtool location
ordering.

An aRFS Flow Director entry overrides the queue action of an ACL rule
matching the same packet. Suspend aRFS for a flow type while an ACL rule
of that type exists, and flush its existing entries (best effort) when
the first such rule is added. The flush runs in ethtool context
alongside the service task's ice_sync_arfs_fltrs(), so serialize the two
with a new arfs_sync_lock, and track which aRFS entries are programmed
in hardware so that re-steered entries are flushed too. Take
fdir_fltr_lock in ice_remove_arfs() and ice_rebuild_arfs(), as the flush
and the conflict check read aRFS state under it.

Also release the FDir profile when an ACL rule replaces the last FDir
rule of its flow type, restoring the perfect-match profile aRFS needs.
When an FDir rule replaces an ACL rule whose hardware entry cannot be
removed, keep the FDir rule and warn.

Document the ACL fallback and its limitations in ice.rst.

Signed-off-by: Lukasz Czapnik <lukasz.czapnik@intel.com>
Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 .../device_drivers/ethernet/intel/ice.rst     |  54 +++-
 drivers/net/ethernet/intel/ice/ice.h          |   5 +
 drivers/net/ethernet/intel/ice/ice_arfs.c     | 206 +++++++++++--
 drivers/net/ethernet/intel/ice/ice_arfs.h     |  18 +-
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 278 ++++++++++++++----
 drivers/net/ethernet/intel/ice/ice_main.c     |   2 +
 6 files changed, 476 insertions(+), 87 deletions(-)

diff --git a/Documentation/networking/device_drivers/ethernet/intel/ice.rst b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
index 9ceca0e4d872..df8d8e2e1277 100644
--- a/Documentation/networking/device_drivers/ethernet/intel/ice.rst
+++ b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
@@ -340,21 +340,55 @@ To add a TCPv4 filter with a partial mask for a source IP subnet::
 NOTES:
 
 For each flow type, the programmed filters must all have the same matching
-input set. For example, issuing the following two commands is acceptable::
+input set when programmed into Flow Director. On devices with ACL support,
+a filter whose input set conflicts with the active Flow Director input set
+is instead offloaded to the ACL block, if ACL is available. This fallback
+is limited to the flow types the ACL block supports (tcp4, udp4, sctp4,
+ip4); conflicting filters of any other flow type still fail as described
+below. The ACL block does not honor rule ordering by ethtool location, so a
+filter offloaded to ACL is rejected if a packet could match both it and an
+existing Flow Director or ACL filter of the same flow type. Likewise, a
+Flow Director filter that overlaps an existing ACL filter of the same flow
+type is rejected. This check compares field values only and does not cover
+tunneled (e.g. VXLAN, GENEVE) packets, see below. It also does not consider
+flow-type ether Flow Director filters, which match IPv4 packets as well and
+take precedence over the forward-to-queue action of an ACL filter. In
+practice, it must match on at least one field that every such filter also
+matches on, with a different value. For example, issuing the following two
+commands is acceptable::
 
   # ethtool -U enp130s0 flow-type tcp4 src-ip 192.168.0.1 src-port 5300 action 7
   # ethtool -U enp130s0 flow-type tcp4 src-ip 192.168.0.5 src-port 55 action 10
 
-Issuing the next two commands, however, is not acceptable, since the first
-specifies src-ip and the second specifies dst-ip::
+The next two commands use different input sets, since the first specifies
+src-ip and the second specifies dst-ip::
 
   # ethtool -U enp130s0 flow-type tcp4 src-ip 192.168.0.1 src-port 5300 action 7
   # ethtool -U enp130s0 flow-type tcp4 dst-ip 192.168.0.5 src-port 55 action 10
 
-The second command will fail, and the driver reports "Failed to add filter.
-Flow director filters on each port must have the same input set". You may
-program multiple filters with the same fields, using different values, but on
-one port you may not program two tcp4 filters with different matching fields.
+On devices without ACL support (or when ACL is unavailable), the second
+command will fail, and the driver reports "Failed to add filter. Flow
+director filters on each port must have the same input set". With ACL, it
+is offloaded to the ACL block because the two filters cannot match the same
+packet (src-port differs). A second filter "tcp4 dst-ip 192.168.0.5
+src-port 5300" would be rejected even with ACL, because a packet from
+192.168.0.1:5300 to 192.168.0.5 matches both filters. Flex byte (user-def)
+filters cannot be offloaded to ACL and will fail with an error if they
+would require such offload. Filters offloaded to ACL do not have per-filter
+statistics and are not tunnel-aware: on a tunneled packet they match the
+outer IP addresses but the inner L4 ports, while Flow Director filters also
+match the inner headers when a UDP tunnel port is open. Such a packet may
+therefore match both an ACL and a Flow Director filter, and which action is
+applied does not depend on the ethtool location. When ADQ queue channels
+are configured, filters offloaded to ACL do not apply to traffic that a tc
+flower filter directs to a channel, and cannot direct traffic to a queue
+owned by a channel; ADQ channel mode cannot be enabled while such an ACL
+filter exists.
+
+Since aRFS (see below) programs Flow Director filters for its own
+steering, aRFS is suspended for a flow type for as long as an ACL filter of
+that flow type exists: otherwise an aRFS Flow Director queue action could
+override the ACL filter's queue action for a matching packet.
 
 Partial masks (matching on a subportion of a field) are supported only on
 devices with ACL support, and only for the src-ip and dst-ip fields of tcp4,
@@ -466,6 +500,12 @@ NOTES:
   and ntuple features can coexist, but you may encounter unexpected results if
   there's a conflict between aRFS and ntuple requests. See "Intel(R) Ethernet
   Flow Director" for additional information.
+- aRFS is suspended for a flow type (tcp4 or udp4) for as long as an ntuple
+  filter of that flow type is offloaded to the ACL block (see "Intel(R)
+  Ethernet Flow Director"), and any aRFS entries of that flow type already
+  in hardware are removed on a best-effort basis. If deleting an entry from
+  hardware fails, for example because the control ring is full, the old aRFS
+  rule may remain in hardware and keep overriding the ACL rule's queue action.
 
 To set up aRFS:
 
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index be3d161d29ac..59c25377e56c 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -599,6 +599,11 @@ struct ice_pf {
 	struct mutex sw_mutex;		/* lock for protecting VSI alloc flow */
 	struct mutex adev_mutex;	/* lock to protect aux device access */
 	struct mutex lag_mutex;		/* protect ice_lag struct in PF */
+	/* serializes ice_sync_arfs_fltrs() (service task) against
+	 * ice_arfs_flush_fltrs_by_flow_type() (ethtool); lock order is
+	 * hw->fdir_fltr_lock -> arfs_sync_lock -> vsi->arfs_lock
+	 */
+	struct mutex arfs_sync_lock;
 	u32 msg_enable;
 	struct ice_ptp ptp;
 	struct gnss_serial *gnss_serial;
diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
index 2c7d211ab779..12bff153d747 100644
--- a/drivers/net/ethernet/intel/ice/ice_arfs.c
+++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
@@ -103,11 +103,18 @@ ice_arfs_update_active_fltr_cntrs(struct ice_vsi *vsi,
  * Loop through the delete list passed in and remove the rules from HW. After
  * each rule is deleted, disconnect and free the ice_arfs_entry because it is no
  * longer being referenced by the aRFS hash table.
+ *
+ * An entry that is ICE_ARFS_INACTIVE here was re-steered to a new queue by
+ * ice_rx_flow_steer() before this delete could run; its active counter was
+ * already decremented there, so do not decrement it again.
+ *
+ * Return: number of rules that could not be deleted from HW.
  */
-static void
+static unsigned int
 ice_arfs_del_flow_rules(struct ice_vsi *vsi, struct hlist_head *del_list_head)
 {
 	struct ice_arfs_entry *e;
+	unsigned int failed = 0;
 	struct hlist_node *n;
 	struct device *dev;
 
@@ -118,17 +125,24 @@ ice_arfs_del_flow_rules(struct ice_vsi *vsi, struct hlist_head *del_list_head)
 
 		result = ice_fdir_write_fltr(vsi->back, &e->fltr_info, false,
 					     false);
-		if (!result)
-			ice_arfs_update_active_fltr_cntrs(vsi, e, false);
-		else
+		if (!result) {
+			if (e->fltr_state != ICE_ARFS_INACTIVE)
+				ice_arfs_update_active_fltr_cntrs(vsi, e,
+								  false);
+			e->in_hw = false;
+		} else {
+			failed++;
 			dev_dbg(dev, "Unable to delete aRFS entry, err %d fltr_state %d fltr_id %d flow_id %d Q %d\n",
 				result, e->fltr_state, e->fltr_info.fltr_id,
 				e->flow_id, e->fltr_info.q_index);
+		}
 
 		/* The aRFS hash table is no longer referencing this entry */
 		hlist_del(&e->list_entry);
 		devm_kfree(dev, e);
 	}
+
+	return failed;
 }
 
 /**
@@ -156,15 +170,17 @@ ice_arfs_add_flow_rules(struct ice_vsi *vsi, struct hlist_head *add_list_head)
 		result = ice_fdir_write_fltr(vsi->back,
 					     &ep->arfs_entry->fltr_info, true,
 					     false);
-		if (!result)
+		if (!result) {
 			ice_arfs_update_active_fltr_cntrs(vsi, ep->arfs_entry,
 							  true);
-		else
+			ep->arfs_entry->in_hw = true;
+		} else {
 			dev_dbg(dev, "Unable to add aRFS entry, err %d fltr_state %d fltr_id %d flow_id %d Q %d\n",
 				result, ep->arfs_entry->fltr_state,
 				ep->arfs_entry->fltr_info.fltr_id,
 				ep->arfs_entry->flow_id,
 				ep->arfs_entry->fltr_info.q_index);
+		}
 
 		hlist_del(&ep->list_entry);
 		devm_kfree(dev, ep);
@@ -262,6 +278,11 @@ ice_arfs_update_flow_rules(struct ice_vsi *vsi, u16 idx,
 /**
  * ice_sync_arfs_fltrs - update all aRFS filters
  * @pf: board private structure
+ *
+ * Serialized against ice_arfs_flush_fltrs_by_flow_type() by
+ * pf->arfs_sync_lock, so that an entry this function is still adding to
+ * or removing from HW cannot be concurrently unlinked and freed by the
+ * flush.
  */
 void ice_sync_arfs_fltrs(struct ice_pf *pf)
 {
@@ -277,6 +298,8 @@ void ice_sync_arfs_fltrs(struct ice_pf *pf)
 	if (!ice_is_arfs_active(pf_vsi))
 		return;
 
+	mutex_lock(&pf->arfs_sync_lock);
+
 	spin_lock_bh(&pf_vsi->arfs_lock);
 	/* Once we process aRFS for the PF VSI get out */
 	for (i = 0; i < ICE_MAX_ARFS_LIST; i++)
@@ -289,6 +312,100 @@ void ice_sync_arfs_fltrs(struct ice_pf *pf)
 
 	/* use list of ice_arfs_entry_ptr(s) for add */
 	ice_arfs_add_flow_rules(pf_vsi, &tmp_add_list);
+
+	mutex_unlock(&pf->arfs_sync_lock);
+}
+
+/**
+ * ice_arfs_flush_fltrs_by_flow_type - remove aRFS entries of a flow type
+ * @pf: board private structure
+ * @flow_type: Flow Director flow type whose aRFS entries must be removed
+ *
+ * Called when the first ACL ntuple rule of flow_type is programmed while
+ * aRFS entries of that flow type are already active in HW. An aRFS Flow
+ * Director queue action would otherwise keep overriding the ACL rule's
+ * queue action for a matching packet, so remove the aRFS entries from HW
+ * and from the aRFS hash table instead of waiting for them to expire. New
+ * aRFS entries of this flow type are kept out by
+ * ice_arfs_is_perfect_flow_set() for as long as the ACL rule(s) exist.
+ *
+ * Must be called after hw->acl_fltr_cnt[flow_type] has been updated, so
+ * that an entry added concurrently by ice_rx_flow_steer() is either seen
+ * here or rejected by its re-check under arfs_lock.
+ *
+ * Serialized against ice_sync_arfs_fltrs() by pf->arfs_sync_lock: while
+ * held, no entry can be ICE_ARFS_ACTIVE or in_hw without also being
+ * reachable through vsi->arfs_fltr_list, so it is safe to delete and free
+ * entries here.
+ *
+ * Caller must hold hw->fdir_fltr_lock. Nothing is flushed once
+ * ICE_FLAG_FD_ENA is cleared: FDir teardown has then removed the FDir
+ * profiles, and the control VSI used to delete the entries may be in the
+ * middle of being released.
+ *
+ * The removal is best effort: if deleting an entry from HW fails, the
+ * entry is freed anyway and the old Flow Director rule may remain in HW.
+ * The active counter of an ICE_ARFS_ACTIVE entry is then kept, so the Flow
+ * Director input set of this flow type stays locked until NTUPLE is toggled
+ * or the device is reset. A re-steered (ICE_ARFS_INACTIVE) entry was
+ * already uncounted by ice_rx_flow_steer().
+ *
+ * Only tcp4/udp4/tcp6/udp6 are relevant: those are the only flow types aRFS
+ * supports.
+ */
+void
+ice_arfs_flush_fltrs_by_flow_type(struct ice_pf *pf,
+				  enum ice_fltr_ptype flow_type)
+{
+	HLIST_HEAD(tmp_del_list);
+	unsigned int failed;
+	struct ice_vsi *vsi;
+	unsigned int i;
+
+	lockdep_assert_held(&pf->hw.fdir_fltr_lock);
+
+	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
+		return;
+
+	if (flow_type != ICE_FLTR_PTYPE_NONF_IPV4_TCP &&
+	    flow_type != ICE_FLTR_PTYPE_NONF_IPV4_UDP &&
+	    flow_type != ICE_FLTR_PTYPE_NONF_IPV6_TCP &&
+	    flow_type != ICE_FLTR_PTYPE_NONF_IPV6_UDP)
+		return;
+
+	vsi = ice_get_main_vsi(pf);
+	if (!vsi || !ice_is_arfs_active(vsi))
+		return;
+
+	mutex_lock(&pf->arfs_sync_lock);
+
+	spin_lock_bh(&vsi->arfs_lock);
+	for (i = 0; i < ICE_MAX_ARFS_LIST; i++) {
+		struct ice_arfs_entry *e;
+		struct hlist_node *n;
+
+		hlist_for_each_entry_safe(e, n, &vsi->arfs_fltr_list[i],
+					  list_entry) {
+			if (e->fltr_info.flow_type != flow_type)
+				continue;
+
+			hlist_del(&e->list_entry);
+			if (e->in_hw)
+				hlist_add_head(&e->list_entry, &tmp_del_list);
+			else
+				devm_kfree(ice_pf_to_dev(vsi->back), e);
+		}
+	}
+	spin_unlock_bh(&vsi->arfs_lock);
+
+	/* use list of ice_arfs_entry(s) for delete */
+	failed = ice_arfs_del_flow_rules(vsi, &tmp_del_list);
+	if (failed)
+		dev_warn(ice_pf_to_dev(pf),
+			 "Failed to delete %u aRFS Flow Director rule(s); they may keep overriding the ACL rule\n",
+			 failed);
+
+	mutex_unlock(&pf->arfs_sync_lock);
 }
 
 /**
@@ -356,27 +473,43 @@ ice_arfs_build_entry(struct ice_vsi *vsi, const struct flow_keys *fk,
  *
  * We only support perfect (4-tuple) filters for aRFS. This function allows aRFS
  * to check if perfect (4-tuple) flow rules are currently in place by Flow
- * Director.
+ * Director. Also report false when an ACL ntuple rule of the same flow type
+ * exists: aRFS is suspended for that flow type, so that its Flow Director
+ * queue action does not override the ACL rule's queue action.
+ *
+ * Return: true if aRFS may use a perfect flow for this protocol pair, false
+ * otherwise.
  */
 static bool
 ice_arfs_is_perfect_flow_set(struct ice_hw *hw, __be16 l3_proto, u8 l4_proto)
 {
 	unsigned long *perfect_fltr = hw->fdir_perfect_fltr;
-
-	/* advanced Flow Director disabled, perfect filters always supported */
-	if (!perfect_fltr)
-		return true;
+	enum ice_fltr_ptype flow_type;
 
 	if (l3_proto == htons(ETH_P_IP) && l4_proto == IPPROTO_UDP)
-		return test_bit(ICE_FLTR_PTYPE_NONF_IPV4_UDP, perfect_fltr);
+		flow_type = ICE_FLTR_PTYPE_NONF_IPV4_UDP;
 	else if (l3_proto == htons(ETH_P_IP) && l4_proto == IPPROTO_TCP)
-		return test_bit(ICE_FLTR_PTYPE_NONF_IPV4_TCP, perfect_fltr);
+		flow_type = ICE_FLTR_PTYPE_NONF_IPV4_TCP;
 	else if (l3_proto == htons(ETH_P_IPV6) && l4_proto == IPPROTO_UDP)
-		return test_bit(ICE_FLTR_PTYPE_NONF_IPV6_UDP, perfect_fltr);
+		flow_type = ICE_FLTR_PTYPE_NONF_IPV6_UDP;
 	else if (l3_proto == htons(ETH_P_IPV6) && l4_proto == IPPROTO_TCP)
-		return test_bit(ICE_FLTR_PTYPE_NONF_IPV6_TCP, perfect_fltr);
+		flow_type = ICE_FLTR_PTYPE_NONF_IPV6_TCP;
+	else
+		return false;
 
-	return false;
+	/* An ACL ntuple rule of this flow type takes precedence: an aRFS
+	 * Flow Director queue action would otherwise override the ACL
+	 * rule's queue action for a matching packet. acl_fltr_cnt is
+	 * written under hw->fdir_fltr_lock and read here without it.
+	 */
+	if (READ_ONCE(hw->acl_fltr_cnt[flow_type]))
+		return false;
+
+	/* advanced Flow Director disabled, perfect filters always supported */
+	if (!perfect_fltr)
+		return true;
+
+	return test_bit(flow_type, perfect_fltr);
 }
 
 /**
@@ -477,7 +610,10 @@ ice_rx_flow_steer(struct net_device *netdev, const struct sk_buff *skb,
 	if (ip_proto != IPPROTO_TCP && ip_proto != IPPROTO_UDP)
 		return -EPROTONOSUPPORT;
 
-	/* only support 4-tuple filters for aRFS */
+	/* only support 4-tuple filters for aRFS. This lockless check is a
+	 * fast path; re-checked below under arfs_lock since an ACL ntuple
+	 * rule for this flow type can appear concurrently.
+	 */
 	if (!ice_arfs_is_perfect_flow_set(&pf->hw, n_proto, ip_proto))
 		return -EOPNOTSUPP;
 
@@ -485,6 +621,22 @@ ice_rx_flow_steer(struct net_device *netdev, const struct sk_buff *skb,
 	idx = skb_get_hash_raw(skb) & ICE_ARFS_LST_MASK;
 	/* search for entry in the bucket */
 	spin_lock_bh(&vsi->arfs_lock);
+
+	/* Re-check now that arfs_lock is held. The writer side
+	 * (ice_ntuple_update_cntrs() updating acl_fltr_cnt, followed by
+	 * ice_arfs_flush_fltrs_by_flow_type() taking and releasing this
+	 * same lock) and this acquire are ordered by the lock, so if the
+	 * fast-path check above raced with a concurrent ACL rule add whose
+	 * flush already ran (and found nothing to flush, because this
+	 * entry did not exist yet), this re-check is guaranteed to observe
+	 * the updated acl_fltr_cnt and refuse to add or reprogram an entry
+	 * for the now-blocked flow type.
+	 */
+	if (!ice_arfs_is_perfect_flow_set(&pf->hw, n_proto, ip_proto)) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	hlist_for_each_entry(arfs_entry, &vsi->arfs_fltr_list[idx],
 			     list_entry) {
 		struct ice_ntuple_fltr *fltr_info;
@@ -643,6 +795,11 @@ int ice_set_cpu_rx_rmap(struct ice_vsi *vsi)
 /**
  * ice_remove_arfs - remove/clear all aRFS resources
  * @pf: device private structure
+ *
+ * Called without rtnl while the netdev may still be registered. Hold
+ * hw->fdir_fltr_lock so that ethtool ntuple paths, which read the aRFS
+ * state under the same lock (ice_arfs_flush_fltrs_by_flow_type(),
+ * ice_fdir_has_input_set_conflict()), cannot see it being freed.
  */
 void ice_remove_arfs(struct ice_pf *pf)
 {
@@ -652,7 +809,17 @@ void ice_remove_arfs(struct ice_pf *pf)
 	if (!pf_vsi)
 		return;
 
+	/* A failed devlink reinit destroyed the lock; the netdev is
+	 * unregistered then, so there are no concurrent readers.
+	 */
+	if (!test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags)) {
+		ice_clear_arfs(pf_vsi);
+		return;
+	}
+
+	mutex_lock(&pf->hw.fdir_fltr_lock);
 	ice_clear_arfs(pf_vsi);
+	mutex_unlock(&pf->hw.fdir_fltr_lock);
 }
 
 /**
@@ -667,6 +834,9 @@ void ice_rebuild_arfs(struct ice_pf *pf)
 	if (!pf_vsi)
 		return;
 
-	ice_remove_arfs(pf);
+	/* see ice_remove_arfs() */
+	mutex_lock(&pf->hw.fdir_fltr_lock);
+	ice_clear_arfs(pf_vsi);
 	ice_init_arfs(pf_vsi);
+	mutex_unlock(&pf->hw.fdir_fltr_lock);
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.h b/drivers/net/ethernet/intel/ice/ice_arfs.h
index 7393254b7e0a..f73084e0dbb4 100644
--- a/drivers/net/ethernet/intel/ice/ice_arfs.h
+++ b/drivers/net/ethernet/intel/ice/ice_arfs.h
@@ -18,7 +18,9 @@ struct ice_arfs_entry {
 	u64 time_activated;	/* only valid for UDP flows */
 	u32 flow_id;
 	/* fltr_state = 0 - ICE_ARFS_INACTIVE:
-	 *	filter needs to be updated or programmed in HW.
+	 *	filter needs to be updated or programmed in HW. May still be
+	 *	programmed in HW with a stale queue if in_hw is set (e.g.
+	 *	after ice_rx_flow_steer() re-steers an ACTIVE entry).
 	 * fltr_state = 1 - ICE_ARFS_ACTIVE:
 	 *	filter is active and programmed in HW.
 	 * fltr_state = 2 - ICE_ARFS_TODEL:
@@ -26,6 +28,11 @@ struct ice_arfs_entry {
 	 *	the aRFS hash table.
 	 */
 	u8 fltr_state;
+	/* true if this entry is currently programmed in HW; set on a
+	 * successful add and cleared on a successful delete, independent of
+	 * fltr_state
+	 */
+	bool in_hw;
 };
 
 struct ice_arfs_entry_ptr {
@@ -53,6 +60,9 @@ void ice_rebuild_arfs(struct ice_pf *pf);
 bool
 ice_is_arfs_using_perfect_flow(struct ice_hw *hw,
 			       enum ice_fltr_ptype flow_type);
+void
+ice_arfs_flush_fltrs_by_flow_type(struct ice_pf *pf,
+				  enum ice_fltr_ptype flow_type);
 #else
 static inline void ice_clear_arfs(struct ice_vsi *vsi) { }
 static inline void ice_init_arfs(struct ice_vsi *vsi) { }
@@ -79,5 +89,11 @@ ice_is_arfs_using_perfect_flow(struct ice_hw __always_unused *hw,
 {
 	return false;
 }
+
+static inline void
+ice_arfs_flush_fltrs_by_flow_type(struct ice_pf __always_unused *pf,
+				  enum ice_fltr_ptype __always_unused flow_type)
+{
+}
 #endif /* CONFIG_RFS_ACCEL */
 #endif /* _ICE_ARFS_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index dd2c5f851da7..c616a89367a8 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -1527,6 +1527,149 @@ ice_set_fdir_vlan_seg(struct ice_flow_seg_info *seg,
 	return 0;
 }
 
+/**
+ * ice_set_fdir_ip_flow_seg - set IP flow segment based on ethtool flow type
+ * @fsp: pointer to ethtool Rx flow specification
+ * @seg: flow segment for programming
+ * @perfect_fltr: valid on success; returns true if perfect fltr, false if not
+ *
+ * Return: 0 on success and errno in case of error.
+ */
+static int ice_set_fdir_ip_flow_seg(struct ethtool_rx_flow_spec *fsp,
+				    struct ice_flow_seg_info *seg,
+				    bool *perfect_fltr)
+{
+	switch (fsp->flow_type & ~FLOW_EXT) {
+	case TCP_V4_FLOW:
+		return ice_set_fdir_ip4_seg(seg, &fsp->m_u.tcp_ip4_spec,
+					    ICE_FLOW_SEG_HDR_TCP, perfect_fltr);
+	case UDP_V4_FLOW:
+		return ice_set_fdir_ip4_seg(seg, &fsp->m_u.tcp_ip4_spec,
+					    ICE_FLOW_SEG_HDR_UDP, perfect_fltr);
+	case SCTP_V4_FLOW:
+		return ice_set_fdir_ip4_seg(seg, &fsp->m_u.tcp_ip4_spec,
+					    ICE_FLOW_SEG_HDR_SCTP,
+					    perfect_fltr);
+	case IPV4_USER_FLOW:
+		return ice_set_fdir_ip4_usr_seg(seg, &fsp->m_u.usr_ip4_spec,
+						perfect_fltr);
+	case TCP_V6_FLOW:
+		return ice_set_fdir_ip6_seg(seg, &fsp->m_u.tcp_ip6_spec,
+					    ICE_FLOW_SEG_HDR_TCP, perfect_fltr);
+	case UDP_V6_FLOW:
+		return ice_set_fdir_ip6_seg(seg, &fsp->m_u.tcp_ip6_spec,
+					    ICE_FLOW_SEG_HDR_UDP, perfect_fltr);
+	case SCTP_V6_FLOW:
+		return ice_set_fdir_ip6_seg(seg, &fsp->m_u.tcp_ip6_spec,
+					    ICE_FLOW_SEG_HDR_SCTP,
+					    perfect_fltr);
+	case IPV6_USER_FLOW:
+		return ice_set_fdir_ip6_usr_seg(seg, &fsp->m_u.usr_ip6_spec,
+						perfect_fltr);
+	default:
+		return -EINVAL;
+	}
+}
+
+/**
+ * ice_fdir_has_input_set_conflict - Check conflict with existing FD filters
+ * @pf: PF structure
+ * @fsp: pointer to ethtool Rx flow specification
+ * @user: user-defined data parsed from flow specification
+ * @conflict: set to true if there's a conflict or FDir is disabled (use
+ *	      ACL), false otherwise
+ *
+ * Checks if adding this filter to Flow Director would cause an input set
+ * mismatch with existing filters for the same flow type by building
+ * the segment and comparing with existing profiles. Only flow types that
+ * the ACL block can program are candidates for redirection; others always
+ * report no conflict and must stay on the FDir path. If FDir is disabled,
+ * ACL is the only block that can hold the filter, so report a conflict.
+ *
+ * Takes hw->fdir_fltr_lock to read the active FDir profile, since it can
+ * be freed concurrently by FDir teardown.
+ *
+ * Return: 0 on success, negative errno if the check itself could not be
+ * completed (e.g. an allocation failure), in which case *conflict is
+ * set to false, matching "no conflict"; the caller must still not act
+ * on the filter in that case, since the check itself failed.
+ */
+static int
+ice_fdir_has_input_set_conflict(struct ice_pf *pf,
+				struct ethtool_rx_flow_spec *fsp,
+				const struct ice_rx_flow_userdef *user,
+				bool *conflict)
+{
+	struct ice_flow_seg_info *test_seg, *old_seg;
+	struct ice_fd_hw_prof *hw_prof;
+	struct ice_hw *hw = &pf->hw;
+	bool perfect_fltr = false;
+	enum ice_fltr_ptype flow;
+	int err;
+
+	*conflict = false;
+
+	switch (fsp->flow_type & ~FLOW_EXT) {
+	case TCP_V4_FLOW:
+	case UDP_V4_FLOW:
+	case SCTP_V4_FLOW:
+	case IPV4_USER_FLOW:
+		break;
+	default:
+		return 0;
+	}
+
+	flow = ice_ethtool_flow_to_fltr(fsp->flow_type & ~FLOW_EXT);
+
+	test_seg = kzalloc_obj(*test_seg);
+	if (!test_seg)
+		return -ENOMEM;
+
+	err = ice_set_fdir_ip_flow_seg(fsp, test_seg, &perfect_fltr);
+	if (err) {
+		kfree(test_seg);
+		return 0;
+	}
+
+	if (user && user->flex_fltr)
+		ice_flow_add_fld_raw(test_seg, user->flex_offset,
+				     ICE_FLTR_PRGM_FLEX_WORD_SIZE,
+				     ICE_FLOW_FLD_OFF_INVAL,
+				     ICE_FLOW_FLD_OFF_INVAL);
+
+	/* FDir teardown frees fdir_seg under fdir_fltr_lock */
+	mutex_lock(&hw->fdir_fltr_lock);
+
+	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags)) {
+		*conflict = true;
+		goto unlock;
+	}
+
+	if (!hw->fdir_prof || !hw->fdir_prof[flow])
+		goto unlock;
+
+	hw_prof = hw->fdir_prof[flow];
+	old_seg = hw_prof->fdir_seg[ICE_FD_HW_SEG_NON_TUN];
+
+	/* A profile with no ethtool FDir filters (fdir_fltr_cnt == 0) may
+	 * still be locked by aRFS perfect (4-tuple) filters, which keep their
+	 * own active counters separate from fdir_fltr_cnt.
+	 */
+	if (!old_seg || (hw->fdir_fltr_cnt[flow] == 0 &&
+			 !ice_is_arfs_using_perfect_flow(hw, flow)))
+		goto unlock;
+
+	/* Compare the test segment with the existing segment */
+	if (memcmp(old_seg, test_seg, sizeof(*test_seg)) != 0)
+		*conflict = true;
+
+unlock:
+	mutex_unlock(&hw->fdir_fltr_lock);
+	kfree(test_seg);
+
+	return 0;
+}
+
 /**
  * ice_cfg_fdir_xtrct_seq - Configure extraction sequence for the given filter
  * @pf: PF structure
@@ -1556,57 +1699,16 @@ ice_cfg_fdir_xtrct_seq(struct ice_pf *pf, struct ethtool_rx_flow_spec *fsp,
 		return -ENOMEM;
 	}
 
-	switch (fsp->flow_type & ~FLOW_EXT) {
-	case TCP_V4_FLOW:
-		ret = ice_set_fdir_ip4_seg(seg, &fsp->m_u.tcp_ip4_spec,
-					   ICE_FLOW_SEG_HDR_TCP,
-					   &perfect_filter);
-		break;
-	case UDP_V4_FLOW:
-		ret = ice_set_fdir_ip4_seg(seg, &fsp->m_u.tcp_ip4_spec,
-					   ICE_FLOW_SEG_HDR_UDP,
-					   &perfect_filter);
-		break;
-	case SCTP_V4_FLOW:
-		ret = ice_set_fdir_ip4_seg(seg, &fsp->m_u.tcp_ip4_spec,
-					   ICE_FLOW_SEG_HDR_SCTP,
-					   &perfect_filter);
-		break;
-	case IPV4_USER_FLOW:
-		ret = ice_set_fdir_ip4_usr_seg(seg, &fsp->m_u.usr_ip4_spec,
-					       &perfect_filter);
-		break;
-	case TCP_V6_FLOW:
-		ret = ice_set_fdir_ip6_seg(seg, &fsp->m_u.tcp_ip6_spec,
-					   ICE_FLOW_SEG_HDR_TCP,
-					   &perfect_filter);
-		break;
-	case UDP_V6_FLOW:
-		ret = ice_set_fdir_ip6_seg(seg, &fsp->m_u.tcp_ip6_spec,
-					   ICE_FLOW_SEG_HDR_UDP,
-					   &perfect_filter);
-		break;
-	case SCTP_V6_FLOW:
-		ret = ice_set_fdir_ip6_seg(seg, &fsp->m_u.tcp_ip6_spec,
-					   ICE_FLOW_SEG_HDR_SCTP,
-					   &perfect_filter);
-		break;
-	case IPV6_USER_FLOW:
-		ret = ice_set_fdir_ip6_usr_seg(seg, &fsp->m_u.usr_ip6_spec,
-					       &perfect_filter);
-		break;
-	case ETHER_FLOW:
+	if ((fsp->flow_type & ~FLOW_EXT) == ETHER_FLOW) {
 		ret = ice_set_ether_flow_seg(dev, seg, &fsp->m_u.ether_spec);
 		if (!ret && (fsp->m_ext.vlan_etype || fsp->m_ext.vlan_tci)) {
-			if (!ice_fdir_vlan_valid(dev, fsp)) {
+			if (!ice_fdir_vlan_valid(dev, fsp))
 				ret = -EINVAL;
-				break;
-			}
-			ret = ice_set_fdir_vlan_seg(seg, &fsp->m_ext);
+			else
+				ret = ice_set_fdir_vlan_seg(seg, &fsp->m_ext);
 		}
-		break;
-	default:
-		ret = -EINVAL;
+	} else {
+		ret = ice_set_fdir_ip_flow_seg(fsp, seg, &perfect_filter);
 	}
 	if (ret)
 		goto err_exit;
@@ -1856,10 +1958,17 @@ static void ice_ntuple_update_cntrs(struct ice_hw *hw,
 		return;
 	}
 
-	if (fltr->acl_fltr)
-		hw->acl_fltr_cnt[flow] += incr;
-	else
+	if (fltr->acl_fltr) {
+		/* read lockless (and without hw->fdir_fltr_lock, which this
+		 * is always called under) by
+		 * ice_arfs_is_perfect_flow_set() from softirq context
+		 */
+		u16 new_cnt = hw->acl_fltr_cnt[flow] + incr;
+
+		WRITE_ONCE(hw->acl_fltr_cnt[flow], new_cnt);
+	} else {
 		hw->fdir_fltr_cnt[flow] += incr;
+	}
 }
 
 /**
@@ -2046,6 +2155,7 @@ int
 __ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 			       int fltr_idx)
 {
+	bool first_acl, acl_del_failed = false;
 	struct ice_ntuple_fltr *old_fltr;
 	struct ice_hw *hw = &pf->hw;
 	struct ice_vsi *vsi;
@@ -2064,14 +2174,23 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 			 * returns, removes the replaced TCAM entry (when match
 			 * data changed) and the old flow type's profile (when
 			 * no filter of it is left) itself, so just update the
-			 * SW structures. Otherwise (delete, or replacement by
-			 * a Flow Director filter) remove the entry from HW and
-			 * clean up our SW structures.
+			 * SW structures. Otherwise remove the entry from HW
+			 * and clean up our SW structures. A failed removal
+			 * aborts a delete; on replacement by a Flow Director
+			 * filter, which is already programmed, it only warns
+			 * and leaves the entry tracked in its profile (see
+			 * ice_acl_add_rule_ethtool() for when it is retried).
 			 */
 			if (!input || !input->acl_fltr) {
 				err = ice_del_acl_ethtool(hw, old_fltr);
-				if (err)
+				if (err && !input)
 					return err;
+				if (err && err != -ENOENT) {
+					dev_warn(ice_pf_to_dev(pf),
+						 "Failed to remove replaced ACL entry for location %d\n",
+						 fltr_idx);
+					acl_del_failed = true;
+				}
 			}
 		} else {
 			/* FD filter */
@@ -2086,16 +2205,18 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 		/* Also delete the HW filter info if we have just deleted the
 		 * last filter of flow_type. When an FDir filter is replaced
 		 * by another FDir filter of the same flow type, the new
-		 * filter's profile is already programmed and must be kept.
+		 * filter's profile is already programmed and must be kept;
+		 * an ACL or other flow type replacement does not use it.
 		 */
 		if (!old_fltr->acl_fltr &&
-		    (!input || input->flow_type != old_fltr->flow_type) &&
+		    (!input || input->acl_fltr ||
+		     input->flow_type != old_fltr->flow_type) &&
 		    !hw->fdir_fltr_cnt[old_fltr->flow_type])
 			/* we just deleted the last filter of flow_type so we
 			 * should also delete the HW filter info.
 			 */
 			ice_fdir_do_rem_flow(pf, old_fltr->flow_type);
-		else if (old_fltr->acl_fltr &&
+		else if (old_fltr->acl_fltr && !acl_del_failed &&
 			 (!input || !input->acl_fltr) &&
 			 !hw->acl_fltr_cnt[old_fltr->flow_type])
 			ice_acl_rem_flow(hw, old_fltr->flow_type);
@@ -2108,7 +2229,21 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 	ice_fdir_list_add_fltr(hw, input);
 	/* update sb-filters count, specific to ring->channel */
 	ice_update_per_q_fltr(vsi, input->orig_q_index, true);
+	/* Checked after old_fltr's counters were dropped above: an in-place
+	 * update of the only ACL rule of this flow type briefly published a
+	 * zero count, during which aRFS may have added an entry.
+	 */
+	first_acl = input->acl_fltr && !hw->acl_fltr_cnt[input->flow_type];
+	/* Publish the count before flushing: from now on
+	 * ice_arfs_is_perfect_flow_set() blocks this flow type, and the
+	 * flush taking arfs_lock below orders this update before aRFS's
+	 * locked re-check in ice_rx_flow_steer(). Entries added before that
+	 * would otherwise keep overriding this ACL rule's queue action, so
+	 * flush them.
+	 */
 	ice_ntuple_update_cntrs(hw, input, true);
+	if (first_acl)
+		ice_arfs_flush_fltrs_by_flow_type(pf, input->flow_type);
 	return 0;
 }
 
@@ -2424,9 +2559,11 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	struct device *dev;
 	struct ice_pf *pf;
 	struct ice_hw *hw;
+	bool acl_conflict;
 	int fltrs_needed;
 	u32 max_location;
 	u16 tunnel_port;
+	bool acl_avail;
 	int ret;
 
 	if (!vsi)
@@ -2464,9 +2601,20 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		return -ENOSPC;
 	}
 
-	/* ACL filter */
-	if (test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
-	    READ_ONCE(hw->acl_max_fltr) && ice_is_acl_filter(fsp)) {
+	/* ACL filter, or this filter would cause an input set conflict with
+	 * existing FD filters
+	 */
+	acl_avail = test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
+		    READ_ONCE(hw->acl_max_fltr);
+	acl_conflict = false;
+	if (acl_avail && !ice_is_acl_filter(fsp)) {
+		ret = ice_fdir_has_input_set_conflict(pf, fsp, &userdata,
+						      &acl_conflict);
+		if (ret)
+			return ret;
+	}
+
+	if (acl_avail && (ice_is_acl_filter(fsp) || acl_conflict)) {
 		/* The ACL programming path does not honor flex byte
 		 * (user-def) constraints. Routing a flex filter to ACL would
 		 * silently drop the flex match and offload a much broader
@@ -2477,7 +2625,15 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 			return -EOPNOTSUPP;
 		}
 
-		return ice_acl_add_rule_ethtool(vsi, cmd);
+		ret = ice_acl_add_rule_ethtool(vsi, cmd);
+		if (!ret && acl_conflict)
+			dev_dbg(dev, "ntuple filter at location %u offloaded to ACL instead of Flow Director\n",
+				fsp->location);
+		else if (!ret)
+			dev_dbg(dev, "ntuple filter at location %u offloaded to ACL\n",
+				fsp->location);
+
+		return ret;
 	}
 
 	/* Only fdir filters below */
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 00a3420bb3c5..1e7ac651f099 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -4978,6 +4978,7 @@ int ice_init_dev(struct ice_pf *pf)
 
 	mutex_init(&pf->dplls.lock);
 	init_rwsem(&pf->dplls.health_notify_rwsem);
+	mutex_init(&pf->arfs_sync_lock);
 
 	ice_start_service_task(pf);
 
@@ -4989,6 +4990,7 @@ void ice_deinit_dev(struct ice_pf *pf)
 	ice_service_task_stop(pf);
 
 	mutex_destroy(&pf->dplls.lock);
+	mutex_destroy(&pf->arfs_sync_lock);
 
 	/* Service task is already stopped, so call reset directly. */
 	ice_reset(&pf->hw, ICE_RESET_PFR);
-- 
2.56.1

