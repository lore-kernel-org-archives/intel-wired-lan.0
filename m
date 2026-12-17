Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA0D606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tOZr9RMb;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtOL/RmQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B46660F29;
	Thu, 17 Dec 2026 21:21:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bc30umw116wi; Thu, 17 Dec 2026 21:21:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B07360F39
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542460;
	b=QtUAjbxEjRz6qZjNNW1jafHH3OrmVLzU+V38QhMW2bq37Qf7I+9tHOAcwbNmVP7guPaV
	 ZYtbRzMhnCc273DD5WcdX2qzx7GAuBnSQmx3WeHkfd3vhSri7pZCGoOQRZbsaIIoo6/sv
	 oFCotYUxUTA4dfT3EBz1xqPbv4QrErx0TlzjoIjiZwCYzqrwiKmQwSuU1dUiwLVOhZEnO
	 IkU5yX4C8DS2vrl0dK+FcPxKvDY3dceALVevt13YRBRpVpt8y4lT7OmsyQFFIl9P25sSe
	 zU0PKNhilxR6ZwPxWZSulaTRG+BT44r/InImyZxXk93lDAE+ziLWa9abUQQASOs6v8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FyENbCnidzWLBSmSfto2gnjhr/Ldff/IeZufXneRgX4=;
	b=cPkb7phYCxgsP4fG8RMlh7unDvW89KoCHgGzc+tIFn9WzjwXMJVhLs7JvnRifQXmue9R
	 JfoV4a1lc0tc74ee5vpElWkjZVnYv6YWcbJN6VntB94cXeWkbt2rbU3AHlykghv4fNQCm
	 XMEB4XhMhm46CKNYDUfcbUFzHU0RiAt/CXhnTQrFBIuyPDynFOg1RJQvPZhBmKCV35t5j
	 Dqfypw7omU/4VsZgw23m6oLqtsFCn6a3re2XQmryxGVA8qaIHAMzcHTLzMwWwFNihx7Pp
	 sULmt+W1k5Kft0/J8EqGYAiuXT4hXfCm2YBxjtA5c4oY/6voIMJD3DtrS4tyqCSFcOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542460;
	bh=FyENbCnidzWLBSmSfto2gnjhr/Ldff/IeZufXneRgX4=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tOZr9RMbnIeVZC+J1J5xRW5dY2byHyQLOXM9namAdC0BXoJcHsAR2D54CerP0T3Nf
	 4c+hxUNa+Ylbl7HIJgfVzObTn1d0sO6UmE8Dd+8JCoQoe0PH6p5Xf0SPB4P9qQEwlI
	 6oZgI8Oenm6SE4KtSaJPxStVvjnQj2qO9GIGi3HDidZKfawnRVgdEBbeKTNiun6DN7
	 /u9FitW27AfZUil0AqiZOF9+B02F5HXmPsuOX3MF7gypAyEDYqnJOYatjQHufUIbvS
	 WiqYjgGkmw1yT67D71N0jtVO0AiFJDm/v0z+jVxP9oLoIoi7bQrX7z5nkQArxA5x1a
	 iQo4R5ktHFVJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B07360F39;
	Thu, 17 Dec 2026 21:21:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5DD25111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B0DB40286
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SS3nWCW2w__v for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5F2AC4019A
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=BtOL/RmQ
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F2AC4019A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542455; x=1829078455;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=FyENbCnidzWLBSmSfto2gnjhr/Ldff/IeZufXneRgX4=;
 b=BtOL/RmQO0QbWCXIMqc3DBdU5687px7iRCABFs2o1HJ5NPjWFuWRVX4O
 lHQ8PzBkKwfyJACAMP/T0r2R59bKtdFrFhfcNem3QLI8HUcncIvio/tIN
 zptb4Dy1ENF8xcSTIGM+FDFt98pXvVOUv1U1gElKqJZbm47nUgiNEZZA4
 sUP+UVbp/OJCLKuQ1oHwEnjrJvRkZCytVUqh8ieukOnfXEWOAqnBQJSz6
 /mWItB4ZmWMBiC5ln5QYbrwcp1U1S6/EHvKQc+jMFibNceXwvVsPiwHQG
 Cg88VkL2mJqx74nACIB1/cpun3PTnY0UvIG1bN6Aj0fnWgCSDX1/YD0jz g==;
