Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59FC606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 12:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=C2832+Co;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1TqaV4F
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC2CC40AFC;
	Fri, 11 Dec 2026 12:16:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jk9HIdZ_O5z; Fri, 11 Dec 2026 12:16:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B462540AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796991411;
	b=oW97Q6cSdOH7z/ReGFKs++EmvrjowYJ/KIFre8oX5YIFEARm5zw4kmD9qHRZs924mk6M
	 Csp4y0K4jtcf2xXtZpHsnDt5ZBB5eQ5FNhU9DfnmM0knkeIiqgx7BnB9yXva6EI8FvG/L
	 cCra3kRj4VHXZDZN/NQyKw2dGZJfd389ALswZfF3XzsMxqnGGfuNz/lqSREXOWeB37cNv
	 /PZC3OeV+/gVdGQR3NaHUC2Y4SRUj1IuUSewiYQLkMzaXMyKlN/Rb6+bkJQF1lvxFMRJ+
	 wjUSzWScd4usQpvfTPOsJPFQD7YYnHzJ2nXsqm07FxXKDDct/i2aTr2XxJswTEEPtDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796991411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=W2Y2Xxz47uT8g8aCIPF4rhcA2rAVQaBhY7ml4KULHCY=;
	b=mR71hd03Gw3xZHUrWXXi/RpZU3QD/I5d631RmBsm+e4yObuT10Q4HqwggBe/SMslOh/T
	 x28avCVDJhAi5uccQXEHQo4Ypk6y7Xi21kgJMlDwd7I/dQeesm40UWtu2mOZRKDu+BF7f
	 pIkb0wvQC8Eha/+XoOZgcnUcCHXeIjU5xjM+Cs1nmnGXuPVjuJBVujVQS/vAFkCGjh3vP
	 EKfbBjR9svOamSs5j8XXu6SR82F1Dh0g/oJ2eEnGpFFbXHc59r+FiI3TOZ30xtUdG/xE8
	 FgzaV47Q26dVzIXCgElqTqFaQSzpAV+wApLn05iHcIi9XMs8FonRcAnSsIlQenikWDQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1TqaV4F;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796991411;
	bh=W2Y2Xxz47uT8g8aCIPF4rhcA2rAVQaBhY7ml4KULHCY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=C2832+CoEnFVuZNhuRx3DqDksi6NcoJJxXAuX4VugIFUH1v09DE7zMfmyATlLq43Y
	 Y3LqNAQDTGroVO1u1U3jJra9WoMGJAuPRx9tslpZw1Jsfx5rn0e4H526fJwwdu5lmG
	 MSzBT41zh/znc4eoaC0xK2W/5RM7NQx3iT18K5ZluqOBV4gzw/8dmD0EU34a80IBhO
	 5DsCTHfQzjkDcgNhXXbeb+zB/j2DgRBhBrTukJ1KzMU1X+Dvwt7DNoj8b3J351k8+8
	 J46zxMjyrG1525ZRCJm5AvxDOgsw6KeRwUfVUaAFN2SGkryb0v+KukNqoayrBFnbRM
	 EosyS2/WmylBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B462540AFD;
	Fri, 11 Dec 2026 12:16:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 172471BF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:16:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0809D40AFD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:16:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F6ZI1zjg26ZQ for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 12:16:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B7EF40AFC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=milena.olech@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Y1TqaV4F
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3B7EF40AFC
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796991409; x=1828527409;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=W2Y2Xxz47uT8g8aCIPF4rhcA2rAVQaBhY7ml4KULHCY=;
 b=Y1TqaV4F2kOC7vyszKKEEYxP3N4U8Gm1ddrAG66Gr9DvYo//6eMlxHJW
 8vQK1X36kAqT4W9k1YdQD9Fs8TcD+KGcidkPwnqiMCGONyZvyKSOSqaGP
 qlNRj60w0fc6Nm07VEON7on5dnPBNQsTwgpqHi9WCGYpqSUHOO0Sg1/+S
 4EoolBX+7Q9DQUcE65/BejG8UriOcF1WprhIacCzdy8ZOk/HF6KaEABi0
 mYK2kIl23HhYM24M6/CJRg+xYBgG9j/XR+chzvZY/me6jyrIbkBr8v4tP
 GiYCf/ruprqq7uQNGQWFJPRmBS/OlW2IK1OsPgk/jEkJOQcQrBQB1ixNP g==;
