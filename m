Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB15606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SuN/WuoK;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jwBLwMmZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5670D81F7E;
	Tue, 15 Dec 2026 19:15:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H144SS-zgU1I; Tue, 15 Dec 2026 19:15:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 000DB8186B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362152;
	b=bcptBjCrD4d9+JlLypjnoVBGCRyT2gkBV3CCeh5ZUUaSEvnDX+MFSNSSTCI121eACUf5
	 HDtRXpNnA9rK/XmkBENNwm+QRGcajhHAVyAj8M96IReuto2PzabpzThYlGHja0soLv/pt
	 HNIOwt7Gfr1BYncRljF5ILAXyBk4td5LjziBO+/XguEjT2KvvEtEWCgQZVWhtclaSOn/G
	 qR3t1Wq8SCpRDgqY244amFs3ytwLzQkoKslZR9T8MMjoBijyApd/WcoTerIwwhoTaSUM2
	 O7lLvfurjrYz+L1Gg9Ypg0AN6bHvQGPm1APv8uqBIHBs61Bs6eJFA0m2K2zuJAExyqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362152;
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
	bh=7yLI9mLu1N1KicLm8RYKND6Q3hU9oEPdVnXvpd3/8tg=;
	b=mjpa8Og8m8xM8KvJ/C4O2cX6Ds9TCv7xCPMP86lVYwVa91THNIVZsYKHeDGNmG8620Wp
	 /Bv9b63VdJvGOfLxRgiXK4/dhkXKoa6KiDpi5D/tosm9rD7ndz32sG9S1+xKb/74nEwN1
	 gIv/XlDfjMGRMrg99pjVq5t8q7P9VQPYVb9bakZviQkEv3LcrEBQM/zoLxQXos/Pv2jEv
	 ghNptLWQZ6/3eE4OeY58oziLQ1YUd17P0STCx3b1zekNXMmNq1/y2yhLo7TjfiCulIckd
	 jzBPNWq5IGnWwyv9nSx7ToZraGO5+2bURMmyH5i+q5QFVP9q1gHllEBTgd7s3Rp1MKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362152;
	bh=7yLI9mLu1N1KicLm8RYKND6Q3hU9oEPdVnXvpd3/8tg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SuN/WuoKTCYVR0Kw1aB3XWbFsBuBkGnVfjqlgrjsytPo+Tw7GhrdHD+KS15BWGhJY
	 SHgkEchK3bkcPW9XerXF+CffrNCjiZ0xmQhop1y0JWU9/AZV53jKPnLomYCmeFuK8W
	 XXTXiOLAAd0xGL+lINvETqxrNvB0HNUJRGhhvw36YYpbz6PKcF241hppeYdfqJjFAC
	 BuFDEMBDr9FJe57AApMXGa4qiZrrGX5b64ZeKxZxx6Rqm9gK91YKLIGp8ItcOmWnyz
	 JedOtkDV42zzSI/zu7YMYFcwbwwGG4Qb/2O68juGQ9D20EHt8f+VTVZQwLBmvDeG52
	 iNDz0qwKo0KCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 000DB8186B;
	Tue, 15 Dec 2026 19:15:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D32E105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 63E7F40652
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xxe1O3u8Vh1a for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:15:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A87D440B5C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=jwBLwMmZ
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A87D440B5C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362144; x=1828898144;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7yLI9mLu1N1KicLm8RYKND6Q3hU9oEPdVnXvpd3/8tg=;
 b=jwBLwMmZS7R8F2xe+hwPIftPHjdvWWBhYM8nB/rING2DxqInYQP6ab+/
 M/NXcRV8ElqlE7W4c+B0Q9s1Ows7T+fAS/OSWBydMa/JrEELl5FzzPGo4
 uhpRkFCmAUcMfuPuDAQC4exuRN/LAzkYnXl8vex4A/WTj92MgO+jFKfND
 6rxH3RH9PWgQClOyG6M9g/SblOtiTDGKKFLQvOMKMTfTT/Xx2+qEU6+7q
 SHlJWqNvml/kbpi19Rm3bnC8RLLeMAlLn6xN/1pYTEPP0CVOUX3Qc15w5
 dZ+NVpGiWmJBiafCw+DG+Ge6oAqUg2mhe9UtjBFviO38ztCQUytcQOJG1 A==;
X-CSE-ConnectionGUID: +XocL2mrSXK/Pt+lltxTTQ==
X-CSE-MsgGUID: dWgw/9bET9uEEDJkwtIatQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445668"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6445668"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:15:44 -0800
X-CSE-ConnectionGUID: dVxtXwxESpOrUO3fY89A2g==
X-CSE-MsgGUID: knUGnTCGSdqU27w4QREFRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17319109"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 11:15:38 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 2AA2B32EB1;
 Tue, 15 Dec 2026 19:15:37 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Real Valiquette <real.valiquette@intel.com>,
 Chinh Cao <chinh.t.cao@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v6 10/13] ice: program ACL entry
Date: Tue, 15 Dec 2026 20:15:26 +0100
Message-ID: <20261215191529.23032-11-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Real Valiquette <real.valiquette@intel.com>

Complete the filter programming process. Set the flow entry and action into
the scenario and write it to hardware.

This adds the ACL core only: ACL rules are not yet accepted from ethtool.
The dispatch of ntuple rules to ACL is added together with reset recovery
and the NTUPLE feature toggle in a later patch.

ACL TCAM precedence does not follow the ethtool location-based rule
ordering, so a new rule that could match the same packets as an existing
rule of the same flow type is rejected: an ACL rule overlapping an existing
ACL or Flow Director rule, and a Flow Director rule overlapping an existing
ACL rule. Configurations without ACL rules are unaffected. ACL rules with a
VLAN match (FLOW_EXT vlan-etype/vlan) are rejected as unsupported, since
the ACL key does not include VLAN fields.

Programmed ACL entries now also have to be torn down on reset and
unload: ice_free_flow_profs() uses a new ice_flow_free_prof_entries()
helper, which removes each entry from HW and frees its SW state even
if the removal fails (e.g. the AdminQ is unavailable during
CORER/GLOBR/EMPR). ice_remove() also frees the ACL flow profiles in the
recovery-mode branch, where recovery firmware may reject the AdminQ
commands and leave flow entries behind. ice_prepare_for_reset() and
ice_init_acl() take hw->fdir_fltr_lock around ice_clear_hw_tbls() and the
ACL table/scenario creation respectively, so that the ethtool ACL path,
which holds flow entry handles under that lock, cannot race with them.
ice_flow_rem_prof_sync() no longer frees a profile whose entries could
not be removed. When the last PF drops a profile,
ice_flow_acl_disassoc_scen() resets that profile's shared extraction
sequence state under the same change lock that serializes
ice_flow_acl_set_xtrct_seq() across PFs.

An ACL entry whose HW removal failed part-way is flagged and never reused
in place, so re-adding the same rule programs a fresh entry.

Co-developed-by: Chinh Cao <chinh.t.cao@intel.com>
Signed-off-by: Chinh Cao <chinh.t.cao@intel.com>
Signed-off-by: Real Valiquette <real.valiquette@intel.com>
Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice.h          |   6 +
 drivers/net/ethernet/intel/ice/ice_acl.h      |  15 +
 drivers/net/ethernet/intel/ice/ice_acl_ctrl.c | 277 ++++++++++++
 drivers/net/ethernet/intel/ice/ice_acl_main.c | 190 ++++++++-
 drivers/net/ethernet/intel/ice/ice_acl_main.h |   2 +
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 153 +++++--
 .../net/ethernet/intel/ice/ice_flex_pipe.c    |   8 +-
 .../net/ethernet/intel/ice/ice_flex_pipe.h    |   1 +
 drivers/net/ethernet/intel/ice/ice_flow.c     | 400 +++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice_flow.h     |  13 +
 drivers/net/ethernet/intel/ice/ice_main.c     |  22 +-
 11 files changed, 1021 insertions(+), 66 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 06d7072a15a4..2f53d2033cfa 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -1045,6 +1045,7 @@ int
 ice_get_fdir_fltr_ids(struct ice_hw *hw, struct ethtool_rxnfc *cmd,
 		      u32 *rule_locs);
 void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx);
+void ice_acl_rem_flow(struct ice_hw *hw, enum ice_fltr_ptype flow);
 void ice_acl_rem_flows(struct ice_hw *hw);
 void ice_fdir_release_flows(struct ice_hw *hw);
 void ice_fdir_replay_flows(struct ice_hw *hw);
@@ -1070,6 +1071,11 @@ void ice_aq_prep_for_event(struct ice_pf *pf, struct ice_aq_task *task,
 			   u16 opcode);
 int ice_aq_wait_for_event(struct ice_pf *pf, struct ice_aq_task *task,
 			  unsigned long timeout);
