Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A32606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=x6uI6aSC;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fnCeFEpp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C935F820C3;
	Thu, 17 Dec 2026 01:13:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iFV1MfPZy6JW; Thu, 17 Dec 2026 01:13:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6DC4F820CD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797470020;
	b=GFjRybn8wZqxFj4u3wJDD36Rk6lijWr0/535Kp5ez2F/0fnYBeKFX0rey7kB+DcgWASZ
	 9IAb4aQneTyBgujKqPYO7nI5FQ7+6u+tr6MC+AiSU8VzN2YBTCEMMrkJiyUJr4zOGv4QS
	 CwsZuzV7IFOo41M99dbJ63Re1wOiA6XqHFY/u9jEI7dFsz5rP3vU0trUnRaKHbLE1cEoc
	 Q9q7oRpmaqOUdRG1NM6S57RZGNu2bj5F/X5XawOBVQKZg1fEJE//QoY2UjSxhylM4NI9h
	 xR1U3pPRcssptHZgHiR3ejQsaoYVRPECiSJCXbMIfunnJLTVKbiRXAdL7+4p3bNJe8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797470020;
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
	bh=KPpqFGR0KwaX1jvmfnCuqYQrMNw0Ubuj/zZ+xNazlK4=;
	b=sZPuYZVAwGp9vBYXZPS7si/Gx1usq+KomCa6R/vCvhE97R1pPjzCoVhLJs0tKPqokHGz
	 C0bgyr/BlwyQrPkTxuOBR3AW2OOBfHHS1XpdOrrXgAYdiLvUdNRt0+p8HJsnc2b2Bgmol
	 YJa1LjdyKpskN/qMSqrYxEcFTI9yWQR8b9HFoPAZiwKYf2UDDi4GgQaiNYj/CVKOKO9PL
	 fcZETYza2AelHkYFmFLbkJ/KqAZC4by39dIGaODo4/QPRJ1nrenaX8+tXoR9et3Cd1G22
	 6zjgZrdiFBqBIWLojXwPxA5hV/yBGRWrhs+uwc4o232ikdLGG19QSa+3bGmJ1+3Y6BQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797470020;
	bh=KPpqFGR0KwaX1jvmfnCuqYQrMNw0Ubuj/zZ+xNazlK4=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x6uI6aSCmBY7fmQdOX1HC3y19lopnnyzjt75CG/28QC9RtakPDo8AzNLexFbFhWFt
	 lx4SD1bTG4esEkTLkjiUay15aP7LIqjf5U9o6bTQ3VF06g/SMpFEm3L9Pd4GCOO0ZH
	 RGEUagGUknj8bKCng4FNnSeYJAEIRlqFAS0ApY3K1qIq7HsCDyvhWXwIrKdlOtaR0E
	 zbFzk26ImFenFZsHz7whr0sbTvW6FunXPDBGH5jK3NWWbbLDJStwjDokMR80JUyUoK
	 KOItTlH1u4HGXbejKs9HaT5yB3Qv5Q0PT1oCSaRBX3cBVtW4EuUEqpEukk39mNFqeC
	 aRfMoO3iVUkLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DC4F820CD;
	Thu, 17 Dec 2026 01:13:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 321521837
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1135D40E13
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OiPotVGCQKpK for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C3AA640E22
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=fnCeFEpp
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C3AA640E22
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797470012; x=1829006012;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=KPpqFGR0KwaX1jvmfnCuqYQrMNw0Ubuj/zZ+xNazlK4=;
 b=fnCeFEppO2Wlzh38bTxBwFK4nC1nVHdthVSdWQKlA9vc42CBFVpbPF+x
 +czk8qWABqh946DnavB3x6+vGDbsaeRwAkxwKT7pWLONFq55go0LAo4Dr
 wJay6TuZNj3MtmLQeo2TIKk54nROwZz+W6L3Xd47P14KlzjGMtDsg3PIX
 mlsoo3LeLiSbwTcUQjcS40lUgP5U763uKBmlsd1oSMKSDnXcrZZqUDqrh
 x9rureyZaYxOZG0OjMI1+GNWQ0AzaWiJj3iJE6CE9C0gkGfZgafGJmYYz
 50xEElaax2g1FMzvMS0g23f+yCj/9QUl0VE2HNDnEVhaZI/5XJUCYdoCT Q==;
X-CSE-ConnectionGUID: qK4eOHCuRt+9vsA1uDgSvw==
X-CSE-MsgGUID: RxAY6iawSkaYeav3th7mKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6497404"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6497404"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:29 -0800
X-CSE-ConnectionGUID: RznFUyYpRPuiKLP8iJEysg==
X-CSE-MsgGUID: AJhqb81xRzGFQO/eW2IPrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17572114"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 17:13:30 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Wed, 16 Dec 2026 17:13:01 -0800
Subject: [PATCH iwl-next v6 5/6] ice: store cached PHC time in ice_adapter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jk-e825-e830-timecounter-v6-5-0ec1a718cb8a@intel.com>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
In-Reply-To: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=39346;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=AiMH53rK8C8bg0uzOKhOgA0WcJ4xHnYTrgCfUxhp9bE=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmxlc8O/+3asqX7g/rj8fiSTfqHk5iq2Js/O6c88Pqsei
 b5/sPBoRykLgxgXg6yYIouCQ8jK68YTwrTeOMvBzGFlAhnCwMUpABPxcWP4zVKaeDJtdepfNcfM
 xOOGUw9lSaXw7lGJfr3ZJrEy6q6gA8N/J4+tmVoPPy9a9z7JzulYzbOYmqWcrxzqnr2vXeZ3zVK
 YBwA=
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ice driver uses a cached copy of the PTP Hardware Clock time for its
timestamp extension algorithm implemented in ice_ptp_extend_32b_ts(). This
algorithm is based on work originally from struct timecounter, and relies
on a cached copy of the PTP time used to extend 32-bit snapshots of the PTP
time into full 64-bit time values.