X-CSE-ConnectionGUID: SiMUOkjlRVORLRVOaEaQiQ==
X-CSE-MsgGUID: rwaHmVmpR42RzXGRteJeqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5915325"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5915325"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:16:48 -0800
X-CSE-ConnectionGUID: sE6OCzlJS/q34DV7QUNrDQ==
X-CSE-MsgGUID: zd83yNq2RD6HAcriBADNSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17546700"
Received: from gklab-003-013.igk.intel.com ([10.91.173.45])
 by fmviesa011.fm.intel.com with ESMTP; 11 Dec 2026 04:16:46 -0800
From: Milena Olech <milena.olech@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Milena Olech <milena.olech@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>
Subject: [PATCH iwl-net] igb: keep the PHC time across a device reset
Date: Fri, 11 Dec 2026 13:15:37 +0100
Message-ID: <20261211121606.324921-1-milena.olech@intel.com>
X-Mailer: git-send-email 2.52.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb_reset clears SYSTIM and igb_ptp_reset then sets the PHC to
CLOCK_REALTIME, so a PHC synchronized by ptp4l jumps on every link
down/up, ring size, queue count or speed change.

To reproduce, run ptp4l as the follower on the igb port and change the
link modes with "ethtool -s eth0 advertise 0x004": the follower logs
large offsets as soon as the link comes back.

Read the PHC time just before reset_hw and restore it in igb_ptp_reset,
advanced by the boottime elapsed in between. Use the system time when no
time was saved: at probe, and when the device lost its PTP state through
a PCI slot reset, resume, FLR or a global reset by another port.

Serialize igb_reset with a mutex, as the watchdog task can run it in
parallel on a media change, and make the PHC settime and adjtime wait for
it, so that a clock step is not lost. Take tmreg_lock in the overflow
work, as it updates the timecounter that the save reads.

Fixes: 1f6e8178d685 ("igb: Prevent dropped Tx timestamps via work items and interrupts.")
Signed-off-by: Milena Olech <milena.olech@intel.com>
Reviewed-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
---
 drivers/net/ethernet/intel/igb/igb.h      |   9 ++
 drivers/net/ethernet/intel/igb/igb_main.c |  16 ++-
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 116 ++++++++++++++++++++--
 3 files changed, 134 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index c49cb94d9ef0..bf6b7a14bad1 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -646,8 +646,16 @@ struct igb_adapter {
 	unsigned long last_rx_timestamp;
 	unsigned int ptp_flags;
 	spinlock_t tmreg_lock;
+	/* One reset at a time, PHC steps wait for it: the time saved in a reset
+	 * is restored by it
+	 */
+	struct mutex reset_lock;
 	struct cyclecounter cc;
 	struct timecounter tc;
+	bool ptp_time_saved;
+	bool ptp_time_stale;
+	u64 ptp_saved_ns;
+	u64 ptp_saved_boot_ns;
 	u32 tx_hwtstamp_timeouts;
 	u32 tx_hwtstamp_skipped;
 	u32 rx_hwtstamp_cleared;
@@ -781,6 +789,7 @@ void igb_set_fw_version(struct igb_adapter *);
 void igb_ptp_init(struct igb_adapter *adapter);
 void igb_ptp_stop(struct igb_adapter *adapter);
 void igb_ptp_reset(struct igb_adapter *adapter);
+void igb_ptp_save_time(struct igb_adapter *adapter);
 void igb_ptp_suspend(struct igb_adapter *adapter);
 void igb_ptp_rx_hang(struct igb_adapter *adapter);
 void igb_ptp_tx_hang(struct igb_adapter *adapter);
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 140013b96a83..bdcf00dc7d4e 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2343,7 +2343,8 @@ static void igb_set_i2c_bb(struct e1000_hw *hw)
 }
 #endif
 
-void igb_reset(struct igb_adapter *adapter)
+/* The caller holds reset_lock */
+static void __igb_reset(struct igb_adapter *adapter)
 {
 	struct pci_dev *pdev = adapter->pdev;
 	struct e1000_hw *hw = &adapter->hw;
@@ -2449,6 +2450,10 @@ void igb_reset(struct igb_adapter *adapter)
 		wr32(E1000_VFTE, 0);
 	}
 
+	/* The reset clears SYSTIM; keep the PHC time so igb_ptp_reset() can restore it */
+	if (adapter->ptp_flags & IGB_PTP_ENABLED)
+		igb_ptp_save_time(adapter);
+
 	/* Allow time for pending master requests to run */
 	hw->mac.ops.reset_hw(hw);
 	wr32(E1000_WUC, 0);
@@ -2522,6 +2527,14 @@ void igb_reset(struct igb_adapter *adapter)
 	igb_get_phy_info(hw);
 }
 
