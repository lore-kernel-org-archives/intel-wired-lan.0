Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8202606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ldg9Niy2;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwCHrpXC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B2DFE82225;
	Thu, 17 Dec 2026 21:21:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z_kbdD1H0WZZ; Thu, 17 Dec 2026 21:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B4EEB82229
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542459;
	b=Q4awBMjkt8DhWNe5UTdjFcLwwieEsew4jP58O7wcoN8KvbQsM147Swp/HrFDlI0zjYd+
	 J6BO8feD2BEvPAREF40r+WJK6Lvs2eFUDS+g0TsMKZ2BnM1isDmoUI1Qr92wtp8SllbUc
	 QB1fdatdBlmxKonQ9ZyedQr1I3n0YuMO9fiZiuFAQqpq66bnrxP78G6Ejf68HSv+/SgMa
	 e9W6yfqn87dmqyhJvZZUJEWAMDcC4K+toHC/STrDnCLk2nQhiMmNuasb6/oW1UAaFWcB/
	 /vKzn0paZD4M6VeleJCC9pKrN8lz/4TIVs8ahFyvYKu8H8WK495ub+iA6NJ3uDOWXUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542459;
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
	bh=6/+bVENckGZHGOvntyyY3ocTV3fw4Wge1BzeckBQRAM=;
	b=dy7bicb5i4l3lQKuCufjS5/XDS0z8UKefLB7zAlX9zfl7hrmgcmtMkd3ZJ+qQICn5Lp7
	 bCduZtyTyiva5HU6eAx6UDY36cyr8FWVQXEZHq8pa68SkDBFXTHVlWOnFI+8zYbQT7VO4
	 d+zTs4dlRBsaTrIXXYwNULDOQwfnJzs1XcIFxZ+1TrZ0I0UBhItkrGVBtSbUAV7RnNfAJ
	 ReyYZFva9iaEGf1wfW2R5/7HpxkUyzf2MZH9A7rdQP0wfsyvCHZyHIKXsBI9tDSTix9X0
	 n6oefJxvL3lE3ncri5Qxb2HuWNumlqJIsihSSOoefngGvvguzGUEdb7IoM/4rIuNgHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwCHrpXC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542459;
	bh=6/+bVENckGZHGOvntyyY3ocTV3fw4Wge1BzeckBQRAM=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ldg9Niy2Ve+B5uJJ1JEMr+X/hYTDeb3vMTh8aVlv5vF2QC6XFltdzlck8OioSiZxf
	 aWdqu/43u5ymm7rTV25+cdFcTk4GF3LuTGmOzP159HOPfxuzM98CNqJz5NzHN1PyEj
	 iysM4c7bHl7dq3SUuE5/HeSK6rWIy1TALQkICBqOSwF6Qh1YL4il33X8P5AhJM+iei
	 DbtuMG2owufvXqQnwLG+C+c3t/ygFBTG0uK9kfCNXbUzz9lXMJCPMcobgqyA8pd5Gh
	 r+5d5OM4LTeKlrq+zmk+lcT5mYstsbqhQ+7jOtyqAVAHF2Xbj5kTX8r6ImqggCrkv6
	 YV50/W9RpJmNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4EEB82229;
	Thu, 17 Dec 2026 21:20:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 41AB5111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 336E8821AD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wr2TVO20rMqp for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 261CD82223
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=SwCHrpXC
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 261CD82223
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542455; x=1829078455;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=6/+bVENckGZHGOvntyyY3ocTV3fw4Wge1BzeckBQRAM=;
 b=SwCHrpXCd3JAqE1rhWUJDYSiSXCTht3T//JBGL/Lann6YuNhMsO5ne08
 jT+aok4CSYv+cwyZqGjYQj2S4wMGhFc6in2T0fiQvtkCgICohd7D5fQvD
 Fsd0477Fxjd3xsyMBu8YnM2eGGcbpDLjj0cH9/052wQ7Tm8TUYVUzcGet
 kYYzQLzdOCeN7VAjH+KupSc4SjpHbZoFpFztFrrrWo2SFWGK/sWfH2sn7
 KbrD3JZ1B/KKv10M6bUX5MCONSz8yOFfISprxjqA046qr15by1IO0IWDb
 K+sv9Do7VVSokMNkWTomxJWEGqSF87s4AhYtbSYAFKWlWfCQl2m4S/Ozj w==;