+int ice_ntuple_update_list_entry(struct ice_pf *pf,
+				 struct ice_ntuple_fltr *input, int fltr_idx);
+int __ice_ntuple_update_list_entry(struct ice_pf *pf,
+				   struct ice_ntuple_fltr *input,
+				   int fltr_idx);
 int ice_open(struct net_device *netdev);
 int ice_open_internal(struct net_device *netdev);
 int ice_stop(struct net_device *netdev);
diff --git a/drivers/net/ethernet/intel/ice/ice_acl.h b/drivers/net/ethernet/intel/ice/ice_acl.h
index c012710031cf..bb99395e6235 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl.h
+++ b/drivers/net/ethernet/intel/ice/ice_acl.h
@@ -46,6 +46,7 @@ struct ice_acl_tbl {
 	DECLARE_BITMAP(avail, ICE_AQC_ACL_ALLOC_UNITS);
 };
 
+#define ICE_MAX_ACL_TCAM_ENTRY (ICE_AQC_ACL_TCAM_DEPTH * ICE_AQC_ACL_SLICES)
 enum ice_acl_entry_prio {
 	ICE_ACL_PRIO_LOW = 0,
 	ICE_ACL_PRIO_NORMAL,
@@ -78,6 +79,11 @@ struct ice_acl_scen {
 	 * participate in this scenario
 	 */
 	DECLARE_BITMAP(act_mem_bitmap, ICE_AQC_MAX_ACTION_MEMORIES);
+
+	/* If nth bit of entry_bitmap is set, then nth entry is
+	 * currently allocated/in-use in this scenario
+	 */
+	DECLARE_BITMAP(entry_bitmap, ICE_MAX_ACL_TCAM_ENTRY);
 	u16 first_idx[ICE_ACL_MAX_PRIO];
 	u16 last_idx[ICE_ACL_MAX_PRIO];
 
@@ -142,5 +148,14 @@ int ice_aq_update_acl_scen(struct ice_hw *hw, u16 scen_id,
 			   struct ice_aqc_acl_scen *buf, struct ice_sq_cd *cd);
 int ice_aq_query_acl_scen(struct ice_hw *hw, u16 scen_id,
 			  struct ice_aqc_acl_scen *buf, struct ice_sq_cd *cd);
+int ice_acl_add_entry(struct ice_hw *hw, struct ice_acl_scen *scen,
+		      enum ice_acl_entry_prio prio, u8 *keys, u8 *inverts,
+		      struct ice_acl_act_entry *acts, u8 acts_cnt,
+		      u16 *entry_idx);
+int ice_acl_prog_act(struct ice_hw *hw, struct ice_acl_scen *scen,
+		     struct ice_acl_act_entry *acts, u8 acts_cnt,
+		     u16 entry_idx);
+int ice_acl_rem_entry(struct ice_hw *hw, struct ice_acl_scen *scen,
+		      u16 entry_idx);
 
 #endif /* _ICE_ACL_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
index 12f66bae14f7..a868c5374a05 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
+++ b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
@@ -6,6 +6,11 @@
 /* Determine the device-wide TCAM index of device-wide linear entry index 'e' */
 #define ICE_ACL_TBL_TCAM_IDX(e) ((e) / ICE_AQC_ACL_TCAM_DEPTH)
 
+/* Determine the entry index within the TCAM */
+#define ICE_ACL_TBL_TCAM_ENTRY_IDX(e) ((e) % ICE_AQC_ACL_TCAM_DEPTH)
+
+#define ICE_ACL_SCEN_ENTRY_INVAL 0xFFFF
+
 /**
  * ice_acl_init_entry - initialize ACL entry
  * @scen: pointer to the scenario struct
@@ -29,6 +34,51 @@ static void ice_acl_init_entry(struct ice_acl_scen *scen)
 	scen->last_idx[ICE_ACL_PRIO_HIGH] = scen->num_entry / 4 - 1;
 }
 
+/**
+ * ice_acl_scen_assign_entry_idx - find index of an available entry in scenario
+ * @scen: pointer to the scenario struct
+ * @prio: the priority of the flow entry being allocated
+ *
+ * Return: entry index on success, ICE_ACL_SCEN_ENTRY_INVAL on error
+ */
+static u16 ice_acl_scen_assign_entry_idx(struct ice_acl_scen *scen,
+					 enum ice_acl_entry_prio prio)
+{
+	u16 first_idx, last_idx, i;
+	s8 step;
+
+	if (prio >= ICE_ACL_MAX_PRIO)
+		return ICE_ACL_SCEN_ENTRY_INVAL;
+
+	first_idx = scen->first_idx[prio];
+	last_idx = scen->last_idx[prio];
+	step = first_idx <= last_idx ? 1 : -1;
+
+	for (i = first_idx; i != last_idx + step; i += step)
+		if (!test_and_set_bit(i, scen->entry_bitmap))
+			return i;
+
+	return ICE_ACL_SCEN_ENTRY_INVAL;
+}
+
+/**
+ * ice_acl_scen_free_entry_idx - mark an entry as available in a scenario
+ * @scen: pointer to the scenario struct
+ * @idx: the index of the flow entry being de-allocated
+ *
+ * Return: 0 on success, negative on error
+ */
+static int ice_acl_scen_free_entry_idx(struct ice_acl_scen *scen, u16 idx)
+{
+	if (idx >= scen->num_entry)
+		return -EINVAL;
+
+	if (!test_and_clear_bit(idx, scen->entry_bitmap))
+		return -ENOENT;
+
+	return 0;
+}
+
 /**
  * ice_acl_tbl_calc_end_idx - get end ACL entry index
  * @start: start index of the TCAM entry of this partition
@@ -907,3 +957,230 @@ void ice_acl_destroy_tbl(struct ice_hw *hw)
 	kfree(hw->acl_tbl);
 	hw->acl_tbl = NULL;
 }
+
+/**
+ * ice_acl_add_entry - Add a flow entry to ACL scenario
+ * @hw: pointer to the HW struct
+ * @scen: scenario to add the entry to
+ * @prio: priority level of the entry being added
+ * @keys: buffer of the value of the key to be programmed to the ACL entry
+ * @inverts: buffer of the value of the key inverts to be programmed
+ * @acts: pointer to a buffer containing formatted actions
+ * @acts_cnt: indicates the number of actions stored in "acts"
+ * @entry_idx: returned scenario relative index of the added flow entry
+ *
+ * Given an ACL table and a scenario, to add the specified key and key invert
+ * to an available entry in the specified scenario.
+ * The "keys" and "inverts" buffers must be of the size which is the same as
+ * the scenario's width
+ *
+ * Return: 0 on success, negative on error
+ */
+int ice_acl_add_entry(struct ice_hw *hw, struct ice_acl_scen *scen,
+		      enum ice_acl_entry_prio prio, u8 *keys, u8 *inverts,
+		      struct ice_acl_act_entry *acts, u8 acts_cnt,
+		      u16 *entry_idx)
+{
+	u8 entry_tcam, num_cscd, offset;
+	struct ice_aqc_acl_data buf = {};
+	int err = 0;
+	u16 idx;
+
+	if (!scen)
+		return -ENOENT;
+
+	*entry_idx = ice_acl_scen_assign_entry_idx(scen, prio);
+	if (*entry_idx >= scen->num_entry) {
+		*entry_idx = 0;
+		return -ENOSPC;
+	}
+
+	/* Determine number of cascaded TCAMs */
+	num_cscd = DIV_ROUND_UP(scen->width, ICE_AQC_ACL_KEY_WIDTH_BYTES);
+
+	entry_tcam = ICE_ACL_TBL_TCAM_IDX(scen->start);
+	idx = ICE_ACL_TBL_TCAM_ENTRY_IDX(scen->start + *entry_idx);
+
+	/* Program the action memory before completing the cascaded TCAM
+	 * match below, so the entry never matches in hardware with a
+	 * stale/NOP action.
+	 */
+	err = ice_acl_prog_act(hw, scen, acts, acts_cnt, *entry_idx);
+	if (err)
+		goto out;
+
+	for (u8 i = 0; i < num_cscd; i++) {
+		/* If the key spans more than one TCAM in the case of cascaded
+		 * TCAMs, the key and key inverts need to be properly split
+		 * among TCAMs. E.g. bytes 0 - 4 go to an index in the first
+		 * TCAM and bytes 5 - 9 go to the same index in the next TCAM,
+		 * etc. If the entry spans more than one TCAM in a cascaded TCAM
+		 * mode, the programming of the entries in the TCAMs must be in
+		 * reversed order - the TCAM entry of the rightmost TCAM should
+		 * be programmed first; the TCAM entry of the leftmost TCAM
+		 * should be programmed last.
+		 */
+		offset = num_cscd - i - 1;
+		memcpy(&buf.entry_key.val,
+		       &keys[offset * sizeof(buf.entry_key.val)],
+		       sizeof(buf.entry_key.val));
+		memcpy(&buf.entry_key_invert.val,
+		       &inverts[offset * sizeof(buf.entry_key_invert.val)],
+		       sizeof(buf.entry_key_invert.val));
+		err = ice_aq_program_acl_entry(hw, entry_tcam + offset, idx,
+					       &buf, NULL);
+		if (err) {
+			ice_debug(hw, ICE_DBG_ACL, "aq program acl entry failed status: %d\n",
+				  err);
+			goto out;
+		}
+	}
+
+out:
+	if (err) {
+		/* Best-effort HW invalidation. Nothing tracks this index after
+		 * a failed add, so keeping it allocated would leak the slot
+		 * without removing a stale HW entry. Release it even if
+		 * invalidation failed; the next add reuses and overwrites it.
+		 */
+		if (ice_acl_rem_entry(hw, scen, *entry_idx))
+			ice_acl_scen_free_entry_idx(scen, *entry_idx);
+		*entry_idx = 0;
+	}
+
+	return err;
+}
+
+/**
+ * ice_acl_prog_act - Program a scenario's action memory
+ * @hw: pointer to the HW struct
+ * @scen: scenario to add the entry to
+ * @acts: pointer to a buffer containing formatted actions
+ * @acts_cnt: indicates the number of actions stored in "acts"
+ * @entry_idx: scenario relative index of the added flow entry
+ *
+ * Return: 0 on success, negative on error
+ */
+int ice_acl_prog_act(struct ice_hw *hw, struct ice_acl_scen *scen,
+		     struct ice_acl_act_entry *acts, u8 acts_cnt, u16 entry_idx)
+{
+	u8 entry_tcam, num_cscd, i, actx_idx = 0;
+	struct ice_aqc_actpair act_buf = {};
+	int err = 0;
+	u16 idx;
+
+	if (entry_idx >= scen->num_entry)
+		return -ENOSPC;
+
+	/* Determine number of cascaded TCAMs */
+	num_cscd = DIV_ROUND_UP(scen->width, ICE_AQC_ACL_KEY_WIDTH_BYTES);
+
+	entry_tcam = ICE_ACL_TBL_TCAM_IDX(scen->start);
+	idx = ICE_ACL_TBL_TCAM_ENTRY_IDX(scen->start + entry_idx);
+
+	for_each_set_bit(i, scen->act_mem_bitmap, ICE_AQC_MAX_ACTION_MEMORIES) {
+		struct ice_acl_act_mem *mem = &hw->acl_tbl->act_mems[i];
+
+		if (actx_idx >= acts_cnt)
+			break;
+		if (mem->member_of_tcam >= entry_tcam &&
+		    mem->member_of_tcam < entry_tcam + num_cscd) {
+			memcpy(&act_buf.act[0], &acts[actx_idx],
+			       sizeof(struct ice_acl_act_entry));
+
+			if (++actx_idx < acts_cnt) {
+				memcpy(&act_buf.act[1], &acts[actx_idx],
+				       sizeof(struct ice_acl_act_entry));
+			}
+
+			err = ice_aq_program_actpair(hw, i, idx, &act_buf,
+						     NULL);
+			if (err) {
+				ice_debug(hw, ICE_DBG_ACL, "program actpair failed status: %d\n",
+					  err);
+				break;
+			}
+			actx_idx++;
+		}
+	}
+
+	if (!err && actx_idx < acts_cnt)
+		err = -ENOSPC;
+
+	return err;
+}
+
+/**
+ * ice_acl_rem_entry - Remove a flow entry from an ACL scenario
+ * @hw: pointer to the HW struct
+ * @scen: scenario to remove the entry from
+ * @entry_idx: the scenario-relative index of the flow entry being removed
+ *
+ * Return: 0 on success, negative on error
+ */
+int ice_acl_rem_entry(struct ice_hw *hw, struct ice_acl_scen *scen,
+		      u16 entry_idx)
+{
+	struct ice_aqc_actpair act_buf = {};
+	struct ice_aqc_acl_data buf;
+	u8 entry_tcam, num_cscd, i;
+	int err = 0;
+	u16 idx;
+
+	if (!scen)
+		return -ENOENT;
+
+	if (entry_idx >= scen->num_entry)
+		return -ENOSPC;
+
+	if (!test_bit(entry_idx, scen->entry_bitmap))
+		return -ENOENT;
+
+	/* Determine number of cascaded TCAMs */
+	num_cscd = DIV_ROUND_UP(scen->width, ICE_AQC_ACL_KEY_WIDTH_BYTES);
+
+	entry_tcam = ICE_ACL_TBL_TCAM_IDX(scen->start);
+	idx = ICE_ACL_TBL_TCAM_ENTRY_IDX(scen->start + entry_idx);
+
+	/* Invalidate the action pairs before the TCAM rows: while the key
+	 * still matches but the action pairs are already zeroed (mdid 0,
+	 * NOP), a match leaves the packet to the normal Rx path (FD/RSS);
+	 * it is neither dropped nor steered. This is preferred over a key
+	 * that still matches with the stale actions if every TCAM row
+	 * invalidation failed. Either way the rule is no longer enforced,
+	 * and the entry is flagged acl_hw_stale on error so that it is not
+	 * reused in place.
+	 */
+	for_each_set_bit(i, scen->act_mem_bitmap, ICE_AQC_MAX_ACTION_MEMORIES) {
+		struct ice_acl_act_mem *mem = &hw->acl_tbl->act_mems[i];
+
+		if (mem->member_of_tcam >= entry_tcam &&
+		    mem->member_of_tcam < entry_tcam + num_cscd) {
+			/* Invalidate allocated action pairs */
+			int aq_err = ice_aq_program_actpair(hw, i, idx,
+							    &act_buf, NULL);
+			if (aq_err) {
+				dev_warn(ice_hw_to_dev(hw), "AQ program ACL action pair failed, status: %d\n",
+					 aq_err);
+				err = aq_err;
+			}
+		}
+	}
+
+	/* invalidate the flow entry */
+	memset(&buf, 0, sizeof(buf));
+	for (i = 0; i < num_cscd; i++) {
+		int aq_err = ice_aq_program_acl_entry(hw, entry_tcam + i, idx,
+						      &buf, NULL);
+		if (aq_err) {
+			dev_warn(ice_hw_to_dev(hw), "AQ program ACL entry failed, status: %d\n",
+				 aq_err);
+			err = aq_err;
+		}
+	}
+
+	if (!err)
+		err = ice_acl_scen_free_entry_idx(scen, entry_idx);
+
+	return err;
+}
diff --git a/drivers/net/ethernet/intel/ice/ice_acl_main.c b/drivers/net/ethernet/intel/ice/ice_acl_main.c
index 84253cca2d17..c777d649a0d7 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_acl_main.c
@@ -297,13 +297,67 @@ ice_acl_comp_rules(struct ice_ntuple_fltr *a, struct ice_ntuple_fltr *b)
 }
 
 /**
- * ice_acl_is_dup_fltr - test if an ACL filter is already in the list
+ * ice_acl_rules_overlap - test if two ACL filters of one flow type overlap
+ * @a: first ACL filter
+ * @b: second ACL filter
+ *
+ * Only the match fields of the ACL filters themselves are compared. Flow
+ * Director filters of flow type ether, which also match IPv4 packets, are
+ * not considered.
+ *
+ * Return: true if some packet exists that matches both a's and b's masked
+ * values, false otherwise
+ */
+static bool
+ice_acl_rules_overlap(struct ice_ntuple_fltr *a, struct ice_ntuple_fltr *b)
+{
+	bool base_overlap;
+
+	if (a->flow_type != b->flow_type)
+		return false;
+
+	base_overlap = !((a->ip.v4.dst_ip ^ b->ip.v4.dst_ip) &
+			 a->mask.v4.dst_ip & b->mask.v4.dst_ip) &&
+		       !((a->ip.v4.src_ip ^ b->ip.v4.src_ip) &
+			 a->mask.v4.src_ip & b->mask.v4.src_ip);
+
+	switch (a->flow_type) {
+	case ICE_FLTR_PTYPE_NONF_IPV4_TCP:
+	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
+	case ICE_FLTR_PTYPE_NONF_IPV4_SCTP:
+		return base_overlap &&
+		       !((a->ip.v4.dst_port ^ b->ip.v4.dst_port) &
+			 a->mask.v4.dst_port & b->mask.v4.dst_port) &&
+		       !((a->ip.v4.src_port ^ b->ip.v4.src_port) &
+			 a->mask.v4.src_port & b->mask.v4.src_port);
+	case ICE_FLTR_PTYPE_NONF_IPV4_OTHER:
+		return base_overlap &&
+		       !((a->ip.v4.l4_header ^ b->ip.v4.l4_header) &
+			 a->mask.v4.l4_header & b->mask.v4.l4_header) &&
+		       !((a->ip.v4.proto ^ b->ip.v4.proto) &
+			 a->mask.v4.proto & b->mask.v4.proto) &&
+		       !((a->ip.v4.ip_ver ^ b->ip.v4.ip_ver) &
+			 a->mask.v4.ip_ver & b->mask.v4.ip_ver) &&
+		       !((a->ip.v4.tos ^ b->ip.v4.tos) &
+			 a->mask.v4.tos & b->mask.v4.tos);
+	default:
+		return false;
+	}
+}
+
+/**
+ * ice_acl_is_dup_fltr - test if an ACL filter is a duplicate or overlaps
  * @hw: hardware data structure
  * @input: ACL filter to check
  *
- * Return: true if a filter with identical match criteria (same flow type,
- * values, and masks) already exists, unless it is at the same location with a
- * different queue (an update)
+ * The HW ACL TCAM precedence does not follow the ethtool location-based
+ * rule-ordering contract, so a rule that overlaps an existing ACL or Flow
+ * Director rule of the same flow type cannot be ordered correctly and is
+ * rejected, same as an exact duplicate.
+ *
+ * Return: true if a filter with identical or overlapping match criteria
+ * (same flow type, values and masks) already exists, unless it is at the
+ * same location (an update), false otherwise
  */
 static bool
 ice_acl_is_dup_fltr(struct ice_hw *hw, struct ice_ntuple_fltr *input)
@@ -311,21 +365,40 @@ ice_acl_is_dup_fltr(struct ice_hw *hw, struct ice_ntuple_fltr *input)
 	struct ice_ntuple_fltr *rule;
 
 	list_for_each_entry(rule, &hw->fdir_list_head, fltr_node) {
-		if (!rule->acl_fltr)
+		/* Replacing the rule at the same location is an update, not
+		 * a duplicate or an overlap - skip it.
+		 */
+		if (rule->fltr_id == input->fltr_id)
 			continue;
 
-		if (!ice_acl_comp_rules(rule, input))
-			continue;
+		if (ice_acl_comp_rules(rule, input) ||
+		    ice_acl_rules_overlap(rule, input))
+			return true;
+	}
 
-		/* At this point rule and input have same match criteria.
-		 * Same location with a different queue is an update, not a
-		 * duplicate - skip it. Everything else is a duplicate.
-		 */
-		if (rule->fltr_id == input->fltr_id &&
-		    rule->q_index != input->q_index)
+	return false;
+}
+
+/**
+ * ice_acl_fltr_overlaps_acl - test if a filter overlaps an existing ACL rule
+ * @hw: hardware data structure
+ * @input: filter to check
+ *
+ * Caller holds hw->fdir_fltr_lock.
+ *
+ * Return: true if input overlaps an existing ACL rule of the same flow type,
+ * false otherwise
+ */
+bool ice_acl_fltr_overlaps_acl(struct ice_hw *hw, struct ice_ntuple_fltr *input)
+{
+	struct ice_ntuple_fltr *rule;
+
+	list_for_each_entry(rule, &hw->fdir_list_head, fltr_node) {
+		if (!rule->acl_fltr || rule->fltr_id == input->fltr_id)
 			continue;
 
-		return true;
+		if (ice_acl_rules_overlap(rule, input))
+			return true;
 	}
 
 	return false;
@@ -340,15 +413,16 @@ ice_acl_is_dup_fltr(struct ice_hw *hw, struct ice_ntuple_fltr *input)
  */
 int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 {
+	enum ice_fltr_ptype old_flow = ICE_FLTR_PTYPE_NONF_NONE;
 	struct ice_flow_action acts[ICE_ACL_NUM_ACT];
 	struct ethtool_rx_flow_spec *fsp;
 	struct ice_acl_hw_prof *hw_prof;
-	struct ice_ntuple_fltr *input;
+	struct ice_ntuple_fltr *input, *old_fltr;
+	u64 entry_h = 0, old_entry_h;
 	enum ice_fltr_ptype flow;
 	struct device *dev;
 	struct ice_pf *pf;
 	struct ice_hw *hw;
-	u64 entry_h = 0;
 	int err;
 
 	pf = vsi->back;
@@ -357,6 +431,15 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 
 	fsp = (struct ethtool_rx_flow_spec *)&cmd->fs;
 
+	/* ACL key does not include VLAN fields; refuse instead of silently
+	 * offloading a broader rule than requested.
+	 */
+	if ((fsp->flow_type & FLOW_EXT) &&
+	    (fsp->m_ext.vlan_etype || fsp->m_ext.vlan_tci)) {
+		dev_info(dev, "Failed to add filter. VLAN match is not supported for ACL filters.\n");
+		return -EOPNOTSUPP;
+	}
+
 	err = ice_acl_prof_add_ethtool(pf, fsp);
 	if (err)
 		return err;
@@ -382,13 +465,17 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		goto free_input;
 	}
 
+	/* Hold fdir_fltr_lock across the whole find/add/update/remove
+	 * sequence so a reset cannot free ACL flow entries out from under
+	 * this path while it still holds their handles.
+	 */
 	mutex_lock(&hw->fdir_fltr_lock);
+
 	if (ice_acl_is_dup_fltr(hw, input)) {
-		mutex_unlock(&hw->fdir_fltr_lock);
+		dev_info(dev, "Failed to add filter. Rule overlaps an existing ACL or FDir rule of the same flow type.\n");
 		err = -EINVAL;
-		goto free_input;
+		goto unlock;
 	}
-	mutex_unlock(&hw->fdir_fltr_lock);
 
 	memset(&acts, 0, sizeof(acts));
 	if (fsp->ring_cookie == RX_CLS_FLOW_DISC)
@@ -402,16 +489,79 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	flow = ice_ethtool_flow_to_fltr(fsp->flow_type & ~FLOW_EXT);
 	hw_prof = hw->acl_prof[flow];
 
+	/* Look up existing HW entry before adding/replacing, so we can
+	 * remove it if the new entry has different match data and a fresh
+	 * TCAM slot was allocated instead of updating in place.
+	 */
+	old_entry_h = ice_flow_find_entry(hw, ICE_BLK_ACL, fsp->location);
+
+	/* Cache the old filter's flow type now. For an ACL->ACL replacement
+	 * __ice_ntuple_update_list_entry() frees old_fltr but does not
+	 * release the old flow type's ACL profile. Release it ourselves
+	 * below once the old entry has been removed, if no filter of that
+	 * type is left.
+	 */
+	old_fltr = ice_fdir_find_fltr_by_idx(hw, fsp->location);
+	if (old_fltr && old_fltr->acl_fltr && old_fltr->flow_type != flow)
+		old_flow = old_fltr->flow_type;
+
 	err = ice_flow_add_entry(hw, ICE_BLK_ACL, hw_prof->prof_id,
 				 fsp->location, vsi->idx, ICE_FLOW_PRIO_NORMAL,
 				 input, acts, ICE_ACL_NUM_ACT, &entry_h);
 	if (err) {
 		dev_err(dev, "Could not add flow entry %d\n", flow);
-		goto free_input;
+		goto unlock;
 	}
 
+	input->acl_fltr = true;
+
+	/* input struct is added to the HW filter list. HW may already run
+	 * the new action (in-place update), so don't bail out on a pending
+	 * reset here: keep SW in sync with HW, the reset replays the list.
+	 */
+	err = __ice_ntuple_update_list_entry(pf, input, fsp->location);
+	if (err)
+		goto del_entry;
+
+	/* Sweep every stale entry at this location (same ID), keeping only
+	 * the one this call just added/updated. A previous replacement may
+	 * have left a stale duplicate behind if its removal failed; this
+	 * retries it alongside the one from this call. The SW filter list
+	 * already points at the new entry, so do not unwind on failure.
+	 * An AdminQ failure here leaves the stale entry tracked in the
+	 * profile (same ID, TCAM slot still allocated) and possibly still
+	 * matching with its old action; it is retried on the next update or
+	 * delete of this location, and freed when the flow type's profile
+	 * is removed or on reset. Warn so the user knows.
+	 */
+	err = ice_flow_rem_entries_by_id(hw, ICE_BLK_ACL, fsp->location,
+					 entry_h);
+	if (err && err != -ENOENT)
+		dev_warn(dev, "Failed to remove stale ACL entry for location %u\n",
+			 fsp->location);
+	err = 0;
+
+	/* The old rule was the last one of its flow type; release that
+	 * flow type's profile now that its stale entry has been removed.
+	 */
+	if (old_flow != ICE_FLTR_PTYPE_NONF_NONE && !hw->acl_fltr_cnt[old_flow])
+		ice_acl_rem_flow(hw, old_flow);
+
+	mutex_unlock(&hw->fdir_fltr_lock);
+
 	return 0;
 
+del_entry:
+	/* On an in-place update entry_h is the pre-existing entry, still
+	 * owned by the filter already in the list; only remove it here if
+	 * it was freshly allocated for this request.
+	 */
+	if (entry_h != old_entry_h)
+		ice_flow_rem_entry(hw, ICE_BLK_ACL, entry_h);
+
+unlock:
+	mutex_unlock(&hw->fdir_fltr_lock);
+
 free_input:
 	kfree(input);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_acl_main.h b/drivers/net/ethernet/intel/ice/ice_acl_main.h
index 6665af2e7053..b3edbd25c9f1 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl_main.h
+++ b/drivers/net/ethernet/intel/ice/ice_acl_main.h
@@ -6,4 +6,6 @@
 #include "ice.h"
 #include <linux/ethtool.h>
 int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
+bool ice_acl_fltr_overlaps_acl(struct ice_hw *hw,
+			       struct ice_ntuple_fltr *input);
 #endif /* _ICE_ACL_MAIN_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index db3a969ac172..9dfff754588f 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -419,33 +419,45 @@ ice_fdir_rem_flow(struct ice_hw *hw, enum ice_block blk,
 }
 
 /**
- * ice_acl_rem_flows - remove ACL flow profiles and all their entries
+ * ice_acl_rem_flow - remove the ACL flow profile of one flow type
  * @hw: hardware structure containing the filter list
+ * @flow: flow type whose ACL profile should be removed
  */