The driver currently stores this cache once in the ice_ptp structure for
each PF and once per each Rx ring on each PF. Each PF is then responsible
for calling ice_ptp_update_cached_phctime() at least once every 2 seconds.
This is handled by the per-PF periodic work task that runs on a per-PF
kthread. Each Rx ring must be updated, which requires looping the VSI and
ring structures, and might fail due to the rings being reconfigured.

In order to fix some device-specific bugs, a following change is going to
refactor the driver to support using a timecounter structure to avoid
needing to perform direct time adjustments in hardware on E825 and E830.

Use of a timecounter will require the that the Rx path have a reference to
that structure. To ensure that all PFs on the same device have the same
time domain, the structure must be part of the whole adapter, making
ice_adapter the best place to store it. The initial implementation will
focus only on migrating the E825 and E830 devices, to minimize impact and
potential regression.

Since the Rx path will need to reference a structure anyways, it makes
little sense to maintain both a cached copy of the PHC time in addition to
a pointer to the adapter.

As a first step, refactor the driver to store the existing cached PHC time
in ice_adapter, instead of per-PF in each ice_ptp structure and in the Rx
rings.

Create a struct ice_phc structure to store the PTP Hardware Clock fields,
and embed it in ice_adapter. Store a pointer to the PHC structure in the Rx
rings, replacing the cached_phctime.

Pass a pointer to the PHC structure to ice_ptp_extend_32b_ts() and obtain
the cached time from that structure.

Modify the ice_ptp_update_cached_phctime(), removing logic to update the
cached time within the Rx rings. Convert it to a void function since it can
no longer fail in a meaningful way.

Change ice_ptp_periodic_work() to check ice_pf_src_tmr_owned() and only
call ice_ptp_update_cached_phctime() for the clock owner. To ensure a
consistent update after the clock adjustments, use the PTP lock mutex to
serialize the calls to ice_ptp_update_cached_phctime(). The callers that
update the clock do already acquire this lock. Extend the critical section
so that it covers the ice_ptp_reset_cached_phctime() as well. This ensures
that a periodic update which coincides with a clock adjustment will either
happen before the update or will see the adjusted clock after it has
finished updating. This work also aligns with the long term goal of using
the PTP lock as the primary mutex for all operations that affect the clock
state.

For suspend and resume, introduce the ice_ptp_suspend() and
ice_ptp_resume() functions. On suspending the clock owner, ensure that the
cached time was recently updated. On resuming the clock owner, reset the
initial time according to the last update. This ensures that the PHC
actually tracks the time appropriately and that the cached value is
properly updated as part of the resume process.

Note that performing a cached update only on the clock owner does mean that
the late_cached_phc_updates ethtool stat now only has meaning on the clock
owning PF and will remain zero on other PFs.

For the Rx path, check whether the cached time is valid only once per NAPI
poll by calling ice_is_ptp_cached_time_valid() at the start of
ice_clean_rx_irq() and passing the info on to ice_process_skb_fields. This
way, the somewhat expensive check doesn't need to be repeated every packet.

When restoring the clock time, the driver currently uses the last cached
copy of the PHC time, and adds the time the device took in reset. This is
not very precise, since the time delta is calculated from a timestamp
captured at the end of ice_ptp_prepare_for_reset(). Instead, replace using
jiffies for the stale timestamp check with ktime values, storing the full
ktime instead of jiffies in ice_ptp_update_cached_phctime(). When
calculating the elapsed time, use the time since that last update instead.
This is more precise than the original but is still an approximation and
not intended to be perfectly accurate. If the update_time is zero, then
fall back to just using the current time according to the system clock.
This method also avoids needing to keep an extra copy of the PHC time or
reset ktime in the PTP structure.

To protect readers from concurrent update, use a seqcount_latch_t which
directs the ice_ptp_extend_32b_ts() to read from the secondary copy if it
interrupts a writer. This ensures a consistent read of the update_time and
cached_time, and will be even more necessary for the upcoming introduction
of the timecounter.

These changes eliminate failure points from the cached PHC time update,
reduce needless duplicate work across PFs, and ensure consistency of the
cached time update w.r.t clock adjustments. They also pave the way for
introduction of a timecounter in a following change.

Careful readers may note that non-owner PFs now completely depend on the
clock owner PF being loaded and operational to ensure the cached time is up
to date, as they will start discarding timestamps 2 seconds after the last
update. However, PTP already has a strong dependency on the clock owner PF.
Only the owner initializes the PHC MAC timer and exposes the PTP clock
device. E822 and E825 devices also depend on the clock owner miscellaneous
IRQ for handling all Tx timestamps. PTP also will not behave right under
PCIe device passthru unless all PFs are assigned into the same VM, due to
depending on coordination via the ice_adapter structure. This is a
limitation due to the quirks of the device design.

The Rx path now requires accessing the PHC structure via a dereference and
performs the ktime timeout check which may impact performance. However,
this ensures that Rx timestamps do not get extended on stale data and
access to the PHC is required for the timecounter refactor anyways.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_adapter.h  |  37 ++-
 drivers/net/ethernet/intel/ice/ice_ptp.h      |  17 +-
 drivers/net/ethernet/intel/ice/ice_txrx.h     |   4 +-
 drivers/net/ethernet/intel/ice/ice_txrx_lib.h |   2 +-
 drivers/net/ethernet/intel/ice/ice_adapter.c  |   3 +
 drivers/net/ethernet/intel/ice/ice_ethtool.c  |   1 -
 drivers/net/ethernet/intel/ice/ice_lib.c      |   2 +-
 drivers/net/ethernet/intel/ice/ice_main.c     |   4 +
 drivers/net/ethernet/intel/ice/ice_ptp.c      | 342 +++++++++++++++-----------
 drivers/net/ethernet/intel/ice/ice_txrx.c     |   6 +-
 drivers/net/ethernet/intel/ice/ice_txrx_lib.c |   8 +-
 drivers/net/ethernet/intel/ice/ice_xsk.c      |   6 +-
 12 files changed, 274 insertions(+), 158 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index 2b0ecd2f772f..57e7f05ad294 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -6,6 +6,7 @@
 
 #include <linux/types.h>
 #include <linux/mutex.h>
