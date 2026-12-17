Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1AB606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kHSZFGzt;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hz8yCOYo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9EB6E82264;
	Thu, 17 Dec 2026 21:20:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ocfwPzwDt2bB; Thu, 17 Dec 2026 21:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D432782229
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542458;
	b=KdVPza8iNoHQyN87R817my5FyuLkIpQDQ1KMSHFZRKtM5RAwfOfYHxbhRKwtNIZU7WcI
	 CswnZne4eE13RImysMa7N06OmNRM5gGc2odh7kv9GFgEzRSSgeikIAU5atu9N2koSpFZd
	 h2wcA8Tcd7IN40FX3Z0OJ3QwxEOKLUNl2ZhAKyL/+tEUqzgWaAb+1LD20ACH8lXZULYFr
	 rhVPnhAIJMotLRG6+rp6mQtyjhRSBUk6ac/sNlhsSwNLifgh7qNMJD6YB/9ZxGX3MRXyy
	 YFnWfsbULYComA+4zls23QXO9gNDcnt6rV7JqdirTGK4saGYT/+cFDF+y6p2GENDuHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542458;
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
	bh=4R0x3nQWpwXtUIqvEGr/YWRlTkqZsU/qKU+h9vxfuNw=;
	b=JD8e4Mkn3aSLv+tF1KwAUD9IMyi174FqQZI96Wca2vDpIWQUUwu2/DwUUJTaEkL4qDTg
	 3nHdZg1h676B5IrmzbHRrUZjNG3Dxl19t5HWDRCAQ5pqH0UyCb5Dff35AA3CDiQZUMNwN
	 0iZjfkWtXXiZTql9pPHj2/lfJvw1cCG7EDFPItgfDz/edckmckVPUF7nklWAqtT5K4s0C
	 GHMH/V1fWtd/QCpwP5J+gjsRLxIPKFnszKlHMN40BwgDBOmsjwa8ucoZeRXzY8pMKgzGf
	 4LK+v9lg5yjVGFkT6OvdAV6oOj3sOLo7EMu0jaZEdlI7mko6xHNgNrpXanGHr2GMkKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hz8yCOYo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542458;
	bh=4R0x3nQWpwXtUIqvEGr/YWRlTkqZsU/qKU+h9vxfuNw=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kHSZFGztohLPsFGrJ+xhNHSnp+07si9F/VtY2IOAwp+DFfsw7DSmOR5zHzS19LozQ
	 zmdFDihzpcDrZQCJr2pos3BnTvyOwaQrIKpxUnFQZAMd+OEthq3HA1tq7O5eA89vOJ
	 ngWTD/yU88kbn7700iP/ELOmavzEDc5JnmOKVR1ywpiYcmiVgAktRMbLPi04/LJ3Bt
	 N9CkVIojr7TTRQYDzMNWBjxUjxxpNNfPjYmziAQw1eXXwGJqLY2i0i5T1HUiX2/tds
	 6erxflI5xRYXc/HiRddIp/+b7+9TqexkOY4k6MNw1D8K2RcFB+A5aV/Qzg0PfVdZov
	 4UbwtYVeEaIDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D432782229;
	Thu, 17 Dec 2026 21:20:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B67AB111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A8AAA821AD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U-Afrv7I30NT for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4C7882210
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Hz8yCOYo
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C4C7882210
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542454; x=1829078454;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=4R0x3nQWpwXtUIqvEGr/YWRlTkqZsU/qKU+h9vxfuNw=;
 b=Hz8yCOYon97BiYUOKGtfdozYn68CuMLtDgmQV2p9t96n8ItG1RIInSjz
 UUNSrewjlF/tY0bUwcGV8/JLlu0DWhPkEaCEMrN9cB/5OgmGDOpx+ooyA
 LinOCaJT4llPM6Hd5n3h0ENWGteZqbsbBncTai4EE4zLPwaEPexJCT1nm
 L48bupZvadkLf2IpmQZGmrztXSMQCgPJ5xQNBz3759DK+YnTDQ7Ct01Tc
 XDU/mbmZZmklo5BUEibf7o88iZhGGkFxQieQZ4Ex7KDWa6ilwYx+3ps92
 bdUAAGm9T6U8m4Cbv2Jxqie0LFEAlMk+euWfxMYXQQN5SNNU3J5p2f0Sd w==;
