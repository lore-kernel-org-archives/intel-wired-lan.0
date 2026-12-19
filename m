Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81AA606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KqRDetwl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ifuikeXB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A242F61045;
	Sat, 19 Dec 2026 00:24:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BT2Xv3nFPteM; Sat, 19 Dec 2026 00:24:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B18F96104A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639855;
	b=HphoT202VGWte75qCqB825pV+T8jJOrbNWLwrbHuNhl8KuCs26mU1ThVkOVPP4SUO0KB
	 Ci8aYMJGVvv5Zg5Hn9Ez/UjqCibp0Kr7+QCZe8yyZvRFJg1zvE26i4pd71MyJAtftzqaj
	 1a70B2PVd6tgPRcQbJvY6QemNN/WOPmJfshICEvHg4YSP3T9VzKxnF41xXD85eCo5HrdY
	 n+GciUbfhcErboWTViGeBMM18tscZkodvpTyEu3hbdgCLBgfT+eGgz36mcV8DZZFpXK8x
	 nb84KFz/k25iCaF2Ypv+KJ/tABj6rwPdWqE8794L4xYMcgmPOqBQMu9Z9aTN5sH5gbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2up1IYxH1BVU9KOjICnGNM+G0oGp/rdZ53wPgBfluOQ=;
	b=VtEbBDzNOIuBL8ZhsJ9M+fdpqPd6z0y+OFK8uHxveHaDvSYQNsLGk5apRxcEE+9wpzFM
	 75r1W0lqOwXUboF8Orf3focL1uWiWea0poP22Ad6UpJ7rzbT8D/Rev7wl7WtpJIN11xYB
	 dAJ4uWHOqJCsn0okPfm03d8WpAebg6YYBD25Uzcq1VcgimqJU9vyKragh+0xd97MkObVk
	 QQOFnBOoPnIPY0SstyrUQM9I+HFE1JoSAw3+nlDb5EQSyb29JpxEAqHvA4FDSti2igyYd
	 DMe/ttiKowvXjeAnK/F+DUAOj/eu2qMVtB8dpTgq/wX5s4u8xekRxVGYNJb8jFgvN9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797639855;
	bh=2up1IYxH1BVU9KOjICnGNM+G0oGp/rdZ53wPgBfluOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KqRDetwl6ggLjQyyZU5tood1SFnwwV2EncVTX+wwdxTjOzTcFz7ZtiPWznHzxbOMl
	 7yW+mLDjAd8aHRogNhsVDE277aqZXPOSo0eUVDM0fzGJbJOhH4fXu3fB4PRpOXhpBR
	 dCzLXzmxlg8WjrpZSpBbZV0PKyl6KXhjxfFjWaOk552HtlwTVU/xuJBHo1pPgK+ZOY
	 wBnTAuEPZTbswaz/mgkTQ6x+PGVJUbBsBFUtcIyzU8PR6BNaIvBBQQX98O/HUWUyK9
	 Hpc3vNtJc8sE6jlK7yMGlKTCgL0yBPTQbk4HB4L8YHEDeFA47R3axGfbvvXMxeD8uc
	 RI4nMWyv99VHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B18F96104A;
	Sat, 19 Dec 2026 00:24:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D985E364
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF004402B0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5g902SSDtdGC for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:24:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8729640070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ifuikeXB
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8729640070
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797639853; x=1829175853;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2up1IYxH1BVU9KOjICnGNM+G0oGp/rdZ53wPgBfluOQ=;
 b=ifuikeXBnpRKVK70Yc1/5vyZ8zBAz5vRrwzLuc/urv5S2o5Pe6FZLZGn
 H6O1awuWsayECjVliw4qXcLM3wC6Pfhwkue2dmJzW6BG2AnEBSugMoTGf
 0RcsN68ZHNlz533tPrxsLuh7sQ3qMv3w22x2HLZbyZkD5PovWBkr0ZsZJ
 kbxgTNYtmbRWPgcSx1oHThKFBzp2yb4IitUgIHeKdi5V1YZq9U0UCn9V+
 Hvo8Wc2p1SoXrQlVvUJ5UdQzsKwwNBJVtRHR+maEl2pjQ6t4HYSL0T/qc
 ObvvRHHayRDlhvl5gPtqTSHqo66JrrFMN5wSsjb8IoMZN4RDeyZexEQ5o Q==;
