Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952FD606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CkHJZIwi;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eWN4WFUc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75FFF80F77;
	Tue,  1 Dec 2026 23:58:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2wGyveVJwPsP; Tue,  1 Dec 2026 23:58:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A161E80F66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169511;
	b=jF4bSewawWTxJrbOswikJiWdZWEbrYPIJJiqKSxVcmmqf098LQT8epyUNcF7msI4fr9V
	 XPLJ0Rj9rTDfWmQir21FYy+95eydtBqssmFx4UdxQHU+mBEjSrV8HMeAJa1FLR9l7F8b4
	 8+kgWTF/XUKBq8FK0aUN4z/SqyejH8WlMw15qyN7grTakVtR8N0NlozWa5+grmq9GgmCY
	 lPIGfIHiC0MM0HZzOB/6eeb+tqiZ4RIv2gkHLYH6raM5xQqkSw+EyqUyLWQpkd6eJcCBS
	 XpCUXhaPUIXTkYiqOtToVZr9KEKphy3+I2m+I0J3uR4/9HHaGMdOIonhlDNQWVGaWDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169511;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=odPQJHS2w68r9hEThqxeZHJQi6n7hZYgty6N/G5X1vc=;
	b=A7gusyzQUi/QHaI0HbluqkfBvjwiiy3lkiwPugkUMxiiYb6xEWl27Nv2xUSRKTJaoUYc
	 Gi3g+tW84rQxp9rl0y+MUT/AZqEXWA+ODOEfxoj7PgQgcu8jgc8h8CH9KCWvlxmdYBhYu
	 aqAChvEgBYQfJNmVoCtP9EpVeB0CALXgSa5n7/V7J4YmWXeSaYXtRp32dJ8WZmuh4mgdj
	 jH/1xYR2cngGM/ZxnymvY9thHw+2UdjyU9vMMSrjq7VoOMlkwPNvaM9xh8yHLYbRzp7nM
	 ONEEUv/6Qj+m8pwEBNPuJ4kXKetuBN95TphWO7jjbLDwx7O9NfnIltWDNr5bTyZjjvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eWN4WFUc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169511;
	bh=odPQJHS2w68r9hEThqxeZHJQi6n7hZYgty6N/G5X1vc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CkHJZIwioQWEcJD0p72KT7j93K7adBzq6CAkd7bKmfHWDevcDuD5U1b52TbrKP3kH
	 32479vaxGpGgz28MIpjixh5ggEM+7uoZIPhwB1/1r4StoQBKNeM0aZNW1A7frmh5tN
	 TJroNYTJ7YlRi7NxkmDtsRnBjPQJyK2m8MQr6zgU+ZPyeGEocXOlTeFZuQxlklASap
	 qCSSSxWI1zN0VBi38ew2RrP4Rzobm41zQHE8cqqfEYXa02EdziklbbDWiYuvTQmUWQ
	 p1ZgZU8tPCm2HSPvimqI6b2UTiVnPM9ZidBJ21IUYKS7z+EHPp6dQE+66IXbwnkwDQ
	 3J+VCGARwY9Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A161E80F66;
	Tue,  1 Dec 2026 23:58:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 38D302BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F25580F77
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w0ltH2JiL8W7 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1D58780F38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=eWN4WFUc
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D58780F38
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169506; x=1827705506;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=odPQJHS2w68r9hEThqxeZHJQi6n7hZYgty6N/G5X1vc=;
 b=eWN4WFUcYWRPfxEOELGB5WpJ1Tq57XyFergDNNJ2MX3kjDZxcv/92Ue0
 yrJBXawVFDKsIzkdbSL6LwEaj702dnT9/Pc2dvhp6oIXXeDp+yCmhxnNw
 hdrRl8j3ag5Ubo6cjz9AgJWtCxnP9jgs7pQXuduxXTLgwY42K3yFT5FYP
 ALsSes/BvdIYfKseo97vCnMEzXWgcTFDc7VYRlxKPi4tNX8IS5AVULpnW
 FlVhGjGR9uyV537J5Az/mDtNurZgJL2wJIQb9x5eBrcg93KifteBRDXEA
 +iO5jaHr5/Lf974XI6UndRLaGHb6qpFy6qyZjc52oR3VcDlra/gg5j7va Q==;
X-CSE-ConnectionGUID: e/OelKh4TPSQSA8ygVc1uQ==
X-CSE-MsgGUID: ycrSDn4nTKuGOjoeToD3ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068570"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068570"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: irvdQ7kcSM2fDWYRplBvFA==
X-CSE-MsgGUID: j26B3hzzTeK7hPQyovEj+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540916"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:24 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Przemyslaw Korba <przemyslaw.korba@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Maciej Machnikowski <maciej.machnikowski@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>
Subject: [PATCH iwl-next 7/7] squash! ice: use struct timecounter for E825 and
 E830
