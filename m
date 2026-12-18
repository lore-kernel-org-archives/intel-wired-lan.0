Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6304606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YkdDou1L;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HgPmG344
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8753A82305;
	Fri, 18 Dec 2026 14:00:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DAc647iRNXkL; Fri, 18 Dec 2026 14:00:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 919598231A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602426;
	b=UoAzf08KrKQwTe0hYg419KoSx4Ce1SdWYyEJO+AQTz+SA3YuiP2q4+IHEaq9N1I4L+hS
	 in9aOtCdMonumb43k/8lfDCgF3J50CF95JS54xkcWjNQoOm6Jxxlrn2Qn1uA9jMmNncgz
	 Ws4V0p0O/bscu/3MwqZoQlRcGl52nXAbQk/e6iU9+wElY6kqBgo979fhgk2I3z9z8rL0a
	 qhg3AApHGsaMBfzQbdX0Zd+RauGiRJOIe6KolVzcwm09mZVnE+UiF+iXGZYq1JPIZNE5K
	 UTxmU+1YDrXXpeCF4k0TSHzSDvH0DpSu0NT2d2mV7Nl7eVPeB3oRdGZmEmlGPWrcG0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602426;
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
	bh=0fULFj4q729Z2hsEJIPPTZE1pli9c2eoda16I/chj1M=;
	b=nZz0ORyX4rOWWiPQQmG9na9x6ZBCx33BowfIGeCknypIBmIOOMWQyJB29lMo8KjnZqc/
	 63wT7bpFEsGZGfEDDOpXH33U9AQoS/7r7unqUUH4bnCypWQ7vqLnD3Y0yxMKuiBSOkVkN
	 0vHlW+HLottWBmObTlvz/Pf6n0P5LOUCuunNvVuAZVMoghi7XwLct93azMgEjGg8aT/3S
	 kBAQfzSgT8FGtFh70VSyKOOdHz1C5MyQW/rqxmUjq1azpTGvNGM71CsmZX9J3WAWelz9V
	 kI0BDtRo3mz1CkSCaAKCXA1Qe5qOOfqGAZ1ApQAg3KLSCFB9fdlbEMnhGDT7Q6/PPcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602426;
	bh=0fULFj4q729Z2hsEJIPPTZE1pli9c2eoda16I/chj1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YkdDou1L1YjnwqFwbYqg8SMSWo9Kl1RWOeNBWPicfYhNTN3BNK0BswiZytfIIs71k
	 Dr9WDqW6+6WDAW/+qbxoJS6YBRNon8Qoco4vupQsmKVXxbdSvNcVLYjZRJfv85ra00
	 hPieiHVaH52IMWYAReZ29jfH4TQzdUORktjM4eQZomZmeWf78ny8jyKtKMP6ZwPy+U
	 G5ZErnVnDPaNxqoFh8IF8Pfz110LngEIWR4iJ/RpDk1V6Jd7QkzGN1rkveqeA2Eu2d
	 gAOOTPtSm6gkt2pdKyPHmnEFKf9/Wpq/z8Hw3wj5bnOtoIyMDBSl7Q1XBToNF9t7Y7
	 dro7jVnS5S2mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 919598231A;
	Fri, 18 Dec 2026 14:00:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A3264364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 95A4E606FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vv3diPTGN9Rb for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:00:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 950C160833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=HgPmG344
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 950C160833
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602419; x=1829138419;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0fULFj4q729Z2hsEJIPPTZE1pli9c2eoda16I/chj1M=;
 b=HgPmG344VWlvCNU6AHgnzJNj4NJJ51KDMJvrIXR91OdrkoaH5OomkjpH
 sDLGLaP1XztfEYqkL7RTabGGTLZ7+CBRB5Xk++k5bHG8p4ouTr/M2YD7M
 +rcb/gGgfch9v3j0ZDKugMLFmS5TYDmrPOULb+fkOwlkf+8nhIJfgCjPU
 PH63ySJFPgP+knWQHJIOH8vISXJcQiHDCnjjdvbhjE+Q96FdDQa4cjLDh
 PLWz7eboO5FZcKwRY88lq7aLLUFvgiLqj1pfVC/8v/4Gj25zmtjtmyRMh
 lJ9elKtydYMc6uZe+1D0vlbX7p866seQcGE5PdCXdVGolO2JFW/PNGnFX g==;
X-CSE-ConnectionGUID: j0ChDDfhSFm7YbCtv+zoAw==
X-CSE-MsgGUID: agWvHctPR0O205SYz44xTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6680438"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680438"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:00:19 -0800
X-CSE-ConnectionGUID: l+nMTTJTTSmHJNmESc1xIQ==
X-CSE-MsgGUID: zIQ53DdnQoK43CySm2i8nA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18510031"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 06:00:14 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 452C7312C4;
 Fri, 18 Dec 2026 14:00:12 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v7 11/13] ice: add ACL reset recovery and NTUPLE
 feature toggle
Date: Fri, 18 Dec 2026 15:00:18 +0100
Message-ID: <20261218140021.20529-12-marcin.szycik@linux.intel.com>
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

Extend ACL support to survive PF resets. Add ice_acl_replay_flows() to
rebuild HW flow profiles from preserved SW state, and
ice_acl_replay_fltrs() to reprogram TCAM entries from the SW filter
list. Wire both into ice_rebuild(), which recreates the ACL table and
scenario and replays the preserved SW state; the stale ACL table SW
state was already dropped by ice_prepare_for_reset() under
fdir_fltr_lock, so ice_rebuild() does not need to free it again before
calling ice_acl_create_hw(): ice_init_acl(), which runs while the
service task is already active, refuses to create the table while a
reset is in progress (checked under fdir_fltr_lock), so hw->acl_tbl is
always NULL at rebuild. In that rare case ACL stays disabled (with a
warning) until the next driver or devlink reload. If the PF entered Safe
Mode after a failed DDP reload, ACL is not recreated (probe skips ACL in
Safe Mode too) and only the preserved SW state is dropped. Hold
fdir_fltr_lock across the whole recreate/replay sequence, and across the
hw->acl_prof check that gates it, so a concurrent ethtool ACL add cannot
race the check or see half-rebuilt state. On failure, don't fail reset,
rather delete all ACL filters and flow profiles.

In ice_prepare_for_reset(), destroy the ACL table through the AQ only
for a PFR, where firmware IDs are still valid; for other reset types,
where the IDs are already stale, just drop the SW-side table state with
the new, AQ-free ice_acl_free_tbl_sw(). ACL flow entries are freed in
SW only when their profiles are dropped by ice_clear_hw_tbls()
(ice_flow_free_prof_entries() no longer tries to remove them from HW):
the following table teardown and ice_acl_init_tbl() on re-allocation
make the per-entry invalidation redundant, and during a device-wide
reset each of those AQ commands would only fail and log a warning.

Add ice_flow_acl_reset_pf_profs() and call it from ice_acl_create_hw()
at probe, where hw->acl_prof[] has no bookkeeping yet, so every one of
the 128 ACL HW profile IDs must be checked. Profile extraction
sequences are separate from the TCAM entries and survive a PF reset;
the ACL profile table is device-wide, with one scenario slot per PF in
every entry. For every in-use ACL HW profile, clear this PF's scenario
association, and reset the extraction sequence only if no PF's scenario
slot is set in it any more; do this under the device-wide change lock,
before the table/scenario are created, so a stale slot is not left in
the profile table if creation then fails. At rebuild time, a new
hw->acl_hw_prof_assoc bitmap - set in ice_flow_acl_set_xtrct_seq()
whenever this PF successfully associates a profile, and cleared by the
new shared ice_flow_acl_reset_prof_assoc() helper used by both
ice_flow_acl_disassoc_scen() and ice_flow_acl_reset_prof_id() -
records exactly which profile IDs this PF is currently associated
with. On a PFR with a live AdminQ, ice_prepare_for_reset() clears those
associations itself before the scenario is released. For the remaining
cases, call the narrower ice_flow_acl_reset_pf_profs_in_use() at
rebuild time, scanning only the recorded IDs, to avoid scanning all 128
IDs (and taking the device-wide change lock that many times) on every
PF reset.

The per-profile-ID change lock is taken once per ID rather than once
across all 128 IDs, to avoid risking the FW's one second change-lock
hold timeout and to avoid starving sibling PFs' profile updates for
the duration of the scan. Probe time runs the full scan because there
is no SW record of what an earlier driver instance (a crash, kdump, or
an unclean unload) left associated with this PF. Rebuild time instead
scrubs only the hw->acl_hw_prof_assoc-recorded IDs, which is still
necessary because ice_prepare_for_reset() frees this PF's ACL flow
profiles in SW (ice_clear_hw_tbls()) before the table is destroyed, so
they are never disassociated the normal way; a PFR with a dead AdminQ
and a failed disassociation leave stale associations that only the
bitmap can find. Device-wide resets clear the ACL profile table together
with the rest of the FW ACL state, so after them the recorded IDs are
found clear, or already re-associated by a sibling PF, whose slots are
never modified.

Delete ACL filters and flow profiles on driver unload
(ice_deinit_acl()) and on queue channel removal
(ice_remove_q_channels()), like Flow Director filters.

