Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841B2606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 06:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0Mr0w5kW;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j5WCaHK+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5856F40CB7;
	Thu, 24 Dec 2026 06:31:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZDsqFb0jIk0v; Thu, 24 Dec 2026 06:31:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9ECBC40CB9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798093901;
	b=VOhX2KBIfIEeC6orNFzXN4owZBPlWMKmayD2aZucnWUY1la8lOoSVmGWz/nnnC2CpvaW
	 VR480i2xqJOzMtOdXXLDQ+k8NLRsJe6bPbPbc5lf1KzAy0I84JT4mq9mS9tI+10JgWaJS
	 NeH5p5DeExqWzDmQ1cfdeFk7lrueNIX17+MTuf6RPiIQXPLW8/gWQcvpDTRJkY0V+xpQt
	 ZyQ3M6YD9N0i5jGjaDJmKru82nAcdZR9da9fw4zuqAQxCr8a+1gYZR8xnzmML8WL9RyUl
	 fDaHInAod1o58SDIM+IsKB4Lh9vKNRZVvY45oXdAomRjLMDUDXEuqGbNLoxjtnrOtYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798093901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/9J6ncyNXVSJlUIfI3XsQZMLk9phiMAIBU6XZ4UCtvE=;
	b=Om43GO0L8BHfFae7uDa3IOV9nYhl+AL2M5F/meWYq1kGHZ+x/TpxqQ41vnLGXd/SQFkx
	 SJedotTYMkoqiyYCVy0g2tZaiZ2YNXiEIHa10/zO/7sUGY3tSo+yyuHtNYbVYwhHR8l7n
	 WWibllXH2d2EgpjcMCv3K+WqjqV9JcG+oQ/fr/I5VCTlCfE2/y3Brh7eFAb7KgF0xwrLG
	 KczEJquAX3wtSa8WZW7yV62N+tPTg9YD97Zx4w/Xl99yIydHG4MDf4Wet1+D/Z/2p7qo4
	 lGZKxwkQlLhE3y6y6F8q6ojZ8MtuCZlRjWb0Q1QRhONz5FW96DQ66sLNIk/XwkfYdYw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798093901;
	bh=/9J6ncyNXVSJlUIfI3XsQZMLk9phiMAIBU6XZ4UCtvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0Mr0w5kW4Xei0spsixHwFXemvKFNwwKRjiyxn7/mP15uYS1Zv0LSyS+ZGOrgqeV8m
	 rGNtl4VdMqQfDRxzyEdlZoaaI5vnxOH1NEXyY4xkbkdLux7RgepjSZemKP7J6pnlVp
	 l27BlSf6CSlXK0Sv23oMebKwpk356fLMgqnWczAvuGYl4nHI6PtGWAYOX2uWP/UwnW
	 BXtzEK9nDtEMimg8CBcr26+uNLahl+NxTt3rcNEE+uFgwmJNcmfC9xmFDTG1nLZCv2
	 h3BSxkkMLXC6UKsTqt9H6z1F2jpXyULkRBIzlK6DtfMMhglBsd0llCso7Z9pAwNZlu
	 kasSBM8fl7sEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9ECBC40CB9;
	Thu, 24 Dec 2026 06:31:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 55E796C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 47B8060B71
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dsYuVQzuc4uL for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 06:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6AD97608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=chwee.lin.choong@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=j5WCaHK+
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6AD97608F0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798093899; x=1829629899;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/9J6ncyNXVSJlUIfI3XsQZMLk9phiMAIBU6XZ4UCtvE=;
 b=j5WCaHK+8zu6qTAIAUUZXjvvfGq2DFwe+XhyNtw0LdGwhj9zQ8Fh8r1U
 E94nVBv/5JcO91QnME5lX4jjnuL1nzpCCCwj5VCLCg7GDXl2dE/ssrH/Q
 DYK+M1HH4ulc4nKrAO2sQuHv6Nv5mprXyNVMiA7GnwXWPMqdQpAr/gvuk
 2HUYukGj9FkzFbAgd6eNBkaHjC63puaNN5vSHXNoKkkZ1iCdwrG8r4Yeb
 6G7B9fyBqXHQzcwDL8BVZoP88co+Lrxs3kj/KAlRi5zlclkzSWVspUyj5
 /KYkWqsTtvU3Nqj43ksH+o0G0aEITBU9n6ACzaAD0HNGewk/xU+4ieY1m w==;
