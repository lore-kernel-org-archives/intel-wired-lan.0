Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23951606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bJ41uWKC;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+TX4Rdt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F3304606E9;
	Tue,  1 Dec 2026 23:58:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IM3ksL8eJBh7; Tue,  1 Dec 2026 23:58:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D3878607BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169507;
	b=ASuZEHmhoOR6dYxerF552zCABQFYOfbFDy5SsGCHx11if1xrXyoJmTIeBCLf/7HYZPa3
	 InSZ1HPakBv+ARA6bQWh2XEcCFCgyenZv0tuq7AJoGle+y+z/PpS4RRh8ik3Dn2a0ku0D
	 p+els52nIGLGk7+Bt7x9WOOM9iPqQNG5oXQMcnYWq9HYxKNMh250wi8DlV4YIbGgpLtxk
	 CgTX1z5/FS/rGThfy/Oel0rVzQpcqpgntaerE73RgPbzVnW+l3V5gM16/Gfbbam1C2ETf
	 Irr9OGDEwB18zWjZ4DR/wz+HdHXOjrWO2fqc2lsc912AS07sV5Wyh/psmKOBPDg6xTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=558lnH61co1wjReJtZIsphW8Y4LiZpDvfXbux+Ggp8o=;
	b=oK05xDdBuBicw1p5fQD9+Ax53ZDdvq9EN/fU5sl880HOZKCpntGm9V9qxdohD6ZWglE5
	 956WQduBA3UlnRaJt6VpwNeoW6ugfhDCvznO0KbudMbgCFJhh2p+GF6QjlCi/JMjYeaz+
	 Q1Q/AmCne2Wh2g7aIxP4ngrE5eQuFQj38uvsRvF3ZcPNS3gcCZlANlgg28sHz73bm06t9
	 0wlRiFCyYCE0VMSanTEJljekL/IF06569enETFenqyf2Vn44XZKwVoj5Ugjna8MOfaLJs
	 1iDcKuVYb3TLVedAQBJpVWxRRIAXX+uEkvXJ96/Os7lamjoUHY/XxvHHk1FSJEZxjNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169507;
	bh=558lnH61co1wjReJtZIsphW8Y4LiZpDvfXbux+Ggp8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bJ41uWKCnNKUG2DBkSdhucAwLz6HMuC+ngsCXqYxK48ah81pcNnFFT+bcdA9AMjaX
	 lP3dpHTh9ZyKbVhR5xP8BD/Lvqcin4FpnOJ9m4GGHrtJSQHLoI7P0XrfvwdJkHrxjQ
	 ybeKWnYvIjX2MqbGEzTPH23F56DmyKoeKZVzm+1iLOVpuFYtmHYpvA+cBfEvju4Yp9
	 53kjAaK5FB4RduvJ/FNy/R1p95z5U2IlrjZf2mT1bvSwW69qDmKOXcfg8tlyRncSxW
	 sep8p+eq3wNOtsdhdxY1Tfcnx/F5lTc6+sQ80FiY+5yY1E2ji//qhOVAZl1/evMimG
	 ZBZehwG486G2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3878607BE;
	Tue,  1 Dec 2026 23:58:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 161DA325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0805481E54
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zE1IkJ6zhpJh for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8680F80F38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=I+TX4Rdt
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8680F80F38
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169505; x=1827705505;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=558lnH61co1wjReJtZIsphW8Y4LiZpDvfXbux+Ggp8o=;
 b=I+TX4RdtBprj2L1k6pYDuneddaxtcnDrUclBOSWCHEp3n9kLXXHy1G/W
 jOy8FnfgUiPrhxMmQU/svJAedkk2O9gO569s2mKF6ECKhFpijDYADesjj
 +Dp0UqFTURVIs5stXParpCsER0v2YixbisYrpFDA1q+8AReMHqoAxLIHf
 og/xZ0c/fKLT3DJaCOOw45/UEpnLPgO8ZDlaKVbACeWF+tqkh5lk0K7pG
 lVtpDAWuhdEHOdrD+AlG9uywPlIosFeP5Olsg+EZTSoP5WVljTVK4yXp2
 IYdeErnwYQz3J2G677WV9HIKzTDWhzBqvLXaYzKRyxN3x6F87WiI13l0w g==;
X-CSE-ConnectionGUID: 3RCwA4zUSB20JPV/yxfhjw==
X-CSE-MsgGUID: 85esDlMhT5OcPAlNL5ksAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068564"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068564"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: BD9cTxmJQrap9wHXKIdJTg==
X-CSE-MsgGUID: 7hbcJkbbR4uJBR2lKLuwuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540897"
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
Subject: [PATCH iwl-next 1/7] ice: PTP: replace PFTSYN_SEM HW semaphore with
 mutex