Add the ICE_FLAG_ACL_ENA PF flag to track ACL status. ACL is always
available, so set it unconditionally in driver initialization. Use the
new flag to track the NTUPLE ethtool feature flag, alongside Flow
Director, as both blocks are used to implement ethtool NTUPLE filters.
Like with Flow Director, disabling the flag deletes all filters, but
enabling it does not reprogram filters.

ICE_FLAG_ACL_ENA-gated ACL dispatch is wired in ice_add_ntuple_ethtool()
now that ACL rules survive a reset and honor the NTUPLE toggle: ntuple
rules with a partial mask (see ice_is_acl_filter()) are offloaded to
ACL. ACL rules with a flex byte (user-def) match are rejected as
unsupported, since the ACL key does not include the flex word. When an
FDir rule replaces an ACL rule at the same location, the FDir rule is
programmed first (after rechecking for a pending reset under
fdir_fltr_lock) and the ACL rule removed afterwards, so if posting the
FDir rule to hardware fails, the ACL rule is kept and a partially posted
FDir rule is undone. As for any PF Flow Director rule, a rejection that
hardware reports only in the asynchronous programming status is not
detected. Supported flow-types for masks: tcp4, udp4, sctp4, ip4.
Document the partial-mask support in ice.rst.

The ntuple rule table size (GRXCLSRLCNT, GRXCLSRLALL and the location
bound in ice_add_ntuple_ethtool()) is never below the highest in-use
rule location. This way Flow Director rules placed in the ACL range can
still be listed, updated and auto-placed when ACL cannot be recreated
after a reset.

Refuse to enable ADQ channel mode while an ACL filter directs to a
queue outside TC0: that queue would then belong to a channel VSI, which
ACL cannot target.

Flow Director entries programmed by aRFS are not yet accounted for: for
a flow steered by aRFS, its queue action takes precedence over an ACL
forward-to-queue action. This is handled in following patches.

Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 .../device_drivers/ethernet/intel/ice.rst     |   8 +-
 drivers/net/ethernet/intel/ice/ice.h          |   6 +-
 drivers/net/ethernet/intel/ice/ice_acl.h      |   1 +
 drivers/net/ethernet/intel/ice/ice_acl_ctrl.c |  39 +++
 drivers/net/ethernet/intel/ice/ice_acl_main.c | 140 ++++++++-
 drivers/net/ethernet/intel/ice/ice_acl_main.h |   2 +
 drivers/net/ethernet/intel/ice/ice_ethtool.c  |   5 +-
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 270 +++++++++++++++++-
 .../net/ethernet/intel/ice/ice_flex_pipe.c    |   2 +-
 drivers/net/ethernet/intel/ice/ice_flow.c     | 195 ++++++++++---
 drivers/net/ethernet/intel/ice/ice_flow.h     |   6 +-
 drivers/net/ethernet/intel/ice/ice_main.c     | 191 ++++++++++++-
 drivers/net/ethernet/intel/ice/ice_type.h     |   8 +
 13 files changed, 790 insertions(+), 83 deletions(-)

diff --git a/Documentation/networking/device_drivers/ethernet/intel/ice.rst b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
index 928ebd6c88e9..9ceca0e4d872 100644
--- a/Documentation/networking/device_drivers/ethernet/intel/ice.rst
+++ b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
@@ -356,8 +356,12 @@ Flow director filters on each port must have the same input set". You may
 program multiple filters with the same fields, using different values, but on
 one port you may not program two tcp4 filters with different matching fields.
 
-The ice driver does not support matching on a subportion of a field, thus
-partial mask fields are not supported.
+Partial masks (matching on a subportion of a field) are supported only on
+devices with ACL support, and only for the src-ip and dst-ip fields of tcp4,
+udp4, sctp4 and ip4 filters and for the src-port and dst-port fields of
+tcp4, udp4 and sctp4 filters. Such filters are offloaded to the ACL block.
+Partial masks on other flow types or fields, or when ACL is unavailable, are
+not supported.
 
 
 Flex Byte Flow Director Filters
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 2f53d2033cfa..be3d161d29ac 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -507,6 +507,7 @@ enum ice_pf_flags {
 	ICE_FLAG_DCB_CAPABLE,
 	ICE_FLAG_DCB_ENA,
 	ICE_FLAG_FD_ENA,
+	ICE_FLAG_ACL_ENA,
 	ICE_FLAG_PTP_SUPPORTED,		/* PTP is supported by NVM */
 	ICE_FLAG_ADV_FEATURES,
 	ICE_FLAG_TC_MQPRIO,		/* support for Multi queue TC */
@@ -1025,14 +1026,16 @@ void ice_deinit_rdma(struct ice_pf *pf);
 bool ice_is_wol_supported(struct ice_hw *hw);
 void ice_fdir_del_all_fltrs(struct ice_vsi *vsi);
 void ice_fdir_free_sw_fltrs(struct ice_pf *pf);
+void ice_acl_del_all_fltrs(struct ice_vsi *vsi);
 int
 ice_fdir_write_fltr(struct ice_pf *pf, struct ice_ntuple_fltr *input, bool add,
 		    bool is_tun);
 void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena);
+void ice_vsi_manage_acl(struct ice_vsi *vsi, bool ena);
 int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
 int ice_del_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
 int ice_get_ethtool_fdir_entry(struct ice_hw *hw, struct ethtool_rxnfc *cmd);
-u32 ice_ntuple_get_max_fltr_cnt(struct ice_hw *hw);
+u32 ice_ntuple_get_tbl_size(struct ice_hw *hw);
 int ice_ntuple_set_input_set(struct ice_vsi *vsi, enum ice_block blk,
 			     struct ethtool_rx_flow_spec *fsp,
 			     struct ice_ntuple_fltr *input);
@@ -1047,6 +1050,7 @@ ice_get_fdir_fltr_ids(struct ice_hw *hw, struct ethtool_rxnfc *cmd,
 void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx);
 void ice_acl_rem_flow(struct ice_hw *hw, enum ice_fltr_ptype flow);
 void ice_acl_rem_flows(struct ice_hw *hw);
+int ice_acl_replay_flows(struct ice_hw *hw);
 void ice_fdir_release_flows(struct ice_hw *hw);
 void ice_fdir_replay_flows(struct ice_hw *hw);
 void ice_fdir_replay_fltrs(struct ice_pf *pf);
