Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48DB606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6MJH3597;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dVUKom3h
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B7368230F;
	Fri, 18 Dec 2026 14:00:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 13RuyC0pgVy6; Fri, 18 Dec 2026 14:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9302B822E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602413;
	b=LrJ5ZQFdDUNwt/EbBzyYhMAA3BDv+Pl21gkrh1z31hWOdYwwPM2FvHDBQD5n4GwUocJA
	 KvBe0/cBwrmmjuTxrLdczQq1rGczfxgutpaUFIUpIsvONewOz50OvqFEDYq10TMtYkCJF
	 KlfiuXXuyPcpxK7bMVVgp0K2E7w2OG2veORRIDY7NgQItRVLrsr3XgjO0Pk621Bcw4ugj
	 0yH+HFp1es8CFo9xYHORUaDXO8x5XoK4s5Yvwk/AVMtTjcPy+3gnQegcsMh0dK1tKuC2a
	 nkMYb0t+hu0S7EYDjyknCVyQXeiR6hR3VSJ+G0juMEFgVDLXudZpS9Yub6qGyNFNuVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602413;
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
	bh=jVxD5ZgButxYmCJGUNsVIPFwYQMOoiSaupWwWr4oMCg=;
	b=EdeELbbeoZklfns+iVhdqySpSZSubHPclAryBk3Go9rfdmTNFZbcRwKHAmugkOsBE+4t
	 plCi6oNHC4QKO2l9leHvRZo2gDzVVsU8CStqLNXNfAS38Pu1J893tfYocxY2oarRBxsjP
	 hOHtyScVXv4Acdy/sd/tq2klaUjvWiKSYwi2swNd3h4GtT1LBM3jyoZi9m/uTfCF4MNLh
	 v2q2kI1AFx6lfZWuOOr53+z8EwhzRxfW+ywrCpPEWhGx8kxajr4/grwzAM61ZsVz/h5Ca
	 sQKPs90xBkkKvqdm+4VKHdP1uZrSdknwQd8g3fJZyvRwZfMohf5TufBbBATV62bhRlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dVUKom3h;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602413;
	bh=jVxD5ZgButxYmCJGUNsVIPFwYQMOoiSaupWwWr4oMCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6MJH3597MkrecenQPnfL73LuAAqUXHcjEBaPgvextirCaAeb6nG9W3srkl+LgwEZH
	 AlVylLJZ0wbbRm2KNr2l+HLb143ormjKatVEQkAKP/krwvvq7h8hjMFbyDD7IhGdTf
	 8OS2dXY3PnaplE1V9XZisRkomjwd+sT8YGMxOIlTNAqcFAYl8QRVH7s8rgyXpJ9WG2
	 TA4cS4DI7+C2OvuzN6Tn/I8QuGRv2XNQ74BFCUMZWNFdwJX26bB3MJudfub61YDnhN
	 k4BzpcDlgnoRkQVOaQAm3RctLET5IpW4rsFFRFqWSc4stU2l8Mo9EB6FicPhR7HZ4z
	 fScKxyPL/0spA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9302B822E2;
	Fri, 18 Dec 2026 14:00:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6ABB364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9CEED822E3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kJNW7ykVoGMA for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B32B0822C7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=dVUKom3h
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B32B0822C7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602412; x=1829138412;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jVxD5ZgButxYmCJGUNsVIPFwYQMOoiSaupWwWr4oMCg=;
 b=dVUKom3hB6AhXzkYEJ2K3BHN9iJQ2yX+70BjYPHxMNi4XJtTJY9cysrY
 W0RAfwbaqJecB6wsQHA3K0l6V0CZ7617IWJHRObmyO3FP04VvL/+SGP90
 iByosBLOpDrTDrup6RJttnp/tmuPDYAWPMtGp4DPqg/vN5bLeGrHFCdb/
 bk/NuqTWLQDrpHzv451GCPGJ30a+dYpDJJseosr3YYncdv1FtRO3CTMRp
 jq4iD7ZlAt1u2v9owmxzxceHR25LT2jLGlqPs0rUhRLKuJuILrt2hTozg
 pDA6laUjuNQPp5lfFxU2KFUNC+D9pG4gTRXh1bcTOvaxD0g2qYDtGZCLz A==;