Date: Tue,  1 Dec 2026 15:57:47 -0800
Message-ID: <20261201235753.553929-2-jacob.e.keller@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ice hardware has the PFTSYN_SEM register which implements a very
rudimentary semaphore. It was originally intended to allow separate PFs to
serialize access to the PTP hardware clock registers, for example to issue
timer commands. According to the hardware datasheet, the register does
nothing other than provide the semaphore semantics. It does not serialize
anything else in hardware, and firmware neither acquires nor checks that
its held before performing any operations.

The original driver implementation relied on the semaphore to allow
multiple PFs to coordinate access to the timer interface. In practice only
the "clock owner" should be performing control logic over the main hardware
timer. However, each PF is also responsible for reconfiguring its PHY when
link state changes, which requires timer command usage.

The hardware semaphore is problematic for a couple of reasons. It is
acquired by reading the PFTSYN_SEM register in a retry loop with a timeout
and sleeps between reading. This loop is not a proper lock, and thus
bypasses lockdep checks. Acquiring the lock can fail due to the timeout.

In the modern ice driver, the PFs share state through the ice adapter.
Additionally, some devices like E825 have a dual-NAC design where some PFs
on the secondary NAC must coordinate through the primary NAC semaphore
which already uses the ice_adapter to obtain the "ctrl_pf" to find the
"ctrl_hw" pointer. Thus, state is already shared via the ice_adapter.

Careful reviewers may question whether this breaks complex setups like
direct assigning one PF to another a VM, or loading some other driver on
one PF. These setups are already not supported by the Linux driver, as we
depend on the ice_adapter software structure for multiple other
synchronization and data sharing mechanisms.

Because of this, the hardware register provides the driver no real benefit
over a proper lock. Replace it with a simple mutex. To keep access short,
introduce the ice_hw_to_ptp_lock() macro to obtain a pointer to the lock
from the ice_hw structure. Remove the ice_ptp_lock() and ice_ptp_unlock()
and directly use mutex_lock/mutex_unlock to make it obvious this is a
software mutex.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice.h         |  5 ++
 drivers/net/ethernet/intel/ice/ice_adapter.h |  3 +
 drivers/net/ethernet/intel/ice/ice_ptp.h     |  1 -
 drivers/net/ethernet/intel/ice/ice_ptp_hw.h  |  4 -
 drivers/net/ethernet/intel/ice/ice_adapter.c |  2 +
 drivers/net/ethernet/intel/ice/ice_ptp.c     | 36 +++------
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c  | 81 ++------------------
 7 files changed, 29 insertions(+), 103 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c0..bc11187ac0fe 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -1173,4 +1173,9 @@ static inline struct ice_pf *ice_get_ctrl_pf(struct ice_pf *pf)
 {
 	return !pf->adapter ? NULL : pf->adapter->ctrl_pf;
 }
+
+/* Shorthand to access the adapter->ptp_lock from the HW pointer */
+#define ice_hw_to_ptp_lock(_hw)						\
+	(&(container_of((_hw), struct ice_pf, hw)->adapter->ptp_lock))
+
 #endif /* _ICE_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index 698a5b9af82f..2b0ecd2f772f 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -44,6 +44,7 @@ struct ice_port_list {
  *               Index 0 = PHY0, index 1 = PHY1. Used on E825C devices.
  * @cgu_synce_lock: Mutex serializing changes of the CGU registers R10 and R11,
  *                  which all PFs reach. Used on E825C devices.
+ * @ptp_lock: Protect access to the PTP hardware Clock.
  * @ctrl_pf: Control PF of the adapter
  * @ports: Ports list
  */
@@ -59,6 +60,8 @@ struct ice_adapter {
 	/* Serialize changes of the SyncE CGU registers (E825C only) */
 	struct mutex cgu_synce_lock;
 
+	/* Protects access to the PTP Hardware Clock */
+	struct mutex ptp_lock;
 	struct ice_pf *ctrl_pf;
 	struct ice_port_list ports;
 };
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.h b/drivers/net/ethernet/intel/ice/ice_ptp.h
index c5acfb86efb0..ade3ead2c494 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.h
@@ -302,7 +302,6 @@ struct ice_ptp {
 #define ptp_info_to_pf(i) \
 	container_of(__ptp_info_to_ptp((i)), struct ice_pf, ptp)
 
-#define PFTSYN_SEM_BYTES		4
 #define PTP_SHARED_CLK_IDX_VALID	BIT(31)
 #define TS_CMD_MASK			0xF
 #define SYNC_EXEC_CMD			0x3
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.h b/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
index 17000df77ce9..ba71bb4a3ab8 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
@@ -293,8 +293,6 @@ extern const struct ice_vernier_info_e82x e822_vernier[NUM_ICE_PTP_LNK_SPD];
 
 /* Device agnostic functions */
 u8 ice_get_ptp_src_clock_index(struct ice_hw *hw);
-bool ice_ptp_lock(struct ice_hw *hw);
-void ice_ptp_unlock(struct ice_hw *hw);
 void ice_ptp_src_cmd(struct ice_hw *hw, enum ice_ptp_tmr_cmd cmd);
 int ice_ptp_init_time(struct ice_hw *hw, u64 time);
 int ice_ptp_write_incval(struct ice_hw *hw, u64 incval);
@@ -413,8 +411,6 @@ static inline u64 ice_get_base_incval(struct ice_hw *hw)
 	}
 }
 
