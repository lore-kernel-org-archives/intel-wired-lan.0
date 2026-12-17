Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD60606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gVPi9XHp;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HlJg3Lgx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3931B82228;
	Thu, 17 Dec 2026 21:20:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RGkAtgfeBn3d; Thu, 17 Dec 2026 21:20:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8001D8220F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542455;
	b=Wl2T1aU9sHDJLPb8iqqp08Pm3Cqd6KXQmjrsZH7IH0N4JSjg+LZGDXIGucxMjZD0BM3f
	 Qk2ue0QL55IeK1sTO+Wjovti5vBRqTOlvwdi8HhgsM+2CjPShomDQkAFGS1QWLGcYzBbX
	 9azSUzxfX9J1o1H7D0GDbqqDMKwNom7EdjtZ1HgXc3637wLbKc/HxOytuJFi1gEYQ9frM
	 0QHvNFmDitK4rZu2/vy4fHYcP5xdD1XirA5703JY5fHJ1C3sQ6kGJJiIEp3vXYuaU9T6/
	 ALrbEQlU4G9i1OFOF37Fch7sc1c7rRqgfSfe0mGkuuW8qJ1HeQvQzNzmCHRHvEFsxHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542455;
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
	bh=Q1dehBWbp3hOwr80Z7JFJPpkFyVgsMTGzuPfHlBp7jc=;
	b=o7nJZ5tKHBX+8rLwur1yxNPaarM/hZ6NZdh6uvOdZh4YxaibXAsDt6dN9OiTZKCNFooo
	 b5tyMD7javpjTc9YPqgpnzIR8uWtZ6eewMiOD+LJI9JxVrlGkv4eOzp+u5yOhD5YPRo7r
	 zdR51qKoBV1OT+YA35W3pyFCf4OW8teo3+ijTf2WGVq3Zg3Qqo8OSURXFU4ubNOBaGYDb
	 uwpbU92EZ1niC5xQMyKShAQRBB8oPWH2G/N0J2FLONX5ClH7IHhyBXiWRJ6mFx+6BGP5T
	 v5pjmnd2A7gRO6MRD1rfiuzF5O1u+hnpVQjyH29J+Sy4vWb7axhjE3ylSZy/NZRGeGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542455;
	bh=Q1dehBWbp3hOwr80Z7JFJPpkFyVgsMTGzuPfHlBp7jc=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gVPi9XHp9iLerTXcMulwrCDt3oyqlDfSybs1IrBb6fma05whNNbjegjZBu4e8PDPC
	 aINiIu9WnQbGHXfpLu/zG3bNTQZ+vuPF1MG472PNdrPJyzun0a/WHs7mDWQ5T993/H
	 vEBV5q2Zx2O8NXhr0t8b9K9G+rHmz4RCBb6bzn6YzAtedMloQJig6RXNBNJwuyzry1
	 5Lz8M7o9Asj6IWu/Om8faNUOuLc4wxk4PhwQZL3O76x50jpTKbWrmPYXMohbfL7rfn
	 +kF3oemfW1s7gKrgmHk7ybEgfDplq9R8b8nnc9M69jdTv90WCZWlG2zRCRcI/QdJdB
	 WUXK31ef2eR0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8001D8220F;
	Thu, 17 Dec 2026 21:20:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C7827111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B971560E9C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DyEwiwvHFz1A for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3012F60833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=HlJg3Lgx
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3012F60833
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542453; x=1829078453;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=Q1dehBWbp3hOwr80Z7JFJPpkFyVgsMTGzuPfHlBp7jc=;
 b=HlJg3LgxzEm4rr9BzTHlzwAD98xW62XFRv8jHJvazCgyp+MlnurmeNxg
 ywg9xRmD4COOs3WKxQ87Bpru/NBX8eJtO8hoLgbz5ykfheAdRH/++QF8+
 UCxTJrOIgGMvqw6YATviNZFmPJS5btR1eIksftu8HUNMM7rNz7PWkkFxe
 tFnnCqv27DfOz/xKp08ksiGoyf/1nbmJXYPlzDPpL8AmGtZaNNQyoparQ
 tQtMMi0kB5QZ88GQttF3f064jsJYCfDdAseaGS9M0ZW1K+xckLFSkj6SO
 eh72P5Y02MQsdt6RKJAQgAPE25NQNA4wpGLnFLU0zO7vxYFFupD+v1cDm w==;
