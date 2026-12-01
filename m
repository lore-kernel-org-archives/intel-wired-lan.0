Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1CD606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Buy3q8B6;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g3KtAq0H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0DF6981E56;
	Tue,  1 Dec 2026 23:58:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k0ecwzAweoYx; Tue,  1 Dec 2026 23:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38F6281E5F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169513;
	b=rNlvsGOpP6JTG4ZWDyl/KJL4Ezdi2z+HZc04CWt7g5Zo1JXOVlhIZCp1H41ebRY+Yxu3
	 YFezjzV1T67JgTpO45O13A/uHpB0pbHgv3+qxRSyXyHdHBsBlnirxYOfywQxx9FSK0sx7
	 X611tnV4/UBUz63aRmWst4Rl+FLBMYwHXadTsswmeLM6SgpNtI3IS9gVUs+wd5p27FTlA
	 HBFCgDrrHHEScnZead5E4YBnNT6Agk3p5XWBk2/v/OqaG7dl1oy/WrZxvXps/rcrxh26Z
	 sIFRGmxiYX6io1WH6LElrlv3agJv2Efz/36CXClGTEpvAkdfATUfjorQcHQjCU7fU9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/XYqI/5s6jTwFqz24bi+K82qgXcvr6n5yaFHRUWiUaA=;
	b=ph4U4sCYOWnsbvYjkzuCI3pgMdMUVxdIszn//e3ZpYwTNNXBHYzkUfqRp0RTwkI37w85
	 AcEOxhSoKKXJWvfMb3+CXQsObH8F8fkLpRYkAx//j2Qb6vqXs9bdDnDKOGUF2hfQKQK+c
	 otIaQUdv5f3///6TIjoptAohpGlynMZJT47hzfXRfYP8rLW1AEHr4xl6NzyTGsjUuEV2r
	 ElTgG1eqIdw9D3nRnwaO3LxOQNMytcTfXyhPYfra4UVp9PcaqPXOPzhSzODuh3WLB2IBA
	 fdTQ3uu/krdIDGiXuyafVYNiN1VS+VOkdjvSNw5N/LiPkyeAdvXyTA4GNZzJZnF/uNQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169513;
	bh=/XYqI/5s6jTwFqz24bi+K82qgXcvr6n5yaFHRUWiUaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Buy3q8B6vSjwytZ1wBfn3RbtDUVNnYh9VGedTylpDfTjxv9R9ahT7C8lni9TFmy28
	 g4R6IS8Q/DI4TD0oj9aONMFiGEhaDuf2Syp5TWWUdCMevZjUdAlZMCoZKLiOwcdlMe
	 Z6tKHGZOsu3iNO3pIy4JvwAm7brXunb/WvyloFdwfXtILBvlcJAbT08CqcdrFdWiKP
	 7VlBAjjGW2cUYe4BkQEsIdJO4D2VpX39fBc98lz1fMGk9wKKyIEEXqXCheN4fk9v9O
	 z80Gkdgh/uPmnOVQL+19vlM9Zuqa0pEflFkVTf+JSmwGw3rDv0yQ2DjmEwmblJePKC
	 yvK6lcHGpwH0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38F6281E5F;
	Tue,  1 Dec 2026 23:58:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B1852BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9925E4038B
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g5Jxt33hE89T for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 79F0B4018D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=g3KtAq0H
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 79F0B4018D
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169507; x=1827705507;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/XYqI/5s6jTwFqz24bi+K82qgXcvr6n5yaFHRUWiUaA=;
 b=g3KtAq0HnxkFRJoTOVEIGK4APVmkPEpGj4T8a6F4OrP4eOu4jy2NpNMz
 dXIbZI9oDPW710B4jbwOCHrXxIcFCnZy3LNEzCTxfK6djRH0I4QGCoOFv
 +A6opOsbBC6sx59QGUtyawCzFg8zu3D+MS0mFX3PIe0CLPJ2Ig1ukwP5n
 TwV9sHwI0i7B9AubZjuwrOQ1rDRpXJoPdcl728OgbxkK4rtR3HD6bINn7
 O96w8dUr/wXqTioeuefG9Q/10JPgusWDKY3i87ZFKk+W7V3hwdtxF6Qx0
 DSYZBVkLaEPQh1+7B2hEJCL1Y2nzVHw1FUsFRSBSWJzNYjMCdBRtB87a3 A==;