diff --git a/drivers/net/ethernet/intel/ice/ice_acl.h b/drivers/net/ethernet/intel/ice/ice_acl.h
index bb99395e6235..ce0f9b3d7266 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl.h
+++ b/drivers/net/ethernet/intel/ice/ice_acl.h
@@ -122,6 +122,7 @@ struct ice_acl_alloc_tbl {
 
 int ice_acl_create_tbl(struct ice_hw *hw, struct ice_acl_tbl_params *params);
 void ice_acl_destroy_tbl(struct ice_hw *hw);
+void ice_acl_free_tbl_sw(struct ice_hw *hw);
 int ice_acl_create_scen(struct ice_hw *hw, u16 match_width, u16 num_entries,
 			u16 *scen_id);
 int ice_aq_alloc_acl_tbl(struct ice_hw *hw, struct ice_acl_alloc_tbl *tbl,
diff --git a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
index 5acd262a96d2..18005cafdea9 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
+++ b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
@@ -962,6 +962,45 @@ void ice_acl_destroy_tbl(struct ice_hw *hw)
 	hw->acl_tbl = NULL;
 }
 
+/**
+ * ice_acl_free_tbl_sw - Free only the SW state of the ACL table
+ * @hw: pointer to the HW struct
+ *
+ * Used when the table's FW-assigned IDs are no longer valid to use in AQ
+ * commands (e.g. after a device-wide reset already wiped FW ACL state).
+ * Safe to call without sending AQ commands only because the caller has
+ * already emptied fl_profs[ICE_BLK_ACL] (e.g. via ice_clear_hw_tbls() in
+ * ice_prepare_for_reset()); ice_flow_rem_acl_scen_profs() itself can still
+ * send AQ commands otherwise. Drops any flow profile's now-stale scenario
+ * pointer, then frees every scenario and the table itself.
+ */
+void ice_acl_free_tbl_sw(struct ice_hw *hw)
+{
+	struct ice_acl_scen *pos_scen, *tmp_scen;
+
+	if (!hw->acl_tbl)
+		return;
+
+	WRITE_ONCE(hw->acl_max_fltr, 0);
+
+	list_for_each_entry_safe(pos_scen, tmp_scen, &hw->acl_tbl->scens,
+				 list_entry) {
+		int err;
+
+		err = ice_flow_rem_acl_scen_profs(hw, pos_scen->id);
+		if (err)
+			ice_debug(hw, ICE_DBG_ACL, "ice_flow_rem_acl_scen_profs failed. status: %d\n",
+				  err);
+
+		ice_acl_commit_partition(hw, pos_scen, true);
+		list_del(&pos_scen->list_entry);
+		kfree(pos_scen);
+	}
+
+	kfree(hw->acl_tbl);
+	hw->acl_tbl = NULL;
+}
+
 /**
  * ice_acl_add_entry - Add a flow entry to ACL scenario
  * @hw: pointer to the HW struct
diff --git a/drivers/net/ethernet/intel/ice/ice_acl_main.c b/drivers/net/ethernet/intel/ice/ice_acl_main.c
index 005586c8dbf7..9a21f7ef8295 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_acl_main.c
@@ -126,6 +126,8 @@ static int ice_acl_set_ip4_usr_seg(struct ice_flow_seg_info *seg,
  * @pf: ice PF structure
  * @fsp: pointer to ethtool Rx flow specification
  *
+ * Caller must hold hw->fdir_fltr_lock.
+ *
  * Return: 0 on success and negative values for failure
  */
 static int ice_acl_prof_add_ethtool(struct ice_pf *pf,
@@ -138,6 +140,8 @@ static int ice_acl_prof_add_ethtool(struct ice_pf *pf,
 	struct ice_hw *hw = &pf->hw;
 	int err;
 
+	lockdep_assert_held(&hw->fdir_fltr_lock);
+
 	if (!hw->acl_prof)
 		return -EOPNOTSUPP;
 
@@ -240,6 +244,97 @@ static void ice_acl_set_act_fwd_queue(struct ice_flow_action *action,
 	action->acl_act.value = cpu_to_le16(queue_index);
 }
 
+/**
+ * ice_acl_has_fwd_fltr_beyond - check for ACL forward-to-queue rules
+ * @hw: pointer to the hardware structure
+ * @nq: number of queues owned by the main VSI's first traffic class
+ *
+ * Context: caller must hold hw->fdir_fltr_lock.
+ * Return: true if an ACL filter directs to a queue index >= @nq
+ */
+bool ice_acl_has_fwd_fltr_beyond(struct ice_hw *hw, u16 nq)
+{
+	struct ice_ntuple_fltr *rule;
+
+	lockdep_assert_held(&hw->fdir_fltr_lock);
+
+	list_for_each_entry(rule, &hw->fdir_list_head, fltr_node) {
+		if (!rule->acl_fltr)
+			continue;
+
+		if (rule->dest_ctl !=
+		    ICE_FLTR_PRGM_DESC_DEST_DIRECT_PKT_QINDEX)
+			continue;
+
+		if (rule->orig_q_index >= nq)
+			return true;
+	}
+
+	return false;
+}
+
+/**
+ * ice_acl_replay_fltrs - replay ACL filters from the SW filter list
+ * @pf: board private structure
+ *
+ * Reprograms ACL TCAM entries after a reset using data preserved in the
+ * SW filter list. Relies on ice_acl_replay_flows() having been called first
+ * to restore the flow profiles.
+ *
+ * Caller must hold hw->fdir_fltr_lock.
+ *
+ * Return: 0 on success, negative on the first filter that failed to replay
+ * (all filters are still attempted)
+ */
+int ice_acl_replay_fltrs(struct ice_pf *pf)
+{
+	struct ice_vsi *vsi = ice_get_main_vsi(pf);
+	struct ice_ntuple_fltr *f_rule;
+	struct ice_hw *hw = &pf->hw;
+	int status = 0;
+
+	lockdep_assert_held(&hw->fdir_fltr_lock);
+
+	if (!vsi)
+		return 0;
+
+	list_for_each_entry(f_rule, &hw->fdir_list_head, fltr_node) {
+		struct ice_flow_action acts[ICE_ACL_NUM_ACT];
+		struct ice_acl_hw_prof *hw_prof;
+		u64 entry_h = 0;
+		int err;
+
+		if (!f_rule->acl_fltr)
+			continue;
+
+		if (!hw->acl_prof || !hw->acl_prof[f_rule->flow_type] ||
+		    !hw->acl_prof[f_rule->flow_type]->seg)
+			continue;
+
+		hw_prof = hw->acl_prof[f_rule->flow_type];
+
+		memset(&acts, 0, sizeof(acts));
+		if (f_rule->dest_ctl == ICE_FLTR_PRGM_DESC_DEST_DROP_PKT)
+			ice_acl_set_act_drop(&acts[0]);
+		else
+			ice_acl_set_act_fwd_queue(&acts[0],
+						  f_rule->orig_q_index);
+
+		err = ice_flow_add_entry(hw, ICE_BLK_ACL, hw_prof->prof_id,
+					 f_rule->fltr_id, vsi->idx,
+					 ICE_FLOW_PRIO_NORMAL, f_rule, acts,
+					 ICE_ACL_NUM_ACT, &entry_h);
+		if (err) {
+			dev_warn(ice_pf_to_dev(pf), "Could not reprogram filter %u, status %d\n",
+				 f_rule->fltr_id, err);
+			if (!status)
+				status = err;
+		}
+	}
+
+	return status;
+}
+
 /**
  * ice_acl_comp_rules - compare two ACL filters
  * @a: first ACL filter
@@ -430,6 +525,7 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	dev = ice_pf_to_dev(pf);
 
 	fsp = (struct ethtool_rx_flow_spec *)&cmd->fs;
+	flow = ice_ethtool_flow_to_fltr(fsp->flow_type & ~FLOW_EXT);
 
 	/* ACL key does not include VLAN fields; refuse instead of silently
 	 * offloading a broader rule than requested.
@@ -440,10 +536,6 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		return -EOPNOTSUPP;
 	}
 
-	err = ice_acl_prof_add_ethtool(pf, fsp);
-	if (err)
-		return err;
-
 	/* Add new rule */
 	input = kzalloc_obj(*input);
 	if (!input)
@@ -465,16 +557,27 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		goto free_input;
 	}
 
-	/* Hold fdir_fltr_lock across the whole find/add/update/remove
-	 * sequence so a reset cannot free ACL flow entries out from under
-	 * this path while it still holds their handles.
+	/* Hold fdir_fltr_lock across the whole prof-add/find/add/update/
+	 * remove sequence so a reset cannot destroy/recreate hw->acl_tbl,
+	 * its scenarios or acl_prof[]->seg out from under this path while
+	 * it still holds their handles.
 	 */
 	mutex_lock(&hw->fdir_fltr_lock);
 
+	if (!test_bit(ICE_FLAG_ACL_ENA, pf->flags) || !hw->acl_tbl ||
+	    ice_is_reset_in_progress(pf->state)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	err = ice_acl_prof_add_ethtool(pf, fsp);
+	if (err)
+		goto unlock;
+
 	if (ice_acl_is_dup_fltr(hw, input)) {
 		dev_info(dev, "Failed to add filter. Rule overlaps an existing ACL or FDir rule of the same flow type.\n");
 		err = -EINVAL;
-		goto unlock;
+		goto rem_prof;
 	}
 
 	memset(&acts, 0, sizeof(acts));
@@ -486,7 +589,6 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		 */
 		ice_acl_set_act_fwd_queue(&acts[0], input->orig_q_index);
 
-	flow = ice_ethtool_flow_to_fltr(fsp->flow_type & ~FLOW_EXT);
 	hw_prof = hw->acl_prof[flow];
 
 	/* Look up existing HW entry before adding/replacing, so we can
@@ -510,7 +612,7 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 				 input, acts, ICE_ACL_NUM_ACT, &entry_h);
 	if (err) {
 		dev_err(dev, "Could not add flow entry %d\n", flow);
-		goto unlock;
+		goto rem_prof;
 	}
 
 	input->acl_fltr = true;
@@ -530,9 +632,12 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	 * already points at the new entry, so do not unwind on failure.
 	 * An AdminQ failure here leaves the stale entry tracked in the
 	 * profile (same ID, TCAM slot still allocated) and possibly still
-	 * matching with its old action; it is retried on the next update or
-	 * delete of this location, and freed when the flow type's profile
-	 * is removed or on reset. Warn so the user knows.
+	 * matching with its old action. It is retried when the ACL rule at
+	 * this location is next updated, deleted or replaced, or, once a
+	 * Flow Director filter has taken the location over, only when an ACL
+	 * rule is added at it again. Otherwise it is removed together with
+	 * its profile (e.g. NTUPLE disabled) or freed on reset. Warn so the
+	 * user knows.
 	 */
 	err = ice_flow_rem_entries_by_id(hw, ICE_BLK_ACL, fsp->location,
 					 entry_h);
@@ -559,6 +664,15 @@ int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (entry_h != old_entry_h)
 		ice_flow_rem_entry(hw, ICE_BLK_ACL, entry_h);
 
+rem_prof:
+	/* Remove the flow profile association just created by
+	 * ice_acl_prof_add_ethtool() if this is the only (about to fail)
+	 * filter of this flow type, so it doesn't leak a profile/scenario
+	 * association for a flow type with no filters.
+	 */
+	if (!hw->acl_fltr_cnt[flow])
+		ice_acl_rem_flow(hw, flow);
+
 unlock:
 	mutex_unlock(&hw->fdir_fltr_lock);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_acl_main.h b/drivers/net/ethernet/intel/ice/ice_acl_main.h
index b3edbd25c9f1..5091d8f41b4e 100644
--- a/drivers/net/ethernet/intel/ice/ice_acl_main.h
+++ b/drivers/net/ethernet/intel/ice/ice_acl_main.h
@@ -8,4 +8,6 @@
 int ice_acl_add_rule_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
 bool ice_acl_fltr_overlaps_acl(struct ice_hw *hw,
 			       struct ice_ntuple_fltr *input);
+bool ice_acl_has_fwd_fltr_beyond(struct ice_hw *hw, u16 nq);
+int ice_acl_replay_fltrs(struct ice_pf *pf);
 #endif /* _ICE_ACL_MAIN_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index eb9e39a4e682..d9746849c51a 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -3131,8 +3131,9 @@ ice_get_rxnfc(struct net_device *netdev, struct ethtool_rxnfc *cmd,
 	switch (cmd->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
 		cmd->rule_cnt = hw->ntuple_active_fltr_cnt;
-		/* report max rule count */
-		cmd->data = ice_ntuple_get_max_fltr_cnt(hw);
+		mutex_lock(&hw->fdir_fltr_lock);
+		cmd->data = ice_ntuple_get_tbl_size(hw);
+		mutex_unlock(&hw->fdir_fltr_lock);
 		ret = 0;
 		break;
 	case ETHTOOL_GRXCLSRULE:
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index efca955a4e5d..dd2c5f851da7 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -226,11 +226,39 @@ int ice_get_ethtool_fdir_entry(struct ice_hw *hw, struct ethtool_rxnfc *cmd)
  *
  * Return: maximum number of allowed filters
  */
-u32 ice_ntuple_get_max_fltr_cnt(struct ice_hw *hw)
+static u32 ice_ntuple_get_max_fltr_cnt(struct ice_hw *hw)
 {
 	return ice_get_fdir_cnt_all(hw) + READ_ONCE(hw->acl_max_fltr);
 }
 
+/**
+ * ice_ntuple_get_tbl_size - get the size of the ntuple rule location table
+ * @hw: hardware structure containing filter information
+ *
+ * FDir rules may occupy locations in the ACL-sized part of the table, which
+ * is lost when the ACL table cannot be recreated after a reset. Never report
+ * a size below the highest location in use, so that GRXCLSRLCNT, GRXCLSRLALL
+ * and the add path agree.
+ *
+ * Context: caller must hold hw->fdir_fltr_lock.
+ * Return: number of valid rule locations
+ */
+u32 ice_ntuple_get_tbl_size(struct ice_hw *hw)
+{
+	struct ice_ntuple_fltr *last;
+	u32 size;
+
+	lockdep_assert_held(&hw->fdir_fltr_lock);
+
+	size = ice_ntuple_get_max_fltr_cnt(hw);
+	last = list_last_entry_or_null(&hw->fdir_list_head,
+				       struct ice_ntuple_fltr, fltr_node);
+	if (last)
+		size = max(size, last->fltr_id + 1);
+
+	return size;
+}
+
 /**
  * ice_get_fdir_fltr_ids - fill buffer with filter IDs of active filters
  * @hw: hardware structure containing the filter list
@@ -247,11 +275,10 @@ ice_get_fdir_fltr_ids(struct ice_hw *hw, struct ethtool_rxnfc *cmd,
 	unsigned int cnt = 0;
 	int val = 0;
 
-	/* report max rule count */
-	cmd->data = ice_ntuple_get_max_fltr_cnt(hw);
-
 	mutex_lock(&hw->fdir_fltr_lock);
 
+	cmd->data = ice_ntuple_get_tbl_size(hw);
+
 	list_for_each_entry(f_rule, &hw->fdir_list_head, fltr_node) {
 		if (cnt == cmd->rule_cnt) {
 			val = -EMSGSIZE;
@@ -436,11 +463,18 @@ void ice_acl_rem_flow(struct ice_hw *hw, enum ice_fltr_ptype flow)
 	if (!prof || !prof->seg)
 		return;
 
-	err = ice_flow_rem_prof(hw, ICE_BLK_ACL, prof->prof_id);
-	if (err) {
-		dev_err(ice_hw_to_dev(hw), "Could not remove ACL profile, flow type %d\n",
-			flow);
-		return;
+	/* If the SW profile is already gone (e.g. cleared by reset and not
+	 * replayed), only the stale seg remains to be dropped. Check this
+	 * explicitly: -ENOENT from ice_flow_rem_prof() can also come from a
+	 * failed removal that left the profile in place.
+	 */
+	if (ice_flow_prof_exists(hw, ICE_BLK_ACL, prof->prof_id)) {
+		err = ice_flow_rem_prof(hw, ICE_BLK_ACL, prof->prof_id);
+		if (err) {
+			dev_err(ice_hw_to_dev(hw), "Could not remove ACL profile, flow type %d\n",
+				flow);
+			return;
+		}
 	}
 
 	kfree(prof->seg);
@@ -520,6 +554,68 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
 	}
 }
 
+/**
+ * ice_acl_replay_flows - replay HW ACL flow profiles
+ * @hw: pointer to HW instance
+ *
+ * Caller must hold hw->fdir_fltr_lock.
+ *
+ * Return: 0 on success, negative on the first flow profile that failed to
+ * replay (all flow types are still attempted)
+ */
+int ice_acl_replay_flows(struct ice_hw *hw)
+{
+	int status = 0;
+
+	lockdep_assert_held(&hw->fdir_fltr_lock);
+
+	if (!hw->acl_prof)
+		return 0;
+
+	for (enum ice_fltr_ptype flow = ICE_FLTR_PTYPE_NONF_NONE;
+	     flow < ICE_FLTR_PTYPE_MAX; flow++) {
+		struct ice_flow_prof *hw_prof;
+		struct ice_acl_hw_prof *prof;
+		int err;
+
+		prof = hw->acl_prof[flow];
+		if (!prof || !prof->seg)
+			continue;
+
+		/* Filters of this flow type did not survive the reset (e.g.
+		 * removed while the AdminQ was unusable during an external
+		 * reset); drop the stale profile association instead of
+		 * recreating an unused one, so it doesn't leak a profile/
+		 * scenario slot and block a later input-set change for this
+		 * flow type.
+		 */
+		if (!hw->acl_fltr_cnt[flow]) {
+			kfree(prof->seg);
+			prof->seg = NULL;
+			continue;
+		}
+
+		err = ice_flow_add_prof(hw, ICE_BLK_ACL, ICE_FLOW_RX,
+					prof->seg, 1, false, &hw_prof);
+		if (err) {
+			dev_err(ice_hw_to_dev(hw), "Could not replay ACL, flow type %d\n",
+				flow);
+			/* This profile's HW state (and HW profile ID) is
+			 * gone; invalidate it so a later flow type does not
+			 * reuse its stale state.
+			 */
+			kfree(prof->seg);
+			prof->seg = NULL;
+			if (!status)
+				status = err;
+			continue;
+		}
+		prof->prof_id = hw_prof->id;
+	}
+
+	return status;
+}
+
 /**
  * ice_parse_rx_flow_user_data - deconstruct user-defined data
  * @fsp: pointer to ethtool Rx flow specification
@@ -1827,6 +1923,28 @@ static int ice_del_acl_ethtool(struct ice_hw *hw, struct ice_ntuple_fltr *fltr)
 					  ICE_FLOW_ENTRY_HANDLE_INVAL);
 }
 
+/**
+ * ice_acl_del_all_fltrs - Delete all ACL filters from the filter list
+ * @vsi: the VSI being changed
+ *
+ * This function needs to be called while holding hw->fdir_fltr_lock
+ */
+void ice_acl_del_all_fltrs(struct ice_vsi *vsi)
+{
+	struct ice_ntuple_fltr *f_rule, *tmp;
+	struct ice_hw *hw = &vsi->back->hw;
+
+	list_for_each_entry_safe(f_rule, tmp, &hw->fdir_list_head, fltr_node) {
+		if (!f_rule->acl_fltr)
+			continue;
+
+		ice_del_acl_ethtool(hw, f_rule);
+		ice_ntuple_update_cntrs(hw, f_rule, false);
+		list_del(&f_rule->fltr_node);
+		kfree(f_rule);
+	}
+}
+
 /**
  * ice_vsi_manage_fdir - turn on/off flow director
  * @vsi: the VSI being changed
@@ -1860,6 +1978,32 @@ void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
 	mutex_unlock(&hw->fdir_fltr_lock);
 }
 
+/**
+ * ice_vsi_manage_acl - turn on/off ACL
+ * @vsi: the VSI being changed
+ * @ena: boolean value indicating if this is an enable or disable request
+ */
+void ice_vsi_manage_acl(struct ice_vsi *vsi, bool ena)
+{
+	struct ice_pf *pf = vsi->back;
+	struct ice_hw *hw = &pf->hw;
+
+	if (ena) {
+		set_bit(ICE_FLAG_ACL_ENA, pf->flags);
+		return;
+	}
+
+	mutex_lock(&hw->fdir_fltr_lock);
+	if (!test_and_clear_bit(ICE_FLAG_ACL_ENA, pf->flags))
+		goto release_lock;
+
+	ice_acl_del_all_fltrs(vsi);
+	ice_acl_rem_flows(hw);
+
+release_lock:
+	mutex_unlock(&hw->fdir_fltr_lock);
+}
+
 /**
  * ice_fdir_do_rem_flow - delete flow and possibly add perfect flow
  * @pf: PF structure
@@ -2002,7 +2146,9 @@ int ice_del_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	struct ice_hw *hw = &pf->hw;
 	int val;
 
-	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags) && !pf->hw.acl_tbl)
+	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags) &&
+	    !(test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
+	      READ_ONCE(hw->acl_max_fltr)))
 		return -EOPNOTSUPP;
 
 	/* Do not delete filters during reset */
@@ -2018,6 +2164,60 @@ int ice_del_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	return val;
 }
 
+/**
+ * ice_is_acl_filter - Check if it's a FD or ACL filter
+ * @fsp: pointer to ethtool Rx flow specification
+ *
+ * If any field of the provided filter is using a partial mask then this is
+ * an ACL filter.
+ *
+ * Return: true if ACL filter, false otherwise
+ */
+static bool ice_is_acl_filter(struct ethtool_rx_flow_spec *fsp)
+{
+	struct ethtool_tcpip4_spec *tcp_ip4_spec;
+	struct ethtool_usrip4_spec *usr_ip4_spec;
+
+	switch (fsp->flow_type & ~FLOW_EXT) {
+	case TCP_V4_FLOW:
+	case UDP_V4_FLOW:
+	case SCTP_V4_FLOW:
+		tcp_ip4_spec = &fsp->m_u.tcp_ip4_spec;
+
+		if (tcp_ip4_spec->ip4src &&
+		    tcp_ip4_spec->ip4src != htonl(ICE_FULL_IPV4_ADDR_MASK))
+			return true;
+
+		if (tcp_ip4_spec->ip4dst &&
+		    tcp_ip4_spec->ip4dst != htonl(ICE_FULL_IPV4_ADDR_MASK))
+			return true;
+
+		if (tcp_ip4_spec->psrc &&
+		    tcp_ip4_spec->psrc != htons(ICE_FULL_PORT_MASK))
+			return true;
+
+		if (tcp_ip4_spec->pdst &&
+		    tcp_ip4_spec->pdst != htons(ICE_FULL_PORT_MASK))
+			return true;
+
+		break;
+	case IPV4_USER_FLOW:
+		usr_ip4_spec = &fsp->m_u.usr_ip4_spec;
+
+		if (usr_ip4_spec->ip4src &&
+		    usr_ip4_spec->ip4src != htonl(ICE_FULL_IPV4_ADDR_MASK))
+			return true;
+
+		if (usr_ip4_spec->ip4dst &&
+		    usr_ip4_spec->ip4dst != htonl(ICE_FULL_IPV4_ADDR_MASK))
+			return true;
+
+		break;
+	}
+
+	return false;
+}
+
 /**
  * ice_update_ring_dest_vsi - update dest ring and dest VSI
  * @vsi: pointer to target VSI
@@ -2236,7 +2436,9 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	hw = &pf->hw;
 	dev = ice_pf_to_dev(pf);
 
-	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags) && !pf->hw.acl_tbl)
+	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags) &&
+	    !(test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
+	      READ_ONCE(hw->acl_max_fltr)))
 		return -EOPNOTSUPP;
 
 	/* Do not program filters during reset */
@@ -2253,13 +2455,31 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (fsp->flow_type & FLOW_MAC_EXT)
 		return -EINVAL;
 
-	max_location = ice_ntuple_get_max_fltr_cnt(hw);
+	mutex_lock(&hw->fdir_fltr_lock);
+	max_location = ice_ntuple_get_tbl_size(hw);
+	mutex_unlock(&hw->fdir_fltr_lock);
 	if (fsp->location >= max_location) {
 		dev_err(dev, "Failed to add filter. The number of ntuple filters or provided location exceed max %d.\n",
 			max_location);
 		return -ENOSPC;
 	}
 
+	/* ACL filter */
+	if (test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
+	    READ_ONCE(hw->acl_max_fltr) && ice_is_acl_filter(fsp)) {
+		/* The ACL programming path does not honor flex byte
+		 * (user-def) constraints. Routing a flex filter to ACL would
+		 * silently drop the flex match and offload a much broader
+		 * rule than requested, so reject it explicitly instead.
+		 */
+		if (userdata.flex_fltr) {
+			dev_err(dev, "Failed to add filter. Flex byte (user-def) filters cannot be offloaded to ACL.\n");
+			return -EOPNOTSUPP;
+		}
+
+		return ice_acl_add_rule_ethtool(vsi, cmd);
+	}
+
 	/* Only fdir filters below */
 	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
 		return -EOPNOTSUPP;
@@ -2273,12 +2493,19 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		goto free_input;
 
 	mutex_lock(&hw->fdir_fltr_lock);
-	/* FDir may have been torn down since the unlocked check above */
+	/* FDir may have been torn down, or a reset started, since the
+	 * unlocked checks above
+	 */
 	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags)) {
 		ret = -EOPNOTSUPP;
 		goto release_lock;
 	}
 
+	if (ice_is_reset_in_progress(pf->state)) {
+		ret = -EBUSY;
+		goto release_lock;
+	}
+
 	/* return error if no FDir filters are available, unless this
 	 * replaces an existing FDir filter (whose slot gets freed);
 	 * replacing an ACL filter frees no FDir capacity
@@ -2318,6 +2545,23 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	input->fdid_prio = ICE_FXD_FLTR_QW1_FDID_PRI_THREE;
 	input->comp_report = ICE_FXD_FLTR_QW0_COMP_REPORT_SW_FAIL;
 
+	/* Program the FDir rule before removing the ACL rule it replaces,
+	 * so that a failure leaves the ACL rule in place.
+	 */
+	if (old_fltr && old_fltr->acl_fltr) {
+		ret = ice_fdir_write_all_fltr(pf, input, true);
+		if (ret) {
+			ice_fdir_write_all_fltr(pf, input, false);
+			goto release_lock;
+		}
+
+		ret = ice_ntuple_update_list_entry(pf, input, fsp->location);
+		if (ret)
+			ice_fdir_write_all_fltr(pf, input, false);
+
+		goto release_lock;
+	}
+
 	/* input struct is added to the HW filter list */
 	ret = ice_ntuple_update_list_entry(pf, input, fsp->location);
 	if (ret)
diff --git a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
index 65018b76c7bf..9000cf119ab6 100644
--- a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
+++ b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
@@ -2058,7 +2058,7 @@ void ice_free_flow_profs(struct ice_hw *hw, u8 blk_idx)
 
 	mutex_lock(&hw->fl_profs_locks[blk_idx]);
 	list_for_each_entry_safe(p, tmp, &hw->fl_profs[blk_idx], l_entry) {
-		ice_flow_free_prof_entries(hw, (enum ice_block)blk_idx, p);
+		ice_flow_free_prof_entries(hw, p);
 
 		list_del(&p->l_entry);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
index 42cdeefac934..715d05c004c2 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -1576,32 +1576,25 @@ ice_flow_acl_is_prof_in_use(const struct ice_aqc_acl_prof_generic_frmt *buf)
 }
 
 /**
- * ice_flow_acl_disassoc_scen - Disassociate the scenario from the profile
+ * ice_flow_acl_reset_prof_assoc - disassociate this PF from an ACL profile
  * @hw: pointer to the hardware structure
- * @prof: pointer to flow profile
+ * @prof_id: ACL HW profile ID
  *
- * Disassociate the scenario from the profile for the PF of the VSI. If no
- * PF uses the profile afterwards, also reset its shared range checker and
- * extraction sequence state.
+ * Clear this PF's scenario association in the given ACL HW profile ID. If
+ * no PF's scenario slot is set afterwards, also reset its extraction
+ * sequence. The ACL profile table is device-wide, with one scenario slot
+ * per PF in every entry. The ID is dedicated to the PF that allocated it,
+ * so another PF's slot can only be stale, but serialize the
+ * query-modify-program sequence so it does not interleave with a sibling
+ * PF's update of the same entry.
  *
  * Return: 0 on success, negative on failure
  */
-static int ice_flow_acl_disassoc_scen(struct ice_hw *hw,
-				      struct ice_flow_prof *prof)
+static int ice_flow_acl_reset_prof_assoc(struct ice_hw *hw, u8 prof_id)
 {
 	struct ice_aqc_acl_prof_generic_frmt buf = {};
-	int err = 0;
-	u8 prof_id;
-
-	err = ice_flow_get_hw_prof(hw, ICE_BLK_ACL, prof->id, &prof_id);
-	if (err)
-		return err;
+	int err;
 
-	/* The ACL profile table is device-wide, with one scenario slot per
-	 * PF in every entry; serialize the query-modify-program sequence
-	 * so it does not interleave with a sibling PF's update of the same
-	 * entry.
-	 */
 	err = ice_acquire_change_lock(hw, ICE_RES_WRITE);
 	if (err)
 		return err;
@@ -1616,13 +1609,15 @@ static int ice_flow_acl_disassoc_scen(struct ice_hw *hw,
 	 * the profile as in use.
 	 */
 	if (!ice_flow_acl_is_prof_in_use(&buf) ||
-	    buf.pf_scenario_num[hw->pf_id] == ICE_ACL_INVALID_SCEN)
+	    buf.pf_scenario_num[hw->pf_id] == ICE_ACL_INVALID_SCEN) {
+		clear_bit(prof_id, hw->acl_hw_prof_assoc);
 		goto out;
+	}
 
 	/* Clear scenario for this PF */
 	buf.pf_scenario_num[hw->pf_id] = ICE_ACL_INVALID_SCEN;
 
-	/* Reset shared state if the profile is no longer used by any PF */
+	/* Reset the extraction sequence once no PF's slot is set */
 	if (!ice_flow_acl_is_prof_in_use(&buf)) {
 		memset(buf.byte_selection, 0, sizeof(buf.byte_selection));
 		memset(buf.word_selection, 0, sizeof(buf.word_selection));
@@ -1630,12 +1625,106 @@ static int ice_flow_acl_disassoc_scen(struct ice_hw *hw,
 	}
 
 	err = ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);
+	if (!err)
+		clear_bit(prof_id, hw->acl_hw_prof_assoc);
 
 out:
 	ice_release_change_lock(hw);
 	return err;
 }
 
+/**
+ * ice_flow_acl_disassoc_scen - Disassociate the scenario from the profile
+ * @hw: pointer to the hardware structure
+ * @prof: pointer to flow profile
+ *
+ * Disassociate the scenario from the profile for the PF of the VSI. If no
+ * PF's scenario slot is set afterwards, also reset its extraction
+ * sequence.
+ *
+ * Return: 0 on success, negative on failure
+ */
+static int ice_flow_acl_disassoc_scen(struct ice_hw *hw,
+				      struct ice_flow_prof *prof)
+{
+	u8 prof_id;
+	int err;
+
+	err = ice_flow_get_hw_prof(hw, ICE_BLK_ACL, prof->id, &prof_id);
+	if (err)
+		return err;
+
+	return ice_flow_acl_reset_prof_assoc(hw, prof_id);
+}
+
+/**
+ * ice_flow_acl_reset_prof_id - reset this PF's association for one profile
+ * @hw: pointer to the hardware structure
+ * @prof_id: ACL HW profile ID to reset
+ *
+ * Clear this PF's scenario association in the given ACL HW profile ID.
+ * The profile entry survives a PF reset; its extraction sequence is only
+ * reset once no PF's scenario slot is set in it.
+ */
+static void ice_flow_acl_reset_prof_id(struct ice_hw *hw, u8 prof_id)
+{
+	int err = ice_flow_acl_reset_prof_assoc(hw, prof_id);
+
+	if (err)
+		ice_debug(hw, ICE_DBG_ACL, "Could not reset profile %u, status: %d\n",
+			  prof_id, err);
+}
+
+/**
+ * ice_flow_acl_reset_pf_profs - reset this PF's ACL HW profile state
+ * @hw: pointer to the hardware structure
+ *
+ * Clear this PF's scenario association in every ACL HW profile ID. Used at
+ * probe time, where hw->acl_prof[] has no bookkeeping yet of which profile
+ * IDs a previous driver/FW state may have left associated with this PF
+ * (e.g. after a crash, kdump, or stale FW state), so every ID must be
+ * queried.
+ *
+ * Stop once a device-wide reset is signalled: no AdminQ command is sent
+ * until the reset handler clears hw->reset_ongoing, which it cannot do
+ * while the scan runs (fdir_fltr_lock is held, or the caller is the reset
+ * handler itself), so each remaining ID would only fail, possibly after
+ * polling for the change lock until its timeout.
+ */
+void ice_flow_acl_reset_pf_profs(struct ice_hw *hw)
+{
+	for (u8 prof_id = 0; prof_id < ICE_ACL_MAX_PROF; prof_id++) {
+		if (hw->reset_ongoing)
+			break;
+		ice_flow_acl_reset_prof_id(hw, prof_id);
+	}
+}
+
+/**
+ * ice_flow_acl_reset_pf_profs_in_use - reset only this PF's used ACL profiles
+ * @hw: pointer to the hardware structure
+ *
+ * Same effect as ice_flow_acl_reset_pf_profs(), but only for the profile
+ * IDs recorded in hw->acl_hw_prof_assoc as actually associated by this PF,
+ * instead of unconditionally scanning all ICE_ACL_MAX_PROF IDs. Intended
+ * for the reset/rebuild path, where hw->acl_hw_prof_assoc survives the
+ * reset and still records which profile IDs this PF associated pre-reset;
+ * limiting the scan there cuts down on FW change-lock acquisitions and the
+ * resulting cross-PF contention on a shared FW resource. Like
+ * ice_flow_acl_reset_pf_profs(), stops once a device-wide reset is
+ * signalled.
+ */
+void ice_flow_acl_reset_pf_profs_in_use(struct ice_hw *hw)
+{
+	u8 prof_id;
+
+	for_each_set_bit(prof_id, hw->acl_hw_prof_assoc, ICE_ACL_MAX_PROF) {
+		if (hw->reset_ongoing)
+			break;
+		ice_flow_acl_reset_prof_id(hw, prof_id);
+	}
+}
+
 /**
  * ice_flow_rem_entry_sync - Remove a flow entry
  * @hw: pointer to the HW struct
@@ -1904,6 +1993,8 @@ static int ice_flow_acl_set_xtrct_seq(struct ice_hw *hw,
 	/* Update the current PF */
 	buf.pf_scenario_num[hw->pf_id] = (u8)prof->cfg.scen->id;
 	err = ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);
+	if (!err)
+		set_bit(prof_id, hw->acl_hw_prof_assoc);
 
 out:
 	ice_release_change_lock(hw);
@@ -2104,6 +2195,25 @@ ice_flow_add_prof(struct ice_hw *hw, enum ice_block blk, enum ice_flow_dir dir,
 	return status;
 }
 
+/**
+ * ice_flow_prof_exists - check whether a flow profile is present
+ * @hw: pointer to the HW struct
+ * @blk: classification stage
+ * @prof_id: unique ID of the flow profile to look up
+ *
+ * Return: true if a flow profile with @prof_id is on @blk's profile list
+ */
+bool ice_flow_prof_exists(struct ice_hw *hw, enum ice_block blk, u64 prof_id)
+{
+	bool found;
+
+	mutex_lock(&hw->fl_profs_locks[blk]);
+	found = !!ice_flow_find_prof_id(hw, blk, prof_id);
+	mutex_unlock(&hw->fl_profs_locks[blk]);
+
+	return found;
+}
+
 /**
  * ice_flow_rem_prof - Remove a flow profile and all entries associated with it
  * @hw: pointer to the HW struct
@@ -2150,7 +2260,10 @@ int ice_flow_rem_prof(struct ice_hw *hw, enum ice_block blk, u64 prof_id)
  * Walks hw->fl_profs[ICE_BLK_ACL] under hw->fl_profs_locks[ICE_BLK_ACL] and
  * removes every profile associated with @scen_id, so the list walk and the
  * per-entry removal are covered by a single critical section instead of
- * ice_flow_rem_prof()'s own per-call lock/unlock.
+ * ice_flow_rem_prof()'s own per-call lock/unlock. Every matching profile is
+ * attempted even if an earlier one fails, so the scenario can still be torn
+ * down below; any profile whose removal fails has its (about to be invalid)
+ * scenario pointer cleared so nothing dereferences it afterwards.
  *
  * Return: 0 on success, or the last error encountered while removing a
  * profile.
@@ -2163,15 +2276,22 @@ int ice_flow_rem_acl_scen_profs(struct ice_hw *hw, u16 scen_id)
 	mutex_lock(&hw->fl_profs_locks[ICE_BLK_ACL]);
 
 	list_for_each_entry_safe(p, tmp, &hw->fl_profs[ICE_BLK_ACL], l_entry) {
+		int err;
+
 		if (!p->cfg.scen || p->cfg.scen->id != scen_id)
 			continue;
 
 		/* p becomes invalid after the call if it succeeds */
-		status = ice_flow_rem_prof_sync(hw, ICE_BLK_ACL, p);
-		if (status) {
+		err = ice_flow_rem_prof_sync(hw, ICE_BLK_ACL, p);
+		if (err) {
 			ice_debug(hw, ICE_DBG_ACL, "ice_flow_rem_prof_sync failed. status: %d\n",
-				  status);
-			break;
+				  err);
+			status = err;
+			/* The scenario is still torn down below; drop this
+			 * profile's now-stale scenario pointer so nothing
+			 * dereferences it once the scenario is freed.
+			 */
+			p->cfg.scen = NULL;
 		}
 	}
 