X-CSE-ConnectionGUID: MUqP2egHQsG7hnL8VeahMg==
X-CSE-MsgGUID: 5uNY10KCTCC05zgWi8i7Mw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690345"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690345"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:51 -0800
X-CSE-ConnectionGUID: bhlU1CDuTpGsWH3vuEDJHg==
X-CSE-MsgGUID: j0gQ4+FMR0iVh5KhMbyZmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953540"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:50 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Thu, 17 Dec 2026 13:20:34 -0800
Subject: [PATCH iwl-next v7 2/8] ice: clean PTP initialization order
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-jk-e825-e830-timecounter-v7-2-b2071436060a@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9974;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=IXgKTLx6P4JvFVmU0EqB90OFk+XgoauI1eyU+jz/Ung=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVIC0x5cR2D33eDt2o86s+1TsfkZePzUzZ57ryvHw87
 xG//wUdpSwMYlwMsmKKLAoOISuvG08I03rjLAczh5UJZAgDF6cATOTYSkaGtpT5bDOWFUg2C/Wv
 6CkKlT95fOOflVM+ev1dY/rsSnYPGyNDn7ma7VeLU6IzMvtfLjswYVKj0nlmcXZXyabknYm/nq9
 mAAA=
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

The ice_ptp_setup_pf() function inserts the PF into the PTP port list,
which is used by the clock owner for handling timestamps. This is currently
done before both the ice_ptp_init_port() and ice_ptp_init_work() calls.
This means that the clock owner can "see" a port before its Tx timestamp
tracker or kwork item has been initialized.

The driver can reach a partially initialized port from the list
through multiple locations including ice_ptp_flush_all_tx_tracker(),
ice_ptp_restart_all_phy(), and ice_ptp_tx_tstamp_owner().

This same issue has historically been reported on other patches as well,
and was most recently proposed as part of the fix at [1]. That original
fix titled "ice: fix removal of PTP timestamp tracker during reset" was
focused on fixing a reset issue and included several related changes.
Unfortunately, the full fix as posted suffered from further Sashiko
feedback and I haven't yet had the time to completely resolve all the
reported issues for the other aspects of that change.

The driver also calls ice_ptp_init_owner() early in ice_ptp_init(). The
owner initialization also registers the PTP clock device. Once registered,
the clock callbacks could access some of the PTP state, which may not yet
fully be configured.

To fix this issue, re-order the initialization sequence. First, initialize
the kworker and periodic kwork through ice_ptp_init_work(). Then initialize
the ps_lock and timestamp tracker in ice_ptp_init_port. Insert the PTP port
into the list via ice_ptp_setup_pf() only after the other steps have
succeeded.

Remove the call of ice_ptp_create_clock() from ice_ptp_init_owner().
Instead, delay this call until after the driver has finished the fail-able
setup steps including inserting its port into the PTP port list. This way,
the clock is not registered until after the kworker exists.

Finally, delay queuing the periodic task until after changing the state
has been set to ICE_PTP_READY.

Fix the teardown order to unregister the PTP clock earlier. First, stop the
external timestamp and periodic output signals, then remove the clock. Only
after the clock has been removed, finish removing the rest of the driver
state. Fix the error cleanup to also properly remove the Tx timestamp
tracker and kworker thread.

This ordering ensures that we do not make PTP objects visible before they
are completely registered, and ensures that teardown is completed in the
proper order.

[1] https://lore.kernel.org/netdev/20261021-jk-e825c-timestamp-processing-logic-fixes-srcu-v5-1-72289a4ac8eb@intel.com/