X-CSE-ConnectionGUID: /YtTHRE5SVaOqpc/BzwkAA==
X-CSE-MsgGUID: giv1r5FySuahcVRU3RRdgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690357"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690357"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:52 -0800
X-CSE-ConnectionGUID: TPrnVXhBQX+MLstcONoGeQ==
X-CSE-MsgGUID: XPfZyXp2RHqmRKNrG97RzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953557"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:51 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Thu, 17 Dec 2026 13:20:40 -0800
Subject: [PATCH iwl-next v7 8/8] ice: convert ice_ptp_periodic_work to
 .do_aux_work
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-jk-e825-e830-timecounter-v7-8-b2071436060a@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12899;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=UAZOx2C+K46ZtOQ9PRF6ookAYgZgCY9br4bcKs1ZrGA=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVIO3jcQxLDwo3bjn1wfhUVseGO2/ke0o+XjnF6dXp+
 XrHHrZZHaUsDGJcDLJiiiwKDiErrxtPCNN64ywHM4eVCWQIAxenAEzkwQSG/w5nndx0hZ49f78t
 8URasvdf5sZ5jjERhrFill/n5ITF32dk2Fna1SL4wcxaOv3XA6P8Nx+CZZ9rbw19/23FQlW59Sc
 38QIA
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ice driver creates a kworker thread for each PF, used to operate the
periodic work required for updating the cached PHC time, among other tasks.
The PTP subsystem also creates a kworker thread and manages it as part of
the PTP clock device.

Historically, the ice driver created its own thread for two reasons. First,
it needed to perform tasks on each PF, but the PTP auxiliary thread was
per-clock and the clock was shared among multiple functions. Second, the
driver had other tasks besides the periodic work operate out of the thread
including the E822 offset validation task and the Tx timestamp thread.

Since then, the ice driver has migrated to using the miscellaneous thread
function for Tx timestamps, and the periodic work now only performs tasks
on behalf of the clock owner. The driver now allocates a thread that is
unused other than to wake a CPU every 500 milliseconds per port.

Convert the ice_ptp_periodic_work to use the .do_aux_work infrastructure,
dropping the extra unnecessary thread created per port. This way we do not
create many useless threads.

Since the ice_ptp_update_cached_phctime() function no longer accesses the
VSIs, reschedule the PTP periodic work at the end of ice_ptp_rebuild()
instead of delaying until VSI reconfiguration. Remove the
ice_ptp_queue_work() function.

Suggested-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_dpll.h |   2 +
 drivers/net/ethernet/intel/ice/ice_gnss.h |   2 +
 drivers/net/ethernet/intel/ice/ice_ptp.h  |  10 ---
 drivers/net/ethernet/intel/ice/ice_main.c |   2 -
 drivers/net/ethernet/intel/ice/ice_ptp.c  | 110 +++++++-----------------------
 5 files changed, 30 insertions(+), 96 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.h b/drivers/net/ethernet/intel/ice/ice_dpll.h
index c65418ef68d3..66e1ad6fae62 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.h
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.h
@@ -4,6 +4,8 @@
 #ifndef _ICE_DPLL_H_
 #define _ICE_DPLL_H_
 
+#include <linux/kthread.h>
+
 #include "ice.h"
 
 #define ICE_DPLL_PIN_LABEL_LEN		16
diff --git a/drivers/net/ethernet/intel/ice/ice_gnss.h b/drivers/net/ethernet/intel/ice/ice_gnss.h
index 15daf603ed7b..0bb889257aa6 100644
--- a/drivers/net/ethernet/intel/ice/ice_gnss.h
+++ b/drivers/net/ethernet/intel/ice/ice_gnss.h
@@ -4,6 +4,8 @@
 #ifndef _ICE_GNSS_H_
 #define _ICE_GNSS_H_
 
