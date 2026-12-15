Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2804A606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=M9R2rzkb;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uv4lofVP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0752481F5A;
	Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fM5KFBdGKp9B; Tue, 15 Dec 2026 19:15:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CA3281751
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362140;
	b=jKFcRjqvR9LoACXjsljd8lkD7w+O2ZxTRXpAUkRIRs27uXzBT7Q7EN8Akc4TPeQsKhP5
	 VhXb8/4kAlWc1sMbNBsUkWTz1ZVBG87a0Lv0lyX/41hKhegzLcta/8hid9fgk5dcGRpIZ
	 sqsflC36pWRcJYoj1HgJuDnaYyn7DcHMkj56HO34xbvgO+XI7LYyLlPlM3cBe5bZt1/Qk
	 jnatEN6EtYMRNzDto+y+oavBQ5/SM10NsBm4LDoVbcQAZfbqvsKemgbPPwMhelia+mfeA
	 2JdwtPdA86HFrwGISEM+81hRdFqyGQC1Hs3X1q553rvG4zymxTkbwPWvZ+8WCl32ImQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362140;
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
	bh=3IXCJScr9iwtv/Z32tCBt9whxqL9EU+QTLlPkaHCTtk=;
	b=L2yz7YbKLh5O0C0GSeoMhmGluSUbyPo6h3ZO67XEq1l097OOO47To3vhD2Zznlv79kux
	 gShp6F44MNMqQmF4j+tQluG143fOTn4568r5uEN3tfzmihL7A67FiFFoBKOdrW+w1ovrN
	 Vn+KKFw0WmnrrhgrKSr1hw2UYSRe1FtwLYwxTZbFhZytnbNyv0gEDUVrKJX2V01V4Z1jg
	 PFD0MBeOaqz8x8lD1G1XT0jl/37jzY1jkJctGgjtDUEfk7ZmN61o8P4zQwXIlKXCrxSdX
	 jiZPCcscCXs/S0frML39dgV8iyUdvomECM6LlrXrn6rmTL/hSpP6TcIOLpywpSCsV+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362140;
	bh=3IXCJScr9iwtv/Z32tCBt9whxqL9EU+QTLlPkaHCTtk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M9R2rzkbx6Dvnq5L3/O0zIo9TQ/wctu0Bp7hABvdSTKaf1Dnu3vN5fcvyBgr132/s
	 UvKCaYU0l+xnDMDjWqf/P3TqvPm5twObnIZcqKYI8SWqjgm6nybPvcbEYg1MRinKWC
	 m/P4n2qWBJ6pLTbAtOACmIlxHUYLMvn6CnSwh0wg2VexwtUmqUVSfmoK1IxtCKcqlo
	 pVmODVJx9snCntQDAmfHTa0I6wKLyz3d3TU3DlKtfzfRC/JgkdHiErqrgWrKJ9BfHK
	 hLbDuc0diGAXljuKXolDR6kyyKvURF0iEfhCsVaRvWa06Xg3OV+wen3q1MB+YFK2nG
	 0oF58sIaU46oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CA3281751;
	Tue, 15 Dec 2026 19:15:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D3E2A105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B91F160DA2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EKn67HphTv-3 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:15:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A36B160DB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Uv4lofVP
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A36B160DB9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362137; x=1828898137;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3IXCJScr9iwtv/Z32tCBt9whxqL9EU+QTLlPkaHCTtk=;
 b=Uv4lofVPzrouG5q3cZBfED2bkAJxC+RWC/YIA7Fd3jvzkXGWvrYYQp0X
 fzTwp6hqeMFXbK/IzRvEP+kn/dhnIdPpUOzRPzl1ZDjYU+Ri544zlNTMU
 ropiA4pZzvU2a1wpzOFs4MMX8DwPO68tJ74+gqvPp2wLNzAjRupt5SOX5
 cKVu9GE2y2XBB0DNJRWMeOa/A7PqXLoj1jtyZbP6bhGN3W24ScsitK3SB
 2Mj0duyI2U0YxAmogaSQR9yPQYOHra4Rv1rqKUO9BSQ0Rx4fqV8wUwFn4
 2mEoLsDDmelgnMkrKbONXlryI/EhVW2tDUP8NsgZeNGj8UBxicVeCm8Ru w==;
X-CSE-ConnectionGUID: lk9bP5NKRR6Ap/3MQoxnBg==
X-CSE-MsgGUID: xE7n8pEVRBaAJI5U5yVVPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445643"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6445643"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:15:35 -0800
X-CSE-ConnectionGUID: TLctRcBCSlWTFrTxY/PpCQ==
X-CSE-MsgGUID: EGWk8NwhT4S2axo1vgnIJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17319056"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 11:15:33 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 30A8032EB2;
 Tue, 15 Dec 2026 19:15:32 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v6 01/13] ice: fix aRFS being disabled by a rejected
 ntuple rule
Date: Tue, 15 Dec 2026 20:15:17 +0100
Message-ID: <20261215191529.23032-2-marcin.szycik@linux.intel.com>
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

ice_add_ntuple_ethtool() calls ice_cfg_fdir_xtrct_seq(), which programs
the Flow Director input set of the rule's flow type, before checking the
rule location, the number of available filters and whether the rule is a
duplicate. A rule rejected by one of these checks has therefore already
replaced the input set and updated the flow type's perfect-filter state.

