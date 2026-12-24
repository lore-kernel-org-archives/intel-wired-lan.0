Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16AA606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 06:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=H96PMY78;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eh9CqWoR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A20CC40CBB;
	Thu, 24 Dec 2026 06:31:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YV0YFHaJUCXW; Thu, 24 Dec 2026 06:31:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D72D440CB2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798093900;
	b=SwU6rwhnUxEZLSgKeN0/ZGiYdLXpHe9eA1DtD6xRXrXM4C03vBvgr6WkRNGcLb07hzDq
	 /SoRNo2mw3e+R8lwyo1XnQalcryoQLeZr1jWhWAM93qG6o3SQMdwOT/wcerhdbdvoYBa+
	 lsU/Ug9FenIZ/2xvtwDgz0vc7CckjSJ/C31gPQNeUtD5ftiEIpaqtLnZEZxB6XWUc6bUA
	 2aa7MWyzeyYSWJlKUQOajapprC8Een+mTZNdxX/YmRQvDZh9lHcSM6rzFvN1+aaPnWhVL
	 im0URquhmBQIH0yK2njdfD4dUDhw6VGhFU3twBykg6/sPsHd3x/PYYiJDJoWGpuaKGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798093900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cgPNWZq4mbP8tHpjnJjTsit1jZftoSMJFZPWsG2WXbQ=;
	b=a0cJ8omsAd4pZ0Znu3BNjkvXgP6oV9RKNfTk4sVeSYIHtImfL5mvCVTubnNWmDcYDpYg
	 MbKDGaKbgI+9qyUy7SX6ZVQXPsXaoJ2baQ8siPjiV8wf8Dmvq9e/hGz59/fhwUK1jaWbR
	 4EC9tLSI31+GkHb07xEtQF/8A3GZ7zywFtpCF5VpjPB8dTT8vf33Wa5FeYdEWu0e2dOsK
	 UrJxB87kym62lihOarqncZGEwsXSYfWSVgdS8TlX0qBeQVy9JMiVcEwCny4dw0sU4fBVR
	 cREBoDxAi/Nf/foepXP7GNXt5McjH1Zr1GwWls1rDCyR5dqGd4GUPOH0WwB39XVM2EA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798093900;
	bh=cgPNWZq4mbP8tHpjnJjTsit1jZftoSMJFZPWsG2WXbQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=H96PMY78pNJRT7S1eEnCTmcGMJWwyvHpozvnt1zB2vmp9JtsXkzvXX6M4TH1DFMnO
	 bC1xNwITdte9MSAMdNiBG4JiikEGEop3XAZt1Qt88cWOY6zanq3b6MQJrcZSeebGqj
	 yesMtKaez4/Ht8g3Th/eHWXI/P999ensTnbLYqwgPLPShnO1KiCRhX/WK3wfY1uwKJ
	 GJU041jptRZGS1Vp0FeZjAfkQgL4H9HTGQmGFoQsIj6zJq2phKEuYHPTIlcIPXlP61
	 qUYXYkqdA13RItGvpIVTt2VEpF6I/B8YJpjNtuhnjWMDoLfO8Q/BGxam8X3j8E5H79
	 Ut+/BGSxNnmaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D72D440CB2;
	Thu, 24 Dec 2026 06:31:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A1516C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C3F260B71
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hjMJR2ungMwp for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 06:31:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EFEC660B1A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=chwee.lin.choong@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Eh9CqWoR
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EFEC660B1A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 06:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798093898; x=1829629898;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=cgPNWZq4mbP8tHpjnJjTsit1jZftoSMJFZPWsG2WXbQ=;
 b=Eh9CqWoR1yqozNVFdqdtOl3S/cYlXILijMNoUDqf0nR7zYxd9o83quMG
 9+kJfT3s8cyCeiLgf0L8jAcNKlydr6DoQiXTsoNHnk5cXbc1WxpQW2+58
 zTZ+rjdXSAKwbftOKk824s7JGq+EAQpNCmrw9hAYs+kDHCQV/ac1I/YFv
 q/ayd/KvnpBj8R+eFR1rBE4N7afiOYjcnCfiMgxV+fi/yM2EFs2XvrEAY
 xjhrj7711bf0QYCretEZfK0BkuLLs7yoHu9hCdFLc9ou6qDZUnd7U9zia
 PYE/vwA8IuByL79l1hUznP115vgK83UjxNBuosJxfNqUJ9cDjbyp6Mfta w==;
X-CSE-ConnectionGUID: 6K9W5CZiSRGBEWXCf0MDrg==
X-CSE-MsgGUID: WQac9YpsT+GEs0rRV19jmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210559"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210559"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:31:36 -0800
X-CSE-ConnectionGUID: 6DXpkJT/QWO6utAt+3pRUA==
X-CSE-MsgGUID: DsluArRTQ5WzpO/eic8P2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="16629522"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
 by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:34 -0800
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
Subject: [PATCH iwl-net 0/3] igc: fix PHC handling across resets and runtime
 suspend
Date: Thu, 24 Dec 2026 21:18:53 +0800
Message-Id: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igc resets the adapter on interface down/up and on link changes with
"ethtool -s". The PHC is not handled correctly across these resets or
across runtime suspend. This series fixes three problems:

1. A reset clears TIMINCA, so the PHC loses its frequency adjustment.
   Patch 1 saves the value in adjfine and restores it after the reset.

2. During a reset, getcrosststamp() times out and phc2sys exits.
   Patch 2 adds a ptp_blocked flag for this window. getcrosststamp()
   returns -EBUSY while it is set, and phc2sys skips the sample.

3. While the device is runtime suspended, the other PHC callbacks read
   all-ones. gettimex64() returns a garbage time, and igc_rd32()
   detaches the netdev. Patch 3 makes these callbacks check ptp_blocked
   too.

Tested on I226-LM with a PREEMPT_RT kernel and linuxptp v4.4. Each
commit message has the details.

Known issue, not fixed here: after a runtime resume, the PCIe PTM
enable bit is lost. igc_ptp_reset() then logs "Timeout reading
IGC_PTM_STAT register", and cross-timestamping fails until reboot.
This bug already exists without this series. On the base commit,
lspci shows "PTMControl: Enabled-" after one runtime suspend/resume
cycle, while the device is active. It will be fixed separately.

Chwee-Lin Choong (3):
  igc: restore PTP frequency adjustment after reset
  igc: return -EBUSY from getcrosststamp during a reset
  igc: block PHC access while the clock is unusable

 drivers/net/ethernet/intel/igc/igc.h      |  6 ++
 drivers/net/ethernet/intel/igc/igc_main.c |  1 +
 drivers/net/ethernet/intel/igc/igc_ptp.c  | 83 ++++++++++++++++++++++-
 3 files changed, 87 insertions(+), 3 deletions(-)


base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
-- 
2.43.0

