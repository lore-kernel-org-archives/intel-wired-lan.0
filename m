Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C446606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 00:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=92jNijga;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hGlx9yYr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 321E460A59;
	Tue, 15 Dec 2026 00:21:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3gHAwlUIcFTh; Tue, 15 Dec 2026 00:21:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 44A4960A94
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797294106;
	b=BI3DVFVWGrNcx/ahsDpW1zGiPhDi9BL33sF34xlSRVgyM3dt8AB0/KPAWoEygLGcESZK
	 L7+/F/7GBYAa76r08pLNF2lC1j6p0JOhns6Pfuor5qwDvUph9mVP0kwtq1NV1iknc++1B
	 G0DmXQ3c5c5oTKu8F3Wb6/3jHw3tdjBOJNB0sWCNAAH7pxO5oCcEzOWqlK4LdSvSxtehi
	 mdQG/AFybR1e1bnEq8JEuXaj3Mi2G3fdIzyhgfdLrBE5RsteIvNLQ/dXnwqNBorK0AiK5
	 GU0/U4X1zULNd5hqNkPajV4g4Y7Gv1sKsg0IiITmdoMUIlvxWs0zr/8jafhy5PRiDVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797294106;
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
	bh=bcaDMkaE1Hf5udgehXfv+DMkKa/Y08e0THjWFk7tSfQ=;
	b=XgGQot/YJQ3Wt7hRx+kQQxoTSMfv9x7hmKKreRzL61POps0BWs3fAVmGqYgAOuh78GYW
	 oaTycC6xpls7h+fdyg6VKyo739CnZWaDnkb1IKXe9LrVMqLdqHHRqsoaiKwfZ0s9Ejnc3
	 ls0rTOgrvrqt5/p9s5QRsHML6d9RL680dNtKh9+x6aePVC4n7Q56x+nZ/hSlzaR9wVMJe
	 B7cyOXlncEMxltRMK2T50rsTjqrpi0qLH1vmzgs75Xn5MN4+LGk1yGN+wIS0cLVn2Qz0A
	 8OVKZ93/awRtvezC9/SKO2N4chwIt3/2YGyu+lAiSkLspZnYfbuzat8o3Wo5LBXg9fA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hGlx9yYr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797294106;
	bh=bcaDMkaE1Hf5udgehXfv+DMkKa/Y08e0THjWFk7tSfQ=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=92jNijga31FRTBvZZqIf9udi0k3/SmhmBWRgtKNrdUaR3snNbY97F5T4Lyf4l42Vy
	 XLxlPEPHTqM6cALU5H+NTyQxXRuazMIKaQUhID+Sz8ZbtKiwgesvo99kWJ4Za4UHU4
	 X4qn+vMD4biRYU8JITz04EtRm/zD2ik7Pj/tBVPe+A5u6EuUtAH89Lz/4UGUB3BOh4
	 DwG4usbnd5VEC9S1uSz7FLSUfI/+VXpnXcqRFQKEKE9sn57b6DEFu2sqekBN5Fwdom
	 kTPf007460/RUWoEeo/GZ/kQ7ETeakUtT8cu303mkArRfmSD2lUagDVSmnlMOb+/nn
	 74hw8w3/qNiBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44A4960A94;
	Tue, 15 Dec 2026 00:21:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58E9025C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A7CD608DA
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id USqvXexxPPWs for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 00:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 882F8608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=hGlx9yYr
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 882F8608E0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797294102; x=1828830102;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=bcaDMkaE1Hf5udgehXfv+DMkKa/Y08e0THjWFk7tSfQ=;
 b=hGlx9yYrNSmqaXIhuZTjGrO8NOx4EJw6UfIl1VdRena2I+3BEbueqa4F
 hQvbiGroqok527G1gS3A9MVj6EB9pmdQ5Vm7nHbnzzVH/Q61DDZSY5Tt6
 Flcj7TjLMfV2TpGy5D0bHGsKu4561in/xZ4hXHB9Yt+u7Ivyd7ML3VGBv
 hSIFODRQGdQfFZTE7Ozm9sRNzFZ3NtCy7pqXtRddiUX6OpLO8TUhOFgXV
 foRTJMP6fJIL88enngd2JgAz4/neepiJ6TdBMnM4KHTmojmQYKdR34d1y
 MKf25A50ueRm7OuL+Zimk78j9almozrhf0ive+1x+gx4hBvSv+uco6gNj Q==;
X-CSE-ConnectionGUID: 25XqNtGZS4uPOJiyCyDSTA==
X-CSE-MsgGUID: QsrEBLphS6uPi+4xXVM3DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6190676"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6190676"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:40 -0800
X-CSE-ConnectionGUID: ZytURYjmToq/3y66vGBhIQ==
X-CSE-MsgGUID: tAlpXoGSRQSeQ1GgkOalQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16898046"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:40 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Mon, 14 Dec 2026 16:20:49 -0800
Subject: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
In-Reply-To: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>, 
 Anthony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Przemyslaw Korba <przemyslaw.korba@intel.com>, 
 Grzegorz Nitka <grzegorz.nitka@intel.com>, 
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
 Maciej Machnikowski <maciej.machnikowski@intel.com>, 
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>
X-Mailer: b4 0.17-dev-67df5
X-Developer-Signature: v=1; a=openpgp-sha256; l=5802;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=t0oLVUZ82ZcpWMviGJl3AJSHYJTi03h+unbg9jvdsa8=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyF9t+hy86n7l4glrU+89iLO/UZb25Yqyw4/DNuxbkd+
 mtvZx/V6ihlYRDjYpAVU2RRcAhZed14QpjWG2c5mDmsTCBDGLg4BWAioQyMDDfFtyRvneuQ8uOc
 2k+JL1OqXtUcZ71pys8oYsvyctcHY3OG/65qz5NCVebPa+kLDvsiNvFXY++BMAULtrlWf59ffvC
 fhxEA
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

