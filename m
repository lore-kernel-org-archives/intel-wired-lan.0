Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55EE606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tbUq/ACL;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGXA/8jG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E8F840534;
	Mon, 21 Dec 2026 13:45:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l8OrpsDGSXSG; Mon, 21 Dec 2026 13:45:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6952440539
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797860702;
	b=BTPTb/2EoTtz08JiQQHtB/YhF/rGRAEr4+yYG2m8dLlp1phdSTycNw0xsyKv1lA5327X
	 W1fsZgZ+XiBVg8rsmETnRzt5msas+OCjUWcVsHSssigCuc0fbsyyEKN6qkNZyZ0fVIsMm
	 UR0j3Yvl1CSbDVVi0FkY4byMk/aX0JpOV3t0FQo2+tcEPTJPLpRpBNBJMSNpPKBirke+g
	 dfZUR1qUdEoNvs8nGcY29t3H7pP1dcbfbUeCQDYx9AIFHYlQc+o5GEIQo9+dDKpCBT+ae
	 MRt8+ocVvS6V2SXcIGuy5uixO1l859Ffj6t1G34fmlaJpc5AtcnFv43siVZgNNJB57A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797860702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rE4F75sZSy5owABLCpJxM2mcbldPai8d9z/WV213VDk=;
	b=kpGuUw8j6YiZArsgRt5CZXTqrMOTvSxb9ejdLM7rQFAE+z5EWb1eTrQZu0fNDajsGDNn
	 V4e1UoTb/8vAT/SjQKG73Xjvw1RCdPtPCAY51KHg2vHkvu4vRdbdyFnRDU42qAq40uKo+
	 1fX1owmuI8jW3i8kbOhksWc9G/2JySUPoornk5zW18/WY8uRI0dQ6h8+Bz7uXv6LDwQbe
	 d70tU5Ua3UY2R8NcjyykNBMHtOtN4QP4eTrZjAnHm5duVYY0V9xjAv8Xcfknt/m8u2KLx
	 CEhDwfVvAhglFNGV9l3nt+qVjeaK/A5HCGcEIQBtljYGaOq8NHBhTfdIZqITpfxfNng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kGXA/8jG";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797860702;
	bh=rE4F75sZSy5owABLCpJxM2mcbldPai8d9z/WV213VDk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tbUq/ACLGYmuM8jArDMmvjy/byY1k8ZP6Hgn+YFlQQYpONe/SVWxiAxqH7GiOPbxQ
	 e3q1B4O5jcZiQvb+yaQ7Jj8S+y6MLMkVleKsz+WEv99KobmtPPnRO8A3ZsR2ZiUxrL
	 hbaQn/om+m4U6IPKXQ/mg3O9owhPJe8E/kiYOEM6TATN7XxC/X39yEK2yFrSL1NseW
	 nziRkLdEET0Hv2JeCtGoJreJ5YdHd5pc8pjy54NRfrmBl4XdJGmh/V1K1QKrdF6jd3
	 JHaCHvKV7V4CHaUM07hxArB9aw70aEaI/XZ2/S7lSuC/dPcyHxuIaWnFv4H+yJXI/J
	 z2Lhvvj3YUNvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6952440539;
	Mon, 21 Dec 2026 13:45:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CFC726C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 13:45:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B4CCA40534
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 13:45:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hjidbJjYwEwY for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 13:44:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F1CF40533
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=tushar.vyavahare@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=kGXA/8jG
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2F1CF40533
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 13:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797860699; x=1829396699;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=rE4F75sZSy5owABLCpJxM2mcbldPai8d9z/WV213VDk=;
 b=kGXA/8jGh4ZkmE3STPBdm/2Foxthxy7EPmFOmbVfjUqpiKssLDIyNaoT
 N5FHWFk401XPb3JkoLEv3CRBDkmvUAKeBm64cg9zHiueHSglP1uE8cfFu
 iDFlnSyULYMRH+zYbS01eojmZy8x/C6yuu7g3XHHpBzGJ7bEYQ+qGfZvs
 Dt+AWnPK7vqMkM3v2//oH4h14/0rochnnR3yLrtH6chbTD9EZ1/xf+e+d
 QQbvVF+dUySTXzlmVnCuKvNX/2r0f92wudyieTBkZEuzq/8YCYkql3x1j
 H54yL0oA098TRWZBENWPF2nHG1lQaQTQABlXf83fyDB7p/M0sAPfexzmg w==;