Fixes: e800654e85b5 ("ice: Use ice_adapter for PTP shared data instead of auxdev")
Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 133 ++++++++++++++++---------------
 1 file changed, 70 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 29f4e91c65f0..ac48703ae97e 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -2663,32 +2663,24 @@ static void ice_ptp_set_caps(struct ice_pf *pf)
  * ice_ptp_create_clock - Create PTP clock device for userspace
  * @pf: Board private structure
  *
- * This function creates a new PTP clock device. It only creates one if we
- * don't already have one. Will return error if it can't create one, but success
- * if we already have a device. Should be used by ice_ptp_init to create clock
- * initially, and prevent global resets from creating new clock devices.
+ * Registers the PTP clock device, exposing it to user space.
+ *
+ * Return: 0 on success, a negative error code on failure.
  */
 static long ice_ptp_create_clock(struct ice_pf *pf)
 {
-	struct ptp_clock_info *info;
-	struct device *dev;
+	struct ptp_clock_info *info = &pf->ptp.info;
+	struct device *dev = ice_pf_to_dev(pf);
+	struct ptp_clock *clock;
 
-	/* No need to create a clock device if we already have one */
-	if (pf->ptp.clock)
-		return 0;
-
-	ice_ptp_set_caps(pf);
-
-	info = &pf->ptp.info;
-	dev = ice_pf_to_dev(pf);
-
-	/* Attempt to register the clock before enabling the hardware. */
-	pf->ptp.clock = ptp_clock_register(info, dev);
-	if (IS_ERR(pf->ptp.clock)) {
-		dev_err(ice_pf_to_dev(pf), "Failed to register PTP clock device");
-		return PTR_ERR(pf->ptp.clock);
+	clock = ptp_clock_register(info, dev);
+	if (IS_ERR(clock)) {
+		dev_err(dev, "Failed to register PTP clock device");
+		return PTR_ERR(clock);
 	}
 
+	pf->ptp.clock = clock;
+
 	return 0;
 }
 
@@ -3332,12 +3324,11 @@ int ice_ptp_clock_index(struct ice_pf *pf)
 }
 
 /**
- * ice_ptp_init_owner - Initialize PTP_1588_CLOCK device
+ * ice_ptp_init_owner - Initialize PTP hardware clock
  * @pf: Board private structure
  *
- * Setup and initialize a PTP clock device that represents the device hardware
- * clock. Save the clock index for other functions connected to the same
- * hardware resource.
+ * Prepare the PTP hardware clock for operation. Note that the registration of
+ * the PTP clock device is deferred until after the port has been initialized.
  */
 static int ice_ptp_init_owner(struct ice_pf *pf)
 {
@@ -3378,18 +3369,14 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 	/* Configure PHY interrupt settings */
 	err = ice_ptp_cfg_phy_interrupt(pf, true, 1);
 	if (err)
-		goto err_exit;
+		return err;
 
-	/* Ensure we have a clock device */
-	err = ice_ptp_create_clock(pf);
-	if (err)
-		goto err_clk;
+	/* Prepare the PTP clock capabilities. Clock registration is deferred
+	 * to the final step before initialization completes
+	 */
+	ice_ptp_set_caps(pf);
 
 	return 0;
-err_clk:
-	pf->ptp.clock = NULL;
-err_exit:
-	return err;
 
 err_unlock:
 	mutex_unlock(ice_hw_to_ptp_lock(hw));
@@ -3397,9 +3384,13 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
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
@@ -3418,9 +3409,6 @@ static int ice_ptp_init_work(struct ice_pf *pf, struct ice_ptp *ptp)
 
 	ptp->kworker = kworker;
 
-	/* Start periodic work going */
-	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
-
 	return 0;
 }
 
