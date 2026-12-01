Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0815606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oZQYkoCK;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RB3yaJuy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA0FE81E93;
	Tue,  1 Dec 2026 23:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oRKQfdjvcjpG; Tue,  1 Dec 2026 23:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B7C6381E56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169510;
	b=j+DzpfAplb0PyQgDU+CgRqaT05bo9fvzgqUNiyMS7Kc0GZHLaiVzeFOAzNPxwg/agun6
	 8bNG1cHW0hdddZwmQlYVlXANZV0ZKtVcnd33UNKV7TIIyRV8jaqltS3SHXJ1LYyoEjZXp
	 hgz3flXVc9KSpJ9kSnEDR1J37G9+/JhyVidLCtDZ5tnK7umeeb/lAOwLc3HebdQ+7P3jx
	 QNoX+wLHaG+fPFtUygsjCu4jODZrO8cq3D0IBAqzkgmUandvEp3fLFb0AysXTFlQqPyou
	 ge33TMeuZvgzZQqz29mt+HnVDkLNG57qioWS1lwaIDY2F+DCpzJF3oakP3/EsPyQKEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169510;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+dF2XsMi1Rbbs5UloS6xrOxMV9KvhE0RLiy2EFd/Bjg=;
	b=hpbcfapN0FFfjk+0O7/CCJB3XX1+9k3JwVwYhSHXR8IgEHX+jTlhBYDoSTOu5+z0Qe7O
	 J7dkHIkgURJER5EyYV2c17r8zvYtxukk1pNaK+Xahg1di/1pg0gczZfYtxXPqSqhDiPIG
	 2iHtjTlHBWu6J8ay+uUNOvAE/+nmOwmugFl+QuzPRoAC36UJxQ+izvQNUQdS0JZa57u6K
	 WYqyfJZSEPFKBqrtqzJszkvN9R7/R3VzHklcgiOK+j3q0BXNPzTY3KTRfT7kG2wyPy+oY
	 pa6vn5ddSV2bBfjhXxpkpNh+7lyKQdF3p0sMMZYgXTnC4xGdodSyc7iYWwUNwigxOfw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RB3yaJuy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169510;
	bh=+dF2XsMi1Rbbs5UloS6xrOxMV9KvhE0RLiy2EFd/Bjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oZQYkoCKOy4BI9p81agi2/kZ3fyhP3sp21Amssf2i9ve2mTjGpK+ogELMKtlLdIDT
	 WqI0qVv0Vh69tURtYu9eXi+5W2DrvblGCNEt87MbPPeeigwiBsqjGMF88lvpyxOWyX
	 8Je87rCDutXE5cCfKBEIn2DaPebm2dESsQaY2FN1taEbj2iDTmCNws1v9wA3cnTGlI
	 eBbM+JW1bV1OrVhknzi/GGB0v/z23e71+jj/3APAV3KmFMRxzjPDaz0aq2gNnDFSVp
	 ohZPCc9ZnF5RS1h473KSiDCVx0Nb60i6ABDOvwd+R4WQfnkCAMP2i5DiLaaWrNe2E7
	 5d88mIrfzJnuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7C6381E56;
	Tue,  1 Dec 2026 23:58:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 775F62BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E40B80F20
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BoFqWpYAS3A3 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0DC5680F42
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=RB3yaJuy
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0DC5680F42
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169505; x=1827705505;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+dF2XsMi1Rbbs5UloS6xrOxMV9KvhE0RLiy2EFd/Bjg=;
 b=RB3yaJuys2uHFO9AAa11uITqCY8CzDi4wNieik09haH++pSrWZj4OVN2
 2inuUhlr4c7a1AyMESoA5qC2PVfKbB0sP4h99kZ+e5g2Qg1bRagSoR3RG
 mhgfP6UrGGhHLIMcm9J5u1ifGNyk+sFHLw9FF54vvff84UdNUCIktH3US
 kuLlUN8VV8+6PVUnzPsojC7ecGwosDhP532kpDkV+k03NeWfHveYo8XTI
 jkK8EAGIvBVJd7sCVQ8Oe23hcXe+vPWz9OYSXrEgfk5Qg1SeCXuAxUa43
 5ZWHVDJ/CtiJSHBdm3AA6vFtH9SEzTzuW7sMtw9UmS58G+SobX5Lmuf8P g==;
