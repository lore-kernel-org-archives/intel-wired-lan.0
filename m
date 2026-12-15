Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 266B9606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 00:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=RdC/lklM;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UYLphiw7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0E2D40629;
	Tue, 15 Dec 2026 00:21:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VLmoQQwGkds4; Tue, 15 Dec 2026 00:21:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 621FA40623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797294107;
	b=VfjOVUP4SGK7jokbaiAsUobpdBhXxwPp94KRPeLMj6fx6s0xpLLtPcYw4ytC7kRzBOAt
	 nzTGWn8ur6VY+sZGyEAmWRZCKn9Clgh2UUA2LZyL/y9zJ8M+x+gg2tCYtBdSIAru6fsfw
	 tSP/S10SOfikQl5ghGSIswA18U4U8ICkILay0Rp+Prz44McCVwMgX5WOAbqEmuWdcboMT
	 3OVcm1Vir/R6LZjZEe9PShSny7bAaTnOAiLQ01MBY0/PPIvPsh40pmAj9bNOIv1u4W13Q
	 M42PZ2badfPCQ9nuivWtmcKvoW1y8KLSkvtj/43Nz163KIGnpVLrM80v7fB/e4ZYJDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797294107;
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
	bh=DVa854gMV26sv0yYnF7dTr3KwaQuOrkWt1ELS2u5gjY=;
	b=HS/P/wkymtrfxA+NIBRkL4NyvXEfgvRP+rwx+yzzRbtyla7i6L5sTiWayxWnnWbjm693
	 72Jko3xb/Ugf8aafHGK8g1f9iQwbyLN+c9aMeQpE8tqIhyLmMFI5iXSzydnHKSu+1Bj/s
	 NphjOmZVZ8S+Xw1EdN229tiZTg/vPuzhwzgPFzsWh6+93pkxzFVMKwmdo4eJspuLaCD0c
	 G8h+LEVXO+lUBfUY10drOZxi+0ZZt/mQBuRuE/9AsNhmPnY0q4LycqtiNdjJUuC3iJwg4
	 7DmqliA+saY3RKZ1tfvTBd3SVHoaDZw+TxM1voAai6RPxNvzt03nB4r1E4SaGRCcZyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797294107;
	bh=DVa854gMV26sv0yYnF7dTr3KwaQuOrkWt1ELS2u5gjY=;
	h=From:Date:Subject:References:In-Reply-To:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RdC/lklMNz4SFv8zfH3F18R4XRm6bTe8i2cgvV5fjtV5EQoq3ynUs2VwiJU5uchPT
	 hwW8dUOUdQtdOighbSa1uTWNRginZLZUdif1EtAM+Tm9KlcngpDYQcVmbiOuS6oMxC
	 m6Cu+2wrXdEpRC4J7Gx+kvtANwsVcBS/x9AKcZDBL/ipJciHCtWDOdsj4N+mevEYVG
	 4CdkplWOdJESLT7Z6FW7vLq3yf1cDK5cnA4+Sh0HE8zlX4QpoW7dwl7/KnX7wDmmtM
	 jdpqfVD49/LPrAYNV2JqldBd0pt6TQZFNM0wrEbmUh5KEUiHd8rHWRQw7gt0rPZkFx
	 9GCEcD7LGj39g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 621FA40623;
	Tue, 15 Dec 2026 00:21:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C2A9A25C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B2EE440068
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zhfbYYSYTP_E for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0A981400E9
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=UYLphiw7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A981400E9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797294102; x=1828830102;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to;
 bh=DVa854gMV26sv0yYnF7dTr3KwaQuOrkWt1ELS2u5gjY=;
 b=UYLphiw7DT4NBVBj6eD+U41wOFc+HdYYMqS1FdIMGy+CLEZxloGQMfF6
 3Jk3yZfpREMU1BLX1P39v+hl6xkyJuwbF6hqdRVb8asH2E3/YNJ97/MXM
 HOpVNxlY5jr/Ey2e7lj23yFg3qIOEswFmFVLqy3NLB5xP+eLbyh1Qsocb
 sOhYcmpLO6b+j0V3HvDA0UHLQWSOg/TsylrKjO2qlQHrR6FBRXopgPd13
 ROX19Tk6zc8QS4TP8dkHa6Wqz8hICyoXANqp1tJnOMoqn4o8KWymrGnSd
 wFYhTyG9pSwqRHU7h8Cl5DOURTnrntWZa5cWkiwsjZAouUOSVtrzIZFHt Q==;