@@ -3535,13 +3523,23 @@ void ice_ptp_init(struct ice_pf *pf)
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
+
+	if (ice_pf_src_tmr_owned(pf)) {
+		err = ice_ptp_create_clock(pf);
+		if (err)
+			goto err_clean_pf;
+	}
 
 	/* Start the PHY timestamping block */
 	ice_ptp_reset_phy_timestamping(pf);
@@ -3551,22 +3549,22 @@ void ice_ptp_init(struct ice_pf *pf)
 
 	ptp->state = ICE_PTP_READY;
 
-	err = ice_ptp_init_work(pf, ptp);
-	if (err)
-		goto err_exit;
+	/* Start periodic work now that the state is READY */
+	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
 
 	dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
 	return;
 
 err_clean_pf:
-	mutex_destroy(&ptp->port.ps_lock);
 	ice_ptp_cleanup_pf(pf);
+err_release_tx_tracker:
+	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
+err_release_kworker:
+	kthread_cancel_delayed_work_sync(&ptp->work);
+	kthread_destroy_worker(ptp->kworker);
+	ptp->kworker = NULL;
+	mutex_destroy(&ptp->port.ps_lock);
 err_exit:
-	/* If we registered a PTP clock, release it */
-	if (pf->ptp.clock) {
-		ptp_clock_unregister(ptp->clock);
-		pf->ptp.clock = NULL;
-	}
 	/* Keep ICE_PTP_UNINIT state to avoid ambiguity at driver unload
 	 * and to avoid duplicated resources release.
 	 */
@@ -3587,17 +3585,39 @@ void ice_ptp_release(struct ice_pf *pf)
 		return;
 
 	if (pf->ptp.state != ICE_PTP_READY) {
-		mutex_destroy(&pf->ptp.port.ps_lock);
-		ice_ptp_cleanup_pf(pf);
+		pf->ptp.state = ICE_PTP_UNINIT;
+
 		if (pf->ptp.clock) {
 			ptp_clock_unregister(pf->ptp.clock);
 			pf->ptp.clock = NULL;
 		}
+		ice_ptp_cleanup_pf(pf);
+		ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
+		if (pf->ptp.kworker) {
+			kthread_cancel_delayed_work_sync(&pf->ptp.work);
+			if (pf->hw.mac_type == ICE_MAC_GENERIC)
+				kthread_cancel_delayed_work_sync(&pf->ptp.port.ov_work);
+			kthread_destroy_worker(pf->ptp.kworker);
+			pf->ptp.kworker = NULL;
+		}
+		mutex_destroy(&pf->ptp.port.ps_lock);
+
 		return;
 	}
 
 	pf->ptp.state = ICE_PTP_UNINIT;
 
+	ice_ptp_disable_all_extts(pf);
+
+	ice_ptp_disable_all_perout(pf);
+
+	if (pf->ptp.clock) {
+		ptp_clock_unregister(pf->ptp.clock);
+		pf->ptp.clock = NULL;
+
+		dev_info(ice_pf_to_dev(pf), "Removed PTP clock\n");
+	}
+
 	/* Disable timestamping for both Tx and Rx */
 	ice_ptp_disable_timestamp_mode(pf);
 
@@ -3605,8 +3625,6 @@ void ice_ptp_release(struct ice_pf *pf)
 
 	ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
 
-	ice_ptp_disable_all_extts(pf);
-
 	kthread_cancel_delayed_work_sync(&pf->ptp.work);
 
 	ice_ptp_port_phy_stop(&pf->ptp.port);
@@ -3615,15 +3633,4 @@ void ice_ptp_release(struct ice_pf *pf)
 		kthread_destroy_worker(pf->ptp.kworker);
 		pf->ptp.kworker = NULL;
 	}
-
-	if (!pf->ptp.clock)
-		return;
-
-	/* Disable periodic outputs */
-	ice_ptp_disable_all_perout(pf);
-
-	ptp_clock_unregister(pf->ptp.clock);
-	pf->ptp.clock = NULL;
-
-	dev_info(ice_pf_to_dev(pf), "Removed PTP clock\n");
 }

-- 
2.56.1.663.g77904e546de3