X-CSE-ConnectionGUID: UXc8LimhSYOhTX68k0ZnrQ==
X-CSE-MsgGUID: 02MiylYlSKWnLwtTohEEeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068565"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068565"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: X1jn06GoRbOJM19wIORWVA==
X-CSE-MsgGUID: nrFuUl5+Smq23aUOdtmFJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540900"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Przemyslaw Korba <przemyslaw.korba@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Maciej Machnikowski <maciej.machnikowski@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>
Subject: [PATCH iwl-next 2/7] squash! ice: fix PHY port restart serialization
Date: Tue,  1 Dec 2026 15:57:48 -0800
Message-ID: <20261201235753.553929-3-jacob.e.keller@intel.com>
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

Cleanup for c07e77cbdcb1 ("ice: fix PHY port restart serialization"),
refactoring to directly use the ptp_lock instead of introducing another
mutex.

The PHY restart process already must acquire the adapter->ptp_lock through
ice_hw_ptp_lock() in order to protect access to the hardware timer
commands. This means it already cannot execute while a clock adjustment is
underway *anyways*. Because a timer restart already would acquire the
ptp_lock, we already serialize timer restarts between ports. It is simpler
to just expand the scope of the ptp_lock to cover the complete restart
rather than introducing yet another mutex.

The original commit message will need significant rewriting and will need a
proper resubmission once the dust settles around the timecounter work and
related PTP cleanups and bug fixes.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_adapter.h |  7 ++-
 drivers/net/ethernet/intel/ice/ice_adapter.c |  3 --
 drivers/net/ethernet/intel/ice/ice_ptp.c     | 40 +++++++--------
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c  | 52 ++++++++++----------
 4 files changed, 50 insertions(+), 52 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index 569798899a78..8e7404ee1423 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -44,8 +44,9 @@ struct ice_port_list {
  *               Index 0 = PHY0, index 1 = PHY1. Used on E825C devices.
  * @cgu_synce_lock: Mutex serializing changes of the CGU registers R10 and R11,
  *                  which all PFs reach. Used on E825C devices.
- * @ptp_lock: Protect access to the PTP hardware Clock.
- * @ps_lock: Mutex to serialize PHY port start/stop across adapter.
+ * @ptp_lock: Protects driver PTP interactions including:
+ *             - Protect access to the PTP Hardware Clock timer commands
+ *             - Serialize PHY port start/stop sequence across adapter
  * @ctrl_pf: Control PF of the adapter
  * @ports: Ports list
  */
@@ -63,8 +64,6 @@ struct ice_adapter {
 
 	/* Protects access to the PTP Hardware Clock */
 	struct mutex ptp_lock;
-	/* For serializing PHY port start/stop sequences */
-	struct mutex ps_lock;
 	struct ice_pf *ctrl_pf;
 	struct ice_port_list ports;
 };
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index 0642d14f6c5b..8814d2c25683 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -54,8 +54,6 @@ static int ice_adapter_init(void *priv, void *init_param)
 	INIT_LIST_HEAD(&adapter->ports.list);
 	mutex_init(&adapter->ptp_lock);
 
-	mutex_init(&adapter->ps_lock);
-
 	return init_srcu_struct(&adapter->ports.srcu);
 }
 
@@ -70,7 +68,6 @@ static void ice_adapter_fini(void *priv)
 	mutex_destroy(&adapter->ptp_lock);
 
 	cleanup_srcu_struct(&adapter->ports.srcu);
