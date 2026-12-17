Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD1606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kwBADNIL;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZY8F0jql
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FC9282249;
	Thu, 17 Dec 2026 21:21:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X19aWg1lFL_B; Thu, 17 Dec 2026 21:21:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34BB58227D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797542462;
	b=cyRULow8pAwx9+BbmH9fst2rL2FWSeUNZ3RWMhzaNjaiENfx87zEeiM9u72N8lQD4cQJ
	 YdajCCxk7D1UAAuJnwDR6MLCmj72a8MgBzc3plYsPe0rLQTz34aENZCee5xRpBvgdHq8C
	 UgXQLbqQjmHzh2hZeYPgc7jyVSUEzw2dK60V0JtxWaqBqzBLNgLKF/f/qADM6QU+ZS6Db
	 za27yMntGN4O7r0wHDiR9AHGUzHvCkIRX22vsme/orl7c1baiI9Haf7FlCZMAkcPSNTBo
	 EuCl2fK6XGl4fPJmK5MPOmTfIjojaB4FgrN2PfjWJxxa91vrtKwVIsfDC2X6dCSG9bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797542462;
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
	bh=TTMZmbzcPjQVeSuy+5IqJVSnoRDtA6Uqan7tdeaqmeQ=;
	b=cqhyCKMF6CJ+kQWuyncZNOYtocGzWotuYCCsP8cqeBO3S/bINQ/PeicQvYFmG7YcQYZw
	 /P6jNizVidi/jzw+fLx+OMswU6I896XTTHXOxFtd8PEjs7Rj/9cjggQEX+qPpASUZz1qM
	 SW9jJhNikKQ1XHCCRvCVmvFLIrZPGcBjvfrA/gPc6IiJBGOQCHEztYPZ60h7byLAhJKIp
	 X32Llp6fcgbvlfpiQuAueYLFAJOwQ+g0EQl/bxRDdDoeTAuq4vijuhhL6tQkEAiaAUfCn
	 dJ1npWUUoTk2vND/woyL5AJoaD0DBveQ/7pDVa2jYls8rAzzeq9CzEo+cLh1pVanrGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797542462;
	bh=TTMZmbzcPjQVeSuy+5IqJVSnoRDtA6Uqan7tdeaqmeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kwBADNILvZtwrQxCVgZeXzr/3/pA9Q0Qy3eQUbw3uU4AlKKuecSfKAPHeDU3TgbRn
	 kB08OFEOTjHsZXmA7NXdC1MoPXKFQ/1t9ziScasE+sV6T5M34nsKp8P/m/XHQL6RK6
	 GwInA+YFrcmX5KF15oQqfDkucGdcmlAFXd9HXv5un6ZdejGHnNZ7jOwYeFrSCTZG59
	 pBms8s9khc3e58lGuXSVOreNmeXc2P9agqNoeLqX/X8uCDepIbwgkSs2mto5ymSbY/
	 2/vgtX0jE4fAOltJj8YYkRU1/9bLX2fI2mEoMNB2BdmJ1kC5BTGxkbQLzpNZGCNdS9
	 cHcMnu7thqRkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34BB58227D;
	Thu, 17 Dec 2026 21:21:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 50DE5111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D46C60BB9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sP92ASC7W96s for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 031CF60833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ZY8F0jql
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 031CF60833
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797542455; x=1829078455;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=TTMZmbzcPjQVeSuy+5IqJVSnoRDtA6Uqan7tdeaqmeQ=;
 b=ZY8F0jqlxBGXgSAPi3tNhME82DGd5l5FDE0j7xIk5WrQwtQ17BrXChJ6
 tr57W22Zx0Mx+cd094nPCFdcsNpREo1of0gax8aAovoftsCLu3L8Fkgci
 bDOPcaz5Rr91gawcBg/oSqu2H27Amlg9VRwFd3oSwbf55JHVr2KASaCby
 3l4MfARcif51DlK/Jh3LRKuEYdb6zjF12C8M6Xd8XLdVftNR196cup7fL
 S/7QC4bB7S/XoPfQBZNM6htQpT5YjOFkXHBmWB7lPxEnrkUUDSPz4ei16
 r1mmuHpeXJxWF4N9SlcOMpHqPv4U4YKD8l97CyzZeI5Crg+YKhmMuC4fA Q==;
X-CSE-ConnectionGUID: zTz5SkLqSo2OAxkm+M63Mw==
X-CSE-MsgGUID: gsfkcIw+Qjqur7WdP/wJ0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6690351"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6690351"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:51 -0800
X-CSE-ConnectionGUID: mNbocqJpSm+7/llLpEVckA==
X-CSE-MsgGUID: XVuu1XZaQ16TlZ8pZy3g0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17953549"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:20:50 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Thu, 17 Dec 2026 13:20:37 -0800
Subject: [PATCH iwl-next v7 5/8] ice: use struct timecounter for E825
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-jk-e825-e830-timecounter-v7-5-b2071436060a@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=39349;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=Fj7BDGm77nSTricySbhkRSxmVoLCnS+wf21U3kEKNTQ=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyVIK0Un71zTwce3m7+sa91dVOTZr37ruD/PmI/+g25J
 m+5naLaUcrCIMbFICumyKLgELLyuvGEMK03znIwc1iZQIYwcHEKwEQ0dzP8U9M03LUhvNXmDG+P
 14nlp230rvvUX+gz6Y294J6+unZSJyPD7t7TLT//eOyXcivmuenwpyw9K/zURK73Ue4N+jb2S7i
 YAA==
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

The ice driver maintains PTP clock time in the MAC with a 96-bit register.
Timestamps are captured in the PHY which only stores 64 bits, only
including the lower 32-bits of nanoseconds. The driver performs clock
adjustments using a hardware timer command mechanism, where the clock
adjustment is programmed into shadow registers in both the MAC and PHY, and
then a timer command is initiated to synchronously update the timers.

Since the PHY only maintains the lower 32 bits of nanoseconds, adjustments
are also limited such that the maximum atomic adjustment is ~2.1 seconds
(2^31-1 nanoseconds).

For large offsets, the driver uses a non-atomic flow where the current time
is read, an adjustment is applied in software, and then written back. This
necessarily loses some elapsed time, which applications must deal with. For
particular servo configurations, where the parameters are tuned for a very
slow servo, this error can take a long time to finish correction.

