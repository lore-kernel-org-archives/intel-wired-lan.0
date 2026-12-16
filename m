Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130AC606A321
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 16:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rckBXJyi;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jD9+cGvE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1B41605E3;
	Wed, 16 Dec 2026 16:26:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3RgdYZmpuTta; Wed, 16 Dec 2026 16:26:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 43ABC60623
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797438395;
	b=mJDZP8RtB8xygPJxPHBeeEMMhlbXuVcJydilXDZKwdprN8cHnSm1/ycA5sdt46/gzMye
	 8JNwdDA+t7wSPJdbQPh2bTMztf3ibTUhPLT+JZxx8DC7k+lMiyqZop5dMCVHU+L5Dhees
	 /7MNXvzMF+LdVG4W0bpX5bUiXsydOwzF2zaXCRu0UXtpUfGAO4r5bxDcszp92OYfPZuid
	 FzwbnbjGf2cd/PWdBMEfVHAac7VXd3OMmnx/Cp4ifoG2d3ka0fQGlBPJO2OjsCqj/UwDy
	 Jmx2EqGWJ2tUIOm41LyGe0plGcj526a8kNuB+iTwVMM8Ukd4esNjnBQ6BDtsgCh0i3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797438395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mU+vGU2yJBR9c8pjaipCqNVtN4k7nrd2te6vJbk+KnQ=;
	b=SEwgnAuI+gceMgKpfYP8O40RR51I7lWu9iPstRyztEQwlMjJtp/1ILmLZigkryRj9kps
	 apCBPGuf0660hMtDn8bsAOZSAgGS6HMiaGOIM+8Wj1G+HDSIqzT/z3VIKEEQJdSqhb+hb
	 Hk+JlN2GPoBVRSqXeqqdKKBLdl5Sj4qUZpl7EWs3hCE6BNkX/GAFHzfiuOW0QiPRFGrsq
	 Gkg9JFHTbSCgtbNdLyoevIbqfACgjtqEfuCaLiC3BVgYTpzzTGye9yMJpg2yFA0ZI88/h
	 XpJjoheHMTmNMGFKPRQ78+h369T/NGTvIGTp1FJVMg8U4EnQz9peNwJPLoh6osvZ7lQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797438395;
	bh=mU+vGU2yJBR9c8pjaipCqNVtN4k7nrd2te6vJbk+KnQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rckBXJyi15lX41GFwvwCseoN7Q2GlcShbW6cp4xRBdlT5yHPpIzV6ZvmQXNgt2ZlK
	 8bA34eDsd64pNDUq1z+SMH4B1gdtP7UHAsE8MXtTq6n99kLz8tO79O+0QTlm9U73Ym
	 1Ys7mcZ6aMNtWTkDOzg3GbLjBPoJ+8tVAmYmZVdOUlhpAXz7K+AJe/i8gZE2Fiswo4
	 2ZtW1Fzwp35S1WVQtGVuVO/j+y2dgDRBNThqYitBsFBuCVtVZ+OJxZAtr8bOWeYzt8
	 3mWNh7UXqdyqxZytCf2VRni2LWBsFWAV7LsRsFiOTFHfbIHUOMh5lmNK2qedCLrNJV
	 ylRL7WG5+deEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 43ABC60623;
	Wed, 16 Dec 2026 16:26:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD8F6111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:54:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CF3A282275
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8x4H-2SzBxBS for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 12:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 26F848226C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=tushar.vyavahare@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=jD9+cGvE
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 26F848226C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797425686; x=1828961686;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=mU+vGU2yJBR9c8pjaipCqNVtN4k7nrd2te6vJbk+KnQ=;
 b=jD9+cGvE4LlMLrdmtwWE/Tczx0oR+1lK6dw52uP9QKt6OHXJPV4JHzV8
 F0Hqnjl7XZKiI2BQl7Qxo+s3G+WjzifQrAR2ZKIzyD10IrXl2PkmBCEtr
 T9XiO3R5VOsBe5p0g+wSQRxUlvzaT4X+yZmq0FRsbGz8UO0VKx0cX5YnA
 XFnm06UZ1YzlL0Cl+Gvf9rynmSBYVLVViT5UIEVGHASb0n2300CmaE+r9
 +Amyt6rKsRRsMRya2edrCy+Oup/XvannuEQtFhjxD+PXI4LsqrybJyzmg
 WY8YVrUF7QI1L4arL2WNgfZ/6oNPgei75X3gg+GAn6/6v9ZBQGCo8P4hI Q==;