X-CSE-ConnectionGUID: L/Mm+pEGQrubyi8eB48Yhw==
X-CSE-MsgGUID: Ts55bZnaRU2gvr86Cld3qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690353"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690353"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:51 -0800
X-CSE-ConnectionGUID: VnRzs+MZS0e0o1rKD7prOA==
X-CSE-MsgGUID: MFkzMUarQUqMdhpobgHk6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953552"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:50 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Thu, 17 Dec 2026 13:20:38 -0800
Subject: [PATCH iwl-next v7 6/8] ice: E822: move ov_work to system_unbound_wq
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-jk-e825-e830-timecounter-v7-6-b2071436060a@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6897;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=uwPRk4G2Pw0m85JbvlE1C1mHx2/6/3E4nYjxjZa0YAo=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVIK1dDdv+P7lSf7BTKsQhmT/t1hXfHZsa32lxmvwXf
 VuVfte1o5SFQYyLQVZMkUXBIWTldeMJYVpvnOVg5rAygQxh4OIUgInczGP4Kxh2PK+dJ8rm/15Z
 pudbn7kwHIo6WRJ/zOiHv2TIYeYtLgx/hSMSTIQNArcs0rdkXbHWeUXphNPVX/TKXkXxi5dOTQ3
 nAQA=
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

The ov_work task is used by E822 hardware to perform "offset validation" as
the final step in the Vernier calibration procedure supported on that
device. The task is scheduled to run whenever the PHY port is restarted. It
checks and reschedules itself until the hardware has completed calibration.
Once done, the task programs the final Tx and Rx offset values, and then
stops. Until this is completed, timestamps are not captured or reported.
The task cannot complete until at least one Tx and Rx packet have
transited the PHY.

Currently, the task is a kthread delayed work task queued on the PF
kworker thread. Future work is going to remove the kworker thread and move
the main work item to the auxiliary PTP thread. As a first step, convert
the E822-specific ov_work thread into a standard delayed_work. Queue it on
the system_dlf_wq, since the task is short and just needs to check and
reschedule in 100 millisecond intervals until the calibration completes.

This removes one obstacle on the path to converting the PTP work of the ice
driver to the standard do_aux_work format.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.h |  5 +++--
 drivers/net/ethernet/intel/ice/ice_ptp.c | 31 ++++++++++++++-----------------
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.h b/drivers/net/ethernet/intel/ice/ice_ptp.h
index 042106821ebf..871dcff7939a 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.h
@@ -8,6 +8,7 @@
 #include <linux/rculist.h>
 #include <linux/kref.h>
 #include <linux/kthread.h>
+#include <linux/workqueue.h>
 
 #include "ice_ptp_hw.h"
 