X-CSE-ConnectionGUID: jl+bC3LFSM21NEagYAOv/w==
X-CSE-MsgGUID: Gv5z6IdXTOOnKKi3etwVpA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6864130"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6864130"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 05:44:51 -0800
X-CSE-ConnectionGUID: QltXjlA+RuyGtCV+6Egkvg==
X-CSE-MsgGUID: OxAOCCzMSEG3zjkLnYuMlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20439337"
Received: from unknown (HELO brc05..) ([10.190.162.60])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 05:44:49 -0800
From: Tushar Vyavahare <tushar.vyavahare@intel.com>
To: magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 maciej.fijalkowski@intel.com, przemyslaw.kitszel@intel.com
Cc: tushar.vyavahare@intel.com
Subject: [PATCH iwl-next v2] i40e: program MAC filters before restarting VSIs
 after a reset
Date: Mon, 21 Dec 2026 13:37:53 +0000
Message-ID: <20261221133753.482301-1-tushar.vyavahare@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a reset, i40e_rebuild() re-adds the VSIs. i40e_add_vsi() only
marks their MAC filters as I40E_FILTER_NEW and sets
__I40E_MACVLAN_SYNC_PENDING, leaving it to the service task to program
them. The service task does not run while __I40E_RESET_RECOVERY_PENDING
is set and nothing schedules it once the rebuild is done, so the
filters reach the HW at its next timer tick, up to a second later.

i40e_rebuild() restarts the VSIs before that. The netdev then has
carrier while the HW has no MAC filters for the VSI, and frames
addressed to it are dropped. Resets that re-create the main VSI are
affected the most, because i40e_vsi_reinit_setup() also removes the
default filter that the firmware installs for the port MAC address.
This is the case when an XDP program is attached or detached and when
the channel count changes. A plain PF reset keeps the default filter
and only misses the remaining filters for that time.

Program the filters in i40e_rebuild() before restarting the VSIs, by
calling i40e_sync_vsi_filters() for each rebuilt VSI. It is already
called outside the service task when a VF VSI is set up and when a VSI
is released. Skip the VF VSIs: i40e_reset_all_vfs() releases and
re-creates them right after, so programming their filters here would
only add admin queue commands.

i40e_sync_vsi_filters() also applies the netdev flags, so move the
restore of the promiscuous setting in front of it. This keeps the order
that the two had when the service task did the sync. In the other
order, i40e_set_promiscuous() switches multicast promiscuous mode off
again on a PF without a VEB or in MFP mode, and IFF_ALLMULTI is lost
until the flags change.

The issue was triggered by the AF_XDP selftest
tools/testing/selftests/drivers/net/xsk.py on an X710 (8086:1572,
firmware 6.01). The test attaches an XDP program, binds a zero-copy
socket and expects traffic about 60 ms later, and most of its "rx"
cases timed out. On an unmodified kernel, bpftrace probes on
netif_carrier_on() and i40e_aq_add_macvlan_v2() showed a kworker adding
the filters 17 to 939 ms after carrier on. A ping with a 10 ms interval
from the link partner lost about 980 ms of replies around
"ethtool -L $dev combined 8".

With this change, on the same adapter, the filters are added 15 to
20 ms before carrier on for XDP attach and detach, ethtool -L and a PF
reset forced through debugfs. The ping loses about 140 ms around
ethtool -L, which is the reset itself, and the xsk.py cases that timed
out because of this pass. XDP attach and detach and the PF reset were
also run with two VFs, without errors. With IFF_ALLMULTI or IFF_PROMISC
set, multicast frames for a group that the host has not joined are
received before and after each of these resets.