-void ice_acl_rem_flows(struct ice_hw *hw)
+void ice_acl_rem_flow(struct ice_hw *hw, enum ice_fltr_ptype flow)
 {
+	struct ice_acl_hw_prof *prof;
+	int err;
+
 	if (!hw->acl_prof)
 		return;
 
-	for (enum ice_fltr_ptype flow = ICE_FLTR_PTYPE_NONF_NONE;
-	     flow < ICE_FLTR_PTYPE_MAX; flow++) {
-		struct ice_acl_hw_prof *prof;
-		int err;
+	prof = hw->acl_prof[flow];
+	if (!prof || !prof->seg)
+		return;
 
-		prof = hw->acl_prof[flow];
-		if (!prof || !prof->seg)
-			continue;
+	err = ice_flow_rem_prof(hw, ICE_BLK_ACL, prof->prof_id);
+	if (err) {
+		dev_err(ice_hw_to_dev(hw), "Could not remove ACL profile, flow type %d\n",
+			flow);
+		return;
+	}
 
-		err = ice_flow_rem_prof(hw, ICE_BLK_ACL, prof->prof_id);
-		if (err) {
-			dev_err(ice_hw_to_dev(hw), "Could not remove ACL profile, flow type %d\n",
-				flow);
-			continue;
-		}
+	kfree(prof->seg);
+	prof->seg = NULL;
+}
 
-		kfree(prof->seg);
-		prof->seg = NULL;
-	}
+/**
+ * ice_acl_rem_flows - remove ACL flow profiles and all their entries
+ * @hw: hardware structure containing the filter list
+ */
+void ice_acl_rem_flows(struct ice_hw *hw)
+{
+	if (!hw->acl_prof)
+		return;
+
+	for (enum ice_fltr_ptype flow = ICE_FLTR_PTYPE_NONF_NONE;
+	     flow < ICE_FLTR_PTYPE_MAX; flow++)
+		ice_acl_rem_flow(hw, flow);
 }
 
 /**
@@ -1801,6 +1813,19 @@ void ice_fdir_free_sw_fltrs(struct ice_pf *pf)
 	mutex_unlock(&hw->fdir_fltr_lock);
 }
 
+/**
+ * ice_del_acl_ethtool - delete an ACL rule entry
+ * @hw: pointer to HW instance
+ * @fltr: filter structure
+ *
+ * Return: 0 on success, negative on error
+ */
+static int ice_del_acl_ethtool(struct ice_hw *hw, struct ice_ntuple_fltr *fltr)
+{
+	return ice_flow_rem_entries_by_id(hw, ICE_BLK_ACL, fltr->fltr_id,
+					  ICE_FLOW_ENTRY_HANDLE_INVAL);
+}
+
 /**
  * ice_vsi_manage_fdir - turn on/off flow director
  * @vsi: the VSI being changed
@@ -1860,48 +1885,76 @@ ice_fdir_do_rem_flow(struct ice_pf *pf, enum ice_fltr_ptype flow_type)
 }
 
 /**
- * ice_ntuple_update_list_entry - add or delete a filter from the filter list
+ * __ice_ntuple_update_list_entry - add or delete a filter from the filter
+ *				    list
  * @pf: PF structure
  * @input: filter structure
  * @fltr_idx: ethtool index of filter to modify
  *
+ * Unlike ice_ntuple_update_list_entry() this does not refuse to run while a
+ * reset is pending. Used by callers that already changed HW and must keep
+ * the SW list in sync with it; a pending reset replays the list afterwards.
+ *
  * Return: 0 on success and negative on errors
  */