X-CSE-ConnectionGUID: 2QSiWZMbS/aVRwGPx0kA2g==
X-CSE-MsgGUID: vZAAh9Y3SEqrczUwHlgjPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6389186"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6389186"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:54:44 -0800
X-CSE-ConnectionGUID: YNb1g2VMQx+huRKSP+Q51Q==
X-CSE-MsgGUID: DbLRUgzVSACZ8Wz3iu0Kkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17284861"
Received: from unknown (HELO brc05..) ([10.190.162.60])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:54:43 -0800
From: Tushar Vyavahare <tushar.vyavahare@intel.com>
To: magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 maciej.fijalkowski@intel.com, przemyslaw.kitszel@intel.com
Cc: tushar.vyavahare@intel.com
Subject: [PATCH iwl-next] i40e: program MAC filters before restarting VSIs
 after a reset
Date: Wed, 16 Dec 2026 12:47:54 +0000
Message-ID: <20261216124754.350390-1-tushar.vyavahare@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 16:26:34 +0000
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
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

Program the pending filters in i40e_rebuild() before restarting the
VSIs. i40e_sync_vsi_filters() is already called outside the service
task when a VF VSI is set up and when a VSI is released.

The filters of VF VSIs are now programmed once more than needed, since
i40e_reset_all_vfs() re-creates those VSIs right after.

The issue was triggered by the AF_XDP selftest
tools/testing/selftests/drivers/net/xsk.py on an X710 (8086:1572,
firmware 6.01). The test attaches an XDP program, binds a zero-copy
socket and expects traffic about 60 ms later, and most of its "rx"
cases timed out. On an unmodified kernel, bpftrace probes on
netif_carrier_on() and i40e_aq_add_macvlan_v2() showed a kworker adding
the filters 17 to 939 ms after carrier on. A ping with a 10 ms interval
from the link partner lost about 980 ms of replies around
"ethtool -L $dev combined 8".

With this change, on the same adapter, the filters are added 14 to
19 ms before carrier on for XDP attach and detach, ethtool -L and a PF
reset forced through debugfs. The ping loses about 140 ms around
ethtool -L, which is the reset itself, and the xsk.py cases that timed
out because of this pass. The same resets were also run with two VFs,
without errors.

Signed-off-by: Tushar Vyavahare <tushar.vyavahare@intel.com>
---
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

Not tested: VMDq/macvlan offload, ADq channels, X722, core and global
resets.

An AI coding assistant (GitHub Copilot) was used for the root cause
analysis, the code change, the changelog and the test runs on my test
machine. I have reviewed the result.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index c8337bef5dbf..70694dd95d05 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -11084,6 +11084,12 @@ static void i40e_rebuild(struct i40e_pf *pf, bool reinit, bool lock_acquired)
 	i40e_add_filter_to_drop_tx_flow_control_frames(&pf->hw,
 						       pf->main_vsi_seid);
 
+	/* i40e_add_vsi() only marked the MAC filters of the rebuilt VSIs as
+	 * new. Program them before restarting the VSIs instead of leaving it
+	 * to the service task, as the HW drops frames for a VSI without them.
+	 */
+	i40e_sync_filters_subtask(pf);
+
 	/* restart the VSIs that were rebuilt and running before the reset */
 	i40e_pf_unquiesce_all_vsi(pf);
 

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.43.0