@@ -143,7 +144,7 @@ struct ice_ptp_tx {
  * @list_node: list member structure
  * @ref: reference counter for use with adapter ports list
  * @tx: Tx timestamp tracking for this port
- * @ov_work: delayed work task for tracking when PHY offset is valid
+ * @ov_work: delayed work for tracking when PHY offset is valid
  * @ps_lock: mutex used to protect the overall PTP PHY start procedure
  * @link_up: indicates whether the link is up
  * @tx_fifo_busy_cnt: number of times the Tx FIFO was busy
@@ -155,7 +156,7 @@ struct ice_ptp_port {
 	struct list_head list_node;
 	struct kref ref;
 	struct ice_ptp_tx tx;
-	struct kthread_delayed_work ov_work;
+	struct delayed_work ov_work;
 	struct mutex ps_lock; /* protects overall PTP PHY start procedure */
 	bool link_up;
 	u8 tx_fifo_busy_cnt;
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index c5ef49780e62..3da42039af01 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -1353,7 +1353,7 @@ static int ice_ptp_check_tx_fifo(struct ice_ptp_port *port)
 
 /**
  * ice_ptp_wait_for_offsets - Check for valid Tx and Rx offsets
- * @work: Pointer to the kthread_work structure for this task
+ * @work: Pointer to the work structure for this task
  *
  * Check whether hardware has completed measuring the Tx and Rx offset values
  * used to configure and enable vernier timestamp calibration.
@@ -1366,8 +1366,9 @@ static int ice_ptp_check_tx_fifo(struct ice_ptp_port *port)
  * This function reschedules itself until both Tx and Rx calibration have
  * completed.
  */
-static void ice_ptp_wait_for_offsets(struct kthread_work *work)
+static void ice_ptp_wait_for_offsets(struct work_struct *work)
 {
+	struct delayed_work *dwork = to_delayed_work(work);
 	struct ice_ptp_port *port;
 	unsigned long flags;
 	struct ice_pf *pf;
@@ -1375,15 +1376,14 @@ static void ice_ptp_wait_for_offsets(struct kthread_work *work)
 	int tx_err;
 	int rx_err;
 
-	port = container_of(work, struct ice_ptp_port, ov_work.work);
+	port = container_of(dwork, struct ice_ptp_port, ov_work);
 	pf = ptp_port_to_pf(port);
 	hw = &pf->hw;
 
 	if (ice_is_reset_in_progress(pf->state)) {
 		/* wait for device driver to complete reset */
-		kthread_queue_delayed_work(pf->ptp.kworker,
-					   &port->ov_work,
-					   msecs_to_jiffies(100));
+		queue_delayed_work(system_dfl_wq, &port->ov_work,
+				   msecs_to_jiffies(100));
 		return;
 	}
 
@@ -1410,9 +1410,8 @@ static void ice_ptp_wait_for_offsets(struct kthread_work *work)
 		 */
 		dev_dbg(ice_pf_to_dev(pf), "PTP offset not yet valid for port %u (tx_err=%d rx_err=%d)\n",
 			port->port_num, tx_err, rx_err);
-		kthread_queue_delayed_work(pf->ptp.kworker,
-					   &port->ov_work,
-					   msecs_to_jiffies(100));
+		queue_delayed_work(system_dfl_wq, &port->ov_work,
+				   msecs_to_jiffies(100));
 		return;
 	}
 }
@@ -1438,7 +1437,7 @@ ice_ptp_port_phy_stop(struct ice_ptp_port *ptp_port)
 		err = 0;
 		break;
 	case ICE_MAC_GENERIC:
-		kthread_cancel_delayed_work_sync(&ptp_port->ov_work);
+		cancel_delayed_work_sync(&ptp_port->ov_work);
 
 		err = ice_stop_phy_timer_e82x(hw, port, true);
 		break;
@@ -1493,7 +1492,7 @@ ice_ptp_port_phy_restart(struct ice_ptp_port *ptp_port)
 		break;
 	case ICE_MAC_GENERIC:
 		/* Start the PHY timer in Vernier mode */
-		kthread_cancel_delayed_work_sync(&ptp_port->ov_work);
+		cancel_delayed_work_sync(&ptp_port->ov_work);
 
 		/* Disable Tx timestamps until PHY calibration completes */
 		spin_lock_irqsave(&ptp_port->tx.lock, flags);
@@ -1510,8 +1509,7 @@ ice_ptp_port_phy_restart(struct ice_ptp_port *ptp_port)
 		 * remain disabled until ice_ptp_wait_for_offsets() has
 		 * verified that the Tx offset calibration has completed.
 		 */
-		kthread_queue_delayed_work(pf->ptp.kworker, &ptp_port->ov_work,
-					   0);
+		queue_delayed_work(system_dfl_wq, &ptp_port->ov_work, 0);
 		break;
 	case ICE_MAC_GENERIC_3K_E825:
 		/* ice_ptp_port_phy_stop() may have already disabled
@@ -3786,8 +3784,7 @@ static int ice_ptp_init_port(struct ice_pf *pf, struct ice_ptp_port *ptp_port)
 	case ICE_MAC_GENERIC_3K_E825:
 		return ice_ptp_init_tx(pf, &ptp_port->tx, ptp_port->port_num);
 	case ICE_MAC_GENERIC:
-		kthread_init_delayed_work(&ptp_port->ov_work,
-					  ice_ptp_wait_for_offsets);
+		INIT_DELAYED_WORK(&ptp_port->ov_work, ice_ptp_wait_for_offsets);
 		return ice_ptp_init_tx_e82x(pf, &ptp_port->tx,
 					    ptp_port->port_num);
 	default:
@@ -3949,10 +3946,10 @@ void ice_ptp_release(struct ice_pf *pf)
 		}
 		ice_ptp_cleanup_pf(pf);
 		ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
+		if (pf->hw.mac_type == ICE_MAC_GENERIC)
+			cancel_delayed_work_sync(&pf->ptp.port.ov_work);
 		if (pf->ptp.kworker) {
 			kthread_cancel_delayed_work_sync(&pf->ptp.work);
-			if (pf->hw.mac_type == ICE_MAC_GENERIC)
-				kthread_cancel_delayed_work_sync(&pf->ptp.port.ov_work);
 			kthread_destroy_worker(pf->ptp.kworker);
 			pf->ptp.kworker = NULL;
 		}

-- 
2.56.1.663.g77904e546de3