@@ -2712,6 +2832,14 @@ int ice_flow_add_entry(struct ice_hw *hw, enum ice_block blk, u64 prof_id,
 		goto out_unlock;
 	}
 
+	/* ice_flow_rem_acl_scen_profs() clears cfg.scen of a profile it
+	 * failed to remove while tearing down that profile's scenario
+	 */
+	if (blk == ICE_BLK_ACL && !prof->cfg.scen) {
+		status = -EINVAL;
+		goto out_unlock;
+	}
+
 	/* Allocate memory for the entry being added and associate
 	 * the VSI to the found flow profile
 	 */
@@ -2867,25 +2995,22 @@ ice_flow_rem_entries_by_id(struct ice_hw *hw, enum ice_block blk,
 }
 
 /**
- * ice_flow_free_prof_entries - free all flow entries of a flow profile
+ * ice_flow_free_prof_entries - free all flow entries of a profile in SW only
  * @hw: pointer to the HW struct
- * @blk: classification stage
  * @prof: flow profile whose entries are freed
  *
- * Used when the profile itself is being freed regardless of the HW state
- * (reset or teardown). The SW state of an entry is released even if its HW
- * removal fails, e.g. because the AdminQ is unavailable during a reset.
+ * Used when the profile itself is being freed as part of a reset or driver
+ * teardown, where the HW state is discarded anyway: the reset wipes it or
+ * the ACL table is deallocated, and ice_acl_init_tbl() invalidates every row
+ * of a newly allocated ACL table. So the entries are not removed from HW;
+ * the AQ commands would fail during a reset or be redundant otherwise.
  */