Worst, on E825 in specific, the adjustment in the PHY does not always work
reliably. The reason for this is subtle, and is a quirk of how the
timestamps are actually generated. The timestamps for Tx and Rx packets
come from the PCS timer rather than directly from the PHY timer. The PCS
timer is derived from internal PHY signaling.

To keep the PCS timer and PHY timer in sync, every few cycles (testing
seems to indicate every 8 cycles) the PHY timer is copied to the PCS timer.
On other cycles, the PCS timer is incremented by a value determined from
the PCS clock rate.

Crucially, the copy of the PHY timer is skipped if the current value of the
PHY timer is lower than the PCS timer (*and* on this cycle the regular PCS
clock increment is also skipped).

During normal operation, the PCS timer will tick from its own source for 7
ticks then copy the PCS timer. If the PCS timer is slightly ahead, then PHY
timer update is skipped, and the PCS timer skips an update every 8 clock
cycles until it is back in alignment with the PHY timer.

Unfortunately, this hardware logic did not take into account manual
adjustments to the PHY. If the PHY timer is adjusted backwards, (or if a
forward adjustment causes the PHY timer to overflow), the PHY to PCS sync
will not occur again until the PCS timer wraps back around to zero. In the
worst case, an adjustment could land the PHY timer to just below the PCS
timer just after it wraps around. PHY to PCS syncs would stop for ~3.6
seconds.

During this time, the Tx and Rx timestamps will read from the PCS timer.
These timestamps will be fed into the timestamp extension algorithm which
will produce incoherent results, and data will be fed into the PTP
application servo. During the invalid window, faulty timestamps will cause
the servo to steer incorrectly, likely away from the true target time.
After the PCS timer synchronizes again, the timestamps will return to
normal. However, the servo may have steered the clock incorrectly. In
default ptp4l configurations, direct clock adjustment is only performed
once during startup. This forces the application to use frequency slewing
to correct any remaining offset. With slow servo parameters, this can take
a *very* long time. In some setups, we had reports of taking several
minutes to nearly an hour before stabilizing, and in some configurations
the servo was unable to ever recover. Note that this issue with the PCS
synchronization happens regardless of *how* the PHY timer is set, either
with the ICE_PTP_ADJ_TIME or ICE_PTP_INIT_TIME.

Note that adjustments work properly on the MAC timer, and indeed on the
first-layer PHY timer value that the driver can read over the sideband
queue. Only the PCS timer (which is inaccessible to the driver) fails to
adjust. This made tracking the precise origin of the failure difficult.

To handle this, the most robust solution is to simply not adjust the
hardware clock directly. The kernel already has struct timecounter and
struct cyclecounter for representing hardware counters that cannot handle
64-bits of precision. Indeed, the PHY timer already is only 32 bits, and
ice has used its own custom logic in ice_ptp_extend_32b_ts to extend
timestamps without using a timecounter.

This makes switching to a timecounter fairly straight forward in most
cases. However, directly switching to timecounter would affect many product
families and devices. Only the E825 family is known to have the PCS timer
issues. In particular, the VF PTP Rx timestamping requires modifications to
the virtchnl interface for it to work properly with the timecounter. That
work would require significant development which would delay fixing the
E825 issues.

For now, only switch to the timecounter for E825, while leaving the rest of
the devices alone. Once the timecounter work has stabilized and all
remaining gaps (including VF Rx timestamping) are ready, we plan to switch
all devices to the timecounter mode in the future for consistency and to
address the limitations of the hardware adjustment logic mentioned above.
However, for now limiting to E825 will limit the scope of potential known
and unknown regressions on legacy deployments.

The timecounter and cyclecounter are embedded within the recently
introduced ice_phc structure. They are initialized as part of ice_adapter.
Locking and concurrency requirements for access are a bit awkward. The
timestamps are extended from multiple places including the Rx hotpath, the
Tx IRQ function, and the Tx IRQ thread function. The timecounter is updated
as part of .adjtime and .settime64 callbacks, as well as periodically from
the clock owner kworker. The updates are expected to be rare relative to
reads, and we want to avoidt  a global lock on the readers.

As with the legacy flow, writers will first perform the update on the first
timecounter, then latch and finish by copying the values from the first
counter to the second. Readers that preempt the writer will be directed to
the non-modified copy and see a clean status. If the writer preempts the
reader, then the sequence counter is invalid and the reader will re-try.

With the exception of ice_ptp_extend_32b_ts(), the reader and writer logic
are embedded in helper functions to enable handling of the seqcount_latch_t
logic. For timestamp extension, the sequence counter is handled specially
in order to correctly handle the update_time in addition to the
timecounter.

In most places, the timecounter is a drop-in replacement for existing
logic, including using ice_phc_init instead of ice_ptp_write_init and
ice_phc_adjtime instead of ice_ptp_write_adj.

The ice_ptp_update_cached_phctime will conditionally handle whether to
update the cached_time value, or perform a timecounter_read(). To minimize
the risk of contention, this is the only place which actually performs a
timecounter_read(). In this way, only the periodic thread and the actual
modifications through reset, .settime64 and .adjtime need the writer lock.

All other accesses to time values use ice_phc_get_phase() when
phc->use_timecounter is enabled, ensuring that the timecounter phase offset
is handled, including external timestamp events, cross timestamping, and
periodic output signals.

For the .gettimex64 callback provide a timecounter specific implementation.
Read the GLTSYN_TIME_L register and use timecounter_cyc2time to convert it,
avoiding the need to read GLTSYN_TIME_H.

The SO_TX_TIME needs to compensate for the timecounter phase and uses
ice_phc_get_phase() which computes the difference between the cycle_last
and nsec fields. Note that the cyclecounter mask is 32bits to allow
extending the shorter PHY timestamps. However, the cyclecounter still reads
and reports the "full" 64 bit value from the MAC. This is important since
phase adjustments need to convert from the timecounter to the MAC timer
which keeps counting the higher bits after a rollover. Fixing SO_TX_TIME is
not strictly necessary, since only E830 supports it and E830 does not yet
use the timecounter. However, extending the logic to support timecounter
now is simple and removes the risk of forgetting to fix it when E830 is
converted in the future.

