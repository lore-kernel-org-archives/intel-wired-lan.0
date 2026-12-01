Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25969606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 15:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IZiMmvGu;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mZswc4DX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0640880F7B;
	Tue,  1 Dec 2026 15:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnBe58BioMNd; Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7000080F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138579;
	b=dQMrUF/YpWTNJVkDFl9ADVhRB7E1ng5LW5mVjlMFmNQ1ViROb9cqvmJl1PD8qM05ilB9
	 aVh1G/aj71U7uYM31NSpxlePqRtaOfuhwX1h0Rw5iYorWIFoLoX3kEm426zLgeHx+JYxv
	 oyafxUB7NJiJnZDGvwa7qpU4M8ee+UDl1WclNSjloYLt7ClEjrYBa31x9owVzuQLWi01Q
	 d2GTK/3JT9zxvSkQIDNalySVRgMT7oXjDMKg0tyOGIg9JuusZa+4th6tAaxIAWoXYWRyq
	 rZQYXp4fFCbhzYOrf/cUT3noC1jf8tWjyW0zSMfaw2f3tTyEMDfq/iyjoTp3SsDk+1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=A1zD04wAXjMKZ5TsfZ9qOPTFrSauOwtlWC4/VMdQOM0=;
	b=sgMpo56a/d+5CKM11qTJblAniLdQt0nWSqM3JsfCQss5zSEyVmSIXTDjMZKellvhEdRM
	 WQm12QNRxTyHkFhkdgljA1KrV7++SizgsIWIY5pBa3zm+kk7YB8YYo1Ncbw0S683MoK13
	 ctf+phw4Oc32yrmfS2hfeHixmFV7GzdLzI3T8HbShpjtS4Uz7NFtwj1jnIkA13JztBrp3
	 vLklzZVaJ2ct8QhxMEF6TD9V9KyfH63ejrSSimMt3p0hERQtn3fRy2orVPTR2eRTZel6H
	 8siq6dhQVAFlvdOACb0kNcHHrOOHhbystj1jWM3YLkWqzdS0NKhP8dqMAWJiPJmuG/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796138579;
	bh=A1zD04wAXjMKZ5TsfZ9qOPTFrSauOwtlWC4/VMdQOM0=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IZiMmvGufHrpmr2mCDV5NdnnXfX+4BpCigACIR+lioMlh2w/whf5mV12NT5oURYdY
	 ur8m6aMv3KFEhIivgBO/ientar11VMUMqpCAkSJh2akrVywOJVVmYh/P8907rCZsVE
	 Uvxid+yMtowySCvMLeKF0NYf8OvQt6zwCMTGBueBNMqWtCnTnGcbJMVFahOJ/7KpyL
	 0L/H4z7AgYnCVOxm9zcA9HNxDGFKsle14Ai52elo7I7JkgEp4qK3Btj6ZMXY6OuiG/
	 7XyZaQNPz67qrNiUkro+n1oFzJa/MOEc5jmV2dm+3nSI+ApesfzBh2nwv5nfImA1gU
	 lzVMXES7F1ERw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7000080F7D;
	Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AB42A0F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60AD840669
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WGG6DKrSgp5g for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 15:22:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 02ABE40621
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=mZswc4DX
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 02ABE40621
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796138576; x=1827674576;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=A1zD04wAXjMKZ5TsfZ9qOPTFrSauOwtlWC4/VMdQOM0=;
 b=mZswc4DXHApUL2FDU/KgJDa5ta2QYahtCo8JM45YQCnd0q9Kkmum+MKA
 gMvXDEP/4B428IUzElbT+lTn/1gNKxvw2nLC3YCnmW7y4bmSv7K79bYdD
 36tu6wbSRMQj3PFlV/DjDGpXMhccusoQgTJXDqKyf1J6o/kW/EYGnl72s
 tVPQLsR4A9VsNIDHu0wUzjJK3Sax8oyKlsZ4aXf3fTYESBo6IBVBiwqwR
 DtdOpZvj0dC9ZEcKU9hgrp54ztWy3Yob+bek7zckE/usF3e186dS7am2o
 uEJuMH9jKoqG0eBhsyMqBNxTZvr3uwAxfqqYVdLNZL98Fr/fquWNeUPh3 g==;
X-CSE-ConnectionGUID: LDeyLXHVSMCOh1tgHKkdsA==
X-CSE-MsgGUID: lsqR8TEQTo2iu+mDMv9ijA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4903180"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4903180"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:22:55 -0800
X-CSE-ConnectionGUID: +w+2cWwxRdKXl47p5fiofQ==
X-CSE-MsgGUID: ivbuDrzVSK6W+u/W+h3QFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13505374"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa002.fm.intel.com with ESMTP; 01 Dec 2026 07:22:54 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Subject: [PATCH iwl-next v2 0/4] ixgbe: adaptive ITR tuning for RX starvation
 and latency workloads
Date: Tue,  1 Dec 2026 16:22:49 +0100
Message-ID: <20261201152253.54577-1-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v2 of the ixgbe adaptive ITR tuning patchset for iwl-next.

v2 changes:
 - No code changes. Resending to pick up Reviewed-by: Simon Horman
   on patches 1 and 2 (patches 3 and 4 already carried it).

This series tunes the adaptive interrupt-throttle-rate (ITR) algorithm
in ixgbe_update_itr():

- Lower IXGBE_ITR_ADAPTIVE_MAX_USECS from 126 to 84 us so the minimum
  bulk-mode interrupt rate is high enough to avoid descriptor ring
  starvation under sustained full-line-rate RX traffic.

- Add an ixgbe_container_is_rx() helper and refine the RX-specific
  latency-detection thresholds for finer-grained control over
  low-rate RX latency workloads without affecting TX.

- Limit how far a single ITR update can lower the interrupt rate while
  in latency mode, so a low-packet-rate ACK-only workload cannot drive
  the moderation down too aggressively in one step.

- Add an IXGBE_ITR_ADAPTIVE_MASK_USECS constant to replace an
  open-coded complement expression with an explicit named mask.

A fifth patch from the same original batch, removing a redundant
ixgbe_ping_all_vfs() call from the link watchdog handlers, addresses an
unrelated VF mailbox race rather than ITR/RX-starvation behavior and is
sent separately so this series stays focused on one topic.

Alexander Duyck (4):
  ixgbe: lower IXGBE_ITR_ADAPTIVE_MAX_USECS to prevent RX starvation
  ixgbe: add ixgbe_container_is_rx() helper and refine RX adaptive ITR
  ixgbe: limit ITR decrease in latency mode to prevent ACK overdrive
  ixgbe: add IXGBE_ITR_ADAPTIVE_MASK_USECS constant

 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 80 +++++++++++--------
 2 files changed, 49 insertions(+), 34 deletions(-)

-- 
2.52.0

