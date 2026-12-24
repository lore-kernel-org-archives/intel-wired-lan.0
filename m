Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48DB606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 06:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=F6/w7TBL;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UNLqnJRe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94C5140CB7;
	Thu, 24 Dec 2026 06:31:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iSViK17bbEAs; Thu, 24 Dec 2026 06:31:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C8AF140CC0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798093907;
	b=clt9FEVQ72bB0ttTMuEJRyDH0L53jmIXOLjDq6BiOALcYNu1BRm8VXqjLbus+SQAQNPs
	 K3l88JIZuRSYJzfSp/QWRZJlwn7eE48iEoyEY+HkZLjnWoMcqUfknVmrwyucCyKEy3MM3
	 wFuCm/mrwY4RoEyp4Wbmf3T++zbcWP5268eyRVAK4pF7fy3bw0bHbXRJXo1ZffmCByU1d
	 Jy9lrjik9tyvYNBFZ1dHP0Z6Pcx+GCkSguvXM4jDCKZPK3NtBaP1TZ61nlVuukd12XAq2
	 DKqexBqxQOjZqtgpxh+WwjxZwKpTBETZqD/wb301OWnvXLw75zcev3Eha1u+9mYSgsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798093907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=e0wQ9zwHgK7fCQG+27jD5M9DYdZiK/o5aje4g6XWoxk=;
	b=KxibOhxjgrAwf2t7nYRO2k1SknpBlrZKKpon4NOPuE5Yj/e2ppjM5U03TL0kaOoVt7w6
	 iv7AVIs8V0aVJE1WNFz9g15DMVf08GQE2Q4+GBGq1B8p0coefgQ+WcmQowMf8tx8Sl+Qa
	 uuanlZbalAg9JS5zgng6KB5/OFxm5+m1th4CMFjNUwFpRzzjt/K/scuT8mrt3FCUOAStz
	 BflkXCqYUZLetm1B0FRlf+7PBJWqP/NG6gwvsR4HTNvzGq8dMZmYxPtxhQ0Ls6gpXbvGK
	 l6OPYhr2eeb/86Wo+TGKdsVGUwx7MEUdsdxVONVNPSaDBZ+hA+BG+nh4/H1LdSSWpHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798093907;
	bh=e0wQ9zwHgK7fCQG+27jD5M9DYdZiK/o5aje4g6XWoxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F6/w7TBL/MUQTFJ/KigB5u2+yWfL7ZrsbLpUc2BKK8tkxTsb+3GwlnyzSaH3MzPcG
	 vhWde9OaHZsvbp/IlqSW72kMaNhclKdbP3GexYMquIeAQ3X9kGzaSLUJSesdBWL7ai
	 3WXuqRU0QQIjiymSeJtgVgVP5Nu/jKAR6HZ8hQu90gP/UdwvaTqLSP38UH28+CLsO4
	 CdXKNNG6tswUE5YYGvn0qmkG3rp450OhRUyf/TxCYiLAcsQDSOYV0DBLlByWWH6817
	 YA/KV2O92VBX+5JWGWyQbupoFTdD4jkTMuf+yWQ+YByg2AlL9mx1aep/tb3b8edB9I
	 Onz7TbhjGaVnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C8AF140CC0;
	Thu, 24 Dec 2026 06:31:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 731BE1A6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 64D4760B71
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JEciANTtRlsX for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 06:31:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 853AE608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=chwee.lin.choong@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=UNLqnJRe
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 853AE608F0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798093906; x=1829629906;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=e0wQ9zwHgK7fCQG+27jD5M9DYdZiK/o5aje4g6XWoxk=;
 b=UNLqnJReJLujQjZP0Qa8kkFOe40TIyYQWlwqQhNACpsygl9edVYYAHV0
 iZSH+py/Mk+5R9KcIOn2Kjx/P8AoZ8H5sWgpatrhFnv3AsLHaikWiKEgq
 m1/8FNTfG5Nu55y4e6VHram8O1mzgf3GSOkWHpWsT3LcXaACMMTv2fOjZ
 0VMrugu5r0eS4jLYUivgdTXcKo2usShMyL2SDtp7i3HmTWgvW7+1aB8Ff
 rwp6MnnRHDmN9w70MGos6GpSfmwLv1xTtTutrTJlNgoDy8lksxOCoV2X7
 OS837eqpj5R/MVfgneo8ZQxk3EulZZnsMt/TD+3yZRLWc8Cja5ORDIi0n A==;