+/* One reset at a time: the PHC time saved by a reset is restored by it */
+void igb_reset(struct igb_adapter *adapter)
+{
+	mutex_lock(&adapter->reset_lock);
+	__igb_reset(adapter);
+	mutex_unlock(&adapter->reset_lock);
+}
+
 static netdev_features_t igb_fix_features(struct net_device *netdev,
 	netdev_features_t features)
 {
@@ -4207,6 +4220,7 @@ static int igb_sw_init(struct igb_adapter *adapter)
 
 	spin_lock_init(&adapter->nfc_lock);
 	spin_lock_init(&adapter->stats64_lock);
+	mutex_init(&adapter->reset_lock);
 
 	/* init spinlock to avoid concurrency of VF resources */
 	spin_lock_init(&adapter->vfs_lock);
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index b5adc1d1fe06..92d0b7a27b03 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -231,9 +231,12 @@ static int igb_ptp_adjtime_82576(struct ptp_clock_info *ptp, s64 delta)
 					       ptp_caps);
 	unsigned long flags;
 
+	/* A reset restores the PHC time it saved, wait for it */
+	mutex_lock(&igb->reset_lock);
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 	timecounter_adjtime(&igb->tc, delta);
 	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+	mutex_unlock(&igb->reset_lock);
 
 	return 0;
 }
@@ -245,6 +248,7 @@ static int igb_ptp_adjtime_i210(struct ptp_clock_info *ptp, s64 delta)
 	unsigned long flags;
 	struct timespec64 now, then = ns_to_timespec64(delta);
 
+	mutex_lock(&igb->reset_lock);
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
 	igb_ptp_read_i210(igb, &now);
@@ -252,6 +256,7 @@ static int igb_ptp_adjtime_i210(struct ptp_clock_info *ptp, s64 delta)
 	igb_ptp_write_i210(igb, (const struct timespec64 *)&now);
 
 	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+	mutex_unlock(&igb->reset_lock);
 
 	return 0;
 }
@@ -343,11 +348,13 @@ static int igb_ptp_settime_82576(struct ptp_clock_info *ptp,
 
 	ns = timespec64_to_ns(ts);
 
+	mutex_lock(&igb->reset_lock);
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
 	timecounter_init(&igb->tc, &igb->cc, ns);
 
 	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+	mutex_unlock(&igb->reset_lock);
 
 	return 0;
 }
@@ -359,11 +366,13 @@ static int igb_ptp_settime_i210(struct ptp_clock_info *ptp,
 					       ptp_caps);
 	unsigned long flags;
 
+	mutex_lock(&igb->reset_lock);
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
 	igb_ptp_write_i210(igb, ts);
 
 	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+	mutex_unlock(&igb->reset_lock);
 
 	return 0;
 }
@@ -840,9 +849,12 @@ static void igb_ptp_overflow_check(struct work_struct *work)
 	struct igb_adapter *igb =
 		container_of(work, struct igb_adapter, ptp_overflow_work.work);
 	struct timespec64 ts;
+	unsigned long flags;
 
 	/* Update the timecounter */
+	spin_lock_irqsave(&igb->tmreg_lock, flags);
 	ts = ns_to_timespec64(timecounter_read(&igb->tc));
+	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
 
 	pr_debug("igb overflow check at %ptSp\n", &ts);
 
@@ -1408,7 +1420,9 @@ void igb_ptp_init(struct igb_adapter *adapter)
 	adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
 	adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
 
+	mutex_lock(&adapter->reset_lock);
 	igb_ptp_reset(adapter);
+	mutex_unlock(&adapter->reset_lock);
 
 	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
 						&adapter->pdev->dev);
@@ -1422,7 +1436,10 @@ void igb_ptp_init(struct igb_adapter *adapter)
 	} else if (adapter->ptp_clock) {
 		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
 			 adapter->netdev->name);
+		/* A reset that sees the flag also sees the initialized state */
+		mutex_lock(&adapter->reset_lock);
 		adapter->ptp_flags |= IGB_PTP_ENABLED;
+		mutex_unlock(&adapter->reset_lock);
 	}
 }
 