The ice_ptp_setup_pf() function inserts the PF into the PTP port list,
which is used by the clock owner for handling timestamps. This is currently
done before both the ice_ptp_init_port() and ice_ptp_init_work() calls.
This means that the clock owner can "see" a port before its Tx timestamp
tracker or kwork item has been initialized.

This was reported by Sashiko AI while iterating on the following change to
the driver:

    ice_ptp_init() publishes the port in ice_ptp_setup_pf() with list_add_rcu()
    and kref_init(). Only afterwards does ice_ptp_init_port() ->
    ice_ptp_alloc_tx_tracker() set tx->init = 1 and call spin_lock_init().
    Every owner adjtime or settime now walks all ports:
    CPU0 (sibling PF)                 CPU1 (owner PF)
    ice_ptp_init()
      ice_ptp_setup_pf()
        list_add_rcu(&ptp->port...)
                                      ice_ptp_adjtime()
                                        ice_ptp_reset_cached_phctime()
                                          ice_ptp_mark_all_tx_tracker_stale()
                                            spin_lock_irqsave(&tx->lock, ...)
      ice_ptp_init_port()
        ice_ptp_alloc_tx_tracker()
          tx->init = 1;
          spin_lock_init(&tx->lock)
                                      <-- reinit of a held lock
    With lock debugging enabled, this produces a splat. tx->init is set with a
    plain store outside the lock. On weakly ordered CPUs the owner can
    therefore see init == 1 before the stale and in_use pointers, and pass NULL
    to bitmap_or(). Devlink reload republishes a port whose tracker was freed,
    which widens the window.
    Before this patch, adjtime and settime marked only the owner's own tracker.
    Initializing the lock and tracker before list_add_rcu() would close the
    window.

The driver can also reach a partially initialized port from the list
through other locations including ice_ptp_flush_all_tx_tracker(),
ice_ptp_restart_all_phy(), and ice_ptp_tx_tstamp_owner().

This same issue has historically been reported on other patches as well,
and was most recently proposed as part of the fix at [1]. That original
fix titled "ice: fix removal of PTP timestamp tracker during reset" was
focused on fixing a reset issue and included several related changes.
Unfortunately, the full fix as posted suffered from further Sashiko
feedback and I haven't yet had the time to completely resolve all the
reported issues for the other aspects of that change.

To fix this issue, re-order the initialization sequence. First, initialize
the kworker and periodic kwork through ice_ptp_init_work(). Then initialize
the ps_lock and timestamp tracker in ice_ptp_init_port. Only insert port
into the list with ice_ptp_setup_pf() as the last fail-able step after
these succeed. Finally, delay scheduling the first periodic work task until
after the state has been set to ICE_PTP_READY.

This ensures that the port is not made visible to other PFs until all the
bits accessed through the port list are valid, including the Tx timestamp
tracker, the ps_lock mutex for port restart, and the kworker.

[1] https://lore.kernel.org/netdev/20261021-jk-e825c-timestamp-processing-logic-fixes-srcu-v5-1-72289a4ac8eb@intel.com/

Fixes: e800654e85b5 ("ice: Use ice_adapter for PTP shared data instead of auxdev")
Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 4ac30bb92a07..58872e25c234 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -3397,9 +3397,13 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 }
 
 /**
- * ice_ptp_init_work - Initialize PTP work threads
+ * ice_ptp_init_work - Initialize the PTP kworker
  * @pf: Board private structure
  * @ptp: PF PTP structure
+ *
+ * Allocate the kworker and initialize the periodic work function. The
+ * periodic work is not queued here; Instead, it will be scheduled once the
+ * PTP state is set to ICE_PTP_READY.
  */
 static int ice_ptp_init_work(struct ice_pf *pf, struct ice_ptp *ptp)
 {
@@ -3418,9 +3422,6 @@ static int ice_ptp_init_work(struct ice_pf *pf, struct ice_ptp *ptp)
 
 	ptp->kworker = kworker;
 
-	/* Start periodic work going */
-	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
-
 	return 0;
 }
 
@@ -3535,13 +3536,17 @@ void ice_ptp_init(struct ice_pf *pf)
 		}
 	}
 
-	err = ice_ptp_setup_pf(pf);
+	err = ice_ptp_init_work(pf, ptp);
 	if (err)
 		goto err_exit;
 
 	err = ice_ptp_init_port(pf, &ptp->port);
 	if (err)
-		goto err_clean_pf;
+		goto err_release_kworker;
+
+	err = ice_ptp_setup_pf(pf);
+	if (err)
+		goto err_release_tx_tracker;
 
 	/* Start the PHY timestamping block */
 	ice_ptp_reset_phy_timestamping(pf);
@@ -3551,16 +3556,19 @@ void ice_ptp_init(struct ice_pf *pf)
 
 	ptp->state = ICE_PTP_READY;
 
-	err = ice_ptp_init_work(pf, ptp);
-	if (err)
-		goto err_exit;
+	/* Start periodic work now that the state is READY */
+	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
 
 	dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
 	return;
 
-err_clean_pf:
+err_release_tx_tracker:
+	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
+err_release_kworker:
+	kthread_cancel_delayed_work_sync(&ptp->work);
+	kthread_destroy_worker(ptp->kworker);
+	ptp->kworker = NULL;
 	mutex_destroy(&ptp->port.ps_lock);
-	ice_ptp_cleanup_pf(pf);
 err_exit:
 	/* If we registered a PTP clock, release it */
 	if (pf->ptp.clock) {

-- 
2.56.1.663.g77904e546de3