X-CSE-ConnectionGUID: E01gvoUvQZe45wOShzTdcA==
X-CSE-MsgGUID: 3VZmZPYDSACIzxO8CorZaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6190678"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6190678"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:41 -0800
X-CSE-ConnectionGUID: ODGICBOxSAyaiDcX0A6paw==
X-CSE-MsgGUID: H/8quGIORFiYoeuxqMqbIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16898052"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 16:21:40 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
Date: Mon, 14 Dec 2026 16:20:51 -0800
Subject: [PATCH iwl-next v5 4/5] ice: store cached PHC time in ice_adapter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-jk-e825-e830-timecounter-v5-4-04afed17f504@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=26280;
 i=jacob.e.keller@intel.com; h=from:subject:message-id;
 bh=tMbvUxibUt2GGduHAIEeudsNRyMJJUzBCz/mYd6f5P8=;
 b=owGbwMvMwCWWNS3WLp9f4wXjabUkhmyF9j+PXAK559ao6ci8Ma07Oyv4m3gq59nZiyQWGy1PO
 TdLM9uho5SFQYyLQVZMkUXBIWTldeMJYVpvnOVg5rAygQxh4OIUgIm8/MDIcH3dd5XjDP5hBmeC
 JufuvyNX9mDhv0hm+b3Tg6bctXPfYcjwT6MuPYBJamuRoeJlNaZ9CoUTy40/cTsFft7s98piXSM
 PIwA=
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

Note that performing a cached update only on the clock owner does mean that
the late_cached_phc_updates ethtool stat now only has meaning on the clock
owning PF and will remain zero on other PFs.

Since the Rx path now has access to the PHC structure, move the timeout
check from ice_ptp_extend_40b_ts() into ice_ptp_extend_32b_ts(). This
ensures that Rx timestamps also get discarded if the cached PHC update
becomes stale.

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
 drivers/net/ethernet/intel/ice/ice_adapter.h |  36 ++++-
 drivers/net/ethernet/intel/ice/ice_ptp.h     |   6 -
 drivers/net/ethernet/intel/ice/ice_txrx.h    |   4 +-
 drivers/net/ethernet/intel/ice/ice_adapter.c |   3 +
 drivers/net/ethernet/intel/ice/ice_ethtool.c |   1 -
 drivers/net/ethernet/intel/ice/ice_lib.c     |   2 +-
 drivers/net/ethernet/intel/ice/ice_ptp.c     | 207 ++++++++++++---------------
 7 files changed, 132 insertions(+), 127 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index 2b0ecd2f772f..9bddf30e9430 100644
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
@@ -62,6 +95,7 @@ struct ice_adapter {
 
 	/* Protects access to the PTP Hardware Clock */
 	struct mutex ptp_lock;
+	struct ice_phc phc;
 	struct ice_pf *ctrl_pf;
 	struct ice_port_list ports;
 };
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.h b/drivers/net/ethernet/intel/ice/ice_ptp.h
index ade3ead2c494..3ae8148a6484 100644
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
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index f7f953f89734..db29adc75077 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -249,8 +249,9 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
 
 /**
  * ice_ptp_extend_32b_ts - Convert a 32b nanoseconds timestamp to 64b
- * @cached_phc_time: recently cached copy of PHC time
+ * @phc: PTP Hardware Clock structure
  * @in_tstamp: Ingress/egress 32b nanoseconds timestamp value
+ * @trace_rx: True if this call should trigger an Rx timestamp trace
  *
  * Hardware captures timestamps which contain only 32 bits of nominal
  * nanoseconds, as opposed to the 64bit timestamps that the stack expects.
@@ -284,13 +285,34 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
  * This is prevented by (a) periodically updating the cached PHC time once
  * a second, and (b) discarding any Tx timestamp packet if it has waited for
  * a timestamp for more than one second.
+ *
+ * Return: the extended timestamp value, or 0 if phc->update_time is stale.
  */
-static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
+static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
+				 u32 in_tstamp, bool trace_rx)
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
+	/* Discard the hardware timestamp if update_time is stale */
+	if (ktime_ms_delta(ktime_get_coarse(), update_time) > 2000)
+		return 0;
 