X-CSE-ConnectionGUID: iHKiWlqfSBq1iwXB3LGgRw==
X-CSE-MsgGUID: 1YcRiAEUSmK4lukX3I8MZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6854836"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6854836"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 16:24:13 -0800
X-CSE-ConnectionGUID: hlDnri54TsKU9dH2HAmDdQ==
X-CSE-MsgGUID: 80nre4yKToeq/6bolnbXww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18665788"
Received: from gklab-003-005.igk.intel.com ([10.91.173.16])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 16:24:11 -0800
From: Konstantin Ilichev <konstantin.ilichev@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksander.lobakin@intel.com, przemyslaw.korba@intel.com,
 aleksandr.loktionov@intel.com, samuel.salin@intel.com,
 Konstantin Ilichev <konstantin.ilichev@intel.com>
Subject: [PATCH iwl-net 3/5] idpf: serialize PHC cache updates with clock
 changes
Date: Sat, 19 Dec 2026 01:23:57 +0100
Message-ID: <20261219002359.3255522-4-konstantin.ilichev@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PTP auxiliary worker can read the PHC before a settime or adjtime
operation and publish that value after the operation has changed the
clock and refreshed the cache. The old value is then published in the
adapter cache with a recent jiffies value and propagated to Rx queues.

Tx and Rx timestamp extension uses the cached PHC time to reconstruct
64-bit timestamps from 32-bit hardware values. If the cached time is
more than approximately 2.147 seconds from the captured timestamp, the
extension can select the wrong 32-bit wrap. The Tx freshness check can
accept the stale value because its jiffies value was just updated.

Serialize clock changes and cache updates with a mutex, which can be
held across mailbox operations. Hold it across both the PHC read and the
cache publication so that an older read cannot overwrite a newer cache
update. Use a separate spinlock to publish and read the Tx cached PHC
time and jiffies as a consistent pair without waiting for the mailbox
under that lock.

A slow settime or adjtime mailbox transaction can delay the periodic
refresh even when PHC reads use MMIO. The design relies on timely
control-plane replies: a prolonged stall can cause Tx timestamps to be
discarded and Rx timestamps to be extended from a stale cache.

This does not synchronize packet timestamp capture with clock changes
or change the handling of slow or failed PHC reads or lockless per-queue
Rx cache access.

The issue was identified by GitHub Copilot through AI-assisted static
code analysis. It has not been observed on hardware, and the fix has not
been tested on real hardware.

Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_ptp.c | 83 ++++++++++++++++++----
 drivers/net/ethernet/intel/idpf/idpf_ptp.h |  4 ++
 2 files changed, 73 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_ptp.c b/drivers/net/ethernet/intel/idpf/idpf_ptp.c