+#include <linux/kthread.h>
+
 #define ICE_E810T_GNSS_I2C_BUS		0x2
 #define ICE_GNSS_POLL_DATA_DELAY_TIME	(HZ / 50) /* poll every 20 ms */
 #define ICE_GNSS_TIMER_DELAY_TIME	(HZ / 10) /* 0.1 second per message */
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.h b/drivers/net/ethernet/intel/ice/ice_ptp.h
index 871dcff7939a..ae9687eceb40 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.h
@@ -7,7 +7,6 @@
 #include <linux/ptp_clock_kernel.h>
 #include <linux/rculist.h>
 #include <linux/kref.h>
-#include <linux/kthread.h>
 #include <linux/workqueue.h>
 
 #include "ice_ptp_hw.h"
@@ -234,8 +233,6 @@ struct ice_ptp_pin_desc {
  * @state: current state of PTP state machine
  * @tx_interrupt_mode: the TX interrupt mode for the PTP clock
  * @port: data for the PHY port initialization procedure
- * @work: delayed work function for periodic tasks
- * @kworker: kwork thread for handling periodic work
  * @ext_ts_irq: the external timestamp IRQ in use
  * @pin_desc: structure defining pins
  * @ice_pin_desc: internal structure describing pin relations
@@ -266,8 +263,6 @@ struct ice_ptp {
 	enum ice_ptp_state state;
 	enum ice_ptp_tx_interrupt tx_interrupt_mode;
 	struct ice_ptp_port port;
-	struct kthread_delayed_work work;
-	struct kthread_worker *kworker;
 	u8 ext_ts_irq;
 	struct ptp_pin_desc pin_desc[ICE_N_PINS_MAX];
 	const struct ice_ptp_pin_desc *ice_pin_desc;
@@ -337,7 +332,6 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf,
 void ice_ptp_init(struct ice_pf *pf);
 void ice_ptp_release(struct ice_pf *pf);
 void ice_ptp_link_change(struct ice_pf *pf, bool linkup);
-void ice_ptp_queue_work(struct ice_pf *pf);
 #else /* IS_ENABLED(CONFIG_PTP_1588_CLOCK) */
 
 static inline int ice_ptp_hwtstamp_get(struct net_device *netdev,
@@ -422,10 +416,6 @@ static inline void ice_ptp_link_change(struct ice_pf *pf, bool linkup)
 {
 }
 
-static inline void ice_ptp_queue_work(struct ice_pf *pf)
-{
-}
-
 static inline int ice_ptp_clock_index(struct ice_pf *pf)
 {
 	return -1;
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 6def9f277774..65ee9c449a3c 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7844,8 +7844,6 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 	/* Restore timestamp mode settings after VSI rebuild */
 	ice_ptp_restore_timestamp_mode(pf);
 
-	/* Start PTP periodic work after VSI is fully rebuilt */
-	ice_ptp_queue_work(pf);
 	return;
 
 err_vsi_rebuild:
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 36b3ea1f4fa1..2277237f09f7 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -2762,9 +2762,6 @@ static void ice_ptp_maybe_trigger_tx_interrupt(struct ice_pf *pf)
 	if (!pf->ptp.port.tx.has_ready_bitmap)
 		return;
 
-	if (!ice_pf_src_tmr_owned(pf))
-		return;
-
 	ret = ice_check_phy_tx_tstamp_ready(hw);
 	if (ret < 0) {
 		dev_dbg(dev, "PTP periodic task unable to read PHY timestamp ready bitmap, err %d\n",
@@ -2799,8 +2796,7 @@ static void ice_ptp_tspll_monitor(struct ice_pf *pf)
 	bool lock_lost;
 	int err;
 
-	if (pf->hw.mac_type != ICE_MAC_GENERIC_3K_E825 ||
-	    !ice_pf_src_tmr_owned(pf))
+	if (pf->hw.mac_type != ICE_MAC_GENERIC_3K_E825)
 		return;
 
 	/* Serialize the entire monitor tick against TSPLL userspace reconfig
@@ -2850,28 +2846,31 @@ static void ice_ptp_tspll_monitor(struct ice_pf *pf)
 	mutex_unlock(&pf->dplls.lock);
 }
 
-static void ice_ptp_periodic_work(struct kthread_work *work)
+/**
+ * ice_ptp_periodic_work - Do PTP periodic work
+ * @info: Driver's PTP info structure
+ *
+ * Return: delay of the next auxiliary work scheduling time (>=0) or negative
+ *         value in case further scheduling is not required.
+ */
+static long ice_ptp_periodic_work(struct ptp_clock_info *info)
 {
-	struct ice_ptp *ptp = container_of(work, struct ice_ptp, work.work);
-	struct ice_pf *pf = container_of(ptp, struct ice_pf, ptp);
+	struct ice_pf *pf = ptp_info_to_pf(info);
 	struct ice_hw *hw = &pf->hw;
 
 	if (pf->ptp.state != ICE_PTP_READY)
-		return;
+		return -EBUSY;
 
 	ice_ptp_tspll_monitor(pf);
 
-	if (ice_pf_src_tmr_owned(pf)) {
-		mutex_lock(ice_hw_to_ptp_lock(hw));
-		ice_ptp_update_cached_phctime(pf);
-		mutex_unlock(ice_hw_to_ptp_lock(hw));
-	}
+	mutex_lock(ice_hw_to_ptp_lock(hw));
+	ice_ptp_update_cached_phctime(pf);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	ice_ptp_maybe_trigger_tx_interrupt(pf);
 
 	/* Run twice a second */
-	kthread_queue_delayed_work(ptp->kworker, &ptp->work,
-				   msecs_to_jiffies(500));
+	return msecs_to_jiffies(500);
 }
 
 /**
@@ -3095,6 +3094,7 @@ static void ice_ptp_set_caps(struct ice_pf *pf)
 	info->n_ext_ts = GLTSYN_EVNT_H_IDX_MAX;
 	info->enable = ice_ptp_gpio_enable;
 	info->verify = ice_verify_pin;
+	info->do_aux_work = ice_ptp_periodic_work;
 
 	if (pf->adapter->phc.use_timecounter) {
 		info->gettimex64 = ice_ptp_gettimex64_tc;
@@ -3372,20 +3372,6 @@ irqreturn_t ice_ptp_ts_irq(struct ice_pf *pf)
 	}
 }
 
-/**
- * ice_ptp_queue_work - Queue PTP periodic work for a PF
- * @pf: Board private structure
- *
- * Helper function to queue PTP periodic work after VSI rebuild completes.
- * This ensures that PTP work only runs when VSI structures are ready.
- */
-void ice_ptp_queue_work(struct ice_pf *pf)
-{
-	if (test_bit(ICE_FLAG_PTP_SUPPORTED, pf->flags) &&
-	    pf->ptp.state == ICE_PTP_READY)
-		kthread_queue_delayed_work(pf->ptp.kworker, &pf->ptp.work, 0);
-}
-
 /**
  * ice_ptp_prepare_rebuild_sec - Prepare second NAC for PTP reset or rebuild
  * @pf: Board private structure
@@ -3411,7 +3397,6 @@ static void ice_ptp_prepare_rebuild_sec(struct ice_pf *pf, bool rebuild,
 			if (rebuild) {
 				/* TODO: When implementing rebuild=true:
 				 * 1. Ensure secondary PFs' VSIs are rebuilt
-				 * 2. Call ice_ptp_queue_work(peer_pf) after VSI rebuild
 				 */
 				ice_ptp_rebuild(peer_pf, reset_type);
 			} else {
@@ -3443,7 +3428,8 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 	/* Disable timestamping for both Tx and Rx */
 	ice_ptp_disable_timestamp_mode(pf);
 
-	kthread_cancel_delayed_work_sync(&ptp->work);
+	if (ice_pf_src_tmr_owned(pf))
+		ptp_cancel_worker_sync(ptp->clock);
 
 	if (reset_type == ICE_RESET_PFR)
 		return;
@@ -3576,6 +3562,10 @@ void ice_ptp_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 
 	ptp->state = ICE_PTP_READY;
 
+	/* Restart periodic work now that the state is READY */
+	if (ice_pf_src_tmr_owned(pf))
+		ptp_schedule_worker(ptp->clock, msecs_to_jiffies(10));
+
 	dev_info(ice_pf_to_dev(pf), "PTP reset successful\n");
 	return;
 
@@ -3736,35 +3726,6 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 	return err;
 }
 
-/**
- * ice_ptp_init_work - Initialize the PTP kworker
- * @pf: Board private structure
- * @ptp: PF PTP structure
- *
- * Allocate the kworker and initialize the periodic work function. The
- * periodic work is not queued here; Instead, it will be scheduled once the
- * PTP state is set to ICE_PTP_READY.
- */
-static int ice_ptp_init_work(struct ice_pf *pf, struct ice_ptp *ptp)
-{
-	struct kthread_worker *kworker;
-
-	/* Initialize work functions */
-	kthread_init_delayed_work(&ptp->work, ice_ptp_periodic_work);
-
-	/* Allocate a kworker for handling work required for the ports
-	 * connected to the PTP hardware clock.
-	 */
-	kworker = kthread_run_worker(0, "ice-ptp-%s",
-					dev_name(ice_pf_to_dev(pf)));
-	if (IS_ERR(kworker))
-		return PTR_ERR(kworker);
-
-	ptp->kworker = kworker;
-
-	return 0;
-}
-
 /**
  * ice_ptp_init_port - Initialize PTP port structure
  * @pf: Board private structure
@@ -3829,8 +3790,7 @@ static void ice_ptp_init_tx_interrupt_mode(struct ice_pf *pf)
  * functions connected to the clock hardware.
  *
  * The clock owner will allocate and register a ptp_clock with the
- * PTP_1588_CLOCK infrastructure. All functions allocate a kthread and work
- * items used for asynchronous work such as Tx timestamps and periodic work.
+ * PTP_1588_CLOCK infrastructure.
  */
 void ice_ptp_init(struct ice_pf *pf)
 {
@@ -3875,13 +3835,9 @@ void ice_ptp_init(struct ice_pf *pf)
 		}
 	}
 
-	err = ice_ptp_init_work(pf, ptp);
-	if (err)
-		goto err_exit;
-
 	err = ice_ptp_init_port(pf, &ptp->port);
 	if (err)
-		goto err_release_kworker;
+		goto err_exit;
 
 	err = ice_ptp_setup_pf(pf);
 	if (err)
@@ -3902,7 +3858,8 @@ void ice_ptp_init(struct ice_pf *pf)
 	ptp->state = ICE_PTP_READY;
 
 	/* Start periodic work now that the state is READY */
-	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
+	if (ice_pf_src_tmr_owned(pf))
+		ptp_schedule_worker(ptp->clock, msecs_to_jiffies(10));
 
 	dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
 	return;
@@ -3911,10 +3868,6 @@ void ice_ptp_init(struct ice_pf *pf)
 	ice_ptp_cleanup_pf(pf);
 err_release_tx_tracker:
 	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
-err_release_kworker:
-	kthread_cancel_delayed_work_sync(&ptp->work);
-	kthread_destroy_worker(ptp->kworker);
-	ptp->kworker = NULL;
 	mutex_destroy(&ptp->port.ps_lock);
 err_exit:
 	ice_ptp_clear_update_time(pf);
@@ -3948,11 +3901,6 @@ void ice_ptp_release(struct ice_pf *pf)
 		ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
 		if (pf->hw.mac_type == ICE_MAC_GENERIC)
 			cancel_delayed_work_sync(&pf->ptp.port.ov_work);
-		if (pf->ptp.kworker) {
-			kthread_cancel_delayed_work_sync(&pf->ptp.work);
-			kthread_destroy_worker(pf->ptp.kworker);
-			pf->ptp.kworker = NULL;
-		}
 		mutex_destroy(&pf->ptp.port.ps_lock);
 		ice_ptp_clear_update_time(pf);
 
@@ -3979,14 +3927,8 @@ void ice_ptp_release(struct ice_pf *pf)
 
 	ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
 
-	kthread_cancel_delayed_work_sync(&pf->ptp.work);
-
 	ice_ptp_port_phy_stop(&pf->ptp.port);
 	mutex_destroy(&pf->ptp.port.ps_lock);
-	if (pf->ptp.kworker) {
-		kthread_destroy_worker(pf->ptp.kworker);
-		pf->ptp.kworker = NULL;
-	}
 
 	ice_ptp_clear_update_time(pf);
 }

-- 
2.56.1.663.g77904e546de3