X-CSE-ConnectionGUID: xYCCR97eTka1UqQI/4ypWw==
X-CSE-MsgGUID: ++j5AccuTIO7AOTSLxtctA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210633"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210633"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:31:45 -0800
X-CSE-ConnectionGUID: DIUHjllnRr+IeZ7ZV5l8uQ==
X-CSE-MsgGUID: ACd4lNfjS26murFKGnr9Qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="16629533"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
 by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:42 -0800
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
Subject: [PATCH iwl-net 3/3] igc: block PHC access while the clock is unusable
Date: Thu, 24 Dec 2026 21:18:56 +0800
Message-Id: <20261224131856.2169324-4-chwee.lin.choong@intel.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ptp_blocked is set during a reset and while the device is runtime
suspended, but so far only getcrosststamp() checks it. The other PHC
callbacks still access the hardware. During a reset they read or write
a cleared SYSTIM. While the device is runtime suspended, register reads
return all-ones: gettimex64() returns 4294967295.4294967295 as the
time, and igc_rd32() detaches the netdev until the driver is reloaded:

  igc 0000:55:00.0 enp85s0: PCIe link lost, device now detached

Make gettimex64(), getcyclesx64(), adjtime(), settime64() and enable()
return -EBUSY while ptp_blocked is set. adjfine() still stores the new
value but skips the register write; igc_ptp_reset() applies it later.

These callbacks check the flag under tmreg_lock. getcyclesx64() only
took free_timer_lock, so it now takes tmreg_lock as well.

Tested on I226-LM: with the interface down until the device was
runtime suspended, "phc_ctl /dev/ptp0 get" detached the netdev
without this patch, as shown above. With this patch, clock_gettime()
on the PHC fails with -EBUSY and the netdev is not detached.

Fixes: 5f2958052c58 ("igc: Add basic skeleton for PTP")
Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
---
 drivers/net/ethernet/intel/igc/igc_ptp.c | 43 ++++++++++++++++++++++--
 1 file changed, 40 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index 35eb30f2b4c8..a5d037b9d117 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -68,7 +68,9 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 	igc->ptp_timinca = inca;
-	wr32(IGC_TIMINCA, inca);
+	/* Otherwise igc_ptp_reset() applies it once the PHC is usable */
+	if (!igc->ptp_blocked)
+		wr32(IGC_TIMINCA, inca);
 	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 
 	return 0;
@@ -83,6 +85,11 @@ static int igc_ptp_adjtime_i225(struct ptp_clock_info *ptp, s64 delta)
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	igc_ptp_read(igc, &now);
 	now = timespec64_add(now, then);
 	igc_ptp_write_i225(igc, (const struct timespec64 *)&now);
@@ -103,6 +110,11 @@ static int igc_ptp_gettimex64_i225(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	ptp_read_system_prets(sts);
 	ts->tv_nsec = rd32(IGC_SYSTIML);
 	ts->tv_sec = rd32(IGC_SYSTIMH);
@@ -122,6 +134,11 @@ static int igc_ptp_settime_i225(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	igc_ptp_write_i225(igc, ts);
 
 	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
@@ -281,6 +298,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_clock_info *ptp,
 			tsim_mask = IGC_TSICR_AUTT0;
 		}
 		spin_lock_irqsave(&igc->tmreg_lock, flags);
+		if (igc->ptp_blocked) {
+			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(IGC_TSAUXC);
 		tsim = rd32(IGC_TSIM);
 		if (on) {
@@ -338,6 +359,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_clock_info *ptp,
 			freqout = IGC_FREQOUT0;
 		}
 		spin_lock_irqsave(&igc->tmreg_lock, flags);
+		if (igc->ptp_blocked) {
+			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(IGC_TSAUXC);
 		tsim = rd32(IGC_TSIM);
 		if (rq->perout.index == 1) {
@@ -391,6 +416,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_clock_info *ptp,
 
 	case PTP_CLK_REQ_PPS:
 		spin_lock_irqsave(&igc->tmreg_lock, flags);
+		if (igc->ptp_blocked) {
+			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsim = rd32(IGC_TSIM);
 		if (on)
 			tsim |= IGC_TSICR_SYS_WRAP;
@@ -1131,14 +1160,22 @@ static int igc_ptp_getcyclesx64(struct ptp_clock_info *ptp,
 	struct igc_hw *hw = &igc->hw;
 	unsigned long flags;
 
-	spin_lock_irqsave(&igc->free_timer_lock, flags);
+	spin_lock_irqsave(&igc->tmreg_lock, flags);
+
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
+	spin_lock(&igc->free_timer_lock);
 
 	ptp_read_system_prets(sts);
 	ts->tv_nsec = rd32(IGC_SYSTIML_1);
 	ts->tv_sec = rd32(IGC_SYSTIMH_1);
 	ptp_read_system_postts(sts);
 
-	spin_unlock_irqrestore(&igc->free_timer_lock, flags);
+	spin_unlock(&igc->free_timer_lock);
+	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 
 	return 0;
 }
-- 
2.43.0