-static int
-ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
-			     int fltr_idx)
+int
+__ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
+			       int fltr_idx)
 {
 	struct ice_ntuple_fltr *old_fltr;
 	struct ice_hw *hw = &pf->hw;
 	struct ice_vsi *vsi;
 	int err = -ENOENT;
 
-	/* Do not update filters during reset */
-	if (ice_is_reset_in_progress(pf->state))
-		return -EBUSY;
-
 	vsi = ice_get_main_vsi(pf);
 	if (!vsi)
 		return -EINVAL;
 
 	old_fltr = ice_fdir_find_fltr_by_idx(hw, fltr_idx);
 	if (old_fltr) {
-		err = ice_fdir_write_all_fltr(pf, old_fltr, false);
-		if (err)
-			return err;
+		if (old_fltr->acl_fltr) {
+			/* ACL filter - if the new filter is also an ACL
+			 * filter then this is an update: the caller has
+			 * already programmed the new entry and, after this
+			 * returns, removes the replaced TCAM entry (when match
+			 * data changed) and the old flow type's profile (when
+			 * no filter of it is left) itself, so just update the
+			 * SW structures. Otherwise (delete, or replacement by
+			 * a Flow Director filter) remove the entry from HW and
+			 * clean up our SW structures.
+			 */
+			if (!input || !input->acl_fltr) {
+				err = ice_del_acl_ethtool(hw, old_fltr);
+				if (err)
+					return err;
+			}
+		} else {
+			/* FD filter */
+			err = ice_fdir_write_all_fltr(pf, old_fltr, false);
+			if (err)
+				return err;
+		}
+
 		ice_ntuple_update_cntrs(hw, old_fltr, false);
 		/* update sb-filters count, specific to ring->channel */
 		ice_update_per_q_fltr(vsi, old_fltr->orig_q_index, false);
-		/* When a filter is replaced by another filter of the same flow
-		 * type, the new filter's profile is already programmed and
-		 * must be kept.
+		/* Also delete the HW filter info if we have just deleted the
+		 * last filter of flow_type. When an FDir filter is replaced
+		 * by another FDir filter of the same flow type, the new
+		 * filter's profile is already programmed and must be kept.
 		 */
-		if ((!input || input->flow_type != old_fltr->flow_type) &&
+		if (!old_fltr->acl_fltr &&
+		    (!input || input->flow_type != old_fltr->flow_type) &&
 		    !hw->fdir_fltr_cnt[old_fltr->flow_type])
 			/* we just deleted the last filter of flow_type so we
 			 * should also delete the HW filter info.
 			 */
 			ice_fdir_do_rem_flow(pf, old_fltr->flow_type);
+		else if (old_fltr->acl_fltr &&
+			 (!input || !input->acl_fltr) &&
+			 !hw->acl_fltr_cnt[old_fltr->flow_type])
+			ice_acl_rem_flow(hw, old_fltr->flow_type);
+
 		list_del(&old_fltr->fltr_node);
 		kfree(old_fltr);
 	}
@@ -1914,6 +1967,25 @@ ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 	return 0;
 }
 
+/**
+ * ice_ntuple_update_list_entry - add or delete a filter from the filter list
+ * @pf: PF structure
+ * @input: filter structure
+ * @fltr_idx: ethtool index of filter to modify
+ *
+ * Return: 0 on success, -EBUSY during reset, other negative on errors
+ */
+int
+ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
+			     int fltr_idx)
+{
+	/* Do not update filters during reset */
+	if (ice_is_reset_in_progress(pf->state))
+		return -EBUSY;
+
+	return __ice_ntuple_update_list_entry(pf, input, fltr_idx);
+}
+
 /**
  * ice_del_ntuple_ethtool - delete Flow Director or ACL filter
  * @vsi: pointer to target VSI
@@ -2146,6 +2218,7 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 {
 	struct ice_rx_flow_userdef userdata;
 	struct ethtool_rx_flow_spec *fsp;
+	struct ice_ntuple_fltr *old_fltr;
 	struct ice_ntuple_fltr *input;
 	struct device *dev;
 	struct ice_pf *pf;
@@ -2205,10 +2278,14 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		goto release_lock;
 	}
 
-	/* return error if not an update and no available filters */
+	/* return error if no FDir filters are available, unless this
+	 * replaces an existing FDir filter (whose slot gets freed);
+	 * replacing an ACL filter frees no FDir capacity
+	 */
 	fltrs_needed = ice_get_open_tunnel_port(hw, &tunnel_port, TNL_ALL) ?
 		       2 : 1;