-void ice_flow_free_prof_entries(struct ice_hw *hw, enum ice_block blk,
-				struct ice_flow_prof *prof)
+void ice_flow_free_prof_entries(struct ice_hw *hw, struct ice_flow_prof *prof)
 {
 	struct ice_flow_entry *e, *t;
 
 	mutex_lock(&prof->entries_lock);
 	list_for_each_entry_safe(e, t, &prof->entries, l_entry) {
-		if (!ice_flow_rem_entry_sync(hw, blk, e))
-			continue;
-
 		list_del(&e->l_entry);
 		kfree(e->entry);
 		kfree(e->acts);
diff --git a/drivers/net/ethernet/intel/ice/ice_flow.h b/drivers/net/ethernet/intel/ice/ice_flow.h
index 381fb5a61db1..f7b0955e8d43 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.h
+++ b/drivers/net/ethernet/intel/ice/ice_flow.h
@@ -531,6 +531,7 @@ int
 ice_flow_add_prof(struct ice_hw *hw, enum ice_block blk, enum ice_flow_dir dir,
 		  struct ice_flow_seg_info *segs, u8 segs_cnt,
 		  bool symm, struct ice_flow_prof **prof);
+bool ice_flow_prof_exists(struct ice_hw *hw, enum ice_block blk, u64 prof_id);
 int ice_flow_rem_prof(struct ice_hw *hw, enum ice_block blk, u64 prof_id);
 int ice_flow_rem_acl_scen_profs(struct ice_hw *hw, u16 scen_id);
 u64 ice_flow_find_entry(struct ice_hw *hw, enum ice_block blk, u64 entry_id);
@@ -546,8 +547,7 @@ int ice_flow_rem_entry(struct ice_hw *hw, enum ice_block blk, u64 entry_h);
 int
 ice_flow_rem_entries_by_id(struct ice_hw *hw, enum ice_block blk,
 			   u64 entry_id, u64 keep_h);
-void ice_flow_free_prof_entries(struct ice_hw *hw, enum ice_block blk,
-				struct ice_flow_prof *prof);
+void ice_flow_free_prof_entries(struct ice_hw *hw, struct ice_flow_prof *prof);
 void
 ice_flow_set_fld(struct ice_flow_seg_info *seg, enum ice_flow_field fld,
 		 u16 val_loc, u16 mask_loc, u16 last_loc, bool range);
@@ -556,6 +556,8 @@ ice_flow_add_fld_raw(struct ice_flow_seg_info *seg, u16 off, u8 len,
 		     u16 val_loc, u16 mask_loc);
 int ice_flow_rem_vsi_prof(struct ice_hw *hw, u16 vsi_handle, u64 prof_id);
 void ice_rem_vsi_rss_list(struct ice_hw *hw, u16 vsi_handle);
+void ice_flow_acl_reset_pf_profs(struct ice_hw *hw);
+void ice_flow_acl_reset_pf_profs_in_use(struct ice_hw *hw);
 int ice_replay_rss_cfg(struct ice_hw *hw, u16 vsi_handle);
 int ice_set_rss_cfg_symm(struct ice_hw *hw, struct ice_vsi *vsi, bool symm);
 int ice_add_avf_rss_cfg(struct ice_hw *hw, struct ice_vsi *vsi,
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 2170e4a6bfa2..00a3420bb3c5 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -18,6 +18,7 @@
 #include "ice_sf_eth.h"
 #include "ice_hwmon.h"
 #include "ice_acl.h"
+#include "ice_acl_main.h"
 /* Including ice_trace.h with CREATE_TRACE_POINTS defined will generate the
  * ice tracepoint functions. This must be done exactly once across the
  * ice driver.
@@ -610,6 +611,27 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 	 */
 	mutex_lock(&hw->fdir_fltr_lock);
 	ice_clear_hw_tbls(hw);
+
+	if (hw->acl_tbl) {
+		/* The IDs are only valid until the reset. Device-wide
+		 * resets wipe FW ACL state anyway, so only SW state needs
+		 * dropping. FW also reclaims this PF's ACL table and
+		 * scenario on PFR, but while the AdminQ is alive tear them
+		 * down properly before the PFR, while the IDs are still
+		 * owned by this PF. ice_clear_hw_tbls() above already freed
+		 * the ACL flow profiles without disassociating them, so
+		 * first clear this PF's scenario slot in the HW profile
+		 * IDs it associated, before the scenario ID is released
+		 * and can be handed out to another PF.
+		 */
+		if (reset_type == ICE_RESET_PFR &&
+		    ice_check_sq_alive(hw, &hw->adminq)) {
+			ice_flow_acl_reset_pf_profs_in_use(hw);
+			ice_acl_destroy_tbl(hw);
+		} else {
+			ice_acl_free_tbl_sw(hw);
+		}
+	}
 	mutex_unlock(&hw->fdir_fltr_lock);
 	/* disable the VSIs and their queues that are not already DOWN */
 	set_bit(ICE_VSI_REBUILD_PENDING, ice_get_main_vsi(pf)->state);
@@ -3973,6 +3995,9 @@ static void ice_set_pf_caps(struct ice_pf *pf)
 				       func_caps->fd_fltr_best_effort);
 	}
 
+	/* ACL is always initially available */
+	set_bit(ICE_FLAG_ACL_ENA, pf->flags);
+
 	clear_bit(ICE_FLAG_PTP_SUPPORTED, pf->flags);
 	if (func_caps->common_cap.ieee_1588)
 		set_bit(ICE_FLAG_PTP_SUPPORTED, pf->flags);
@@ -4360,10 +4385,13 @@ static int ice_send_version(struct ice_pf *pf)
 /**
  * ice_acl_create_hw - create ACL HW table and scenario
  * @pf: ptr to PF device
+ * @full_prof_scan: if true, reset every ACL HW profile ID's association
+ *		    for this PF; if false, reset only the profile IDs
+ *		    recorded in hw->acl_hw_prof_assoc as used by this PF
  *
  * Return: 0 on success, negative on error
  */
-static int ice_acl_create_hw(struct ice_pf *pf)
+static int ice_acl_create_hw(struct ice_pf *pf, bool full_prof_scan)
 {
 	struct ice_acl_tbl_params params = {};
 	struct ice_hw *hw = &pf->hw;
@@ -4396,6 +4424,40 @@ static int ice_acl_create_hw(struct ice_pf *pf)
 	params.concurr = false;
 	params.num_dep_tbls = 0;
 
+	/* Clear this PF's scenario association from its ACL HW profile IDs.
+	 * The device-wide ACL profile table survives a PF reset, and a
+	 * profile's extraction sequence is only reset once no PF's scenario
+	 * slot is set in it. Do this before creating the table/scenario
+	 * below: the scrub does not depend on either, and a stale slot
+	 * must not be left behind for sibling PFs if table or scenario
+	 * creation then fails.
+	 *
+	 * At probe there is no SW bookkeeping yet of which profile IDs a
+	 * previous driver instance (crash, kdump, unclean unload) may have
+	 * left associated with this PF, so every ID must be scanned. At
+	 * rebuild, hw->acl_hw_prof_assoc still records the IDs this PF
+	 * actually associated pre-reset, so the scan is narrowed to those:
+	 * ice_prepare_for_reset() frees this PF's ACL flow profiles in SW
+	 * (ice_clear_hw_tbls()) before the table is destroyed, so they are
+	 * never disassociated the normal way. A PFR with a live AdminQ
+	 * scrubs them there already, but a PFR with a dead AdminQ or a
+	 * failed disassociation leaves stale associations that only the
+	 * bitmap can find. Device-wide resets clear the profile table along
+	 * with the rest of the FW ACL state, so the recorded IDs are then
+	 * either clear or already re-associated by a sibling PF; only this
+	 * PF's own slot is ever modified, so neither case is disturbed.
+	 *
+	 * Each ID is scanned under its own change-lock acquisition instead
+	 * of one lock held across the whole scan: a scan of all 128 IDs
+	 * plus their programming AQs is not guaranteed to fit under the
+	 * FW's change-lock hold timeout, and holding it that long would
+	 * also block sibling PFs' profile updates for its duration.
+	 */
+	if (full_prof_scan)
+		ice_flow_acl_reset_pf_profs(hw);
+	else
+		ice_flow_acl_reset_pf_profs_in_use(hw);
+
 	err = ice_acl_create_tbl(hw, &params);
 	if (err)
 		return err;
@@ -4437,18 +4499,38 @@ static int ice_init_acl(struct ice_pf *pf)
 	struct ice_hw *hw = &pf->hw;
 	int err;
 
-	hw->acl_prof = devm_kzalloc_objs(dev, *hw->acl_prof,
-					 ICE_FLTR_PTYPE_MAX);
-	if (!hw->acl_prof)
-		return -ENOMEM;
-
 	/* The netdev is already registered by the time this runs, so a
 	 * concurrent ethtool ACL add may race table/scenario creation; it
 	 * rechecks hw->acl_tbl under fdir_fltr_lock, so hold the same lock
-	 * here across creation and the error unwind.
+	 * here across the hw->acl_prof store, creation and the error
+	 * unwind, so ice_rebuild()'s locked `if (hw->acl_prof)` check can't
+	 * race the store.
+	 *
+	 * The service task already runs, so a reset may be in progress.
+	 * Every ice_prepare_for_reset() caller sets a reset-in-progress bit
+	 * before it drops hw->acl_tbl under this lock, and the bit stays set
+	 * until ice_rebuild() has returned or the reset has failed, in which
+	 * case no rebuild follows and the next reset frees the table again.
+	 * Creating the table in that window would leave a table whose FW IDs
+	 * do not survive the reset for ice_rebuild() to trip over, so leave
+	 * ACL disabled instead.
 	 */
 	mutex_lock(&hw->fdir_fltr_lock);
-	err = ice_acl_create_hw(pf);
+
+	if (ice_is_reset_in_progress(pf->state)) {
+		dev_warn(dev, "Reset in progress, ACL not initialized\n");
+		err = -EBUSY;
+		goto unlock;
+	}
+
+	hw->acl_prof = devm_kzalloc_objs(dev, *hw->acl_prof,
+					 ICE_FLTR_PTYPE_MAX);
+	if (!hw->acl_prof) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+
+	err = ice_acl_create_hw(pf, true);
 	if (err)
 		goto free_acl_prof;
 	mutex_unlock(&hw->fdir_fltr_lock);
@@ -4458,6 +4540,7 @@ static int ice_init_acl(struct ice_pf *pf)
 free_acl_prof:
 	devm_kfree(dev, hw->acl_prof);
 	hw->acl_prof = NULL;
+unlock:
 	mutex_unlock(&hw->fdir_fltr_lock);
 
 	return err;
@@ -4469,14 +4552,33 @@ static int ice_init_acl(struct ice_pf *pf)
  */
 static void ice_deinit_acl(struct ice_pf *pf)
 {
+	struct ice_vsi *vsi = ice_get_main_vsi(pf);
 	struct device *dev = ice_pf_to_dev(pf);
 	struct ice_hw *hw = &pf->hw;
 
+	/* Skip if a failed devlink reinit already destroyed the lock;
+	 * nothing can have been added to the ACL state afterwards, since
+	 * the netdev stays unregistered.
+	 */
+	if (!test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags))
+		return;
+
+	/* Entries have to be removed while flow profiles still exist, since
+	 * ice_del_acl_ethtool() looks the flow entry up through them. Hold
+	 * fdir_fltr_lock across the whole teardown so a concurrent reset
+	 * (which rebuilds the ACL table under the same lock) cannot race
+	 * with unload freeing this same state.
+	 */
+	mutex_lock(&hw->fdir_fltr_lock);
+
+	if (vsi)
+		ice_acl_del_all_fltrs(vsi);
+
 	ice_acl_rem_flows(hw);
 	ice_acl_destroy_tbl(hw);
 
 	if (!hw->acl_prof)
-		return;
+		goto unlock;
 
 	for (int i = 0; i < ICE_FLTR_PTYPE_MAX; i++) {
 		struct ice_acl_hw_prof *hw_prof = hw->acl_prof[i];
@@ -4490,6 +4592,9 @@ static void ice_deinit_acl(struct ice_pf *pf)
 
 	devm_kfree(dev, hw->acl_prof);
 	hw->acl_prof = NULL;
+
+unlock:
+	mutex_unlock(&hw->fdir_fltr_lock);
 }
 
 /**
@@ -5301,11 +5406,14 @@ void ice_unload(struct ice_pf *pf)
 	ice_deinit_features(pf);
 	ice_tc_indir_block_unregister(vsi);
 	ice_unregister_netdev(vsi);
-	/* ACL state is used by ethtool ntuple ops and ndo_set_features
-	 * under rtnl only; unregister_netdev() fences those, ice_unload()
-	 * does not hold rtnl. Tear ACL down only after that, regardless
-	 * of Safe Mode: the PF may have entered it after ACL was
-	 * initialized. No-op if ice_init_acl() did not run.
+	/* ethtool ntuple ops and ndo_set_features use ACL state under
+	 * rtnl; unregister_netdev() fences those, ice_unload() does not
+	 * hold rtnl. The service task is still running here, so its
+	 * reset path is not fenced; ice_deinit_acl() serializes with the
+	 * ACL part of it on fdir_fltr_lock. Tear ACL down only after
+	 * unregister_netdev(), regardless of Safe Mode: the PF may have
+	 * entered it after ACL was initialized. No-op if ice_init_acl()
+	 * did not run.
 	 */
 	ice_deinit_acl(pf);
 	/* Free the FDir filters ice_deinit_features() skipped in Safe Mode
@@ -6707,6 +6815,7 @@ ice_set_features(struct net_device *netdev, netdev_features_t features)
 		bool ena = !!(features & NETIF_F_NTUPLE);
 
 		ice_vsi_manage_fdir(vsi, ena);
+		ice_vsi_manage_acl(vsi, ena);
 		ena ? ice_init_arfs(vsi) : ice_clear_arfs(vsi);
 	}
 
@@ -8005,6 +8114,46 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		ice_rebuild_arfs(pf);
 	}
 
+	mutex_lock(&hw->fdir_fltr_lock);
+	if (hw->acl_prof) {
+		/* The stale HW table SW state left by the reset was already
+		 * dropped in ice_prepare_for_reset(); hold fdir_fltr_lock
+		 * across the hw->acl_prof check, recreating the HW
+		 * table/scenario and replaying flow profiles from preserved
+		 * SW state, so a concurrent ethtool ACL add cannot race the
+		 * check or see half-rebuilt state. Rebuild regardless of
+		 * ICE_FLAG_ACL_ENA, since replaying while ntuple is disabled
+		 * is already a no-op, and this keeps HW state consistent
+		 * with the preserved SW state for whenever it is
+		 * re-enabled.
+		 *
+		 * hw->acl_tbl is always NULL here: ice_prepare_for_reset()
+		 * for this reset already freed it, and ice_init_acl() does
+		 * not create a table while a reset is in progress.
+		 *
+		 * If the DDP package reload failed and the PF entered Safe
+		 * Mode, ACL cannot be used (probe skips ACL init in Safe
+		 * Mode too), so only drop the preserved SW state.
+		 */
+		if (ice_is_safe_mode(pf)) {
+			err = -EOPNOTSUPP;
+		} else if (!ice_acl_create_hw(pf, false)) {
+			err = ice_acl_replay_flows(hw);
+			if (!err)
+				err = ice_acl_replay_fltrs(pf);
+		} else {
+			err = -EIO;
+		}
+
+		if (err) {
+			dev_err(dev, "Failed to rebuild ACL\n");
+			if (vsi)
+				ice_acl_del_all_fltrs(vsi);
+			ice_acl_rem_flows(hw);
+		}
+	}
+	mutex_unlock(&hw->fdir_fltr_lock);
+
 	if (vsi && vsi->netdev)
 		netif_device_attach(vsi->netdev);
 
@@ -9123,6 +9272,8 @@ static void ice_remove_q_channels(struct ice_vsi *vsi, bool rem_fltr)
 
 		mutex_lock(&hw->fdir_fltr_lock);
 		ice_fdir_del_all_fltrs(vsi);
+		ice_acl_del_all_fltrs(vsi);
+		ice_acl_rem_flows(hw);
 		mutex_unlock(&hw->fdir_fltr_lock);
 	}
 