X-CSE-ConnectionGUID: DhofiXraTWOp9LVsDWKSZA==
X-CSE-MsgGUID: 1DSm59XVS6qjEdZelbYL2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690355"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690355"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:52 -0800
X-CSE-ConnectionGUID: eoAWB2dARoaYMk66u7HAZA==
X-CSE-MsgGUID: wCTOWTfASpqfXWVyYaqHiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953555"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:50 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Thu, 17 Dec 2026 13:20:39 -0800
Subject: [PATCH iwl-next v7 7/8] ice: move ice_ptp_periodic_work to before
 ice_ptp_set_caps
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-jk-e825-e830-timecounter-v7-7-b2071436060a@intel.com>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
In-Reply-To: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>, 
 Anthony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Przemyslaw Korba <przemyslaw.korba@intel.com>, 
 Grzegorz Nitka <grzegorz.nitka@intel.com>, 
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
 Maciej Machnikowski <maciej.machnikowski@intel.com>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 vadim.fedorenko@linux.dev, Jacob Keller <jacob.e.keller@intel.com>
X-Mailer: b4 0.17-dev-67df5
X-Developer-Signature: v=1; a=openpgp-sha256; l=10621;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=oF4rMTBF5fFx5qH1313rXXaM3sb5m7iDrQC1gKIP2nQ=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVIO0d/6SdvtRMlbyXu+BhMeuTEim76TapeuLq5xqnV
 b2OvXSpo5SFQYyLQVZMkUXBIWTldeMJYVpvnOVg5rAygQxh4OIUgIl8LmD4X/fz0f5fkvdVzu3P
 PhAb2Bpdt7PId3L5Q+8Xik559QpyrowM2468eeI4Z+tPfhGHfXabJvY1rxPeYbV5Xnnyl/WbDt/
 dxAoA
X-Developer-Key: i=jacob.e.keller@intel.com; a=openpgp;
 fpr=204054A9D73390562AEC431E6A965D3E6F0F28E8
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A following change is going to refactor ice_ptp_periodic_work to use the
.do_aux_work infrastructure. As a first step for diff readability, move the
function and its dependents earlier in the ice_ptp.c file.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 268 +++++++++++++++----------------
 1 file changed, 134 insertions(+), 134 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 3da42039af01..36b3ea1f4fa1 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -2740,6 +2740,140 @@ u64 ice_ptp_get_rx_hwts(const union ice_32b_rx_flex_desc *rx_desc,
 	return ts_ns;
 }
 