-	if (!ice_fdir_find_fltr_by_idx(hw, fsp->location) &&
+	old_fltr = ice_fdir_find_fltr_by_idx(hw, fsp->location);
+	if ((!old_fltr || old_fltr->acl_fltr) &&
 	    ice_fdir_num_avail_fltr(hw, pf->vsi[vsi->idx]) < fltrs_needed) {
 		dev_err(dev, "Failed to add filter. The maximum number of flow director filters has been reached.\n");
 		ret = -ENOSPC;
@@ -2220,6 +2297,12 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		goto release_lock;
 	}
 
+	if (ice_acl_fltr_overlaps_acl(hw, input)) {
+		dev_info(dev, "Failed to add filter. Rule overlaps an existing ACL rule of the same flow type.\n");
+		ret = -EINVAL;
+		goto release_lock;
+	}
+
 	ret = ice_cfg_fdir_xtrct_seq(pf, fsp, &userdata);
 	if (ret)
 		goto release_lock;
diff --git a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
index d7b9dedb6af5..65018b76c7bf 100644
--- a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
+++ b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
@@ -2052,17 +2052,13 @@ static void ice_free_prof_map(struct ice_hw *hw, u8 blk_idx)
  * @hw: pointer to the hardware structure
  * @blk_idx: HW block index
  */
-static void ice_free_flow_profs(struct ice_hw *hw, u8 blk_idx)
+void ice_free_flow_profs(struct ice_hw *hw, u8 blk_idx)
 {
 	struct ice_flow_prof *p, *tmp;
 
 	mutex_lock(&hw->fl_profs_locks[blk_idx]);
 	list_for_each_entry_safe(p, tmp, &hw->fl_profs[blk_idx], l_entry) {
-		struct ice_flow_entry *e, *t;
-
-		list_for_each_entry_safe(e, t, &p->entries, l_entry)
-			ice_flow_rem_entry(hw, (enum ice_block)blk_idx,
-					   ICE_FLOW_ENTRY_HNDL(e));
+		ice_flow_free_prof_entries(hw, (enum ice_block)blk_idx, p);
 
 		list_del(&p->l_entry);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_flex_pipe.h b/drivers/net/ethernet/intel/ice/ice_flex_pipe.h
index edb98afe200b..d9e8358cb705 100644
--- a/drivers/net/ethernet/intel/ice/ice_flex_pipe.h
+++ b/drivers/net/ethernet/intel/ice/ice_flex_pipe.h
@@ -63,6 +63,7 @@ void ice_free_seg(struct ice_hw *hw);
 void ice_fill_blk_tbls(struct ice_hw *hw);
 void ice_clear_hw_tbls(struct ice_hw *hw);
 void ice_free_hw_tbls(struct ice_hw *hw);
+void ice_free_flow_profs(struct ice_hw *hw, u8 blk_idx);
 int ice_rem_prof(struct ice_hw *hw, enum ice_block blk, u64 id);
 struct ice_buf_build *
 ice_pkg_buf_alloc_single_section(struct ice_hw *hw, u32 type, u16 size,
diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
index 85cc3f6b2646..dedfbbabbbe7 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -1633,7 +1633,9 @@ ice_flow_acl_is_prof_in_use(const struct ice_aqc_acl_prof_generic_frmt *buf)
  * @hw: pointer to the hardware structure
  * @prof: pointer to flow profile
  *
- * Disassociate the scenario from the profile for the PF of the VSI.
+ * Disassociate the scenario from the profile for the PF of the VSI. If no
+ * PF uses the profile afterwards, also reset its shared range checker and
+ * extraction sequence state.
  *
  * Return: 0 on success, negative on failure
  */
@@ -1672,6 +1674,14 @@ static int ice_flow_acl_disassoc_scen(struct ice_hw *hw,
 
 	/* Clear scenario for this PF */
 	buf.pf_scenario_num[hw->pf_id] = ICE_ACL_INVALID_SCEN;
+
+	/* Reset shared state if the profile is no longer used by any PF */
+	if (!ice_flow_acl_is_prof_in_use(&buf)) {
+		memset(buf.byte_selection, 0, sizeof(buf.byte_selection));
+		memset(buf.word_selection, 0, sizeof(buf.word_selection));
+		memset(buf.dword_selection, 0, sizeof(buf.dword_selection));
+	}
+
 	err = ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);
 
 out:
@@ -1693,6 +1703,20 @@ static int ice_flow_rem_entry_sync(struct ice_hw *hw, enum ice_block blk,
 	if (!entry)
 		return -EINVAL;
 
+	if (blk == ICE_BLK_ACL) {
+		int err;
+
+		if (!entry->prof)
+			return -EINVAL;
+
+		err = ice_acl_rem_entry(hw, entry->prof->cfg.scen,
+					entry->scen_entry_idx);
+		if (err) {
+			entry->acl_hw_stale = true;
+			return err;
+		}
+	}
+
 	list_del(&entry->l_entry);
 
 	kfree(entry->entry);
@@ -1803,7 +1827,7 @@ static int
 ice_flow_rem_prof_sync(struct ice_hw *hw, enum ice_block blk,
 		       struct ice_flow_prof *prof)
 {
-	int status;
+	int status = 0;
 
 	/* Remove all remaining flow entries before removing the flow profile */
 	if (!list_empty(&prof->entries)) {
@@ -1818,10 +1842,15 @@ ice_flow_rem_prof_sync(struct ice_hw *hw, enum ice_block blk,
 		}
 
 		mutex_unlock(&prof->entries_lock);
+
+		if (status)
+			return status;
 	}
 
 	if (blk == ICE_BLK_ACL) {
-		/* Disassociate the scenario from the profile for the PF */
+		/* Disassociate the scenario from the profile for the PF and
+		 * reset the profile if it is no longer used by any PF
+		 */
 		status = ice_flow_acl_disassoc_scen(hw, prof);
 		if (status)
 			return status;
@@ -2204,6 +2233,44 @@ int ice_flow_rem_acl_scen_profs(struct ice_hw *hw, u16 scen_id)
 	return status;
 }
 
+/**
+ * ice_flow_find_entry - look for a flow entry using its unique ID
+ * @hw: pointer to the HW struct
+ * @blk: classification stage
+ * @entry_id: unique ID to identify this flow entry
+ *
+ * Look for the flow entry with the specified unique ID in all flow profiles of
+ * the specified classification stage.
+ *
+ * Return: flow entry handle if found, ICE_FLOW_ENTRY_HANDLE_INVAL otherwise
+ */
+u64 ice_flow_find_entry(struct ice_hw *hw, enum ice_block blk, u64 entry_id)
+{
+	struct ice_flow_entry *found = NULL;
+	struct ice_flow_prof *p;
+
+	mutex_lock(&hw->fl_profs_locks[blk]);
+
+	list_for_each_entry(p, &hw->fl_profs[blk], l_entry) {
+		struct ice_flow_entry *e;
+
+		mutex_lock(&p->entries_lock);
+		list_for_each_entry(e, &p->entries, l_entry)
+			if (e->id == entry_id) {
+				found = e;
+				break;
+			}
+		mutex_unlock(&p->entries_lock);
+
+		if (found)
+			break;
+	}
+
+	mutex_unlock(&hw->fl_profs_locks[blk]);
+
+	return found ? ICE_FLOW_ENTRY_HNDL(found) : ICE_FLOW_ENTRY_HANDLE_INVAL;
+}
+
 /**
  * ice_flow_acl_check_actions - Checks the ACL rule's actions
  * @acts: array of actions to be performed on a match
@@ -2424,6 +2491,239 @@ static int ice_flow_acl_frmt_entry(struct ice_hw *hw,
 
 	return err;
 }
+
+/**
+ * ice_flow_acl_find_scen_entry_cond - Find an ACL scenario entry that matches
+ *				       the compared data
+ * @prof: pointer to flow profile
+ * @e: pointer to the comparing flow entry
+ * @do_chg_action: decide if we want to change the ACL action
+ * @do_add_entry: decide if we want to add the new ACL entry
+ * @do_rem_entry: decide if we want to remove the current ACL entry
+ *
+ * Find an ACL scenario entry that matches the compared data. Also figure out:
+ * a) If we want to change the ACL action
+ * b) If we want to add the new ACL entry
+ * c) If we want to remove the current ACL entry
+ *
+ * Return: ACL scenario entry, or NULL if not found
+ */
+static struct ice_flow_entry *
+ice_flow_acl_find_scen_entry_cond(struct ice_flow_prof *prof,
+				  struct ice_flow_entry *e, bool *do_chg_action,
+				  bool *do_add_entry, bool *do_rem_entry)
+{
+	struct ice_flow_entry *p, *return_entry = NULL;
+
+	/* If:
+	 * a) There exists an entry with same matching data but different
+	 *    priority, then remove this existing ACL entry and add the new
+	 *    entry to the ACL scenario
+	 * b) There exists an entry with same matching data, priority, and
+	 *    result action, then do nothing
+	 * c) There exists an entry with same matching data, priority, but
+	 *    different action, then only change the action's entry
+	 * d) Else, add this new entry to the ACL scenario
+	 */
+	*do_chg_action = false;
+	*do_add_entry = true;
+	*do_rem_entry = false;
+	list_for_each_entry(p, &prof->entries, l_entry) {
+		if (p->acl_hw_stale)
+			continue;
+		if (memcmp(p->entry, e->entry, p->entry_sz))
+			continue;
+
+		/* Now we have the same matching_data */
+
+		*do_add_entry = false;
+		return_entry = p;
+
+		if (p->priority != e->priority) {
+			/* matching data && !priority */
+			*do_add_entry = true;
+			*do_rem_entry = true;
+			break;
+		}
+
+		/* Now we have matching_data && priority */
+
+		if (p->acts_cnt != e->acts_cnt)
+			*do_chg_action = true;
+		if (p->acts_cnt == e->acts_cnt) {
+			for (int i = 0; i < p->acts_cnt; i++) {
+				if (memcmp(&p->acts[i], &e->acts[i],
+					   sizeof(struct ice_flow_action))) {
+					*do_chg_action = true;
+					break;
+				}
+			}
+		}
+
+		/* (do_chg_action = true) means :
+		 *    matching_data && priority && !result_action
+		 * (do_chg_action = false) means :
+		 *    matching_data && priority && result_action
+		 */
+		break;
+	}
+
+	return return_entry;
+}
+
+/**
+ * ice_flow_acl_convert_to_acl_prio - convert flow priority to ACL priority
+ * @p: flow priority
+ *
+ * Return: ACL priority
+ */
+static enum ice_acl_entry_prio
+ice_flow_acl_convert_to_acl_prio(enum ice_flow_priority p)
+{
+	switch (p) {
+	case ICE_FLOW_PRIO_LOW:
+		return ICE_ACL_PRIO_LOW;
+	case ICE_FLOW_PRIO_NORMAL:
+		return ICE_ACL_PRIO_NORMAL;
+	case ICE_FLOW_PRIO_HIGH:
+		return ICE_ACL_PRIO_HIGH;
+	default:
+		return ICE_ACL_PRIO_NORMAL;
+	}
+}
+
+/**
+ * ice_flow_acl_add_scen_entry_sync - add entry to ACL scenario sync
+ * @hw: pointer to the hardware structure
+ * @prof: pointer to flow profile
+ * @entry: double pointer to the flow entry
+ *
+ * Look at the current added entries in the corresponding ACL scenario and
+ * perform matching logic to see if we want to add/modify/do nothing with this
+ * new entry.
+ *
+ * Return: 0 on success, negative on error
+ */
+static int ice_flow_acl_add_scen_entry_sync(struct ice_hw *hw,
+					    struct ice_flow_prof *prof,
+					    struct ice_flow_entry **entry)
+{
+	bool do_add_entry, do_rem_entry, do_chg_action;
+	struct ice_acl_act_entry *acts = NULL;
+	struct ice_flow_entry *exist;
+	struct ice_flow_entry *e;
+	int err = 0;
+
+	e = *entry;
+
+	/* Figure out if we want to (change the ACL action) and/or
+	 * (Add the new ACL entry) and/or (Remove the current ACL entry)
+	 */
+	exist = ice_flow_acl_find_scen_entry_cond(prof, e, &do_chg_action,
+						  &do_add_entry, &do_rem_entry);
+
+	if (do_rem_entry) {
+		err = ice_flow_rem_entry_sync(hw, ICE_BLK_ACL, exist);
+		if (err)
+			return err;
+	}
+
+	/* Prepare the result action buffer */
+	acts = kzalloc_objs(*acts, e->acts_cnt);
+	if (!acts)
+		return -ENOMEM;
+
+	for (int i = 0; i < e->acts_cnt; i++)
+		memcpy(&acts[i], &e->acts[i].data.acl_act,
+		       sizeof(struct ice_acl_act_entry));
+
+	if (do_add_entry) {
+		enum ice_acl_entry_prio prio;
+		u8 *keys, *inverts;
+		u16 entry_idx;
+
+		keys = (u8 *)e->entry;
+		inverts = keys + (e->entry_sz / 2);
+		prio = ice_flow_acl_convert_to_acl_prio(e->priority);
+
+		err = ice_acl_add_entry(hw, prof->cfg.scen, prio, keys,
+					inverts, acts, e->acts_cnt,
+					&entry_idx);
+		if (err)
+			goto out;
+
+		e->scen_entry_idx = entry_idx;
+		list_add(&e->l_entry, &prof->entries);
+	} else {
+		if (do_chg_action) {
+			struct ice_flow_action *new_acts;
+
+			/* Only touch exist's SW state once HW has accepted
+			 * the new actions, so exist keeps describing what HW
+			 * executes if programming fails.
+			 */
+			new_acts = kmemdup_array(e->acts, e->acts_cnt,
+						 sizeof(*e->acts), GFP_KERNEL);
+			if (!new_acts) {
+				err = -ENOMEM;
+				goto out;
+			}
+
+			err = ice_acl_prog_act(hw, prof->cfg.scen, acts,
+					       e->acts_cnt,
+					       exist->scen_entry_idx);
+			if (err) {
+				kfree(new_acts);
+				goto out;
+			}
+
+			/* HW now uses e's actions; take over e's action
+			 * record.
+			 */
+			kfree(exist->acts);
+			exist->acts = new_acts;
+			exist->acts_cnt = e->acts_cnt;
+		}
+
+		/* As we don't add the new entry to our SW DB, deallocate its
+		 * memory and return the exist entry to the caller. Transfer
+		 * the new caller's entry_id to exist so that
+		 * ice_flow_find_entry() can locate it and the caller's
+		 * handle remains valid for deletion.
+		 */
+		exist->id = e->id;
+		kfree(e->entry);
+		kfree(e->acts);
+		devm_kfree(ice_hw_to_dev(hw), e);
+		*entry = exist;
+	}
+out:
+	kfree(acts);
+
+	return err;
+}
+
+/**
+ * ice_flow_acl_add_scen_entry - Add entry to ACL scenario
+ * @hw: pointer to the hardware structure
+ * @prof: pointer to flow profile
+ * @e: double pointer to the flow entry
+ *
+ * Return: 0 on success, negative on error
+ */
+static int ice_flow_acl_add_scen_entry(struct ice_hw *hw,
+				       struct ice_flow_prof *prof,
+				       struct ice_flow_entry **e)
+{
+	int err;
+
+	mutex_lock(&prof->entries_lock);
+	err = ice_flow_acl_add_scen_entry_sync(hw, prof, e);
+	mutex_unlock(&prof->entries_lock);
+
+	return err;
+}
+
 /**
  * ice_flow_add_entry - Add a flow entry
  * @hw: pointer to the HW struct
@@ -2497,6 +2797,10 @@ int ice_flow_add_entry(struct ice_hw *hw, enum ice_block blk, u64 prof_id,
 						 acts_cnt);
 		if (status)
 			goto out_unlock;
+
+		status = ice_flow_acl_add_scen_entry(hw, prof, &e);
+		if (status)
+			goto out_unlock;
 		break;
 	default:
 		status = -EOPNOTSUPP;
@@ -2553,6 +2857,96 @@ int ice_flow_rem_entry(struct ice_hw *hw, enum ice_block blk, u64 entry_h)
 	return status;
 }
 
+/**
+ * ice_flow_rem_entries_by_id - remove all flow entries matching an ID
+ * @hw: pointer to the HW struct
+ * @blk: classification stage
+ * @entry_id: unique ID of the flow entries to be removed
+ * @keep_h: handle of an entry to keep, or ICE_FLOW_ENTRY_HANDLE_INVAL
+ *
+ * Remove every flow entry across all profiles of the given classification
+ * stage whose ID matches @entry_id, except the one identified by @keep_h (if
+ * any). Used to clean up stale duplicate IDs left behind by an ACL replace
+ * whose removal of the old entry failed.
+ *
+ * All matching entries are attempted. If any of them is not flagged
+ * acl_hw_stale, only errors of such entries are returned: a stale duplicate
+ * that fails removal again stays tracked and is retried later, it must not
+ * fail the removal of the entry currently in use.
+ *
+ * Return: 0 on success, -ENOENT if no matching entry was found, or the first
+ *	   relevant removal error
+ */
+int
+ice_flow_rem_entries_by_id(struct ice_hw *hw, enum ice_block blk,
+			   u64 entry_id, u64 keep_h)
+{
+	bool found = false, found_live = false;
+	int status = 0, stale_status = 0;
+	struct ice_flow_prof *p;
+
+	mutex_lock(&hw->fl_profs_locks[blk]);
+
+	list_for_each_entry(p, &hw->fl_profs[blk], l_entry) {
+		struct ice_flow_entry *e, *tmp;
+
+		mutex_lock(&p->entries_lock);
+		list_for_each_entry_safe(e, tmp, &p->entries, l_entry) {
+			bool stale;
+			int err;
+
+			if (e->id != entry_id ||
+			    ICE_FLOW_ENTRY_HNDL(e) == keep_h)
+				continue;
+
+			found = true;
+			stale = e->acl_hw_stale;
+			found_live |= !stale;
+			err = ice_flow_rem_entry_sync(hw, blk, e);
+			if (err && stale && !stale_status)
+				stale_status = err;
+			else if (err && !stale && !status)
+				status = err;
+		}
+		mutex_unlock(&p->entries_lock);
+	}
+
+	mutex_unlock(&hw->fl_profs_locks[blk]);
+
+	if (!found)
+		return -ENOENT;
+
+	return found_live ? status : stale_status;
+}
+
+/**
+ * ice_flow_free_prof_entries - free all flow entries of a flow profile
+ * @hw: pointer to the HW struct
+ * @blk: classification stage
+ * @prof: flow profile whose entries are freed
+ *
+ * Used when the profile itself is being freed regardless of the HW state
+ * (reset or teardown). The SW state of an entry is released even if its HW
+ * removal fails, e.g. because the AdminQ is unavailable during a reset.
+ */
+void ice_flow_free_prof_entries(struct ice_hw *hw, enum ice_block blk,
+				struct ice_flow_prof *prof)
+{
+	struct ice_flow_entry *e, *t;
+
+	mutex_lock(&prof->entries_lock);
+	list_for_each_entry_safe(e, t, &prof->entries, l_entry) {
+		if (!ice_flow_rem_entry_sync(hw, blk, e))
+			continue;
+
+		list_del(&e->l_entry);
+		kfree(e->entry);
+		kfree(e->acts);
+		devm_kfree(ice_hw_to_dev(hw), e);
+	}
+	mutex_unlock(&prof->entries_lock);
+}
+
 /**
  * ice_flow_set_fld_ext - specifies locations of field from entry's input buffer
  * @seg: packet segment the field being set belongs to
diff --git a/drivers/net/ethernet/intel/ice/ice_flow.h b/drivers/net/ethernet/intel/ice/ice_flow.h
index e901a717e222..b645832b5fae 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.h
+++ b/drivers/net/ethernet/intel/ice/ice_flow.h
@@ -466,7 +466,14 @@ struct ice_flow_entry {
 	enum ice_flow_priority priority;
 	u16 vsi_handle;
 	u16 entry_sz;
+	/* Entry index in the ACL's scenario */
+	u16 scen_entry_idx;
 	u8 acts_cnt;
+	/* ACL only: a HW removal failed part-way, so the action pairs
+	 * and/or TCAM rows at scen_entry_idx may already be invalidated.
+	 * Never reuse such an entry in place.
+	 */
+	bool acl_hw_stale;
 };
 
 #define ICE_FLOW_ENTRY_HNDL(e)	((u64)(uintptr_t)e)
@@ -529,6 +536,7 @@ ice_flow_add_prof(struct ice_hw *hw, enum ice_block blk, enum ice_flow_dir dir,
 		  bool symm, struct ice_flow_prof **prof);
 int ice_flow_rem_prof(struct ice_hw *hw, enum ice_block blk, u64 prof_id);
 int ice_flow_rem_acl_scen_profs(struct ice_hw *hw, u16 scen_id);
+u64 ice_flow_find_entry(struct ice_hw *hw, enum ice_block blk, u64 entry_id);
 int
 ice_flow_set_parser_prof(struct ice_hw *hw, u16 dest_vsi, u16 fdir_vsi,
 			 struct ice_parser_profile *prof, enum ice_block blk);
@@ -538,6 +546,11 @@ ice_flow_add_entry(struct ice_hw *hw, enum ice_block blk, u64 prof_id,
 		   void *data, struct ice_flow_action *acts, u8 acts_cnt,
 		   u64 *entry_h);
 int ice_flow_rem_entry(struct ice_hw *hw, enum ice_block blk, u64 entry_h);
+int
+ice_flow_rem_entries_by_id(struct ice_hw *hw, enum ice_block blk,
+			   u64 entry_id, u64 keep_h);
+void ice_flow_free_prof_entries(struct ice_hw *hw, enum ice_block blk,
+				struct ice_flow_prof *prof);
 void
 ice_flow_set_fld(struct ice_flow_seg_info *seg, enum ice_flow_field fld,
 		 u16 val_loc, u16 mask_loc, u16 last_loc, bool range);
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index af894c7f7286..01ab68704f2b 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -603,8 +603,14 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 		netif_device_detach(vsi->netdev);
 skip:
 
-	/* clear SW filtering DB */
+	/* clear SW filtering DB
+	 *
+	 * fdir_fltr_lock serializes against ethtool ntuple paths that hold
+	 * ACL flow entry handles across the find/add/update/remove sequence
+	 */
+	mutex_lock(&hw->fdir_fltr_lock);
 	ice_clear_hw_tbls(hw);
+	mutex_unlock(&hw->fdir_fltr_lock);
 	/* disable the VSIs and their queues that are not already DOWN */
 	set_bit(ICE_VSI_REBUILD_PENDING, ice_get_main_vsi(pf)->state);
 	ice_pf_dis_all_vsi(pf, false);
@@ -4432,15 +4438,23 @@ static int ice_init_acl(struct ice_pf *pf)
 	if (!hw->acl_prof)
 		return -ENOMEM;
 
+	/* The netdev is already registered by the time this runs, so a
+	 * concurrent ethtool ACL add may race table/scenario creation; it
+	 * rechecks hw->acl_tbl under fdir_fltr_lock, so hold the same lock
+	 * here across creation and the error unwind.
+	 */
+	mutex_lock(&hw->fdir_fltr_lock);
 	err = ice_acl_create_hw(pf);
 	if (err)
 		goto free_acl_prof;
+	mutex_unlock(&hw->fdir_fltr_lock);
 
 	return 0;
 
 free_acl_prof:
 	devm_kfree(dev, hw->acl_prof);
 	hw->acl_prof = NULL;
+	mutex_unlock(&hw->fdir_fltr_lock);
 
 	return err;
 }
@@ -5558,12 +5572,16 @@ static void ice_remove(struct pci_dev *pdev)
 		ice_service_task_stop(pf);
 		/* A PF that loaded normally may have entered recovery mode
 		 * since; free its plainly-allocated ACL state and SW ntuple
-		 * filter list. Only if ice_init_pf() ran and initialized
+		 * filter list. Recovery firmware may reject the ACL AdminQ
+		 * commands, leaving flow entries behind that only
+		 * ice_deinit_hw() would free, so free the ACL flow profiles
+		 * SW-only. Only if ice_init_pf() ran and initialized
 		 * hw->fdir_fltr_lock; a PF that probed directly in recovery
 		 * mode skipped it and has neither.
 		 */
 		if (test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags)) {
 			ice_deinit_acl(pf);
+			ice_free_flow_profs(&pf->hw, ICE_BLK_ACL);
 			ice_fdir_free_sw_fltrs(pf);
 		}
 		scoped_guard(devl, priv_to_devlink(pf)) {
-- 
2.56.1