Date: Tue,  1 Dec 2026 15:57:53 -0800
Message-ID: <20261201235753.553929-8-jacob.e.keller@intel.com>
X-Mailer: git-send-email 2.56.1.663.g77904e546de3
In-Reply-To: <20261201235753.553929-1-jacob.e.keller@intel.com>
References: <20261201235753.553929-1-jacob.e.keller@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix build issues in commit 0e4bf21c4f26 ("ice: use struct timecounter for
E825 and E830"), and switch to using the global PTP hardware lock instead
of the now removed PHC lock.

This may need some thought or changes as we plan to submit timecounter to
next.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 34 ++++++++++++++----------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 7d397b50badb..cbf9360017aa 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -298,8 +298,8 @@ u64 ice_ptp_read_cycles(struct cyclecounter *cc)
 	phc = container_of(cc, struct ice_phc, cc);
 	adapter = container_of(phc, struct ice_adapter, phc);
 
-	scoped_guard(rcu) {
-		pf = rcu_dereference(adapter->ctrl_pf);
+	scoped_guard(srcu, &adapter->srcu) {
+		pf = srcu_dereference(adapter->ctrl_pf, &adapter->srcu);
 		if (!pf)
 			return phc->tc[0].cycle_last;
 
@@ -357,7 +357,10 @@ s64 ice_phc_get_phase(struct ice_phc *phc)
  */
 static void ice_phc_init(struct ice_phc *phc, u64 init_tstamp)
 {
-	lockdep_assert_held(&phc->lock);
+	struct ice_adapter *adapter =
+		container_of(phc, struct ice_adapter, phc);
+
+	lockdep_assert_held(&adapter->ptp_lock);
 
 	write_seqcount_latch_begin(&phc->seq);
 	timecounter_init(&phc->tc[0], &phc->cc, init_tstamp);
@@ -382,7 +385,10 @@ static void ice_phc_init(struct ice_phc *phc, u64 init_tstamp)
  */
 static void ice_phc_adjtime(struct ice_phc *phc, s64 delta)
 {
-	lockdep_assert_held(&phc->lock);
+	struct ice_adapter *adapter =
+		container_of(phc, struct ice_adapter, phc);
+
+	lockdep_assert_held(&adapter->ptp_lock);
 
 	write_seqcount_latch_begin(&phc->seq);
 	timecounter_adjtime(&phc->tc[0], delta);
@@ -2168,7 +2174,7 @@ static int ice_ptp_gpio_enable(struct ptp_clock_info *info,
 			return -EIO;
 
 		/* Serialize against concurrent timecounter updates */
-		mutex_lock(&pf->adapter->phc.lock);
+		mutex_lock(ice_hw_to_ptp_lock(&pf->hw));
 		err = ice_ptp_cfg_perout(pf, &rq->perout, on);
 		if (!err) {
 			*cached = rq->perout;
@@ -2176,7 +2182,7 @@ static int ice_ptp_gpio_enable(struct ptp_clock_info *info,
 			cached->period.sec = 0;
 			cached->period.nsec = 0;
 		}
-		mutex_unlock(&pf->adapter->phc.lock);
+		mutex_unlock(ice_hw_to_ptp_lock(&pf->hw));
 		return err;
 	}
 	case PTP_CLK_REQ_EXTTS:
@@ -2296,6 +2302,7 @@ static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
 {
 	struct ice_pf *pf = ptp_info_to_pf(info);
 	struct ice_phc *phc = &pf->adapter->phc;
+	struct ice_hw *hw = &pf->hw;
 	u64 ns;
 
 	if (pf->ptp.state != ICE_PTP_READY)
@@ -2303,7 +2310,7 @@ static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
 
 	ns = timespec64_to_ns(ts);
 
-	mutex_lock(&phc->lock);
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	ice_ptp_disable_all_perout(pf);
 
@@ -2314,7 +2321,7 @@ static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
-	mutex_unlock(&phc->lock);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	return 0;
 }
@@ -2398,11 +2405,12 @@ static int ice_ptp_adjtime_tc(struct ptp_clock_info *info, s64 delta)
 {
 	struct ice_pf *pf = ptp_info_to_pf(info);
 	struct ice_phc *phc = &pf->adapter->phc;
+	struct ice_hw *hw = &pf->hw;
 
 	if (pf->ptp.state != ICE_PTP_READY)
 		return -EIO;
 
-	mutex_lock(&phc->lock);
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	ice_ptp_disable_all_perout(pf);
 
@@ -2413,7 +2421,7 @@ static int ice_ptp_adjtime_tc(struct ptp_clock_info *info, s64 delta)
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
-	mutex_unlock(&phc->lock);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	return 0;
 }
@@ -3471,7 +3479,7 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	/* Write the increment time value to PHY and LAN */
 	err = ice_ptp_write_incval(hw, ice_base_incval(pf));
 	if (err)
-		goto err_unlock_hw;
+		goto err_unlock;
 
 	/* Write the initial Time value to PHY and LAN using the last known
 	 * cached PHC time and the monotonic time difference since that
@@ -3495,7 +3503,7 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 
 		err = ice_ptp_write_init(pf, &ts);
 		if (err)
-			goto err_unlock_phc;
+			goto err_unlock;
 	}
 
 	/* Flush software tracking of any outstanding timestamps since we're
@@ -3711,9 +3719,7 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 		goto err_unlock;
 
 	if (phc->use_timecounter) {
-		mutex_lock(&phc->lock);
 		ice_phc_init(phc, ktime_get_real_ns());
-		mutex_unlock(&phc->lock);
 	} else {
 		struct timespec64 ts;
 
-- 
2.56.1.663.g77904e546de3