X-CSE-ConnectionGUID: nLA/OKYZRQ2txRtPZJnP0A==
X-CSE-MsgGUID: li4k4YCUQMKTfCJIzzfbYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068569"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068569"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: xnZWgAtzSmKSK/FlbGuILw==
X-CSE-MsgGUID: TPcUV1+FSPmEHjuuVuQlSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540913"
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
Subject: [PATCH iwl-next 6/7] squash! ice: store cached PHC time in ice_adapter
Date: Tue,  1 Dec 2026 15:57:52 -0800
Message-ID: <20261201235753.553929-7-jacob.e.keller@intel.com>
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

Fix the build issues for commit f4bce7655956 ("ice: store cached PHC time
in ice_adapter"), including move of the SRCU domain to ice_adapter. Also
remove the phc.lock and rely only on the ptp_lock for cached timestamp
update. This keeps the locking simple since we do not expect enough
contention to cause a real problem with the once every 2 second update
requirement.

The commit message will need some updating, and ultimately depends on
whether we include the lock change or not when submitting to next.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_adapter.h |  8 +++---
 drivers/net/ethernet/intel/ice/ice_adapter.c |  3 ---
 drivers/net/ethernet/intel/ice/ice_ptp.c     | 28 ++++++++++++--------
 3 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index 64f3ab3ae99d..1de5d18a99e7 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -45,14 +45,13 @@ struct ice_port_list {
  * @update_time: Monotonic time when PHC was laste updated
  * @seq: seqcount_latch_t used to protect readers, directing them to the
  *       secondary copy during an update.
- * @lock: For protecting updates to the PHC fields.
  *
  * Readers are lockless and rely on the latched sequence counter for
  * a consistent view of the most recent update, even if they interrupt
  * a writer.
  *
- * Writers must acquire the lock mutex to ensure that the periodic task cannot
- * race with clock adjustment callbacks.
+ * Writers must acquire the adapter->ptp_lock mutex to ensure that the
+ * periodic task cannot race with clock adjustment callbacks.
  */
 struct ice_phc {
 	/* Legacy timestamp extension fields */
@@ -61,8 +60,6 @@ struct ice_phc {
 	/* General fields */
 	ktime_t update_time[2];
 	seqcount_latch_t seq;
-	/* Serialize updates to cached_time */
-	struct mutex lock;
 };
 
 /**
@@ -78,6 +75,7 @@ struct ice_phc {
  *                  which all PFs reach. Used on E825C devices.
  * @ptp_lock: Protects driver PTP interactions including:
  *             - Protect access to the PTP Hardware Clock timer commands
+ *             - Protect writes to the PHC timestamp extension fields
  *             - Serialize PHY port start/stop sequence across adapter
  * @phc: PTP Hardware Clock fields
  * @ctrl_pf: Control PF of the adapter
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index 30e87d4c79a1..699471408257 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -62,7 +62,6 @@ static int ice_adapter_init(void *priv, void *init_param)
 	mutex_init(&adapter->ptp_lock);
 
 	seqcount_latch_init(&adapter->phc.seq);
-	mutex_init(&adapter->phc.lock);
 
 	return 0;
 }
@@ -79,8 +78,6 @@ static void ice_adapter_fini(void *priv)
 	mutex_destroy(&adapter->ptp_lock);
 
 	cleanup_srcu_struct(&adapter->srcu);
-
-	mutex_destroy(&adapter->phc.lock);
 }
 
 static const struct devlink_ops ice_adapter_devlink_ops = {
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 44666fc64c4b..12c094f97dba 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -937,15 +937,15 @@ static void ice_ptp_mark_all_tx_tracker_stale(struct ice_pf *pf)
 	struct ice_ptp_port *port;
 	int srcu_idx;
 
-	srcu_idx = srcu_read_lock(&ports->srcu);
+	srcu_idx = srcu_read_lock(&pf->adapter->srcu);
 	list_for_each_entry_srcu(port, &ports->list, list_node,
-				 srcu_read_lock_held(&ports->srcu)) {
+				 srcu_read_lock_held(&pf->adapter->srcu)) {
 		if (!kref_get_unless_zero(&port->ref))
 			continue;
 		ice_ptp_mark_tx_tracker_stale(&port->tx);
 		kref_put(&port->ref, ice_ptp_release_port_srcu);
 	}
-	srcu_read_unlock(&ports->srcu, srcu_idx);
+	srcu_read_unlock(&pf->adapter->srcu, srcu_idx);
 }
 
 /**
@@ -1039,17 +1039,20 @@ static int ice_ptp_init_tx(struct ice_pf *pf, struct ice_ptp_tx *tx, u8 port)
  *
  * This function must be called periodically by the clock owner to ensure that
  * the timecounter or cached value is never more than 2 seconds old.
+ *
+ * Context: Must hold the ice_hw_to_ptp_lock().
  */
 static void ice_ptp_update_cached_phctime(struct ice_pf *pf)
 {
 	struct ice_phc *phc = &pf->adapter->phc;
 	struct device *dev = ice_pf_to_dev(pf);
+	struct ice_hw *hw = &pf->hw;
 	ktime_t now;
 	u64 systime;
 	s64 delta;
 	int err;
 
-	mutex_lock(&phc->lock);
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
 	now = ktime_get_boottime();
 	delta = ktime_ms_delta(now, phc->update_time[0]);
@@ -1078,8 +1081,6 @@ static void ice_ptp_update_cached_phctime(struct ice_pf *pf)
 	phc->cached_time[1] = systime;
 	phc->update_time[1] = now;
 	write_seqcount_latch_end(&phc->seq);
-
-	mutex_unlock(&phc->lock);
 }
 
 /**
@@ -1089,6 +1090,8 @@ static void ice_ptp_update_cached_phctime(struct ice_pf *pf)
  * This function must be called when the cached PHC time is no longer valid,
  * such as after a time adjustment. It marks any currently outstanding Tx
  * timestamps as stale and updates the cached PHC time.
+ *
+ * Context: Must hold the ice_hw_to_ptp_lock().
  */
 static void ice_ptp_reset_cached_phctime(struct ice_pf *pf)
 {
@@ -2158,6 +2161,9 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 
 	err = ice_ptp_write_adj(pf, delta);
 
+	if (!err)
+		ice_ptp_reset_cached_phctime(pf);
+
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
@@ -2168,8 +2174,6 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 		return err;
 	}
 
-	ice_ptp_reset_cached_phctime(pf);
-
 	return 0;
 }
 
@@ -3073,14 +3077,18 @@ static void ice_ptp_periodic_work(struct kthread_work *work)
 {
 	struct ice_ptp *ptp = container_of(work, struct ice_ptp, work.work);
 	struct ice_pf *pf = container_of(ptp, struct ice_pf, ptp);
+	struct ice_hw *hw = &pf->hw;
 
 	if (pf->ptp.state != ICE_PTP_READY)
 		return;
 
 	ice_ptp_tspll_monitor(pf);
 
-	if (ice_pf_src_tmr_owned(pf))
+	if (ice_pf_src_tmr_owned(pf)) {
+		mutex_lock(ice_hw_to_ptp_lock(hw));
 		ice_ptp_update_cached_phctime(pf);
+		mutex_unlock(ice_hw_to_ptp_lock(hw));
+	}
 
 	ice_ptp_maybe_trigger_tx_interrupt(pf);
 
@@ -3217,7 +3225,6 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	 * cached PHC time and the monotonic time difference since that
 	 * update.
 	 */
-	mutex_lock(&phc->lock);
 	if (phc->update_time[0]) {
 		s64 delta = ktime_sub(ktime_get_boottime(), phc->update_time[0]);
 
@@ -3225,7 +3232,6 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	} else {
 		ts = ktime_to_timespec64(ktime_get_real());
 	}
-	mutex_unlock(&phc->lock);
 	err = ice_ptp_write_init(pf, &ts);
 	if (err)
 		goto err_unlock;
-- 
2.56.1.663.g77904e546de3