@@ -9387,6 +9538,17 @@ static int ice_setup_tc_mqprio_qdisc(struct net_device *netdev, void *type_data)
 			dev_err(dev, "Custom Tx scheduler feature enabled, can't configure ADQ\n");
 			return -EBUSY;
 		}
+
+		mutex_lock(&pf->hw.fdir_fltr_lock);
+		ret = ice_acl_has_fwd_fltr_beyond(&pf->hw,
+						  mqprio_qopt->qopt.offset[0] +
+						  mqprio_qopt->qopt.count[0]);
+		mutex_unlock(&pf->hw.fdir_fltr_lock);
+		if (ret) {
+			netdev_err(netdev, "ACL ntuple filters direct to queues outside TC0; delete them before configuring ADQ\n");
+			return -EBUSY;
+		}
+
 		ret = ice_tear_down_devlink_rate_tree(pf);
 		if (ret)
 			return ret;
@@ -9397,6 +9559,7 @@ static int ice_setup_tc_mqprio_qdisc(struct net_device *netdev, void *type_data)
 				   ret);
 			return ret;
 		}
+
 		memcpy(&vsi->mqprio_qopt, mqprio_qopt, sizeof(*mqprio_qopt));
 		set_bit(ICE_FLAG_TC_MQPRIO, pf->flags);
 		/* don't assume state of hw_tc_offload during driver load
diff --git a/drivers/net/ethernet/intel/ice/ice_type.h b/drivers/net/ethernet/intel/ice/ice_type.h
index 4e062eb75666..511a062e7702 100644
--- a/drivers/net/ethernet/intel/ice/ice_type.h
+++ b/drivers/net/ethernet/intel/ice/ice_type.h
@@ -1028,6 +1028,14 @@ struct ice_hw {
 	 * lockless readers use it instead of dereferencing acl_tbl
 	 */
 	u16 acl_max_fltr;
+/* Maximum number of ACL HW profiles */
+#define ICE_ACL_MAX_PROF		128
+	/* Bitmap of HW ACL profile IDs this PF has associated a scenario
+	 * with (set in ice_flow_acl_set_xtrct_seq(), cleared once
+	 * disassociated); narrows the rebuild-time profile reset scan to
+	 * the IDs this PF actually used instead of scanning every ID.
+	 */
+	DECLARE_BITMAP(acl_hw_prof_assoc, ICE_ACL_MAX_PROF);
 
 	/* dvm boost update information */
 	struct ice_dvm_table dvm_upd;
-- 
2.56.1