-#define PFTSYN_SEM_BYTES	4
-
 #define ICE_PTP_CLOCK_INDEX_0	0x00
 #define ICE_PTP_CLOCK_INDEX_1	0x01
 
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index 8cb61f145d27..8814d2c25683 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -52,6 +52,7 @@ static int ice_adapter_init(void *priv, void *init_param)
 
 	spin_lock_init(&adapter->ports.lock);
 	INIT_LIST_HEAD(&adapter->ports.list);
+	mutex_init(&adapter->ptp_lock);
 
 	return init_srcu_struct(&adapter->ports.srcu);
 }
@@ -64,6 +65,7 @@ static void ice_adapter_fini(void *priv)
 	for (int i = 0; i < ARRAY_SIZE(adapter->cpi_phy_lock); i++)
 		mutex_destroy(&adapter->cpi_phy_lock[i]);
 	mutex_destroy(&adapter->cgu_synce_lock);
+	mutex_destroy(&adapter->ptp_lock);
 
 	cleanup_srcu_struct(&adapter->ports.srcu);
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index b904853c4289..f2d752658546 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -2002,16 +2002,13 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 			dev_warn(ice_pf_to_dev(pf), "Failed to mark timestamps as invalid before settime\n");
 	}
 
-	if (!ice_ptp_lock(hw)) {
-		err = -EBUSY;
-		goto exit;
-	}
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	/* Disable periodic outputs */
 	ice_ptp_disable_all_perout(pf);
 
 	err = ice_ptp_write_init(pf, &ts64);
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	if (!err)
 		ice_ptp_reset_cached_phctime(pf);
@@ -2022,7 +2019,7 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	/* Recalibrate and re-enable timestamp blocks for E822/E823 */
 	if (hw->mac_type == ICE_MAC_GENERIC)
 		ice_ptp_restart_all_phy(pf);
-exit:
+
 	if (err) {
 		dev_err(ice_pf_to_dev(pf), "PTP failed to set time %d\n", err);
 		return err;
@@ -2073,10 +2070,7 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 		return ice_ptp_adjtime_nonatomic(info, delta);
 	}
 
-	if (!ice_ptp_lock(hw)) {
-		dev_err(dev, "PTP failed to acquire semaphore in adjtime\n");
-		return -EBUSY;
-	}
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	/* Disable periodic outputs */
 	ice_ptp_disable_all_perout(pf);
@@ -2086,7 +2080,7 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	if (err) {
 		dev_err(dev, "PTP failed to adjust time, err %d\n", err);
@@ -3160,11 +3154,7 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	WRITE_ONCE(ptp->tspll_locked, true);
 	ptp->tspll_lock_retries = 0;
 
-	/* Acquire the global hardware lock */
-	if (!ice_ptp_lock(hw)) {
-		err = -EBUSY;
-		return err;
-	}
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	/* Write the increment time value to PHY and LAN */
 	err = ice_ptp_write_incval(hw, ice_base_incval(pf));
@@ -3186,7 +3176,7 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 		goto err_unlock;
 
 	/* Release the global hardware lock */
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	/* Flush software tracking of any outstanding timestamps since we're
 	 * about to flush the PHY timestamp block.
@@ -3207,7 +3197,7 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	return 0;
 
 err_unlock:
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 	return err;
 }
 
@@ -3362,11 +3352,7 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 		return err;
 	}
 
-	/* Acquire the global hardware lock */
-	if (!ice_ptp_lock(hw)) {
-		err = -EBUSY;
-		goto err_exit;
-	}
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	/* Write the increment time value to PHY and LAN */
 	err = ice_ptp_write_incval(hw, ice_base_incval(pf));
@@ -3380,7 +3366,7 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 		goto err_unlock;
 
 	/* Release the global hardware lock */
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	/* Configure PHY interrupt settings */
 	err = ice_ptp_cfg_phy_interrupt(pf, true, 1);
@@ -3399,7 +3385,7 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 	return err;
 
 err_unlock:
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 	return err;
 }
 
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
index 2a0e5c52f20b..1d56b332c666 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
@@ -2150,10 +2150,7 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 	if (err)
 		return err;
 