+#include <linux/seqlock.h>
 #include <linux/srcu.h>
 #include <linux/spinlock_types.h>
 
@@ -34,6 +35,35 @@ struct ice_port_list {
 	struct srcu_struct srcu;
 };
 
+/**
+ * struct ice_phc - PTP Hardware Clock fields
+ *
+ * Structure used for handling the timestamp extension logic for this device.
+ *
+ * Legacy timestamp extension fields:
+ * @cached_time: Cached copy of the PHC time for timestamp extension
+ *
+ * General fields:
+ * @update_time: Monotonic time when PHC was last updated
+ * @seq: seqcount_latch_t used to protect readers, directing them to the
+ *       secondary copy during an update.
+ *
+ * Readers are lockless and rely on the latched sequence counter for
+ * a consistent view of the most recent update, even if they interrupt
+ * a writer.
+ *
+ * Writers must acquire the adapter->ptp_lock mutex to ensure that the
+ * periodic task cannot race with clock adjustment callbacks.
+ */
+struct ice_phc {
+	/* Legacy timestamp extension fields */
+	u64 cached_time[2];
+
+	/* General fields */
+	ktime_t update_time[2];
+	seqcount_latch_t seq;
+};
+
 /**
  * struct ice_adapter - PCI adapter resources shared across PFs
  * @devlink: ice adapter's devlink (whole dev devlink)
@@ -44,7 +74,10 @@ struct ice_port_list {
  *               Index 0 = PHY0, index 1 = PHY1. Used on E825C devices.
  * @cgu_synce_lock: Mutex serializing changes of the CGU registers R10 and R11,
  *                  which all PFs reach. Used on E825C devices.
- * @ptp_lock: Protect access to the PTP hardware Clock.
+ * @ptp_lock: Protects driver PTP interactions including:
+ *             - Protect access to the PTP Hardware Clock timer commands
+ *             - Protect writes to the PHC timestamp extension fields
+ * @phc: PTP Hardware Clock fields
  * @ctrl_pf: Control PF of the adapter
  * @ports: Ports list
  */