X-CSE-ConnectionGUID: swPJXe11T+aOzdQPr+hLmA==
X-CSE-MsgGUID: NqO1W1WkT/6KzPgSM+M51Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210573"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210573"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:31:39 -0800
X-CSE-ConnectionGUID: BGwRpgJnRU+2WEhr2nx42Q==
X-CSE-MsgGUID: xdUsx4BuSAGvlJIg/0/YgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="16629525"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
 by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:37 -0800
From: Chwee-Lin Choong <chwee.lin.choong@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH iwl-net 1/3] igc: restore PTP frequency adjustment after reset
Date: Thu, 24 Dec 2026 21:18:54 +0800
Message-Id: <20261224131856.2169324-2-chwee.lin.choong@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igc_reset() calls reset_hw(), which clears the 1588 timer registers.
igc_ptp_reset() then restores the PHC time, but not TIMINCA.

TIMINCA holds the frequency correction set by igc_ptp_adjfine_i225().
Its value after reset is 0, which means no correction: the PHC keeps
running, but at the raw oscillator rate. It drifts until the PTP servo
corrects it again, so every reset causes a frequency jump. This happens
on interface down/up and on link setting changes with "ethtool -s".

Save the value in adjfine and write it back to TIMINCA in
igc_ptp_reset(). The driver can keep its own copy because only software
sets TIMINCA. Take tmreg_lock in adjfine so it cannot race with the
restore.

At probe, adjfine has not been called yet, so ptp_timinca is 0.
igc_ptp_reset() then writes 0 to TIMINCA. This is the same value the
register has after reset, so the PHC behaves as before this patch.

Tested on I226-LM with phc_ctl from linuxptp v4.4: set the frequency to
+100 ppm, then reset 5 times with "ethtool -s" and 5 times with
interface down/up. Without this patch, the PHC drift against
CLOCK_REALTIME changed by 99.9 ppm after every reset, so the whole
adjustment was lost. With it, the drift changed by less than 0.1 ppm.

Fixes: 5f2958052c58 ("igc: Add basic skeleton for PTP")
Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
---
 drivers/net/ethernet/intel/igc/igc.h     | 1 +
 drivers/net/ethernet/intel/igc/igc_ptp.c | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc.h b/drivers/net/ethernet/intel/igc/igc.h
index 17f213cc93e4..e427047df771 100644
--- a/drivers/net/ethernet/intel/igc/igc.h
+++ b/drivers/net/ethernet/intel/igc/igc.h
@@ -327,6 +327,7 @@ struct igc_adapter {
 	struct timecounter tc;
 	struct timespec64 prev_ptp_time; /* Pre-reset PTP clock */
 	ktime_t ptp_reset_start; /* Reset time in clock mono */
+	u32 ptp_timinca; /* Last TIMINCA set by adjfine, restored on reset */
 	struct system_time_snapshot snapshot;
 	clockid_t snapshot_clock_id;
 	struct mutex ptm_lock; /* Only allow one PTM transaction at a time */
diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index b40aba9ab685..986295323fb5 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -49,6 +49,7 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
 	struct igc_adapter *igc = container_of(ptp, struct igc_adapter,
 					       ptp_caps);
 	struct igc_hw *hw = &igc->hw;
+	unsigned long flags;
 	int neg_adj = 0;
 	u64 rate;
 	u32 inca;
@@ -65,7 +66,10 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
 	if (neg_adj)
 		inca |= ISGN;
 
+	spin_lock_irqsave(&igc->tmreg_lock, flags);
+	igc->ptp_timinca = inca;
 	wr32(IGC_TIMINCA, inca);
+	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 
 	return 0;
 }
@@ -1329,6 +1333,8 @@ void igc_ptp_reset(struct igc_adapter *adapter)
 
 	switch (adapter->hw.mac.type) {
 	case igc_i225:
+		wr32(IGC_TIMINCA, adapter->ptp_timinca);
+
 		timadj = rd32(IGC_TIMADJ);
 		timadj |= IGC_TIMADJ_ADJUST_METH;
 		wr32(IGC_TIMADJ, timadj);
-- 
2.43.0

