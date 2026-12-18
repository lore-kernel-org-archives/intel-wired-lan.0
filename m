Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D56C606A333
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=70s9xth/;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S406Eyyf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5DD168231B;
	Fri, 18 Dec 2026 14:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jpxdke6xhzx1; Fri, 18 Dec 2026 14:00:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9067E822E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602415;
	b=UDAKmv+5VB3tba6zoTBqX8+Vi5g2pgfcyL6dOmFe54bk9hxhHcgsDAlUmhWo0VRqKoPh
	 j4pH9ZFyAtDFTeqjydvmDehqran05vxrd/1vUWHDeofTJdmlTP0bQD7rtSYhJ1b6M+pd+
	 9T9uHhhEhXObJFZShmGnp3jYtOa2y1+HbIo+jpmoEAwOBn9Zkah/2Outq4EvgW5r6vSLI
	 t6ZqnFMpWh523eWrsnpSa4pCdPkw4F40cOBDvYDa/9JUmLhQ/s5cgGU/rnLiYqiV+sfBA
	 7eSM/sPlBamtajhh0CtLApxF9d9e2HYkKaTkX/Cg6xzQJukjIVsMHTYZA1XkvT07mxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602415;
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
	bh=xYlYZmd2YBqXlzeUoUI8rFiVwWVHJ82xKc4eyrXCEow=;
	b=bz6vY+b5JDAJQn/I7JYb719dn0s+iy6fSL+vwhkWh2vVZZsYbHSyP2gwIH4pjUsp2lAA
	 MvVwcYVeDIOTgEJt3MpiOEZzxO9zvY+/je/WZWPVnlCk+QUUReIwYnuNLXCiUgojNpY27
	 /l+NalQsnM7TFNUwcS6CxOm6WgTRdvK/V6LVbiEd/pBiJrnnFXMNsbG56jxDIzHoVz04A
	 dKO7u2IkRYt4efuwM04te0GONafzhsPYbhzKkXGKKWYhLiNeQVn4EvVPFOXK5ILy17yik
	 wSLhR2RheAtnLGlTKKIT7HYVceBTYWcHjXbc36tvf6XRtE0ErgSWNS/WKMUybXkXgFA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S406Eyyf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602415;
	bh=xYlYZmd2YBqXlzeUoUI8rFiVwWVHJ82xKc4eyrXCEow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=70s9xth/tduirvnR3TST80v27waeuk0UnOV4C2EKBaRQbVK3CGNG7t7Ip+86nXlvM
	 M/J4amszpauskm57wGLd/rrxCmpRUjvqReMydGTgVqcUtTHV5efdqcn17Zz/VSmYuZ
	 rwmvOcTp/r8+kl/JV5hg2eBA5O/YxQggt2+LaSaFG+qKuX9YOcHmSPHvHpWL+NCVQN
	 mRpnWCfxlvksxdMoF1npdh+5qqwxHd6QP1C0Mc8uJuMdBlXTqRJpAQNcC4LcpukSFJ
	 wy5k8rE0YrWKGX7o0u7n/r8XXoXM910tIfwBbFuybHaIjtcadEH6WoyLizROnsifE8
	 K1f5Y3JaB4HVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9067E822E2;
	Fri, 18 Dec 2026 14:00:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A6C0B475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8CCB1822C7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FvhOAw6ULz6G for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 271CE822E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=S406Eyyf
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 271CE822E2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602413; x=1829138413;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xYlYZmd2YBqXlzeUoUI8rFiVwWVHJ82xKc4eyrXCEow=;
 b=S406EyyfN7Wplc8+TQHmYJwourVpZh/RqVm+NhhaS0jPeT/wsRO9gODX
 GkMXD4NZYkuHxE3Sx9rcWmqdaNU2+vn2Pv9o6sXPahUQ9Tf5r2XL6hU3K
 tnQDBpi+IcjVlsPv9Nh5doMxtdJHT5QGCYOXjLlm3UysLxP55SohPuEnJ
 Ml9iykoGkOrDePpwbLC3/27huasMWzYlYO/Ug9A9aq5uTZlupMTprzoYQ
 91JCnoDG4+2vdLMXWvf91j/V9E8W11rHGqIvkNY1EBXIpc0bOYlGAQxbr
 NQ83/0TWWkKVQcbq9rRrKjLtucUu34KO63OBOJQEx+YdICtm9eImYAlT3 w==;
X-CSE-ConnectionGUID: Nn6AkW5jSemb0yL/iKh0WQ==
X-CSE-MsgGUID: +SsqSRguTCSIKfQ2tsSeUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6680406"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680406"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:00:10 -0800
X-CSE-ConnectionGUID: nGmp1MG2SnuD4qKbCiJKYw==
X-CSE-MsgGUID: Yz46Mt/mRxa7CxxpMyLInQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18509943"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 06:00:08 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 39DCD2FC69;
 Fri, 18 Dec 2026 14:00:06 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v7 01/13] ice: fix aRFS being disabled by a rejected
 ntuple rule
Date: Fri, 18 Dec 2026 15:00:08 +0100
Message-ID: <20261218140021.20529-2-marcin.szycik@linux.intel.com>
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
management in ice_ethtool_fdir.c"). Clear it when ice_fdir_rem_flow()
removes the input set, so that a failure to program the new input set
does not leave the flow type marked as perfect. Since
ice_cfg_fdir_xtrct_seq() also validates the flow spec, a rule that is
rejected both by that validation and by the location, capacity or
duplicate check now gets the error of the latter (-ENOSPC or -EINVAL).
Failures after the input set has been programmed, such as a reset
starting concurrently or a failure to write the filter to HW, still
leave it changed. That is a separate, pre-existing unwind issue not
addressed here.

Discovered by AI code review agent.

Fixes: 28bf26724fdb ("ice: Implement aRFS")
Fixes: a3336056504d ("ice: Fix memory management in ice_ethtool_fdir.c")
Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index 8805f0efe977..4ed1889a877d 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -400,6 +400,7 @@ ice_fdir_rem_flow(struct ice_hw *hw, enum ice_block blk,
 		prof->fdir_seg[tun] = NULL;
 	}
 	prof->cnt = 0;
+	clear_bit(flow, hw->fdir_perfect_fltr);
 }
 
 /**
@@ -1390,18 +1391,20 @@ ice_cfg_fdir_xtrct_seq(struct ice_pf *pf, struct ethtool_rx_flow_spec *fsp,
 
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
@@ -2000,10 +2003,6 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (fsp->flow_type & FLOW_MAC_EXT)
 		return -EINVAL;
 
-	ret = ice_cfg_fdir_xtrct_seq(pf, fsp, &userdata);
-	if (ret)
-		return ret;
-
 	max_location = ice_get_fdir_cnt_all(hw);
 	if (fsp->location >= max_location) {
 		dev_err(dev, "Failed to add filter. The number of ntuple filters or provided location exceed max %d.\n",
@@ -2033,6 +2032,10 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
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