+/**
+ * ice_ptp_maybe_trigger_tx_interrupt - Trigger Tx timstamp interrupt
+ * @pf: Board private structure
+ *
+ * The device PHY issues Tx timestamp interrupts to the driver for processing
+ * timestamp data from the PHY. It will not interrupt again until all
+ * current timestamp data is read. In rare circumstances, it is possible that
+ * the driver fails to read all outstanding data.
+ *
+ * To avoid getting permanently stuck, periodically check if the PHY has
+ * outstanding timestamp data. If so, trigger an interrupt from software to
+ * process this data.
+ */
+static void ice_ptp_maybe_trigger_tx_interrupt(struct ice_pf *pf)
+{
+	struct device *dev = ice_pf_to_dev(pf);
+	struct ice_hw *hw = &pf->hw;
+	int ret;
+
+	if (!pf->ptp.port.tx.has_ready_bitmap)
+		return;
+
+	if (!ice_pf_src_tmr_owned(pf))
+		return;
+
+	ret = ice_check_phy_tx_tstamp_ready(hw);
+	if (ret < 0) {
+		dev_dbg(dev, "PTP periodic task unable to read PHY timestamp ready bitmap, err %d\n",
+			ret);
+	} else if (ret) {
+		dev_dbg(dev, "PTP periodic task detected waiting timestamps. Triggering Tx timestamp interrupt now.\n");
+
+		wr32(hw, PFINT_OICR, PFINT_OICR_TSYN_TX_M);
+		ice_flush(hw);
+	}
+}
+
+/**
+ * ice_ptp_tspll_monitor - poll and recover TSPLL lock on E825 owner PFs
+ * @pf: Board private structure
+ *
+ * Called from the PTP periodic worker. On E825 devices that own the source
+ * timer, poll the TSPLL lock status via CGU registers and trigger a restart
+ * if the lock has been lost. The result is cached in @pf->ptp.tspll_locked
+ * so it can be consumed by the DPLL periodic worker via READ_ONCE().
+ *
+ * TSPLL lock is critical for PHC operation and must be monitored regardless
+ * of whether DPLL init succeeded or CONFIG_DPLL is enabled. Placing the
+ * monitor here makes recovery independent of the dpll subsystem.
+ *
+ * AQ read errors are rate-limited and do not stop monitoring. Lock-lost
+ * events are logged every 120 retries (~60 s at normal poll rate) to
+ * surface persistent failures without flooding the log.
+ */
+static void ice_ptp_tspll_monitor(struct ice_pf *pf)
+{
+	bool lock_lost;
+	int err;
+
+	if (pf->hw.mac_type != ICE_MAC_GENERIC_3K_E825 ||
+	    !ice_pf_src_tmr_owned(pf))
+		return;
+
+	/* Serialize the entire monitor tick against TSPLL userspace reconfig
+	 * (ice_dpll_tspll_state_on_dpll_set()). Both paths read HW state and
+	 * write pf->ptp.tspll_locked; without holding pf->dplls.lock across
+	 * the HW read here, a preempted monitor could observe stale HW state
+	 * and then overwrite an accurate cache update from the DPLL callback.
+	 * pf->dplls.lock is initialized in ice_init_dev() before the PTP
+	 * kworker starts and destroyed in ice_deinit_dev() only after
+	 * ice_ptp_release() has drained the kworker, so it is always valid.
+	 */
+	mutex_lock(&pf->dplls.lock);
+	err = ice_tspll_lost_lock_e825c(&pf->hw, &lock_lost);
+	if (err) {
+		mutex_unlock(&pf->dplls.lock);
+		dev_err_ratelimited(ice_pf_to_dev(pf),
+				    "Failed reading TimeSync PLL lock status (err: %d). Retrying.\n",
+				    err);
+		return;
+	}
+
+	if (lock_lost) {
+		WRITE_ONCE(pf->ptp.tspll_locked, false);
+		if (!(pf->ptp.tspll_lock_retries % ICE_TSPLL_LOG_INTERVAL))
+			dev_warn(ice_pf_to_dev(pf),
+				 "TimeSync PLL lock lost. Retrying to acquire lock.\n");
+		err = ice_tspll_restart_e825c(&pf->hw);
+		if (err)
+			dev_err_ratelimited(ice_pf_to_dev(pf),
+					    "Failed to restart TimeSync PLL (err: %d).\n",
+					    err);
+		pf->ptp.tspll_lock_retries++;
+	} else {
+		if (pf->ptp.tspll_lock_retries) {
+			const char *src_str = "unknown";
+			enum ice_clk_src clk_src;
+
+			if (!ice_tspll_get_clk_src(&pf->hw, &clk_src))
+				src_str = ice_tspll_clk_src_str(clk_src);
+			dev_info(ice_pf_to_dev(pf),
+				 "TimeSync PLL lock acquired with %s clock source after %u retries.\n",
+				 src_str, pf->ptp.tspll_lock_retries);
+		}
+		WRITE_ONCE(pf->ptp.tspll_locked, true);
+		pf->ptp.tspll_lock_retries = 0;
+	}
+	mutex_unlock(&pf->dplls.lock);
+}
+
+static void ice_ptp_periodic_work(struct kthread_work *work)
+{
+	struct ice_ptp *ptp = container_of(work, struct ice_ptp, work.work);
+	struct ice_pf *pf = container_of(ptp, struct ice_pf, ptp);
+	struct ice_hw *hw = &pf->hw;
+
+	if (pf->ptp.state != ICE_PTP_READY)
+		return;
+
+	ice_ptp_tspll_monitor(pf);
+
+	if (ice_pf_src_tmr_owned(pf)) {
+		mutex_lock(ice_hw_to_ptp_lock(hw));
+		ice_ptp_update_cached_phctime(pf);
+		mutex_unlock(ice_hw_to_ptp_lock(hw));
+	}
+
+	ice_ptp_maybe_trigger_tx_interrupt(pf);
+
+	/* Run twice a second */
+	kthread_queue_delayed_work(ptp->kworker, &ptp->work,
+				   msecs_to_jiffies(500));
+}
+
 /**
  * ice_ptp_setup_pin_cfg - setup PTP pin_config structure
  * @pf: Board private structure
@@ -3238,140 +3372,6 @@ irqreturn_t ice_ptp_ts_irq(struct ice_pf *pf)
 	}
 }
 
-/**
- * ice_ptp_maybe_trigger_tx_interrupt - Trigger Tx timstamp interrupt
- * @pf: Board private structure
- *
- * The device PHY issues Tx timestamp interrupts to the driver for processing
- * timestamp data from the PHY. It will not interrupt again until all
- * current timestamp data is read. In rare circumstances, it is possible that
- * the driver fails to read all outstanding data.
- *
- * To avoid getting permanently stuck, periodically check if the PHY has
- * outstanding timestamp data. If so, trigger an interrupt from software to
- * process this data.
- */
-static void ice_ptp_maybe_trigger_tx_interrupt(struct ice_pf *pf)
-{
-	struct device *dev = ice_pf_to_dev(pf);
-	struct ice_hw *hw = &pf->hw;
-	int ret;
-
-	if (!pf->ptp.port.tx.has_ready_bitmap)
-		return;
-
-	if (!ice_pf_src_tmr_owned(pf))
-		return;
-
-	ret = ice_check_phy_tx_tstamp_ready(hw);
-	if (ret < 0) {
-		dev_dbg(dev, "PTP periodic task unable to read PHY timestamp ready bitmap, err %d\n",
-			ret);
-	} else if (ret) {
-		dev_dbg(dev, "PTP periodic task detected waiting timestamps. Triggering Tx timestamp interrupt now.\n");
-
-		wr32(hw, PFINT_OICR, PFINT_OICR_TSYN_TX_M);
-		ice_flush(hw);
-	}
-}
-
-/**
- * ice_ptp_tspll_monitor - poll and recover TSPLL lock on E825 owner PFs
- * @pf: Board private structure
- *
- * Called from the PTP periodic worker. On E825 devices that own the source
- * timer, poll the TSPLL lock status via CGU registers and trigger a restart
- * if the lock has been lost. The result is cached in @pf->ptp.tspll_locked
- * so it can be consumed by the DPLL periodic worker via READ_ONCE().
- *
- * TSPLL lock is critical for PHC operation and must be monitored regardless
- * of whether DPLL init succeeded or CONFIG_DPLL is enabled. Placing the
- * monitor here makes recovery independent of the dpll subsystem.
- *
- * AQ read errors are rate-limited and do not stop monitoring. Lock-lost
- * events are logged every 120 retries (~60 s at normal poll rate) to
- * surface persistent failures without flooding the log.
- */
-static void ice_ptp_tspll_monitor(struct ice_pf *pf)
-{
-	bool lock_lost;
-	int err;
-
-	if (pf->hw.mac_type != ICE_MAC_GENERIC_3K_E825 ||
-	    !ice_pf_src_tmr_owned(pf))
-		return;
-
-	/* Serialize the entire monitor tick against TSPLL userspace reconfig
-	 * (ice_dpll_tspll_state_on_dpll_set()). Both paths read HW state and
-	 * write pf->ptp.tspll_locked; without holding pf->dplls.lock across
-	 * the HW read here, a preempted monitor could observe stale HW state
-	 * and then overwrite an accurate cache update from the DPLL callback.
-	 * pf->dplls.lock is initialized in ice_init_dev() before the PTP
-	 * kworker starts and destroyed in ice_deinit_dev() only after
-	 * ice_ptp_release() has drained the kworker, so it is always valid.
-	 */
-	mutex_lock(&pf->dplls.lock);
-	err = ice_tspll_lost_lock_e825c(&pf->hw, &lock_lost);
-	if (err) {
-		mutex_unlock(&pf->dplls.lock);
-		dev_err_ratelimited(ice_pf_to_dev(pf),
-				    "Failed reading TimeSync PLL lock status (err: %d). Retrying.\n",
-				    err);
-		return;
-	}
-
-	if (lock_lost) {
-		WRITE_ONCE(pf->ptp.tspll_locked, false);
-		if (!(pf->ptp.tspll_lock_retries % ICE_TSPLL_LOG_INTERVAL))
-			dev_warn(ice_pf_to_dev(pf),
-				 "TimeSync PLL lock lost. Retrying to acquire lock.\n");
-		err = ice_tspll_restart_e825c(&pf->hw);
-		if (err)
-			dev_err_ratelimited(ice_pf_to_dev(pf),
-					    "Failed to restart TimeSync PLL (err: %d).\n",
-					    err);
-		pf->ptp.tspll_lock_retries++;
-	} else {
-		if (pf->ptp.tspll_lock_retries) {
-			const char *src_str = "unknown";
-			enum ice_clk_src clk_src;
-
-			if (!ice_tspll_get_clk_src(&pf->hw, &clk_src))
-				src_str = ice_tspll_clk_src_str(clk_src);
-			dev_info(ice_pf_to_dev(pf),
-				 "TimeSync PLL lock acquired with %s clock source after %u retries.\n",
-				 src_str, pf->ptp.tspll_lock_retries);
-		}
-		WRITE_ONCE(pf->ptp.tspll_locked, true);
-		pf->ptp.tspll_lock_retries = 0;
-	}
-	mutex_unlock(&pf->dplls.lock);
-}
-
-static void ice_ptp_periodic_work(struct kthread_work *work)
-{
-	struct ice_ptp *ptp = container_of(work, struct ice_ptp, work.work);
-	struct ice_pf *pf = container_of(ptp, struct ice_pf, ptp);
-	struct ice_hw *hw = &pf->hw;
-
-	if (pf->ptp.state != ICE_PTP_READY)
-		return;
-
-	ice_ptp_tspll_monitor(pf);
-
-	if (ice_pf_src_tmr_owned(pf)) {
-		mutex_lock(ice_hw_to_ptp_lock(hw));
-		ice_ptp_update_cached_phctime(pf);
-		mutex_unlock(ice_hw_to_ptp_lock(hw));
-	}
-
-	ice_ptp_maybe_trigger_tx_interrupt(pf);
-
-	/* Run twice a second */
-	kthread_queue_delayed_work(ptp->kworker, &ptp->work,
-				   msecs_to_jiffies(500));
-}
-
 /**
  * ice_ptp_queue_work - Queue PTP periodic work for a PF
  * @pf: Board private structure

-- 
2.56.1.663.g77904e546de3