index 9b15973d2f7e..07c028766418 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_ptp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_ptp.c
@@ -367,6 +367,8 @@ idpf_ptp_update_phctime_rxq_grp(const struct idpf_rxq_group *grp, bool split,
  * This function must be called periodically to ensure that the cached value
  * is never more than 2 seconds old.
  *
+ * The caller must hold cached_phc_update_lock.
+ *
  * Return: 0 on success, -errno otherwise.
  */
 static int idpf_ptp_update_cached_phctime(struct idpf_adapter *adapter)
@@ -374,6 +376,8 @@ static int idpf_ptp_update_cached_phctime(struct idpf_adapter *adapter)
 	u64 systime;
 	int err;
 
+	lockdep_assert_held(&adapter->ptp->cached_phc_update_lock);
+
 	err = idpf_ptp_read_src_clk_reg(adapter, &systime, NULL);
 	if (err)
 		return -EACCES;
@@ -382,8 +386,10 @@ static int idpf_ptp_update_cached_phctime(struct idpf_adapter *adapter)
 	 * These values are used to extend Tx timestamp values to 64 bit
 	 * expected by the stack.
 	 */
-	WRITE_ONCE(adapter->ptp->cached_phc_time, systime);
-	WRITE_ONCE(adapter->ptp->cached_phc_jiffies, jiffies);
+	spin_lock_bh(&adapter->ptp->cached_phc_snapshot_lock);
+	adapter->ptp->cached_phc_time = systime;
+	adapter->ptp->cached_phc_jiffies = jiffies;
+	spin_unlock_bh(&adapter->ptp->cached_phc_snapshot_lock);
 
 	idpf_for_each_vport(adapter, vport) {
 		struct idpf_q_vec_rsrc *rsrc;
@@ -414,23 +420,27 @@ static int idpf_ptp_update_cached_phctime(struct idpf_adapter *adapter)
 }
 
 /**
- * idpf_ptp_settime64 - Set the time of the clock
+ * __idpf_ptp_settime64 - Set the clock time with the update lock held
  * @info: the driver's PTP info structure
  * @ts: timespec64 structure that holds the new time value
  *
  * Set the device clock to the user input value. The conversion from timespec
  * to ns happens in the write function.
  *
+ * The caller must hold cached_phc_update_lock.
+ *
  * Return: 0 on success, -errno otherwise.
  */
-static int idpf_ptp_settime64(struct ptp_clock_info *info,
-			      const struct timespec64 *ts)
+static int __idpf_ptp_settime64(struct ptp_clock_info *info,
+				const struct timespec64 *ts)
 {
 	struct idpf_adapter *adapter = idpf_ptp_info_to_adapter(info);
 	enum idpf_ptp_access access;
 	int err;
 	u64 ns;
 
+	lockdep_assert_held(&adapter->ptp->cached_phc_update_lock);
+
 	access = adapter->ptp->set_dev_clk_time_access;
 	if (access != IDPF_PTP_MAILBOX)
 		return -EOPNOTSUPP;
@@ -452,11 +462,33 @@ static int idpf_ptp_settime64(struct ptp_clock_info *info,
 	return 0;
 }
 
+/**
+ * idpf_ptp_settime64 - Set the time of the clock
+ * @info: the driver's PTP info structure
+ * @ts: timespec64 structure that holds the new time value
+ *
+ * Return: 0 on success, -errno otherwise.
+ */
+static int idpf_ptp_settime64(struct ptp_clock_info *info,
+			      const struct timespec64 *ts)
+{
+	struct idpf_adapter *adapter = idpf_ptp_info_to_adapter(info);
+	int err;
+
+	mutex_lock(&adapter->ptp->cached_phc_update_lock);
+	err = __idpf_ptp_settime64(info, ts);
+	mutex_unlock(&adapter->ptp->cached_phc_update_lock);
+
+	return err;
+}
+
 /**
  * idpf_ptp_adjtime_nonatomic - Do a non-atomic clock adjustment
  * @info: the driver's PTP info structure
  * @delta: Offset in nanoseconds to adjust the time by
  *
+ * The caller must hold cached_phc_update_lock.
+ *
  * Return: 0 on success, -errno otherwise.
  */
 static int idpf_ptp_adjtime_nonatomic(struct ptp_clock_info *info, s64 delta)
@@ -471,7 +503,7 @@ static int idpf_ptp_adjtime_nonatomic(struct ptp_clock_info *info, s64 delta)
 	then = ns_to_timespec64(delta);
 	now = timespec64_add(now, then);
 
-	return idpf_ptp_settime64(info, &now);
+	return __idpf_ptp_settime64(info, &now);
 }
 
 /**
@@ -491,18 +523,22 @@ static int idpf_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 	if (access != IDPF_PTP_MAILBOX)
 		return -EOPNOTSUPP;
 
+	mutex_lock(&adapter->ptp->cached_phc_update_lock);
+
 	/* Hardware only supports atomic adjustments using signed 32-bit
 	 * integers. For any adjustment outside this range, perform
 	 * a non-atomic get->adjust->set flow.
 	 */
-	if (delta > S32_MAX || delta < S32_MIN)
-		return idpf_ptp_adjtime_nonatomic(info, delta);
+	if (delta > S32_MAX || delta < S32_MIN) {
+		err = idpf_ptp_adjtime_nonatomic(info, delta);
+		goto unlock;
+	}
 
 	err = idpf_ptp_adj_dev_clk_time(adapter, delta);
 	if (err) {
 		pci_err(adapter->pdev, "Failed to adjust the clock with delta %lld err: %pe\n",
 			delta, ERR_PTR(err));
-		return err;
+		goto unlock;
 	}
 
 	err = idpf_ptp_update_cached_phctime(adapter);
@@ -510,7 +546,12 @@ static int idpf_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 		pci_warn(adapter->pdev,
 			 "Unable to immediately update cached PHC time\n");
 
-	return 0;
+	err = 0;
+
+unlock:
+	mutex_unlock(&adapter->ptp->cached_phc_update_lock);
+
+	return err;
 }
 
 /**
@@ -625,10 +666,16 @@ u64 idpf_ptp_tstamp_extend_32b_to_64b(u64 cached_phc_time, u32 in_timestamp)
  */
 u64 idpf_ptp_extend_ts(struct idpf_vport *vport, u64 in_tstamp)
 {
+	unsigned long cached_phc_jiffies, discard_time;
 	struct idpf_ptp *ptp = vport->adapter->ptp;
-	unsigned long discard_time;
+	u64 cached_phc_time;
+
+	spin_lock(&ptp->cached_phc_snapshot_lock);
+	cached_phc_time = ptp->cached_phc_time;
+	cached_phc_jiffies = ptp->cached_phc_jiffies;
+	spin_unlock(&ptp->cached_phc_snapshot_lock);
 
-	discard_time = ptp->cached_phc_jiffies + 2 * HZ;
+	discard_time = cached_phc_jiffies + 2 * HZ;
 
 	if (time_is_before_jiffies(discard_time)) {
 		u64_stats_update_begin(&vport->tstamp_stats.stats_sync);
@@ -638,7 +685,7 @@ u64 idpf_ptp_extend_ts(struct idpf_vport *vport, u64 in_tstamp)
 		return 0;
 	}
 
-	return idpf_ptp_tstamp_extend_32b_to_64b(ptp->cached_phc_time,
+	return idpf_ptp_tstamp_extend_32b_to_64b(cached_phc_time,
 						 lower_32_bits(in_tstamp));
 }
 
@@ -780,7 +827,9 @@ static long idpf_ptp_do_aux_work(struct ptp_clock_info *info)
 {
 	struct idpf_adapter *adapter = idpf_ptp_info_to_adapter(info);
 
+	mutex_lock(&adapter->ptp->cached_phc_update_lock);
 	idpf_ptp_update_cached_phctime(adapter);
+	mutex_unlock(&adapter->ptp->cached_phc_update_lock);
 
 	return msecs_to_jiffies(500);
 }
@@ -963,10 +1012,12 @@ int idpf_ptp_init(struct idpf_adapter *adapter)
 	}
 
 	spin_lock_init(&adapter->ptp->read_dev_clk_lock);