Periodic output signal programming is a slightly tricky conversion:
The ice_ptp_cfg_perout() function programs the SDP output signals. For
timecounter, the clk time is adjusted using ice_phc_get_phase to convert to
the timecounter domain. Then, the timecounter phase is subtracted from the
requested start time. This works because the MAC timer still maintains the
full 96 bits, so even if it overflows, we can still reliably program start
times more than 4 seconds in the future.

Finally, VF PTP features are disabled for the devices using the
timecounter (currently only E825). To support this feature, the virtchnl
interface must be extended to handle the timecounter phase appropriately
which will require its own development work including modification to the
VF driver. This is being investigated and planned in the future, and will
be a requirement before we enable timecounter mode for any other device
family.

Careful readers may note that the driver still performs ICE_PTP_ADJ_TIME on
the PHY timers after a device reset and when the PHY needs to be
reinitialized at link up. The PHY must be adjusted to align with the MAC
time in order for timestamps to be accurate. These adjustments are safe
because the PHY restart procedure performs a PHY soft reset which forces
the PHY to reinitialize to zero, and then be forward corrected as part of
the ice_sync_phy_timer_eth56g() procedure. The soft reset was introduced as
part of commit 24e335fff462 ("ice: E825: perform a soft reset when starting
the PHY timer").

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_adapter.h   |  17 ++
 drivers/net/ethernet/intel/ice/ice_ptp.h       |  12 +
 drivers/net/ethernet/intel/ice/ice_trace.h     |  18 +-
 drivers/net/ethernet/intel/ice/ice_txrx.h      |   1 +
 drivers/net/ethernet/intel/ice/ice_adapter.c   |  25 +-
 drivers/net/ethernet/intel/ice/ice_ptp.c       | 376 +++++++++++++++++++++++--
 drivers/net/ethernet/intel/ice/ice_txrx.c      |   7 +
 drivers/net/ethernet/intel/ice/virt/virtchnl.c |   7 +-
 8 files changed, 428 insertions(+), 35 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index 57e7f05ad294..a3def47bafa3 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -9,6 +9,7 @@
 #include <linux/seqlock.h>
 #include <linux/srcu.h>
 #include <linux/spinlock_types.h>
+#include <linux/timecounter.h>
 
 #include <net/devlink.h>
 
@@ -39,6 +40,16 @@ struct ice_port_list {
  * struct ice_phc - PTP Hardware Clock fields
  *
  * Structure used for handling the timestamp extension logic for this device.
+ * Devices will either use the legacy timestamp extension logic or
+ * a timecounter, not both.
+ *
+ * For simplicity, the timecounter fields are initialized as part of creating
+ * the ice_adapter regardless of whether the device will actually use them.
+ *
+ * struct timecounter fields:
+ * @tc: timecounter representing the current time. Accessed via seq to allow
+ *      lockless readers during updates.
+ * @cc: cyclecounter underlying the timecounter
  *
  * Legacy timestamp extension fields:
  * @cached_time: Cached copy of the PHC time for timestamp extension
@@ -47,6 +58,7 @@ struct ice_port_list {
  * @update_time: Monotonic time when PHC was last updated
  * @seq: seqcount_latch_t used to protect readers, directing them to the
  *       secondary copy during an update.
+ * @use_timecounter: if true, the device uses the timecounter
  *
  * Readers are lockless and rely on the latched sequence counter for
  * a consistent view of the most recent update, even if they interrupt
@@ -56,12 +68,17 @@ struct ice_port_list {
  * periodic task cannot race with clock adjustment callbacks.
  */
 struct ice_phc {
+	/* struct timecounter fields */
+	struct timecounter tc[2];
+	struct cyclecounter cc;
+
 	/* Legacy timestamp extension fields */
 	u64 cached_time[2];
 
 	/* General fields */
 	ktime_t update_time[2];
 	seqcount_latch_t seq;
+	bool use_timecounter;
 };
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.h b/drivers/net/ethernet/intel/ice/ice_ptp.h
index db1aac11cd0a..042106821ebf 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.h
@@ -324,6 +324,8 @@ irqreturn_t ice_ptp_ts_irq(struct ice_pf *pf);
 bool ice_ptp_tx_tstamps_pending(struct ice_pf *pf);
 u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
 			     struct ptp_system_timestamp *sts);
+u64 ice_ptp_read_cycles(struct cyclecounter *cc);
+s64 ice_phc_get_phase(struct ice_phc *phc);
 
 u64 ice_ptp_get_rx_hwts(const union ice_32b_rx_flex_desc *rx_desc,
 			const struct ice_pkt_ctx *pkt_ctx);
@@ -381,6 +383,16 @@ static inline u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
 	return 0;
 }
 
+static inline u64 ice_ptp_read_cycles(struct cyclecounter *cc)
+{
+	return 0;
+}
+
+static inline s64 ice_phc_get_phase(struct ice_phc *phc)
+{
+	return 0;
+}
+
 static inline u64
 ice_ptp_get_rx_hwts(const union ice_32b_rx_flex_desc *rx_desc,
 		    const struct ice_pkt_ctx *pkt_ctx)
diff --git a/drivers/net/ethernet/intel/ice/ice_trace.h b/drivers/net/ethernet/intel/ice/ice_trace.h
index 7c43683a77d4..40c710a1d8b7 100644
--- a/drivers/net/ethernet/intel/ice/ice_trace.h
+++ b/drivers/net/ethernet/intel/ice/ice_trace.h
@@ -263,19 +263,27 @@ DEFINE_TX_TSTAMP_OP_EVENT(ice_tx_tstamp_complete);
 
 /* Trace event for Rx timestamp */
 TRACE_EVENT(ice_rx_hwtstamp,
-	    TP_PROTO(u64 cached_time, u32 ts_high, u64 ts_ns),
+	    TP_PROTO(int timecounter, u64 cycle_last, u64 nsec,
+		     u64 cached_time, u32 ts_high, u64 ts_ns),
 
-	    TP_ARGS(cached_time, ts_high, ts_ns),
+	    TP_ARGS(timecounter, cycle_last, nsec, cached_time, ts_high, ts_ns),
 
-	    TP_STRUCT__entry(__field(u64, cached_time)
+	    TP_STRUCT__entry(__field(int, timecounter)
+			     __field(u64, cycle_last)
+			     __field(u64, nsec)
+			     __field(u64, cached_time)
 			     __field(u32, ts_high)
 			     __field(u64, ts_ns)),
 
-	    TP_fast_assign(__entry->cached_time = cached_time;
+	    TP_fast_assign(__entry->timecounter = timecounter;
+			   __entry->cycle_last = cycle_last;
+			   __entry->nsec = nsec;
+			   __entry->cached_time = cached_time;
 			   __entry->ts_high = ts_high;
 			   __entry->ts_ns = ts_ns;),
 
-	    TP_printk("cached_time=%llu ts_high=%u ts_ns=%llu",
+	    TP_printk("timecounter=%d cycle_last=%llu nsec=%llu cached_time=%llu ts_high=%u ts_ns=%llu",
+		      __entry->timecounter, __entry->cycle_last, __entry->nsec,
 		      __entry->cached_time, __entry->ts_high, __entry->ts_ns)
 );
 
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.h b/drivers/net/ethernet/intel/ice/ice_txrx.h
index 83a34322e0d3..095513c22ebc 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.h
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.h
@@ -266,6 +266,7 @@ enum ice_dynamic_itr {
 /* descriptor ring, associated with a VSI */
 struct ice_tstamp_ring {
 	struct ice_tx_ring *tx_ring;	/* Backreference to associated Tx ring */
+	struct ice_phc *phc;
 	dma_addr_t dma;			/* physical address of ring */
 	struct rcu_head rcu;            /* to avoid race on free */
 	u8 __iomem *tail;
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index 29be4c7c7d93..469b1fa86e11 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -15,6 +15,17 @@
 #define ICE_ADAPTER_INDEX_E825C	\
 	(ICE_DEV_ID_E825C_BACKPLANE | ICE_ADAPTER_FIXED_INDEX)
 
+static bool ice_adapter_use_timecounter(const struct ice_hw *hw)
+{
+	switch (hw->mac_type) {
+	case ICE_MAC_GENERIC_3K_E825:
+		return true;
+	default:
+		/* Keep legacy approach for other device families */
+		return false;
+	}
+}
+
 static u64 ice_adapter_index(struct pci_dev *pdev)
 {
 	switch (pdev->device) {
@@ -39,6 +50,7 @@ static u64 ice_adapter_index(struct pci_dev *pdev)
 
 static int ice_adapter_init(void *priv, void *init_param)
 {
+	const struct ice_hw *hw = init_param;
 	struct ice_adapter *adapter = priv;
 	struct devlink *devlink;
 	int err;
@@ -60,8 +72,18 @@ static int ice_adapter_init(void *priv, void *init_param)
 	INIT_LIST_HEAD(&adapter->ports.list);
 	mutex_init(&adapter->ptp_lock);
 
+	adapter->phc.cc.mask = CYCLECOUNTER_MASK(32);
+	adapter->phc.cc.mult = 1;
+	adapter->phc.cc.shift = 0;
+	adapter->phc.cc.read = ice_ptp_read_cycles;
+
+	timecounter_init(&adapter->phc.tc[0], &adapter->phc.cc, 0);
+	timecounter_init(&adapter->phc.tc[1], &adapter->phc.cc, 0);
+
 	seqcount_latch_init(&adapter->phc.seq);
 
+	adapter->phc.use_timecounter = ice_adapter_use_timecounter(hw);
+
 	return 0;
 }
 
@@ -98,6 +120,7 @@ static const struct devlink_ops ice_adapter_devlink_ops = {
  */
 struct ice_adapter *ice_adapter_get(struct pci_dev *pdev)
 {
+	struct ice_pf *pf = pci_get_drvdata(pdev);
 	struct ice_adapter *adapter;
 	struct devlink *devlink;
 	char devlink_id[32];
@@ -106,7 +129,7 @@ struct ice_adapter *ice_adapter_get(struct pci_dev *pdev)
 	index = ice_adapter_index(pdev);
 	snprintf(devlink_id, sizeof(devlink_id), "ice:%llx", index);
 	devlink = devlink_shd_get(devlink_id, &ice_adapter_devlink_ops,
-				  sizeof(*adapter), NULL, pdev->dev.driver);
+				  sizeof(*adapter), &pf->hw, pdev->dev.driver);
 	if (IS_ERR(devlink))
 		return ERR_CAST(devlink);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 65a8846b9350..c5ef49780e62 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -295,6 +295,129 @@ static void ice_ptp_clear_update_time(struct ice_pf *pf)
 	}
 }
 
+/**
+ * ice_ptp_read_cycles - cyclecounter read() callback function
+ * @cc: the hardware cycle counter structure
+ *
+ * Read the PHC time via ice_ptp_read_src_clk_reg() and report it for use
+ * within timecounter_read() and timecounter_init().
+ *
+ * Although the cycle counter is masked to 32-bits for timestamp extension,
+ * this still reports the full 64-bit time to enable determining the phase
+ * difference between the PHC hardware value and the timecounter properly.
+ *
+ * Return: The current PHC timer value from the hardware on success.
+ *         Since failure cannot be meaningfully reported, return the previous
+ *         cycle_last value when unable to access the device.
+ */
+u64 ice_ptp_read_cycles(struct cyclecounter *cc)
+{
+	struct ice_adapter *adapter;
+	struct ice_phc *phc;
+	struct ice_pf *pf;
+	u64 time;
+
+	phc = container_of(cc, struct ice_phc, cc);
+	adapter = container_of(phc, struct ice_adapter, phc);
+
+	pf = adapter->ctrl_pf;
+	if (!pf)
+		return phc->tc[0].cycle_last;
+
+	time = ice_ptp_read_src_clk_reg(pf, NULL);
+
+	/* This function should only be called as part of timecounter_read() or
+	 * timecounter_init(). With the exception of the adapter structure
+	 * initialization, these are always under write_seqcount_latch_begin()
+	 * updating the first copy of the timecounter.
+	 */
+	phc->update_time[0] = ktime_get_boottime();
+	return time;
+}
+
+/**
+ * ice_phc_get_phase - Determine timecounter phase offset
+ * @phc: pointer to the PHC structure
+ *
+ * Compute the phase difference between the timecounter and the current
+ * hardware clock value. Note that the cycle counter reports the full
+ * 64-bits of nanoseconds, so this computes the phase difference between the
+ * timecounter and the full MAC timer which keeps counting after the lower
+ * 32-bits of GLTSYN_TIME_L overflow.
+ *
+ * Return: phase difference between the timecounter and the MAC timer.
+ */
+s64 ice_phc_get_phase(struct ice_phc *phc)
+{
+	unsigned int seq, idx;
+	s64 phase;
+
+	do {
+		seq = read_seqcount_latch(&phc->seq);
+		idx = seq & 0x1;
+
+		phase = phc->tc[idx].nsec - phc->tc[idx].cycle_last;
+	} while (read_seqcount_latch_retry(&phc->seq, seq));
+
+	return phase;
+}
+
+/**
+ * ice_phc_init - Initialize PHC timecounter to new start value
+ * @phc: pointer to the PHC structure
+ * @init_tstamp: New initial value for the timecounter
+ *
+ * Initialize the PHC timecounter to a new offset. The latched sequence
+ * counter is used to ensure readers get a consistent view of the timecounter
+ * phase. We always pass the same cyclecounter structure, so the mask, frac,
+ * and cc fields always remain the same, and only the cycle_last and nsec
+ * fields must be propagated to the secondary structure.
+ */
+static void ice_phc_init(struct ice_phc *phc, u64 init_tstamp)
+{
+	struct ice_adapter *adapter =
+		container_of(phc, struct ice_adapter, phc);
+
+	lockdep_assert_held(&adapter->ptp_lock);
+
+	write_seqcount_latch_begin(&phc->seq);
+	timecounter_init(&phc->tc[0], &phc->cc, init_tstamp);
+	write_seqcount_latch(&phc->seq);
+	/* Update the secondary copy */
+	phc->tc[1].cycle_last = phc->tc[0].cycle_last;
+	phc->tc[1].nsec = phc->tc[0].nsec;
+	phc->update_time[1] = phc->update_time[0];
+	write_seqcount_latch_end(&phc->seq);
+}
+
+/**
+ * ice_phc_adjtime - Adjust PHC timecounter by delta
+ * @phc: pointer to the PHC structure
+ * @delta: the delta to adjust by
+ *
+ * Adjust the PHC timecounter offset by the provided delta. The latched
+ * sequence counter is used to ensure readers get a consistent view of the
+ * timecounter phase. The frac, mask, and cc fields always remain their
+ * initial values, so only cycle_last and nsec need to be propagated to the
+ * secondary timecounter structure.
+ */
+static void ice_phc_adjtime(struct ice_phc *phc, s64 delta)
+{
+	struct ice_adapter *adapter =
+		container_of(phc, struct ice_adapter, phc);
+
+	lockdep_assert_held(&adapter->ptp_lock);
+
+	write_seqcount_latch_begin(&phc->seq);
+	timecounter_adjtime(&phc->tc[0], delta);
+	write_seqcount_latch(&phc->seq);
+	/* Update the secondary copy */
+	phc->tc[1].cycle_last = phc->tc[0].cycle_last;
+	phc->tc[1].nsec = phc->tc[0].nsec;
+	phc->update_time[1] = phc->update_time[0];
+	write_seqcount_latch_end(&phc->seq);
+}
+
 /**
  * ice_ptp_extend_32b_ts - Convert a 32b nanoseconds timestamp to 64b
  * @phc: PTP Hardware Clock structure
@@ -306,6 +429,12 @@ static void ice_ptp_clear_update_time(struct ice_pf *pf)
  * Note that the captured timestamp values may be 40 bits, but the lower
  * 8 bits are sub-nanoseconds and generally discarded.
  *
+ * For devices which use the timecounter, use timecounter_cyc2time to
+ * convert the 32-bit hardware timestamp in cycles to the full 64-bit
+ * nanoseconds.
+ *
+ * For other devices not using the timecounter:
+ *
  * Extend the 32bit nanosecond timestamp using the following algorithm and
  * assumptions:
  *
@@ -343,7 +472,7 @@ static void ice_ptp_clear_update_time(struct ice_pf *pf)
 static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
 				 u32 in_tstamp, bool rx)
 {
-	u64 ns, cached_phc_time;
+	u64 ns, cached_phc_time, cycle_last, nsec;
 	u32 delta, phc_time_lo;
 	unsigned int seq, idx;
 	ktime_t update_time;
@@ -354,7 +483,14 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
 		idx = seq & 0x1;
 
 		update_time = phc->update_time[idx];
-		cached_phc_time = phc->cached_time[idx];
+
+		if (phc->use_timecounter) {
+			cycle_last = phc->tc[idx].cycle_last;
+			nsec = phc->tc[idx].nsec;
+			ns = timecounter_cyc2time(&phc->tc[idx], in_tstamp);
+		} else {
+			cached_phc_time = phc->cached_time[idx];
+		}
 	} while (read_seqcount_latch_retry(&phc->seq, seq));
 
 	/* Discard the timestamp if update_time isn't initialized */
@@ -365,6 +501,14 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
 	if (!rx && ktime_ms_delta(ktime_get_coarse_boottime(), update_time) > 2000)
 		return 0;
 
+	/* The timestamp was already converted for timecounter mode */
+	if (phc->use_timecounter) {
+		if (rx)
+			ice_trace(rx_hwtstamp, phc->use_timecounter,
+				  cycle_last, nsec, 0, in_tstamp, ns);
+		return ns;
+	}
+
 	phc_time_lo = (u32)cached_phc_time;
 
 	/* Calculate the delta between the lower 32bits of the cached PHC
@@ -386,7 +530,8 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
 	}
 
 	if (rx)
-		ice_trace(rx_hwtstamp, cached_phc_time, in_tstamp, ns);
+		ice_trace(rx_hwtstamp, phc->use_timecounter,
+			  0, 0, cached_phc_time, in_tstamp, ns);
 
 	return ns;
 }
@@ -1036,7 +1181,8 @@ static int ice_ptp_init_tx(struct ice_pf *pf, struct ice_ptp_tx *tx, u8 port)
  * ice_ptp_update_cached_phctime - Update the cached PHC time value
  * @pf: Board specific private structure
  *
- * Update the cached PHC time used for timestamp extension.
+ * For devices that use a timecounter structure, update the timecounter.
+ * Otherwise, update the cached PHC time used for timestamp extension.
  *
  * This function must be called periodically by the clock owner to ensure that
  * the timecounter or cached value is never more than 2 seconds old.
@@ -1049,7 +1195,6 @@ static void ice_ptp_update_cached_phctime(struct ice_pf *pf)
 	struct device *dev = ice_pf_to_dev(pf);
 	struct ice_hw *hw = &pf->hw;
 	ktime_t now;
-	u64 systime;
 	s64 delta;
 
 	lockdep_assert_held(ice_hw_to_ptp_lock(hw));
@@ -1064,14 +1209,26 @@ static void ice_ptp_update_cached_phctime(struct ice_pf *pf)
 
 	write_seqcount_latch_begin(&phc->seq);
 
-	/* Read the current PHC time */
-	systime = ice_ptp_read_src_clk_reg(pf, NULL);
+	if (phc->use_timecounter) {
+		(void)timecounter_read(&phc->tc[0]);
+	} else {
+		u64 systime;
+
+		/* Read the current PHC time */
+		systime = ice_ptp_read_src_clk_reg(pf, NULL);
+
+		phc->cached_time[0] = systime;
+		phc->update_time[0] = now;
+	}
 
-	phc->cached_time[0] = systime;
-	phc->update_time[0] = now;
 	write_seqcount_latch(&phc->seq);
-	phc->cached_time[1] = systime;
-	phc->update_time[1] = now;
+	if (phc->use_timecounter) {
+		phc->tc[1].cycle_last = phc->tc[0].cycle_last;
+		phc->tc[1].nsec = phc->tc[0].nsec;
+	} else {
+		phc->cached_time[1] = phc->cached_time[0];
+	}
+	phc->update_time[1] = phc->update_time[0];
 	write_seqcount_latch_end(&phc->seq);
 }
 
@@ -1603,6 +1760,7 @@ static int ice_ptp_adjfine(struct ptp_clock_info *info, long scaled_ppm)
  */
 void ice_ptp_extts_event(struct ice_pf *pf)
 {
+	struct ice_phc *phc = &pf->adapter->phc;
 	struct ptp_clock_event event;
 	struct ice_hw *hw = &pf->hw;
 	u8 chan, tmr_idx;
@@ -1629,6 +1787,9 @@ void ice_ptp_extts_event(struct ice_pf *pf)
 		hi = rd32(hw, GLTSYN_EVNT_H(chan, tmr_idx));
 		event.timestamp = (u64)hi << 32 | lo;
 
+		if (phc->use_timecounter)
+			event.timestamp += ice_phc_get_phase(phc);
+
 		/* Add delay compensation */
 		pin_desc_idx = ice_ptp_find_pin_idx(pf, PTP_PF_EXTTS, chan);
 		if (pin_desc_idx >= 0) {
@@ -1830,8 +1991,9 @@ static int ice_ptp_write_perout(struct ice_hw *hw, unsigned int chan,
 static int ice_ptp_cfg_perout(struct ice_pf *pf, struct ptp_perout_request *rq,
 			      int on)
 {
+	u64 clk, period, start, phase, tc_phase;
+	struct ice_phc *phc = &pf->adapter->phc;
 	unsigned int gpio_pin, prop_delay_ns;
-	u64 clk, period, start, phase;
 	struct ice_hw *hw = &pf->hw;
 	int pin_desc_idx;
 
@@ -1872,13 +2034,23 @@ static int ice_ptp_cfg_perout(struct ice_pf *pf, struct ptp_perout_request *rq,
 	 * at the next multiple of period, maintaining phase at least 0.5 second
 	 * from now, so we have time to write it to HW.
 	 */
-	clk = ice_ptp_read_src_clk_reg(pf, NULL) + NSEC_PER_MSEC * 500;
+	clk = ice_ptp_read_src_clk_reg(pf, NULL);
+	if (phc->use_timecounter) {
+		tc_phase = ice_phc_get_phase(phc);
+		clk += tc_phase;
+	}
+	clk += NSEC_PER_MSEC * 500;
+
 	if (rq->flags & PTP_PEROUT_PHASE || start <= clk - prop_delay_ns)
 		start = div64_u64(clk + period - 1, period) * period + phase;
 
 	/* Compensate for propagation delay from the generator to the pin. */
 	start -= prop_delay_ns;
 
+	/* Compensate for timecounter phase offset, if necessary */
+	if (phc->use_timecounter)
+		start -= tc_phase;
+
 	return ice_ptp_write_perout(hw, rq->index, gpio_pin, start, period);
 }
 
@@ -1973,6 +2145,8 @@ static int ice_ptp_gpio_enable(struct ptp_clock_info *info,
 		struct ptp_perout_request *cached =
 			&pf->ptp.perout_rqs[rq->perout.index];
 
+		/* Serialize against concurrent timecounter updates */
+		mutex_lock(ice_hw_to_ptp_lock(&pf->hw));
 		err = ice_ptp_cfg_perout(pf, &rq->perout, on);
 		if (!err) {
 			*cached = rq->perout;
@@ -1980,6 +2154,7 @@ static int ice_ptp_gpio_enable(struct ptp_clock_info *info,
 			cached->period.sec = 0;
 			cached->period.nsec = 0;
 		}
+		mutex_unlock(ice_hw_to_ptp_lock(&pf->hw));
 		return err;
 	}
 	case PTP_CLK_REQ_EXTTS:
@@ -2006,8 +2181,7 @@ static int ice_ptp_gpio_enable(struct ptp_clock_info *info,
  * @sts: Optional parameter for holding a pair of system timestamps from
  *       the system clock. Will be ignored if NULL is given.
  *
- * Read the device clock and return the correct value on ns, after converting it
- * into a timespec struct.
+ * Read the device time from the PHC and return it as a timespec.
  */
 static int
 ice_ptp_gettimex64(struct ptp_clock_info *info, struct timespec64 *ts,
@@ -2017,10 +2191,61 @@ ice_ptp_gettimex64(struct ptp_clock_info *info, struct timespec64 *ts,
 	u64 time_ns;
 
 	time_ns = ice_ptp_read_src_clk_reg(pf, sts);
+
 	*ts = ns_to_timespec64(time_ns);
 	return 0;
 }
 
+/**
+ * ice_ptp_gettimex64_tc - Get the PHC timecounter's current time
+ * @info: the driver's PTP info structure
+ * @ts: timespec64 structure to hold the current time value
+ * @sts: Optional parameter for holding a pair of system timestamps from
+ *       the system clock. Will be ignored if NULL is given.
+ *
+ * Read the device time and convert it to the timecounter domain, as
+ * a timespec. Explicitly does not use timecounter_read() in order to avoid
+ * unnecessarily modifying the timecounter and causing contention on the
+ * timestamp paths.
+ *
+ * Return: 0.
+ */
+static int
+ice_ptp_gettimex64_tc(struct ptp_clock_info *info, struct timespec64 *ts,
+		      struct ptp_system_timestamp *sts)
+{
+	struct ice_pf *pf = ptp_info_to_pf(info);
+	struct ice_phc *phc = &pf->adapter->phc;
+	struct ice_hw *hw = &pf->hw;
+	unsigned int seq, idx;
+	u32 cycles;
+	u8 tmr_idx;
+	u64 ns;
+
+	tmr_idx = ice_get_ptp_src_clock_index(hw);
+
+	do {
+		seq = read_seqcount_latch(&phc->seq);
+		idx = seq & 0x1;
+
+		/* We only need the lower 32 bits to convert using the
+		 * timecounter, so avoid unnecessarily reading the
+		 * GLTSYN_TIME_H register.
+		 */
+		scoped_guard(spinlock, &pf->adapter->ptp_gltsyn_time_lock) {
+			ptp_read_system_prets(sts);
+			cycles = rd32(hw, GLTSYN_TIME_L(tmr_idx));
+			ptp_read_system_postts(sts);
+		}
+
+		ns = timecounter_cyc2time(&phc->tc[idx], cycles);
+	} while (read_seqcount_latch_retry(&phc->seq, seq));
+
+	*ts = ns_to_timespec64(ns);
+
+	return 0;
+}
+
 /**
  * ice_ptp_settime64 - Set the time of the clock
  * @info: the driver's PTP info structure
@@ -2071,6 +2296,44 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	return 0;
 }
 
+/**
+ * ice_ptp_settime64_tc - Initialize the PHC timecounter to requested time
+ * @info: the driver's PTP info structure
+ * @ts: timespec64 structure that holds the new time value.
+ *
+ * Reset the PHC timecounter to the provided user input value.
+ *
+ * Return: 0 on success, -EIO if PTP state is not ready.
+ */
+static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
+				const struct timespec64 *ts)
+{
+	struct ice_pf *pf = ptp_info_to_pf(info);
+	struct ice_phc *phc = &pf->adapter->phc;
+	struct ice_hw *hw = &pf->hw;
+	u64 ns;
+
+	if (pf->ptp.state != ICE_PTP_READY)
+		return -EIO;
+
+	ns = timespec64_to_ns(ts);
+
+	mutex_lock(ice_hw_to_ptp_lock(hw));
+
+	ice_ptp_disable_all_perout(pf);
+
+	ice_phc_init(phc, ns);
+
+	ice_ptp_mark_all_tx_tracker_stale(pf);
+
+	/* Reenable periodic outputs */
+	ice_ptp_enable_all_perout(pf);
+
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+
+	return 0;
+}
+
 /**
  * ice_ptp_adjtime_nonatomic - Do a non-atomic clock adjustment
  * @info: the driver's PTP info structure
@@ -2136,6 +2399,38 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 	return 0;
 }
 
+/**
+ * ice_ptp_adjtime_tc - Adjust the timecounter offset by the indicated delta
+ * @info: the driver's PTP info structure
+ * @delta: Offset in nanoseconds to adjust the time by
+ *
+ * Return: 0 on success, -EIO if PTP state is not ready.
+ */
+static int ice_ptp_adjtime_tc(struct ptp_clock_info *info, s64 delta)
+{
+	struct ice_pf *pf = ptp_info_to_pf(info);
+	struct ice_phc *phc = &pf->adapter->phc;
+	struct ice_hw *hw = &pf->hw;
+
+	if (pf->ptp.state != ICE_PTP_READY)
+		return -EIO;
+
+	mutex_lock(ice_hw_to_ptp_lock(hw));
+
+	ice_ptp_disable_all_perout(pf);
+
+	ice_phc_adjtime(phc, delta);
+
+	ice_ptp_mark_all_tx_tracker_stale(pf);
+
+	/* Reenable periodic outputs */
+	ice_ptp_enable_all_perout(pf);
+
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+
+	return 0;
+}
+
 /**
  * struct ice_crosststamp_cfg - Device cross timestamp configuration
  * @lock_reg: The hardware semaphore lock to use
@@ -2271,6 +2566,11 @@ static int ice_capture_crosststamp(ktime_t *device,
 	ts_lo = rd32(hw, cfg->dev_time_l[tmr_idx]);
 	ts_hi = rd32(hw, cfg->dev_time_h[tmr_idx]);
 	ts = ((u64)ts_hi << 32) | ts_lo;
+
+	/* Account for timecounter phase offset if necessary */
+	if (pf->adapter->phc.use_timecounter)
+		ts += ice_phc_get_phase(&pf->adapter->phc);
+
 	*device = ns_to_ktime(ts);
 
 err_timeout:
@@ -2658,15 +2958,22 @@ static void ice_ptp_set_caps(struct ice_pf *pf)
 		 dev_driver_string(dev), dev_name(dev));
 	info->owner = THIS_MODULE;
 	info->max_adj = 100000000;
-	info->adjtime = ice_ptp_adjtime;
 	info->adjfine = ice_ptp_adjfine;
-	info->gettimex64 = ice_ptp_gettimex64;
-	info->settime64 = ice_ptp_settime64;
 	info->n_per_out = GLTSYN_TGT_H_IDX_MAX;
 	info->n_ext_ts = GLTSYN_EVNT_H_IDX_MAX;
 	info->enable = ice_ptp_gpio_enable;
 	info->verify = ice_verify_pin;
 
+	if (pf->adapter->phc.use_timecounter) {
+		info->gettimex64 = ice_ptp_gettimex64_tc;
+		info->adjtime = ice_ptp_adjtime_tc;
+		info->settime64 = ice_ptp_settime64_tc;
+	} else {
+		info->gettimex64 = ice_ptp_gettimex64;
+		info->adjtime = ice_ptp_adjtime;
+		info->settime64 = ice_ptp_settime64;
+	}
+
 	info->supported_extts_flags = PTP_RISING_EDGE |
 				      PTP_FALLING_EDGE |
 				      PTP_STRICT_FLAGS;
@@ -3196,15 +3503,23 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	if (phc->update_time[0]) {
 		s64 delta = ktime_sub(ktime_get_boottime(), phc->update_time[0]);
 
-		ns = phc->cached_time[0] + delta;
+		if (phc->use_timecounter)
+			ns = phc->tc[0].nsec + delta;
+		else
+			ns = phc->cached_time[0] + delta;
 	} else {
 		ns = ktime_get_real_ns();
 	}
-	err = ice_ptp_init_time(hw, ns);
-	if (err)
-		goto err_unlock;
 
-	ice_ptp_reset_cached_phctime(pf);
+	if (phc->use_timecounter) {
+		ice_phc_init(phc, ns);
+	} else {
+		err = ice_ptp_init_time(hw, ns);
+		if (err)
+			goto err_unlock;
+
+		ice_ptp_reset_cached_phctime(pf);
+	}
 
 	/* Release the global hardware lock */
 	mutex_unlock(ice_hw_to_ptp_lock(hw));
@@ -3367,6 +3682,7 @@ int ice_ptp_clock_index(struct ice_pf *pf)
  */
 static int ice_ptp_init_owner(struct ice_pf *pf)
 {
+	struct ice_phc *phc = &pf->adapter->phc;
 	struct ice_hw *hw = &pf->hw;
 	int err;
 
@@ -3391,12 +3707,16 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 	if (err)
 		goto err_unlock;
 
-	/* Write the initial Time value to PHY and LAN */
-	err = ice_ptp_init_time(hw, ktime_get_real_ns());
-	if (err)
-		goto err_unlock;
+	if (phc->use_timecounter) {
+		ice_phc_init(phc, ktime_get_real_ns());
+	} else {
+		/* Write the initial Time value to PHY and LAN */
+		err = ice_ptp_init_time(hw, ktime_get_real_ns());
+		if (err)
+			goto err_unlock;
 
-	ice_ptp_reset_cached_phctime(pf);
+		ice_ptp_reset_cached_phctime(pf);
+	}
 
 	/* Release the global hardware lock */
 	mutex_unlock(ice_hw_to_ptp_lock(hw));
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index fe9b604a8303..a6bd2c11f98b 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -396,6 +396,7 @@ static bool ice_clean_tx_irq(struct ice_tx_ring *tx_ring, int napi_budget)
  */
 static int ice_alloc_tstamp_ring(struct ice_tx_ring *tx_ring)
 {
+	struct ice_pf *pf = tx_ring->vsi->back;
 	struct ice_tstamp_ring *tstamp_ring;
 
 	/* allocate with kzalloc(), free with kfree_rcu() */
@@ -404,6 +405,7 @@ static int ice_alloc_tstamp_ring(struct ice_tx_ring *tx_ring)
 		return -ENOMEM;
 
 	tstamp_ring->tx_ring = tx_ring;
+	tstamp_ring->phc = &pf->adapter->phc;
 	tx_ring->tstamp_ring = tstamp_ring;
 	tstamp_ring->desc = NULL;
 	tstamp_ring->count = ice_calc_ts_ring_count(tx_ring);
@@ -1525,6 +1527,7 @@ ice_tx_map(struct ice_tx_ring *tx_ring, struct ice_tx_buf *first,
 	if (ice_is_txtime_cfg(tx_ring)) {
 		struct ice_tstamp_ring *tstamp_ring;
 		struct ice_ts_desc *ts_desc;
+		struct ice_phc *phc;
 		u32 tstamp_count, j;
 		u64 tstamp;
 
@@ -1533,10 +1536,14 @@ ice_tx_map(struct ice_tx_ring *tx_ring, struct ice_tx_buf *first,
 		if (unlikely(!tstamp_ring))
 			goto ring_kick;
 
+		phc = tstamp_ring->phc;
+
 		tstamp_count = tstamp_ring->count;
 		j = tstamp_ring->next_to_use;
 
 		tstamp = ktime_to_ns(first->skb->tstamp);
+		if (phc->use_timecounter)
+			tstamp -= ice_phc_get_phase(phc);
 		tstamp >>= ICE_TXTIME_CTX_RESOLUTION_128NS;
 
 		ts_desc = ICE_TS_DESC(tstamp_ring, j);
diff --git a/drivers/net/ethernet/intel/ice/virt/virtchnl.c b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
index b76b1320951a..4780f4b86bb5 100644
--- a/drivers/net/ethernet/intel/ice/virt/virtchnl.c
+++ b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
@@ -326,7 +326,12 @@ static int ice_vc_get_vf_res_msg(struct ice_vf *vf, u8 *msg)
 	if (vf->driver_caps & VIRTCHNL_VF_OFFLOAD_QOS)
 		vfres->vf_cap_flags |= VIRTCHNL_VF_OFFLOAD_QOS;
 
-	if (vf->driver_caps & VIRTCHNL_VF_CAP_PTP)
+	/* Do not enable VF PTP capability on devices which use a timecounter.
+	 * Proper support for these devices requires extensions to the
+	 * virtchnl interface that have not yet been developed.
+	 */
+	if (vf->driver_caps & VIRTCHNL_VF_CAP_PTP &&
+	    !vf->pf->adapter->phc.use_timecounter)
 		vfres->vf_cap_flags |= VIRTCHNL_VF_CAP_PTP;
 
 	vfres->num_vsis = 1;

-- 
2.56.1.663.g77904e546de3