-	mutex_destroy(&adapter->ps_lock);
 }
 
 static const struct devlink_ops ice_adapter_devlink_ops = {
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 6a25bb4e08e6..aea172fafb5e 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -1221,7 +1221,7 @@ static void ice_ptp_wait_for_offsets(struct kthread_work *work)
  * ice_ptp_port_phy_stop - Stop timestamping for a PHY port
  * @ptp_port: PTP port to stop
  *
- * Context: must hold the adapter ps_lock.
+ * Context: must hold the ice_hw_to_ptp_lock().
  */
 static int
 ice_ptp_port_phy_stop(struct ice_ptp_port *ptp_port)
@@ -1232,7 +1232,7 @@ ice_ptp_port_phy_stop(struct ice_ptp_port *ptp_port)
 	unsigned long flags;
 	int err;
 
-	lockdep_assert_held(&pf->adapter->ps_lock);
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
 	switch (hw->mac_type) {
 	case ICE_MAC_E810:
@@ -1272,7 +1272,7 @@ ice_ptp_port_phy_stop(struct ice_ptp_port *ptp_port)
  * calibration. If timestamping cannot be calibrated (such as if link is down)
  * then disable the timestamping block instead.
  *
- * Context: must hold the adapter ps_lock.
+ * Context: must hold the ice_hw_to_ptp_lock().
  */
 static int
 ice_ptp_port_phy_restart(struct ice_ptp_port *ptp_port)
@@ -1283,7 +1283,7 @@ ice_ptp_port_phy_restart(struct ice_ptp_port *ptp_port)
 	unsigned long flags;
 	int err;
 
-	lockdep_assert_held(&pf->adapter->ps_lock);
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
 	if (!READ_ONCE(ptp_port->link_up))
 		return ice_ptp_port_phy_stop(ptp_port);
@@ -1354,7 +1354,7 @@ ice_ptp_port_phy_restart(struct ice_ptp_port *ptp_port)
  * @pf: Board private structure
  * @linkup: Link is up or down
  *
- * Context: Acquires the adapter->ps_lock.
+ * Context: Acquires the ice_hw_to_ptp_lock().
  */
 void ice_ptp_link_change(struct ice_pf *pf, bool linkup)
 {
@@ -1363,7 +1363,7 @@ void ice_ptp_link_change(struct ice_pf *pf, bool linkup)
 
 	ptp_port = &pf->ptp.port;
 
-	mutex_lock(&pf->adapter->ps_lock);
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	WRITE_ONCE(ptp_port->link_up, linkup);
 
@@ -1430,7 +1430,7 @@ void ice_ptp_link_change(struct ice_pf *pf, bool linkup)
 	}
 
 out_unlock:
-	mutex_unlock(&pf->adapter->ps_lock);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 }
 
 /**
@@ -1500,15 +1500,16 @@ static int ice_ptp_cfg_phy_interrupt(struct ice_pf *pf, bool ena, u32 threshold)
  * ice_ptp_restart_all_phy - Restart all PHYs to recalibrate timestamping
  * @pf: Board private structure
  *
- * Context: acquires the adapter ps_lock
+ * Context: the caller must hold the ice_hw_to_ptp_lock().
  */
 static void ice_ptp_restart_all_phy(struct ice_pf *pf)
 {
 	struct ice_port_list *ports = &pf->adapter->ports;
+	struct ice_hw *hw = &pf->hw;
 	struct ice_ptp_port *port;
 	int srcu_idx;
 
-	mutex_lock(&pf->adapter->ps_lock);
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
 	srcu_idx = srcu_read_lock(&ports->srcu);
 	list_for_each_entry_srcu(port, &ports->list, list_node,
@@ -1522,8 +1523,6 @@ static void ice_ptp_restart_all_phy(struct ice_pf *pf)
 		kref_put(&port->ref, ice_ptp_release_port_srcu);
 	}
 	srcu_read_unlock(&ports->srcu, srcu_idx);
-
-	mutex_unlock(&pf->adapter->ps_lock);
 }
 
 /**
@@ -2006,7 +2005,6 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	ice_ptp_disable_all_perout(pf);
 
 	err = ice_ptp_write_init(pf, &ts64);
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	if (!err)
 		ice_ptp_reset_cached_phctime(pf);
@@ -2018,6 +2016,8 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	if (hw->mac_type == ICE_MAC_GENERIC)
 		ice_ptp_restart_all_phy(pf);
 
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+
 	if (err) {
 		dev_err(ice_pf_to_dev(pf), "PTP failed to set time %d\n", err);
 		return err;
@@ -3171,9 +3171,6 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	if (err)
 		goto err_unlock;
 
-	/* Release the global hardware lock */
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
-
 	/* Flush software tracking of any outstanding timestamps since we're
 	 * about to flush the PHY timestamp block.
 	 */
@@ -3182,10 +3179,13 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	/* Enable quad interrupts */
 	err = ice_ptp_cfg_phy_interrupt(pf, true, 1);
 	if (err)
-		return err;
+		goto err_unlock;
 
 	ice_ptp_restart_all_phy(pf);
 
+	/* Release the global hardware lock */
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+
 	/* Re-enable all periodic outputs and external timestamp events */
 	ice_ptp_enable_all_perout(pf);
 	ice_ptp_enable_all_extts(pf);
@@ -3541,9 +3541,9 @@ void ice_ptp_init(struct ice_pf *pf)
 	ptp->state = ICE_PTP_READY;
 
 	/* (Re)start the PHY timestamping block */
-	mutex_lock(&pf->adapter->ps_lock);
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 	ice_ptp_port_phy_restart(&ptp->port);
-	mutex_unlock(&pf->adapter->ps_lock);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	/* Start periodic work now that the state is READY */
 	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
@@ -3614,9 +3614,9 @@ void ice_ptp_release(struct ice_pf *pf)
 
 	kthread_cancel_delayed_work_sync(&pf->ptp.work);
 
-	mutex_lock(&pf->adapter->ps_lock);
+	mutex_lock(ice_hw_to_ptp_lock(&pf->hw));
 	ice_ptp_port_phy_stop(&pf->ptp.port);
-	mutex_unlock(&pf->adapter->ps_lock);
+	mutex_unlock(ice_hw_to_ptp_lock(&pf->hw));
 
 	if (pf->ptp.kworker) {
 		kthread_destroy_worker(pf->ptp.kworker);
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
index 1d56b332c666..c144fa6d6c4f 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
@@ -1980,6 +1980,8 @@ static int ice_read_phy_and_phc_time_eth56g(struct ice_hw *hw, u8 port,
 	u8 tmr_idx;
 	int err;
 
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
+
 	tmr_idx = ice_get_ptp_src_clock_index(hw);
 
 	/* Prepare the PHC timer for a ICE_PTP_READ_TIME capture command */
@@ -2128,6 +2130,8 @@ int ice_stop_phy_timer_eth56g(struct ice_hw *hw, u8 port)
  * timestamping offsets whenever the clock time is initialized or when link
  * speed changes.
  *
+ * Context: Must hold the ice_hw_to_ptp_lock().
+ *
  * Return:
  * * %0     - success
  * * %other - PHY read/write failed
@@ -2140,6 +2144,8 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 	u8 tmr_idx;
 	int err;
 
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
+
 	tmr_idx = ice_get_ptp_src_clock_index(hw);
 
 	err = ice_stop_phy_timer_eth56g(hw, port);
@@ -2150,21 +2156,19 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 	if (err)
 		return err;
 
-	mutex_lock(ice_hw_to_ptp_lock(hw));
-
 	ice_ptp_src_cmd(hw, ICE_PTP_NOP);
 
 	err = ice_phy_cfg_parpcs_eth56g(hw, port);
 	if (err)
-		goto err_ptp_unlock;
+		return err;
 
 	err = ice_phy_cfg_ptp_1step_eth56g(hw, port);
 	if (err)
-		goto err_ptp_unlock;
+		return err;
 
 	err = ice_phy_cfg_mac_eth56g(hw, port);
 	if (err)
-		goto err_ptp_unlock;
+		return err;
 
 	if (ice_is_primary(hw)) {
 		lo = rd32(hw, GLTSYN_INCVAL_L(tmr_idx));
@@ -2177,19 +2181,17 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 
 	err = ice_write_40b_ptp_reg_eth56g(hw, port, PHY_REG_TIMETUS_L, incval);
 	if (err)
-		goto err_ptp_unlock;
+		return err;
 
 	err = ice_ptp_one_port_cmd(hw, port, ICE_PTP_INIT_INCVAL);
 	if (err)
-		goto err_ptp_unlock;
+		return err;
 
 	ice_ptp_exec_tmr_cmd(hw);
 
 	err = ice_sync_phy_timer_eth56g(hw, port);
 	if (err)
-		goto err_ptp_unlock;
-
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
+		return err;
 
 	err = ice_write_ptp_reg_eth56g(hw, port, PHY_REG_TX_OFFSET_READY, 1);
 	if (err)
@@ -2202,10 +2204,6 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 	ice_debug(hw, ICE_DBG_PTP, "Enabled clock on PHY port %u\n", port);
 
 	return 0;
-
-err_ptp_unlock:
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
-	return err;
 }
 
 /**
@@ -4168,17 +4166,19 @@ ice_read_phy_and_phc_time_e82x(struct ice_hw *hw, u8 port, u64 *phy_time,
  * difference to calculate an appropriate 2s complement addition to add
  * to the PHY timer in order to ensure it reads the same value as the
  * primary PHC timer.
+ *
+ * Context: Must hold the ice_hw_to_ptp_lock().
  */
 static int ice_sync_phy_timer_e82x(struct ice_hw *hw, u8 port)
 {
 	u64 phc_time, phy_time, difference;
 	int err;
 
-	mutex_lock(ice_hw_to_ptp_lock(hw));
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
 	err = ice_read_phy_and_phc_time_e82x(hw, port, &phy_time, &phc_time);
 	if (err)
-		goto err_unlock;
+		return err;
 
 	/* Calculate the amount required to add to the port time in order for
 	 * it to match the PHC time.
@@ -4192,11 +4192,11 @@ static int ice_sync_phy_timer_e82x(struct ice_hw *hw, u8 port)
 
 	err = ice_ptp_prep_port_adj_e82x(hw, port, (s64)difference);
 	if (err)
-		goto err_unlock;
+		return err;
 
 	err = ice_ptp_one_port_cmd(hw, port, ICE_PTP_ADJ_TIME);
 	if (err)
-		goto err_unlock;
+		return err;
 
 	/* Do not perform any action on the main timer */
 	ice_ptp_src_cmd(hw, ICE_PTP_NOP);
@@ -4209,20 +4209,14 @@ static int ice_sync_phy_timer_e82x(struct ice_hw *hw, u8 port)
 	 */
 	err = ice_read_phy_and_phc_time_e82x(hw, port, &phy_time, &phc_time);
 	if (err)
-		goto err_unlock;
+		return err;
 
 	dev_info(ice_hw_to_dev(hw),
 		 "Port %u PHY time synced to PHC: 0x%016llX, 0x%016llX\n",
 		 port, (unsigned long long)phy_time,
 		 (unsigned long long)phc_time);
 
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
-
 	return 0;
-
-err_unlock:
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
-	return err;
 }
 
 /**
@@ -5439,6 +5433,8 @@ static int ice_ptp_tmr_cmd(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd)
 {
 	int err;
 
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
+
 	/* First, prepare the source timer */
 	ice_ptp_src_cmd(hw, cmd);
 
@@ -5476,6 +5472,8 @@ int ice_ptp_init_time(struct ice_hw *hw, u64 time)
 	u8 tmr_idx;
 	int err;
 
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
+
 	tmr_idx = hw->func_caps.ts_func_info.tmr_index_owned;
 
 	/* Source timers */
@@ -5531,6 +5529,8 @@ int ice_ptp_write_incval(struct ice_hw *hw, u64 incval)
 	u8 tmr_idx;
 	int err;
 
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
+
 	tmr_idx = hw->func_caps.ts_func_info.tmr_index_owned;
 
 	/* For E830 we don't need to use shadow registers, its automatic */
@@ -5601,6 +5601,8 @@ int ice_ptp_adj_clock(struct ice_hw *hw, s32 adj)
 	int err = 0;
 	u8 tmr_idx;
 
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
+
 	tmr_idx = hw->func_caps.ts_func_info.tmr_index_owned;
 
 	/* Write the desired clock adjustment into the GLTSYN_SHADJ register.
-- 
2.56.1.663.g77904e546de3