Signed-off-by: Tushar Vyavahare <tushar.vyavahare@intel.com>
---
v1->v2:
- Call i40e_sync_vsi_filters() for each VSI instead of
  i40e_sync_filters_subtask(). The subtask returns early when a service
  task that is still running has already cleared
  __I40E_MACVLAN_SYNC_PENDING, or when __I40E_VF_DISABLE is set.
- Skip the VF VSIs. v1 added their filters and i40e_reset_all_vfs()
  removed them again right after.
- Restore the promiscuous setting before the sync. In v1 the restore
  came after it and switched multicast promiscuous mode off on a PF
  without a VEB or in MFP mode, so IFF_ALLMULTI was lost.

All three were found by the sashiko review of v1. The second and the
third are confirmed by test, the first only by reading the code.

v1: https://lore.kernel.org/intel-wired-lan/20261216124754.350390-1-tushar.vyavahare@intel.com/

Is this a fix or an improvement? I am not sure, so the patch is sent
to iwl-next without a Fixes tag.

The link is reported up while frames for the port's MAC address are
dropped for up to a second. Nothing else goes wrong. The service task
calls i40e_sync_filters_subtask() again after i40e_reset_subtask(), so
a reset handled there gets its filters in the same pass. Only resets
that are called directly, as for XDP and ethtool -L, wait for the
service timer.

If you see it as a fix, I will resend it to iwl-net with a Fixes tag
for 41c445ff0f48 ("i40e: main driver core").

The third point does not show on the X710 that I tested on: the driver
keeps the flow director VSI, so the PF always has a VEB. To test it, I
forced the branch of i40e_set_promiscuous() for a PF without a VEB in a
test-only build. There the unmodified driver keeps IFF_ALLMULTI in
effect across the resets, v1 loses it and v2 keeps it.

Not tested: VMDq/macvlan offload, ADq channels, X722, MFP mode, core
and global resets.

An AI coding assistant (GitHub Copilot) was used for the root cause
analysis, the code change, the changelog and the test runs on my test
machine. I have reviewed the result.
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 31 +++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index c8337bef5dbf..0eb257c4dde0 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -11084,14 +11084,9 @@ static void i40e_rebuild(struct i40e_pf *pf, bool reinit, bool lock_acquired)
 	i40e_add_filter_to_drop_tx_flow_control_frames(&pf->hw,
 						       pf->main_vsi_seid);
 
-	/* restart the VSIs that were rebuilt and running before the reset */
-	i40e_pf_unquiesce_all_vsi(pf);
-
-	/* Release the RTNL lock before we start resetting VFs */
-	if (!lock_acquired)
-		rtnl_unlock();
-
-	/* Restore promiscuous settings */
+	/* Restore promiscuous settings. Do it before the filter sync below,
+	 * which sets multicast promiscuous mode for IFF_ALLMULTI.
+	 */
 	ret = i40e_set_promiscuous(pf, pf->cur_promisc);
 	if (ret)
 		dev_warn(&pf->pdev->dev,
@@ -11099,6 +11094,26 @@ static void i40e_rebuild(struct i40e_pf *pf, bool reinit, bool lock_acquired)
 			 pf->cur_promisc ? "on" : "off",
 			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
 
+	/* i40e_add_vsi() only marked the MAC filters of the rebuilt VSIs as
+	 * new. Program them before restarting the VSIs instead of leaving it
+	 * to the service task, as the HW drops frames for a VSI without them.
+	 * Skip the VF VSIs, which i40e_reset_all_vfs() re-creates below.
+	 */
+	i40e_pf_for_each_vsi(pf, v, vsi) {
+		if (vsi->type == I40E_VSI_SRIOV ||
+		    test_bit(__I40E_VSI_RELEASING, vsi->state))
+			continue;
+		if (i40e_sync_vsi_filters(vsi))
+			set_bit(__I40E_MACVLAN_SYNC_PENDING, pf->state);
+	}
+
+	/* restart the VSIs that were rebuilt and running before the reset */
+	i40e_pf_unquiesce_all_vsi(pf);
+
+	/* Release the RTNL lock before we start resetting VFs */
+	if (!lock_acquired)
+		rtnl_unlock();
+
 	i40e_reset_all_vfs(pf, true);
 
 	/* tell the firmware that we're starting */

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.43.0