-	if (!ice_ptp_lock(hw)) {
-		dev_err(ice_hw_to_dev(hw), "Failed to acquire PTP semaphore\n");
-		return -EBUSY;
-	}
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	ice_ptp_src_cmd(hw, ICE_PTP_NOP);
 
@@ -2192,7 +2189,7 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 	if (err)
 		goto err_ptp_unlock;
 
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	err = ice_write_ptp_reg_eth56g(hw, port, PHY_REG_TX_OFFSET_READY, 1);
 	if (err)
@@ -2207,7 +2204,7 @@ int ice_start_phy_timer_eth56g(struct ice_hw *hw, u8 port)
 	return 0;
 
 err_ptp_unlock:
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 	return err;
 }
 
@@ -4177,10 +4174,7 @@ static int ice_sync_phy_timer_e82x(struct ice_hw *hw, u8 port)
 	u64 phc_time, phy_time, difference;
 	int err;
 
-	if (!ice_ptp_lock(hw)) {
-		ice_debug(hw, ICE_DBG_PTP, "Failed to acquire PTP semaphore\n");
-		return -EBUSY;
-	}
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	err = ice_read_phy_and_phc_time_e82x(hw, port, &phy_time, &phc_time);
 	if (err)
@@ -4222,12 +4216,12 @@ static int ice_sync_phy_timer_e82x(struct ice_hw *hw, u8 port)
 		 port, (unsigned long long)phy_time,
 		 (unsigned long long)phc_time);
 
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	return 0;
 
 err_unlock:
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 	return err;
 }
 
@@ -5298,64 +5292,6 @@ static void ice_ptp_init_phy_e830(struct ice_ptp_hw *ptp)
  * possibly calling a device specific implementation where necessary.
  */
 
-/**
- * ice_ptp_lock - Acquire PTP global semaphore register lock
- * @hw: pointer to the HW struct
- *
- * Acquire the global PTP hardware semaphore lock. Returns true if the lock
- * was acquired, false otherwise.
- *
- * The PFTSYN_SEM register sets the busy bit on read, returning the previous
- * value. If software sees the busy bit cleared, this means that this function
- * acquired the lock (and the busy bit is now set). If software sees the busy
- * bit set, it means that another function acquired the lock.
- *
- * Software must clear the busy bit with a write to release the lock for other
- * functions when done.
- */
-bool ice_ptp_lock(struct ice_hw *hw)
-{
-	struct ice_pf *pf = container_of(hw, struct ice_pf, hw);
-	u32 hw_lock;
-	int i;
-
-	if (!ice_is_primary(hw))
-		hw = ice_get_primary_hw(pf);
-
-#define MAX_TRIES 15
-
-	for (i = 0; i < MAX_TRIES; i++) {
-		hw_lock = rd32(hw, PFTSYN_SEM + (PFTSYN_SEM_BYTES * hw->pf_id));
-		hw_lock = hw_lock & PFTSYN_SEM_BUSY_M;
-		if (hw_lock) {
-			/* Somebody is holding the lock */
-			usleep_range(5000, 6000);
-			continue;
-		}
-
-		break;
-	}
-
-	return !hw_lock;
-}
-
-/**
- * ice_ptp_unlock - Release PTP global semaphore register lock
- * @hw: pointer to the HW struct
- *
- * Release the global PTP hardware semaphore lock. This is done by writing to
- * the PFTSYN_SEM register.
- */
-void ice_ptp_unlock(struct ice_hw *hw)
-{
-	struct ice_pf *pf = container_of(hw, struct ice_pf, hw);
-
-	if (!ice_is_primary(hw))
-		hw = ice_get_primary_hw(pf);
-
-	wr32(hw, PFTSYN_SEM + (PFTSYN_SEM_BYTES * hw->pf_id), 0);
-}
-
 /**
  * ice_ptp_init_hw - Initialize hw based on device type
  * @hw: pointer to the HW structure
@@ -5638,12 +5574,11 @@ int ice_ptp_write_incval_locked(struct ice_hw *hw, u64 incval)
 {
 	int err;
 
-	if (!ice_ptp_lock(hw))
-		return -EBUSY;
+	mutex_lock(ice_hw_to_ptp_lock(hw));
 
 	err = ice_ptp_write_incval(hw, incval);
 
-	ice_ptp_unlock(hw);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	return err;
 }
-- 
2.56.1.663.g77904e546de3