@@ -64,6 +97,8 @@ struct ice_adapter {
 	struct mutex ptp_lock;
 	struct ice_pf *ctrl_pf;
 	struct ice_port_list ports;
+
+	struct ice_phc phc;
 };
 
 struct ice_adapter *ice_adapter_get(struct pci_dev *pdev);
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.h b/drivers/net/ethernet/intel/ice/ice_ptp.h
index ade3ead2c494..f1a1b5619cdc 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.h
@@ -234,8 +234,6 @@ struct ice_ptp_pin_desc {
  * @tx_interrupt_mode: the TX interrupt mode for the PTP clock
  * @port: data for the PHY port initialization procedure
  * @work: delayed work function for periodic tasks
- * @cached_phc_time: a cached copy of the PHC time for timestamp extension
- * @cached_phc_jiffies: jiffies when cached_phc_time was last updated
  * @kworker: kwork thread for handling periodic work
  * @ext_ts_irq: the external timestamp IRQ in use
  * @pin_desc: structure defining pins
@@ -246,7 +244,6 @@ struct ice_ptp_pin_desc {
  * @clock: pointer to registered PTP clock device
  * @tstamp_config: hardware timestamping configuration
  * @tx_refclks: bitmaps table to store the information about TX reference clocks
- * @reset_time: kernel time after clock stop on reset
  * @tx_hwtstamp_good: number of completed Tx timestamp requests
  * @tx_hwtstamp_skipped: number of Tx time stamp requests skipped
  * @tx_hwtstamp_timeouts: number of Tx skbs discarded with no time stamp
@@ -269,8 +266,6 @@ struct ice_ptp {
 	enum ice_ptp_tx_interrupt tx_interrupt_mode;
 	struct ice_ptp_port port;
 	struct kthread_delayed_work work;
-	u64 cached_phc_time;
-	unsigned long cached_phc_jiffies;
 	struct kthread_worker *kworker;
 	u8 ext_ts_irq;
 	struct ptp_pin_desc pin_desc[ICE_N_PINS_MAX];
@@ -281,7 +276,6 @@ struct ice_ptp {
 	struct ptp_clock *clock;
 	struct kernel_hwtstamp_config tstamp_config;
 	unsigned long tx_refclks[ICE_E825_MAX_PHYS][ICE_REF_CLK_MAX];
-	u64 reset_time;
 	u64 tx_hwtstamp_good;
 	u32 tx_hwtstamp_skipped;
 	u32 tx_hwtstamp_timeouts;
@@ -333,9 +327,12 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
 
 u64 ice_ptp_get_rx_hwts(const union ice_32b_rx_flex_desc *rx_desc,
 			const struct ice_pkt_ctx *pkt_ctx);
+bool ice_is_ptp_cached_time_valid(struct ice_phc *phc);
 void ice_ptp_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type);
 void ice_ptp_prepare_for_reset(struct ice_pf *pf,
 			       enum ice_reset_req reset_type);
+void ice_ptp_suspend(struct ice_pf *pf);
+void ice_ptp_resume(struct ice_pf *pf);
 void ice_ptp_init(struct ice_pf *pf);
 void ice_ptp_release(struct ice_pf *pf);
 void ice_ptp_link_change(struct ice_pf *pf, bool linkup);
@@ -393,6 +390,11 @@ ice_ptp_get_rx_hwts(const union ice_32b_rx_flex_desc *rx_desc,
 	return 0;
 }
 
+static inline bool ice_is_ptp_cached_time_valid(struct ice_phc *phc)
+{
+	return false;
+}
+
 static inline void ice_ptp_rebuild(struct ice_pf *pf,
 				   enum ice_reset_req reset_type)
 {
@@ -402,6 +404,9 @@ static inline void ice_ptp_prepare_for_reset(struct ice_pf *pf,
 					     enum ice_reset_req reset_type)
 {
 }
+
+static inline void ice_ptp_suspend(struct ice_pf *pf) { }
+static inline void ice_ptp_resume(struct ice_pf *pf) { }
 static inline void ice_ptp_init(struct ice_pf *pf) { }
 static inline void ice_ptp_release(struct ice_pf *pf) { }
 static inline void ice_ptp_link_change(struct ice_pf *pf, bool linkup)
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.h b/drivers/net/ethernet/intel/ice/ice_txrx.h
index 5e517f219379..83a34322e0d3 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.h
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.h
@@ -221,7 +221,7 @@ enum ice_tx_ring_flags {
 };
 
 struct ice_pkt_ctx {
-	u64 cached_phctime;
+	struct ice_phc *phc;
 	__be16 vlan_proto;
 };
 
@@ -321,7 +321,7 @@ struct ice_rx_ring {
 	union {
 		struct ice_pkt_ctx pkt_ctx;
 		struct {
-			u64 cached_phctime;
+			struct ice_phc *phc;
 			__be16 vlan_proto;
 		};
 	};
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.h b/drivers/net/ethernet/intel/ice/ice_txrx_lib.h
index 579ce56c0c3c..175f285cd4df 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.h
+++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.h
@@ -138,6 +138,6 @@ void ice_release_rx_desc(struct ice_rx_ring *rx_ring, u16 val);
 void
 ice_process_skb_fields(struct ice_rx_ring *rx_ring,
 		       union ice_32b_rx_flex_desc *rx_desc,
-		       struct sk_buff *skb);
+		       struct sk_buff *skb, bool hwts);
 
 #endif /* !_ICE_TXRX_LIB_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index 7ede9933a1ee..29be4c7c7d93 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -2,6 +2,7 @@
 // SPDX-FileCopyrightText: Copyright Red Hat
 
 #include <linux/pci.h>
+#include <linux/seqlock.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/srcu.h>
@@ -59,6 +60,8 @@ static int ice_adapter_init(void *priv, void *init_param)
 	INIT_LIST_HEAD(&adapter->ports.list);
 	mutex_init(&adapter->ptp_lock);
 
+	seqcount_latch_init(&adapter->phc.seq);
+
 	return 0;
 }
 
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index dec43c50223d..3bdce067672a 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -3338,7 +3338,6 @@ ice_set_ringparam(struct net_device *netdev, struct ethtool_ringparam *ring,
 		/* clone ring and setup updated count */
 		rx_rings[i] = *vsi->rx_rings[i];
 		rx_rings[i].count = new_rx_cnt;
-		rx_rings[i].cached_phctime = pf->ptp.cached_phc_time;
 		rx_rings[i].desc = NULL;
 		rx_rings[i].xdp_buf = NULL;
 		rx_rings[i].xdp_rxq = (struct xdp_rxq_info){ };
diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index 91c88bb7f427..2763faf783dc 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -1527,7 +1527,7 @@ static int ice_vsi_alloc_rings(struct ice_vsi *vsi)
 		ring->vsi = vsi;
 		ring->netdev = vsi->netdev;
 		ring->count = vsi->num_rx_desc;
-		ring->cached_phctime = pf->ptp.cached_phc_time;
+		ring->phc = &pf->adapter->phc;
 
 		WRITE_ONCE(vsi->rx_rings[i], ring);
 	}
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 6def9f277774..a17002266059 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5583,6 +5583,8 @@ static int ice_suspend(struct device *dev)
 		return 0;
 	}
 
+	ice_ptp_suspend(pf);
+
 	ice_setup_mc_magic_wake(pf);
 
 	ice_prepare_for_shutdown(pf);
@@ -5653,6 +5655,8 @@ static int ice_resume(struct device *dev)
 		dev_err(dev, "Reinitialize RDMA during resume failed: %d\n",
 			ret);
 
+	ice_ptp_resume(pf);
+
 	clear_bit(ICE_DOWN, pf->state);
 	/* Now perform PF reset and rebuild */
 	reset_type = ICE_RESET_PFR;
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 597aade0dbaa..f874d688af7d 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -247,10 +247,59 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
 	return ((u64)hi << 32) | lo;
 }
 
+/**
+ * ice_is_ptp_cached_time_valid - Check that PHC update time is valid
+ * @phc: PTP Hardware Clock structure
+ *
+ * Check if the PHC Hardware clock structure has been updated within the last
+ * 2 seconds. Called by the Rx hotpath to decide whether Rx timestamps should
+ * be reported or discarded.
+ *
+ * Return: True if the cached time was updated within 2 seconds, false
+ * otherwise.
+ */
+bool ice_is_ptp_cached_time_valid(struct ice_phc *phc)
+{
+	unsigned int seq, idx;
+	ktime_t update_time;
+
+	do {
+		seq = read_seqcount_latch(&phc->seq);
+		idx = seq & 0x1;
+
+		update_time = phc->update_time[idx];
+	} while (read_seqcount_latch_retry(&phc->seq, seq));
+
+	if (!update_time)
+		return false;
+
+	if (ktime_ms_delta(ktime_get_coarse_boottime(), update_time) > 2000)
+		return false;
+
+	return true;
+}
+
+static void ice_ptp_clear_update_time(struct ice_pf *pf)
+{
+	struct ice_phc *phc = &pf->adapter->phc;
+
+	if (!ice_pf_src_tmr_owned(pf))
+		return;
+
+	scoped_guard(mutex, ice_hw_to_ptp_lock(&pf->hw)) {
+		write_seqcount_latch_begin(&phc->seq);
+		phc->update_time[0] = 0;
+		write_seqcount_latch(&phc->seq);
+		phc->update_time[1] = 0;
+		write_seqcount_latch_end(&phc->seq);
+	}
+}
+
 /**
  * ice_ptp_extend_32b_ts - Convert a 32b nanoseconds timestamp to 64b
- * @cached_phc_time: recently cached copy of PHC time
+ * @phc: PTP Hardware Clock structure
  * @in_tstamp: Ingress/egress 32b nanoseconds timestamp value
+ * @rx: True if this is for an Rx timestamp
  *
  * Hardware captures timestamps which contain only 32 bits of nominal
  * nanoseconds, as opposed to the 64bit timestamps that the stack expects.
@@ -283,14 +332,39 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
  *
  * This is prevented by (a) periodically updating the cached PHC time once
  * a second, and (b) discarding any Tx timestamp packet if it has waited for
- * a timestamp for more than one second.
+ * a timestamp for more than one second. To reduce overhead, the Rx path
+ * checks whether update_time is stale once at the start of ice_clean_rx_irq.
+ *
+ * Return:
+ * * 0, if the phc->update_time is zero
+ * * 0, if !rx and the phc->update_time is stale
+ * * otherwise, the extended timestamp
  */
-static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
+static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
+				 u32 in_tstamp, bool rx)
 {
+	u64 ns, cached_phc_time;
 	u32 delta, phc_time_lo;
-	u64 ns;
+	unsigned int seq, idx;
+	ktime_t update_time;
+
+	/* Get a consistent copy of the update_time and PHC time */
+	do {
+		seq = read_seqcount_latch(&phc->seq);
+		idx = seq & 0x1;
+
+		update_time = phc->update_time[idx];
+		cached_phc_time = phc->cached_time[idx];
+	} while (read_seqcount_latch_retry(&phc->seq, seq));
+
+	/* Discard the timestamp if update_time isn't initialized */
+	if (!update_time)
+		return 0;
+
+	/* Discard the Tx hardware timestamp if update_time is stale */
+	if (!rx && ktime_ms_delta(ktime_get_coarse_boottime(), update_time) > 2000)
+		return 0;
 
-	/* Extract the lower 32 bits of the PHC time */
 	phc_time_lo = (u32)cached_phc_time;
 
 	/* Calculate the delta between the lower 32bits of the cached PHC
@@ -311,6 +385,9 @@ static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
 		ns = cached_phc_time + delta;
 	}
 
+	if (rx)
+		ice_trace(rx_hwtstamp, cached_phc_time, in_tstamp, ns);
+
 	return ns;
 }
 
@@ -334,7 +411,7 @@ static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
  * calling this function.
  *
  * Extract the 32bit nominal nanoseconds and extend them. Use the cached PHC
- * time stored in the device private PTP structure as the basis for timestamp
+ * time stored in the adapter PHC structure as the basis for timestamp
  * extension.
  *
  * See ice_ptp_extend_32b_ts for a detailed explanation of the extension
@@ -342,18 +419,17 @@ static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
  */
 static u64 ice_ptp_extend_40b_ts(struct ice_pf *pf, u64 in_tstamp)
 {
+	struct ice_phc *phc = &pf->adapter->phc;
 	const u64 mask = GENMASK_ULL(31, 0);
-	unsigned long discard_time;
+	u64 ns;
 
-	/* Discard the hardware timestamp if the cached PHC time is too old */
-	discard_time = pf->ptp.cached_phc_jiffies + msecs_to_jiffies(2000);
-	if (time_is_before_jiffies(discard_time)) {
+	ns = ice_ptp_extend_32b_ts(phc, (in_tstamp >> 8) & mask, false);
+
+	/* A value of 0 indicates the timestamp was discarded */
+	if (!ns)
 		pf->ptp.tx_hwtstamp_discarded++;
-		return 0;
-	}
 
-	return ice_ptp_extend_32b_ts(READ_ONCE(pf->ptp.cached_phc_time),
-				     (in_tstamp >> 8) & mask);
+	return ns;
 }
 
 /**
@@ -957,68 +1033,46 @@ static int ice_ptp_init_tx(struct ice_pf *pf, struct ice_ptp_tx *tx, u8 port)
 }
 
 /**
- * ice_ptp_update_cached_phctime - Update the cached PHC time values
+ * ice_ptp_update_cached_phctime - Update the cached PHC time value
  * @pf: Board specific private structure
  *
- * This function updates the system time values which are cached in the PF
- * structure and the Rx rings.
+ * Update the cached PHC time used for timestamp extension.
  *
- * This function must be called periodically to ensure that the cached value
- * is never more than 2 seconds old.
+ * This function must be called periodically by the clock owner to ensure that
+ * the timecounter or cached value is never more than 2 seconds old.
  *
- * Note that the cached copy in the PF PTP structure is always updated, even
- * if we can't update the copy in the Rx rings.
- *
- * Return:
- * * 0 - OK, successfully updated
- * * -EAGAIN - PF was busy, need to reschedule the update
+ * Context: Must hold the ice_hw_to_ptp_lock().
  */
-static int ice_ptp_update_cached_phctime(struct ice_pf *pf)
+static void ice_ptp_update_cached_phctime(struct ice_pf *pf)
 {
+	struct ice_phc *phc = &pf->adapter->phc;
 	struct device *dev = ice_pf_to_dev(pf);
-	unsigned long update_before;
+	struct ice_hw *hw = &pf->hw;
+	ktime_t now;
 	u64 systime;
-	int i;
+	s64 delta;
 
-	update_before = pf->ptp.cached_phc_jiffies + msecs_to_jiffies(2000);
-	if (pf->ptp.cached_phc_time &&
-	    time_is_before_jiffies(update_before)) {
-		unsigned long time_taken = jiffies - pf->ptp.cached_phc_jiffies;
+	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
 
-		dev_warn(dev, "%u msecs passed between update to cached PHC time\n",
-			 jiffies_to_msecs(time_taken));
+	now = ktime_get_boottime();
+	delta = ktime_ms_delta(now, phc->update_time[0]);
+	if (phc->update_time[0] && delta > 2000) {
+		dev_warn(dev, "%lld msecs passed between update to cached PHC time\n",
+			 delta);
 		pf->ptp.late_cached_phc_updates++;
 	}
 
+	write_seqcount_latch_begin(&phc->seq);
+
 	/* Read the current PHC time */
 	systime = ice_ptp_read_src_clk_reg(pf, NULL);
 
-	/* Update the cached PHC time stored in the PF structure */
-	WRITE_ONCE(pf->ptp.cached_phc_time, systime);
-	WRITE_ONCE(pf->ptp.cached_phc_jiffies, jiffies);
-
-	if (test_and_set_bit(ICE_CFG_BUSY, pf->state))
-		return -EAGAIN;
-
-	ice_for_each_vsi(pf, i) {
-		struct ice_vsi *vsi = pf->vsi[i];
-		int j;
-
-		if (!vsi)
-			continue;
-
-		if (vsi->type != ICE_VSI_PF)
-			continue;
-
-		ice_for_each_rxq(vsi, j) {
-			if (!vsi->rx_rings[j])
-				continue;
-			WRITE_ONCE(vsi->rx_rings[j]->cached_phctime, systime);
-		}
-	}
-	clear_bit(ICE_CFG_BUSY, pf->state);
-
-	return 0;
+	phc->cached_time[0] = systime;
+	phc->update_time[0] = now;
+	write_seqcount_latch(&phc->seq);
+	phc->cached_time[1] = systime;
+	phc->update_time[1] = now;
+	write_seqcount_latch_end(&phc->seq);
 }
 
 /**
@@ -1027,34 +1081,13 @@ static int ice_ptp_update_cached_phctime(struct ice_pf *pf)
  *
  * This function must be called when the cached PHC time is no longer valid,
  * such as after a time adjustment. It marks any currently outstanding Tx
- * timestamps as stale and updates the cached PHC time for both the PF and Rx
- * rings.
+ * timestamps as stale and updates the cached PHC time.
  *
- * If updating the PHC time cannot be done immediately, a warning message is
- * logged and the work item is scheduled immediately to minimize the window
- * with a wrong cached timestamp.
+ * Context: Must hold the ice_hw_to_ptp_lock().
  */
 static void ice_ptp_reset_cached_phctime(struct ice_pf *pf)
 {
-	struct device *dev = ice_pf_to_dev(pf);
-	int err;
-
-	/* Update the cached PHC time immediately if possible, otherwise
-	 * schedule the work item to execute soon.
-	 */
-	err = ice_ptp_update_cached_phctime(pf);
-	if (err) {
-		/* If another thread is updating the Rx rings, we won't
-		 * properly reset them here. This could lead to reporting of
-		 * invalid timestamps, but there isn't much we can do.
-		 */
-		dev_warn(dev, "%s: ICE_CFG_BUSY, unable to immediately update cached PHC time\n",
-			 __func__);
-
-		/* Queue the work item to update the Rx rings when possible */
-		kthread_queue_delayed_work(pf->ptp.kworker, &pf->ptp.work,
-					   msecs_to_jiffies(10));
-	}
+	ice_ptp_update_cached_phctime(pf);
 
 	/* Mark any outstanding timestamps as stale, since they might have
 	 * been captured in hardware before the time update. This could lead
@@ -1064,21 +1097,6 @@ static void ice_ptp_reset_cached_phctime(struct ice_pf *pf)
 	ice_ptp_mark_all_tx_tracker_stale(pf);
 }
 
-/**
- * ice_ptp_write_init - Set PHC time to provided value
- * @pf: Board private structure
- * @ts: timespec structure that holds the new time value
- *
- * Set the PHC time to the specified time provided in the timespec.
- */
-static int ice_ptp_write_init(struct ice_pf *pf, struct timespec64 *ts)
-{
-	u64 ns = timespec64_to_ns(ts);
-	struct ice_hw *hw = &pf->hw;
-
-	return ice_ptp_init_time(hw, ns);
-}
-
 /**
  * ice_ptp_write_adj - Adjust PHC clock time atomically
  * @pf: Board private structure
@@ -2008,14 +2026,12 @@ ice_ptp_gettimex64(struct ptp_clock_info *info, struct timespec64 *ts,
  * @info: the driver's PTP info structure
  * @ts: timespec64 structure that holds the new time value
  *
- * Set the device clock to the user input value. The conversion from timespec
- * to ns happens in the write function.
+ * Set the device clock to the user input value.
  */
 static int
 ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 {
 	struct ice_pf *pf = ptp_info_to_pf(info);
-	struct timespec64 ts64 = *ts;
 	struct ice_hw *hw = &pf->hw;
 	int err;
 
@@ -2033,8 +2049,7 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	/* Disable periodic outputs */
 	ice_ptp_disable_all_perout(pf);
 
-	err = ice_ptp_write_init(pf, &ts64);
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
+	err = ice_ptp_init_time(hw, timespec64_to_ns(ts));
 
 	if (!err)
 		ice_ptp_reset_cached_phctime(pf);
@@ -2042,6 +2057,8 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+
 	/* Recalibrate and re-enable timestamp blocks for E822/E823 */
 	if (hw->mac_type == ICE_MAC_GENERIC)
 		ice_ptp_restart_all_phy(pf);
@@ -2103,6 +2120,9 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 
 	err = ice_ptp_write_adj(pf, delta);
 
+	if (!err)
+		ice_ptp_reset_cached_phctime(pf);
+
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
@@ -2113,8 +2133,6 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 		return err;
 	}
 
-	ice_ptp_reset_cached_phctime(pf);
-
 	return 0;
 }
 
@@ -2412,28 +2430,14 @@ int ice_ptp_hwtstamp_set(struct net_device *netdev,
 u64 ice_ptp_get_rx_hwts(const union ice_32b_rx_flex_desc *rx_desc,
 			const struct ice_pkt_ctx *pkt_ctx)
 {
-	u64 ts_ns, cached_time;
 	u32 ts_high;
+	u64 ts_ns;
 
 	if (!(rx_desc->wb.time_stamp_low & ICE_PTP_TS_VALID))
 		return 0;
 
-	cached_time = READ_ONCE(pkt_ctx->cached_phctime);
-
-	/* Do not report a timestamp if we don't have a cached PHC time */
-	if (!cached_time)
-		return 0;
-
-	/* Use ice_ptp_extend_32b_ts directly, using the ring-specific cached
-	 * PHC value, rather than accessing the PF. This also allows us to
-	 * simply pass the upper 32bits of nanoseconds directly. Calling
-	 * ice_ptp_extend_40b_ts is unnecessary as it would just discard these
-	 * bits itself.
-	 */
 	ts_high = le32_to_cpu(rx_desc->wb.flex_ts.ts_high);
-	ts_ns = ice_ptp_extend_32b_ts(cached_time, ts_high);
-
-	ice_trace(rx_hwtstamp, cached_time, ts_high, ts_ns);
+	ts_ns = ice_ptp_extend_32b_ts(pkt_ctx->phc, ts_high, true);
 
 	return ts_ns;
 }
@@ -3043,20 +3047,24 @@ static void ice_ptp_periodic_work(struct kthread_work *work)
 {
 	struct ice_ptp *ptp = container_of(work, struct ice_ptp, work.work);
 	struct ice_pf *pf = container_of(ptp, struct ice_pf, ptp);
-	int err;
+	struct ice_hw *hw = &pf->hw;
 
 	if (pf->ptp.state != ICE_PTP_READY)
 		return;
 
 	ice_ptp_tspll_monitor(pf);
 
-	err = ice_ptp_update_cached_phctime(pf);
+	if (ice_pf_src_tmr_owned(pf)) {
+		mutex_lock(ice_hw_to_ptp_lock(hw));
+		ice_ptp_update_cached_phctime(pf);
+		mutex_unlock(ice_hw_to_ptp_lock(hw));
+	}
 
 	ice_ptp_maybe_trigger_tx_interrupt(pf);
 
-	/* Run twice a second or reschedule if phc update failed */
+	/* Run twice a second */
 	kthread_queue_delayed_work(ptp->kworker, &ptp->work,
-				   msecs_to_jiffies(err ? 10 : 500));
+				   msecs_to_jiffies(500));
 }
 
 /**
@@ -3145,9 +3153,6 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 
 	/* Disable source clock */
 	wr32(&pf->hw, GLTSYN_ENA(src_tmr), (u32)~GLTSYN_ENA_TSYN_ENA_M);
-
-	/* Acquire PHC and system timer to restore after reset */
-	ptp->reset_time = ktime_get_real_ns();
 }
 
 /**
@@ -3159,11 +3164,11 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
  */
 static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 {
+	struct ice_phc *phc = &pf->adapter->phc;
 	struct ice_ptp *ptp = &pf->ptp;
 	struct ice_hw *hw = &pf->hw;
-	struct timespec64 ts;
-	u64 time_diff;
 	int err;
+	u64 ns;
 
 	err = ice_ptp_init_phc(hw);
 	if (err)
@@ -3183,20 +3188,22 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	if (err)
 		goto err_unlock;
 
-	/* Write the initial Time value to PHY and LAN using the cached PHC
-	 * time before the reset and time difference between stopping and
-	 * starting the clock.
+	/* Write the initial Time value to PHY and LAN using the last known
+	 * cached PHC time and the time difference since that update.
 	 */
-	if (ptp->cached_phc_time) {
-		time_diff = ktime_get_real_ns() - ptp->reset_time;
-		ts = ns_to_timespec64(ptp->cached_phc_time + time_diff);
+	if (phc->update_time[0]) {
+		s64 delta = ktime_sub(ktime_get_boottime(), phc->update_time[0]);
+
+		ns = phc->cached_time[0] + delta;
 	} else {
-		ts = ktime_to_timespec64(ktime_get_real());
+		ns = ktime_get_real_ns();
 	}
-	err = ice_ptp_write_init(pf, &ts);
+	err = ice_ptp_init_time(hw, ns);
 	if (err)
 		goto err_unlock;
 
+	ice_ptp_reset_cached_phctime(pf);
+
 	/* Release the global hardware lock */
 	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
@@ -3258,10 +3265,57 @@ void ice_ptp_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 	return;
 
 err:
+	/* If reset failed on the clock owner, clear the update time */
+	ice_ptp_clear_update_time(pf);
+
 	ptp->state = ICE_PTP_ERROR;
 	dev_err(ice_pf_to_dev(pf), "PTP reset failed %d\n", err);
 }
 
+void ice_ptp_suspend(struct ice_pf *pf)
+{
+	struct ice_hw *hw = &pf->hw;
+
+	if (!ice_pf_src_tmr_owned(pf))
+		return;
+
+	mutex_lock(ice_hw_to_ptp_lock(hw));
+	ice_ptp_update_cached_phctime(pf);
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+}
+
+void ice_ptp_resume(struct ice_pf *pf)
+{
+	struct ice_phc *phc = &pf->adapter->phc;
+	struct ice_hw *hw = &pf->hw;
+	int err;
+	u64 ns;
+
+	if (!ice_pf_src_tmr_owned(pf))
+		return;
+
+	mutex_lock(ice_hw_to_ptp_lock(hw));
+
+	/* Write the initial Time value to PHY and LAN using the last known
+	 * cached PHC time and the time difference since that update.
+	 */
+	if (phc->update_time[0]) {
+		s64 delta = ktime_sub(ktime_get_boottime(), phc->update_time[0]);
+
+		ns = phc->cached_time[0] + delta;
+	} else {
+		ns = ktime_get_real_ns();
+	}
+	err = ice_ptp_init_time(hw, ns);
+	if (err)
+		dev_err(ice_pf_to_dev(pf), "Failed to initialize PTP time during resume, err %pe\n",
+			ERR_PTR(err));
+
+	ice_ptp_reset_cached_phctime(pf);
+
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+}
+
 static void ice_ptp_setup_adapter(struct ice_pf *pf)
 {
 	pf->adapter->ctrl_pf = pf;
@@ -3356,7 +3410,6 @@ int ice_ptp_clock_index(struct ice_pf *pf)
 static int ice_ptp_init_owner(struct ice_pf *pf)
 {
 	struct ice_hw *hw = &pf->hw;
-	struct timespec64 ts;
 	int err;
 
 	err = ice_ptp_init_phc(hw);
@@ -3380,12 +3433,13 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 	if (err)
 		goto err_unlock;
 
-	ts = ktime_to_timespec64(ktime_get_real());
 	/* Write the initial Time value to PHY and LAN */
-	err = ice_ptp_write_init(pf, &ts);
+	err = ice_ptp_init_time(hw, ktime_get_real_ns());
 	if (err)
 		goto err_unlock;
 
+	ice_ptp_reset_cached_phctime(pf);
+
 	/* Release the global hardware lock */
 	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
@@ -3588,6 +3642,7 @@ void ice_ptp_init(struct ice_pf *pf)
 	ptp->kworker = NULL;
 	mutex_destroy(&ptp->port.ps_lock);
 err_exit:
+	ice_ptp_clear_update_time(pf);
 	/* Keep ICE_PTP_UNINIT state to avoid ambiguity at driver unload
 	 * and to avoid duplicated resources release.
 	 */
@@ -3622,6 +3677,7 @@ void ice_ptp_release(struct ice_pf *pf)
 			pf->ptp.kworker = NULL;
 		}
 		mutex_destroy(&pf->ptp.port.ps_lock);
+		ice_ptp_clear_update_time(pf);
 
 		pf->ptp.state = ICE_PTP_UNINIT;
 		return;
@@ -3655,4 +3711,6 @@ void ice_ptp_release(struct ice_pf *pf)
 		kthread_destroy_worker(pf->ptp.kworker);
 		pf->ptp.kworker = NULL;
 	}
+
+	ice_ptp_clear_update_time(pf);
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index 3166055bc26a..fe9b604a8303 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -954,6 +954,7 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
 	u32 cnt = rx_ring->count;
 	u32 xdp_xmit = 0;
 	bool failure;
+	bool hwts;
 
 	libeth_xdp_init_buff(xdp, &rx_ring->xdp, &rx_ring->xdp_rxq);
 
@@ -963,6 +964,9 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
 		cached_ntu = xdp_ring->next_to_use;
 	}
 
+	hwts = rx_ring->ptp_rx &&
+		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
+
 	/* start the loop to process Rx packets bounded by 'budget' */
 	while (likely(total_rx_pkts < (unsigned int)budget)) {
 		union ice_32b_rx_flex_desc *rx_desc;
@@ -1057,7 +1061,7 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
 		xdp->data = NULL;
 
 		/* populate checksum, VLAN, and protocol */
-		ice_process_skb_fields(rx_ring, rx_desc, skb);
+		ice_process_skb_fields(rx_ring, rx_desc, skb, hwts);
 
 		ice_trace(clean_rx_irq_indicate, rx_ring, rx_desc, skb);
 		/* send completed skb up the stack */
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
index 19307086c238..57441a03dc8a 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
@@ -207,6 +207,7 @@ static u16 ice_get_ptype(const union ice_32b_rx_flex_desc *rx_desc)
  * @rx_ring: Rx descriptor ring packet is being transacted on
  * @rx_desc: pointer to the EOP Rx descriptor
  * @skb: pointer to current skb being populated
+ * @hwts: True if Rx hardware timestamp should be captured
  *
  * This function checks the ring, descriptor, and packet information in
  * order to populate the hash, checksum, VLAN, protocol, and
@@ -215,7 +216,7 @@ static u16 ice_get_ptype(const union ice_32b_rx_flex_desc *rx_desc)
 void
 ice_process_skb_fields(struct ice_rx_ring *rx_ring,
 		       union ice_32b_rx_flex_desc *rx_desc,
-		       struct sk_buff *skb)
+		       struct sk_buff *skb, bool hwts)
 {
 	u16 ptype = ice_get_ptype(rx_desc);
 	u16 vlan_tci;
@@ -242,7 +243,7 @@ ice_process_skb_fields(struct ice_rx_ring *rx_ring,
 	if (rx_ring->vlan_proto && ice_get_vlan_tci(rx_desc, &vlan_tci))
 		__vlan_hwaccel_put_tag(skb, rx_ring->vlan_proto, vlan_tci);
 
-	if (rx_ring->ptp_rx)
+	if (hwts)
 		ice_ptp_rx_hwts_to_skb(rx_ring, rx_desc, skb);
 }
 
@@ -512,6 +513,9 @@ static int ice_xdp_rx_hw_ts(const struct xdp_md *ctx, u64 *ts_ns)
 
 	rx_ring = libeth_xdp_buff_to_rq(xdp_ext, typeof(*rx_ring), xdp_rxq);
 
+	if (!ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc))
+		return -ENODATA;
+
 	*ts_ns = ice_ptp_get_rx_hwts(xdp_ext->desc,
 				     &rx_ring->pkt_ctx);
 	if (!*ts_ns)
diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 44b0f7c54c8e..df9e634164fd 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -583,6 +583,7 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring,
 	u32 cnt = rx_ring->count;
 	bool failure = false;
 	int entries_to_alloc;
+	bool hwts;
 
 	/* ZC patch is enabled only when XDP program is set,
 	 * so here it can not be NULL
@@ -590,6 +591,9 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring,
 	xdp_prog = READ_ONCE(rx_ring->xdp_prog);
 	xdp_ring = rx_ring->xdp_ring;
 
+	hwts = rx_ring->ptp_rx &&
+		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
+
 	while (likely(total_rx_packets < (unsigned int)budget)) {
 		union ice_32b_rx_flex_desc *rx_desc;
 		unsigned int size, xdp_res = 0;
@@ -676,7 +680,7 @@ int ice_clean_rx_irq_zc(struct ice_rx_ring *rx_ring,
 		total_rx_bytes += skb->len;
 		total_rx_packets++;
 
-		ice_process_skb_fields(rx_ring, rx_desc, skb);
+		ice_process_skb_fields(rx_ring, rx_desc, skb, hwts);
 		napi_gro_receive(&rx_ring->q_vector->napi, skb);
 	}
 

-- 
2.56.1.663.g77904e546de3