+	spin_lock_init(&adapter->ptp->cached_phc_snapshot_lock);
+	mutex_init(&adapter->ptp->cached_phc_update_lock);
 
 	err = idpf_ptp_create_clock(adapter);
 	if (err)
-		goto free_ptp;
+		goto destroy_mutex;
 
 	if (adapter->ptp->get_dev_clk_time_access != IDPF_PTP_NONE)
 		ptp_schedule_worker(adapter->ptp->clock, 0);
@@ -1000,6 +1051,9 @@ int idpf_ptp_init(struct idpf_adapter *adapter)
 	ptp_clock_unregister(adapter->ptp->clock);
 	adapter->ptp->clock = NULL;
 
+destroy_mutex:
+	mutex_destroy(&adapter->ptp->cached_phc_update_lock);
+
 free_ptp:
 	kfree(adapter->ptp);
 	adapter->ptp = NULL;
@@ -1029,6 +1083,7 @@ void idpf_ptp_release(struct idpf_adapter *adapter)
 		ptp_clock_unregister(ptp->clock);
 	}
 
+	mutex_destroy(&ptp->cached_phc_update_lock);
 	kfree(ptp);
 	adapter->ptp = NULL;
 }
diff --git a/drivers/net/ethernet/intel/idpf/idpf_ptp.h b/drivers/net/ethernet/intel/idpf/idpf_ptp.h
index 785da03e4cf5..0cf3c50bfec1 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_ptp.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_ptp.h
@@ -165,6 +165,8 @@ struct idpf_ptp_vport_tx_tstamp_caps {
  * @cmd: HW specific command masks
  * @cached_phc_time: a cached copy of the PHC time for timestamp extension
  * @cached_phc_jiffies: jiffies when cached_phc_time was last updated
+ * @cached_phc_update_lock: serializes PHC changes and cached time updates
+ * @cached_phc_snapshot_lock: protects the cached PHC time and its jiffies
  * @dev_clk_regs: the set of registers to access the device clock
  * @caps: PTP capabilities negotiated with the Control Plane
  * @get_dev_clk_time_access: access type for getting the device clock time
@@ -186,6 +188,8 @@ struct idpf_ptp {
 	struct idpf_ptp_cmd cmd;
 	u64 cached_phc_time;
 	unsigned long cached_phc_jiffies;
+	struct mutex cached_phc_update_lock;
+	spinlock_t cached_phc_snapshot_lock;
 	struct idpf_ptp_dev_clk_regs dev_clk_regs;
 	u32 caps;
 	enum idpf_ptp_access get_dev_clk_time_access:2;
-- 
2.47.3