@@ -1452,11 +1469,22 @@ void igb_ptp_sdp_init(struct igb_adapter *adapter)
  */
 void igb_ptp_suspend(struct igb_adapter *adapter)
 {
+	unsigned long flags;
+
 	if (!(adapter->ptp_flags & IGB_PTP_ENABLED))
 		return;
 
+	/* No reset can re-arm the overflow work while it is cancelled.
+	 * Without the work the timecounter read after resume can be off.
+	 */
+	mutex_lock(&adapter->reset_lock);
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+	adapter->ptp_time_stale = true;
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
+
 	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
 		cancel_delayed_work_sync(&adapter->ptp_overflow_work);
+	mutex_unlock(&adapter->reset_lock);
 
 	cancel_work_sync(&adapter->ptp_tx_work);
 	if (adapter->ptp_tx_skb) {
@@ -1476,14 +1504,80 @@ void igb_ptp_stop(struct igb_adapter *adapter)
 {
 	igb_ptp_suspend(adapter);
 
+	/* A reset that ran after the suspend can have re-armed the work */
+	mutex_lock(&adapter->reset_lock);
+	adapter->ptp_flags &= ~IGB_PTP_ENABLED;
+	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
+		cancel_delayed_work_sync(&adapter->ptp_overflow_work);
+	mutex_unlock(&adapter->reset_lock);
+
 	if (adapter->ptp_clock) {
 		ptp_clock_unregister(adapter->ptp_clock);
 		dev_info(&adapter->pdev->dev, "removed PHC on %s\n",
 			 adapter->netdev->name);
-		adapter->ptp_flags &= ~IGB_PTP_ENABLED;
 	}
 }
 
+/* igb_ptp_reset() programs TIMINCA (82576) or TSIM, which a reset that the
+ * driver did not run, e.g. FLR or a global reset by another port, clears
+ * together with SYSTIM.
+ */
+static bool igb_ptp_hw_state_lost(struct igb_adapter *adapter)
+{
+	struct e1000_hw *hw = &adapter->hw;
+	u32 val;
+
+	if (hw->mac.type == e1000_82576) {
+		val = rd32(E1000_TIMINCA);
+		return !val || val == U32_MAX;
+	}
+
+	val = rd32(E1000_TSIM);
+	return val == U32_MAX || !(val & TSYNC_INTERRUPTS);
+}
+
+/**
+ * igb_ptp_save_time - Remember the current PHC time before it is lost
+ * @adapter: Board private structure.
+ *
+ * igb_ptp_reset() restores the saved time, advanced by the time elapsed since.
+ * The time is not saved if the device lost its PTP state or was suspended.
+ **/
+void igb_ptp_save_time(struct igb_adapter *adapter)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+
+	if (adapter->ptp_time_stale || igb_ptp_hw_state_lost(adapter))
+		goto out;
+
+	switch (adapter->hw.mac.type) {
+	case e1000_82576:
+	case e1000_82580:
+	case e1000_i354:
+	case e1000_i350:
+		adapter->ptp_saved_ns = timecounter_read(&adapter->tc);
+		break;
+	case e1000_i210:
+	case e1000_i211: {
+		struct timespec64 ts;
+
+		igb_ptp_read_i210(adapter, &ts);
+		adapter->ptp_saved_ns = timespec64_to_ns(&ts);
+		break;
+	}
+	default:
+		goto out;
+	}
+
+	adapter->ptp_saved_boot_ns = ktime_get_boottime_ns();
+	adapter->ptp_time_saved = true;
+
+out:
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
+}
+
 /**
  * igb_ptp_reset - Re-enable the adapter for PTP following a reset.
  * @adapter: Board private structure.
@@ -1494,6 +1588,7 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 {
 	struct e1000_hw *hw = &adapter->hw;
 	unsigned long flags;
+	u64 ns;
 
 	/* reset the tstamp_config */
 	igb_ptp_set_timestamp_mode(adapter, &adapter->tstamp_config);
@@ -1522,15 +1617,24 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 		goto out;
 	}
 
-	/* Re-initialize the timer. */
+	/* Continue from the saved PHC time, use the system time if there is none:
+	 * at probe and when the device lost its state
+	 */
+	if (adapter->ptp_time_saved) {
+		ns = adapter->ptp_saved_ns +
+		     ktime_get_boottime_ns() - adapter->ptp_saved_boot_ns;
+		adapter->ptp_time_saved = false;
+	} else {
+		ns = ktime_get_real_ns();
+	}
+	adapter->ptp_time_stale = false;
+
 	if ((hw->mac.type == e1000_i210) || (hw->mac.type == e1000_i211)) {
-		struct timespec64 ts;
+		struct timespec64 ts = ns_to_timespec64(ns);
 
-		ktime_get_real_ts64(&ts);
 		igb_ptp_write_i210(adapter, &ts);
 	} else {
-		timecounter_init(&adapter->tc, &adapter->cc,
-				 ktime_get_real_ns());
+		timecounter_init(&adapter->tc, &adapter->cc, ns);
 	}
 out:
 	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);

base-commit: e26b1fce2c957a4c04876136ca9fda3283a69efc
-- 
2.52.0