When the flow type has no Flow Director filters, the rejected rule
replaces its default perfect-match (4-tuple) input set. If the rejected
rule does not match on the full 4-tuple, this marks the flow type as not
using a perfect filter. ice_arfs_is_perfect_flow_set() then returns
false, and aRFS stops steering flows of that type.

ice_cfg_fdir_xtrct_seq() also updates the perfect-filter state before
ice_fdir_set_hw_fltr_rule() has accepted the new input set. That
function rejects a different input set if the flow type has Flow
Director filters, or if aRFS has active filters of that type. In the
latter case the input set stays intact, but the flow type is still
marked as not using a perfect filter, so the check that protects aRFS
ends up disabling it. Conversely, a rejected 4-tuple rule can mark a
non-perfect input set as perfect; aRFS then adds 4-tuple filters to it
and deleting the last filter does not restore the default input set.

Before this change, after an "ethtool -N" command fails, aRFS silently
stops steering flows of the affected type (e.g. TCP/IPv4) to the queue
of the consuming CPU, although no ntuple rule was added. Flows stay on
their RSS queue until the default input set is restored, either by
adding and then deleting a valid rule of that flow type, by toggling
ntuple, or by reloading the driver. After this change, a rule rejected
by one of these checks leaves the input set and aRFS untouched.

Reproducer:
  CPU=3
  LOC=1000000 # or 1

  ethtool -K $PF ntuple on
  echo 32768 > /proc/sys/net/core/rps_sock_flow_entries
  for q in /sys/class/net/$PF/queues/rx-*/rps_flow_cnt; do
    echo 2048 > $q
  done
  systemctl stop irqbalance
  grep -E "ice-$PF-TxRx-[0-9]+$" /proc/interrupts | while read irq rest; do
    q=${rest##*-}; echo $q > /proc/irq/${irq%:}/smp_affinity_list
  done
  taskset -c $CPU iperf3 -s -D

  # iperf3 -c $IP -t 60 # on link partner
  # packets should land on queue $CPU

  # while traffic runs:
  ethtool -N $PF flow-type tcp4 src-ip 192.0.2.1 action 1 loc $LOC
  # stop iperf3 -c
  # iperf3 -c $IP # on link partner
  # again, packets should land on queue $CPU

Note that if the bug manifests, the TCP stream might still incidentally
get steered to the same queue.

Program the input set only after the location, capacity and duplicate
checks, under fdir_fltr_lock, which also protects the per-flow filter
counts consulted by ice_fdir_set_hw_fltr_rule(). Update the
perfect-filter state only once the input set has been programmed or
found unchanged, as before commit a3336056504d ("ice: Fix memory
management in ice_ethtool_fdir.c"). Since ice_cfg_fdir_xtrct_seq() also
validates the flow spec, a rule that is rejected both by that validation
and by the location, capacity or duplicate check now gets the error of
the latter (-ENOSPC or -EINVAL). Failures after the input set has been
programmed, such as a reset starting concurrently or a failure to write
the filter to HW, still leave it changed. That is a separate,
pre-existing unwind issue not addressed here.

Discovered by AI code review agent.

Fixes: 28bf26724fdb ("ice: Implement aRFS")
Fixes: a3336056504d ("ice: Fix memory management in ice_ethtool_fdir.c")
Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index 8805f0efe977..d90d9f53f39a 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -1390,18 +1390,20 @@ ice_cfg_fdir_xtrct_seq(struct ice_pf *pf, struct ethtool_rx_flow_spec *fsp,
 
 	fltr_idx = ice_ethtool_flow_to_fltr(fsp->flow_type & ~FLOW_EXT);
 
-	assign_bit(fltr_idx, hw->fdir_perfect_fltr, perfect_filter);
-
 	/* add filter for outer headers */
 	ret = ice_fdir_set_hw_fltr_rule(pf, seg, fltr_idx,
 					ICE_FD_HW_SEG_NON_TUN);
+	if (ret && ret != -EEXIST) {
+		/* could not write filter, free memory */
+		goto err_exit;
+	}
+
+	assign_bit(fltr_idx, hw->fdir_perfect_fltr, perfect_filter);
+
 	if (ret == -EEXIST) {
 		/* Rule already exists, free memory and count as success */
 		ret = 0;
 		goto err_exit;
-	} else if (ret) {
-		/* could not write filter, free memory */
-		goto err_exit;
 	}
 
 	/* make tunneled filter HW entries if possible */
@@ -2000,10 +2002,6 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (fsp->flow_type & FLOW_MAC_EXT)
 		return -EINVAL;
 
-	ret = ice_cfg_fdir_xtrct_seq(pf, fsp, &userdata);
-	if (ret)
-		return ret;
-
 	max_location = ice_get_fdir_cnt_all(hw);
 	if (fsp->location >= max_location) {
 		dev_err(dev, "Failed to add filter. The number of ntuple filters or provided location exceed max %d.\n",
@@ -2033,6 +2031,10 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 		goto release_lock;
 	}
 
+	ret = ice_cfg_fdir_xtrct_seq(pf, fsp, &userdata);
+	if (ret)
+		goto release_lock;
+
 	if (userdata.flex_fltr) {
 		input->flex_fltr = true;
 		input->flex_word = cpu_to_be16(userdata.flex_word);
-- 
2.56.1