-	/* Extract the lower 32 bits of the PHC time */
 	phc_time_lo = (u32)cached_phc_time;
 
 	/* Calculate the delta between the lower 32bits of the cached PHC
@@ -311,6 +333,9 @@ static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
 		ns = cached_phc_time + delta;
 	}
 
+	if (trace_rx)
+		ice_trace(rx_hwtstamp, cached_phc_time, in_tstamp, ns);
+
 	return ns;
 }
 
@@ -334,7 +359,7 @@ static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
  * calling this function.
  *
  * Extract the 32bit nominal nanoseconds and extend them. Use the cached PHC
- * time stored in the device private PTP structure as the basis for timestamp
+ * time stored in the adapter PHC structure as the basis for timestamp
  * extension.
  *
  * See ice_ptp_extend_32b_ts for a detailed explanation of the extension
@@ -342,18 +367,17 @@ static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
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
@@ -957,68 +981,46 @@ static int ice_ptp_init_tx(struct ice_pf *pf, struct ice_ptp_tx *tx, u8 port)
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
+	now = ktime_get();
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
@@ -1027,34 +1029,13 @@ static int ice_ptp_update_cached_phctime(struct ice_pf *pf)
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
@@ -2034,7 +2015,6 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	ice_ptp_disable_all_perout(pf);
 
 	err = ice_ptp_write_init(pf, &ts64);
-	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
 	if (!err)
 		ice_ptp_reset_cached_phctime(pf);
@@ -2042,6 +2022,8 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
+	mutex_unlock(ice_hw_to_ptp_lock(hw));
+
 	/* Recalibrate and re-enable timestamp blocks for E822/E823 */
 	if (hw->mac_type == ICE_MAC_GENERIC)
 		ice_ptp_restart_all_phy(pf);
@@ -2103,6 +2085,9 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 
 	err = ice_ptp_write_adj(pf, delta);
 
+	if (!err)
+		ice_ptp_reset_cached_phctime(pf);
+
 	/* Reenable periodic outputs */
 	ice_ptp_enable_all_perout(pf);
 
@@ -2113,8 +2098,6 @@ static int ice_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
 		return err;
 	}
 
-	ice_ptp_reset_cached_phctime(pf);
-
 	return 0;
 }
 
@@ -2412,28 +2395,14 @@ int ice_ptp_hwtstamp_set(struct net_device *netdev,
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
@@ -3051,20 +3020,24 @@ static void ice_ptp_periodic_work(struct kthread_work *work)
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
@@ -3155,9 +3128,6 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 
 	/* Disable source clock */
 	wr32(&pf->hw, GLTSYN_ENA(src_tmr), (u32)~GLTSYN_ENA_TSYN_ENA_M);
-
-	/* Acquire PHC and system timer to restore after reset */
-	ptp->reset_time = ktime_get_real_ns();
 }
 
 /**
@@ -3169,10 +3139,10 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
  */
 static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 {
+	struct ice_phc *phc = &pf->adapter->phc;
 	struct ice_ptp *ptp = &pf->ptp;
 	struct ice_hw *hw = &pf->hw;
 	struct timespec64 ts;
-	u64 time_diff;
 	int err;
 
 	err = ice_ptp_init_phc(hw);
@@ -3193,13 +3163,14 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	if (err)
 		goto err_unlock;
 
-	/* Write the initial Time value to PHY and LAN using the cached PHC
-	 * time before the reset and time difference between stopping and
-	 * starting the clock.
+	/* Write the initial Time value to PHY and LAN using the last known
+	 * cached PHC time and the monotonic time difference since that
+	 * update.
 	 */
-	if (ptp->cached_phc_time) {
-		time_diff = ktime_get_real_ns() - ptp->reset_time;
-		ts = ns_to_timespec64(ptp->cached_phc_time + time_diff);
+	if (phc->update_time[0]) {
+		s64 delta = ktime_sub(ktime_get(), phc->update_time[0]);
+
+		ts = ns_to_timespec64(phc->cached_time[0] + delta);
 	} else {
 		ts = ktime_to_timespec64(ktime_get_real());
 	}
@@ -3207,6 +3178,8 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	if (err)
 		goto err_unlock;
 
+	ice_ptp_update_cached_phctime(pf);
+
 	/* Release the global hardware lock */
 	mutex_unlock(ice_hw_to_ptp_lock(hw));
 
@@ -3397,6 +3370,8 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
 	if (err)
 		goto err_unlock;
 
+	ice_ptp_update_cached_phctime(pf);
+
 	/* Release the global hardware lock */
 	mutex_unlock(ice_hw_to_ptp_lock(hw));
 

-- 
2.56.1.663.g77904e546de3