X-CSE-ConnectionGUID: JjRx31aoTdGhp17Duh8o8Q==
X-CSE-MsgGUID: 91eukhhKQgWjZBTqRRnXJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6680404"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680404"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:00:10 -0800
X-CSE-ConnectionGUID: wtZ8Wk4SRXq+JWFvXWSvDg==
X-CSE-MsgGUID: p75ra3x+QBKuQalQneN73Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18509941"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 06:00:08 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id CB7902FC6D;
 Fri, 18 Dec 2026 14:00:06 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Lukasz Czapnik <lukasz.czapnik@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>
Subject: [PATCH iwl-next v7 02/13] ice: fix stale FDir profile after replacing
 a filter with another flow type
Date: Fri, 18 Dec 2026 15:00:09 +0100
Message-ID: <20261218140021.20529-3-marcin.szycik@linux.intel.com>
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

When a Flow Director filter replaces the last Flow Director filter of a
different flow type at the same location, the old flow type's profile is
not released, as ice_ntuple_update_list_entry() only does so on delete.
For tcp4/udp4/tcp6/udp6, the stale profile keeps aRFS blocked for that
flow type even after all ntuple rules of that type are gone, because the
default perfect-match profile aRFS needs is never restored.

Reproducer:
  CPU=3
  ethtool -K $PF ntuple on
  echo 32768 > /proc/sys/net/core/rps_sock_flow_entries
  for q in /sys/class/net/$PF/queues/rx-*/rps_flow_cnt; do
    echo 2048 > $q
  done
  systemctl stop irqbalance
  grep -E "ice-$PF-TxRx-[0-9]+$" /proc/interrupts | while read irq rest; do
    q=${rest##*-}; echo $q > /proc/irq/${irq%:}/smp_affinity_list
  done
  ethtool -N $PF flow-type tcp4 dst-port 5001 action 1 loc 1
  ethtool -N $PF flow-type udp4 dst-port 5001 action 1 loc 1
  ethtool -N $PF delete 1
  taskset -c $CPU iperf3 -s -1 -D
  # iperf3 -c $IP # on link partner
  # Rx should land on queue $CPU

Note that if the bug manifests, the TCP stream might still incidentally
get steered to the same queue.

As no ntuple rules are left, aRFS should steer the flow to Rx queue
$CPU, whose interrupt is served by CPU $CPU where the receiver runs, so
rx_queue_${CPU}_packets should account for the traffic. Without fix,
ice_rx_flow_steer() returns -EOPNOTSUPP for every TCP/IPv4 flow and the
traffic stays on whichever queue RSS picks, so packet processing and the
receiving application run on different CPUs. Toggling ntuple, reloading
the driver, or adding and deleting another tcp4 rule brings aRFS back.
Connectivity is not affected, only Rx locality.

Release the old profile whenever no filter of the old flow type is
left, unless the replacing filter has the same flow type and thus uses
the already programmed profile.

Discovered by AI code review agent.

Fixes: cac2a27cd9ab ("ice: Support IPv4 Flow Director filters")
Signed-off-by: Lukasz Czapnik <lukasz.czapnik@intel.com>
Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index 4ed1889a877d..a46be764d07b 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -1726,7 +1726,12 @@ ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
 		ice_ntuple_update_cntrs(hw, old_fltr->flow_type, false);
 		/* update sb-filters count, specific to ring->channel */
 		ice_update_per_q_fltr(vsi, old_fltr->orig_q_index, false);
-		if (!input && !hw->fdir_fltr_cnt[old_fltr->flow_type])
+		/* When a filter is replaced by another filter of the same flow
+		 * type, the new filter's profile is already programmed and
+		 * must be kept.
+		 */
+		if ((!input || input->flow_type != old_fltr->flow_type) &&
+		    !hw->fdir_fltr_cnt[old_fltr->flow_type])
 			/* we just deleted the last filter of flow_type so we
 			 * should also delete the HW filter info.
 			 */
-- 
2.56.1

