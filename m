Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C5E606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9Vozn2NX;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dmaoDQcG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45A9660616;
	Sat,  2 Jan 2027 14:12:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EquPBke35myG; Sat,  2 Jan 2027 14:12:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2535B6060B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899122;
	b=qD5RaPI8ua5Yry4VKId0JX1h2ZwteGgTtVlWDxhnAiKkC78R69oRR9ASeiKF/RVJpAmB
	 T71L/+laK957Dm7fVEse41GSjG9PljkRqbQEplgVuHYRbrKyemf2lzMP3eDEsXAxS8aBn
	 BrlUMGrEKVxeYdbxW1bsWXN50Eh4Q8/iEX864UJ93T2qkoz1c4DlwW7k1ubA8NeQLj5ts
	 9c6HCBgixjoWdI/UWegc++XK9yrDXe3G23SfUO6HtglsHGo87O0oPgSnj4x4s7RrOxWR4
	 6j2iQSIPUmtEv/JNucitBsg9MtLSMeFopVr9tjADk0KYYHCfVHJjbykJn86jk409UOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899122;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Agx4dmF1rD0uK9XFrRpcP2T0dRDaVsRZ2enexiteqaA=;
	b=iz6cC9Lo5MPf2rT14vsPYNqBChcHsvng+6jNB2Kb4tVxxuxhzcfkng+fFMrePRKxoAAM
	 gf9BAFpVPcfXKmTBYcqfI7IrlrqxOsTKJR3M6UaftLds7i3VVf7atg7z+fSKsF51i8pg2
	 85mVwZqN6ZbeGEzVhob23m0Sw4je1xWkkCj3Jh5vOuyFRnfkI5lPJ2js/Ks4CQR2usT3H
	 3vi8S09q0X4C7vFqz3+aX+pq1A5O+OTQZjArn9Xapv64FznHpiww9zcm86OM1jbczyjA3
	 kIBLf6yu9N3mJ5YTcno/Rja50+n12GTMOV1bINVZqUzK/r37NvFLHGUWzvP16M4xJRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899122;
	bh=Agx4dmF1rD0uK9XFrRpcP2T0dRDaVsRZ2enexiteqaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9Vozn2NXhXV8VKD1tLVa15NoVVgadkM1L+FOS/UeSOpRQKGR4oe+BqVVCXiVns2yj
	 b3V5lhPi6MOdK827EgAH6gM+V+2JrsHyhRDOM3QN2p64zZ6pR0qrqCQX8GasI63rLY
	 04uGXmX6L1+dW/K3umIi0zTEUx+xAJ3bPkW/XSYr2o/VEKbi3Mfh+YINyr7AolaIfv
	 KLqyb9eqbdO0PYPOJjrowNiWMFwqRB69gGklkiSVXs6HaZADeFPreG5iKFNwjg1CaU
	 PjNzd6iyeGiPCn8fvESXM1SaaEEU/w0S0aXekN+ohgiVPHcVIp++ktH5rCx3PzHiPz
	 jHKjnR8nqPgmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2535B6060B;
	Sat,  2 Jan 2027 14:12:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7C9876B
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD71180BB8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ehvwP9mdCPgA for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 12:04:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ED9CE80BB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.67.36.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.67.36.66;
 helo=mout02.posteo.de; envelope-from=nick.hainke@posteo.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256
 header.s=1984.8680eb header.b=dmaoDQcG
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ED9CE80BB0
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:41 +0000 (UTC)
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 5EC1D240108
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 13:04:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
 s=1984.8680eb; t=1798805078;
 bh=Agx4dmF1rD0uK9XFrRpcP2T0dRDaVsRZ2enexiteqaA=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
 Content-Transfer-Encoding:From;
 b=dmaoDQcGR+wu+X5OQFVBabUOPtFZAGd3gel2hB3vH9dJo6GCNVIotSuDaGSaVZ00m
 wRwO/HkuAA6wFQCJayRBn7ZGp8dDpNk+RBDEmdE0a3D09iCOilY1crWOyLgkkK2YtL
 v0YVNWzlLh1FPZ0X10JylbB1anb+ak1eXxNFjyWDapaoQKx/5zzVlhpAJm+64uACx2
 qNACuyC4Ek0j0i32w4AeIFUYb242JFM9Tp1IXOxFnU8eb7Pi5Hh7rog8f2BL+yUx06
 yjzJr0t0OQAbtu4GX1IJc0/ZyqtiS2SJK/C0Q5xMjxtjjxMRjlxYv5y1hp5unwv0aQ
 HRrxQC54is5Gg==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4k12YJ5qxLz9rxL;
 Fri,  1 Jan 2027 13:04:36 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net 1/2] igb: keep the time of the i210 clock over a reset
Date: Fri, 01 Jan 2027 12:04:37 +0000
Message-ID: <20270101120406.77840-2-nick.hainke@posteo.de>
In-Reply-To: <20270101120406.77840-1-nick.hainke@posteo.de>
References: <20270101120406.77840-1-nick.hainke@posteo.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb_ptp_reset() sets the clock of an i210 or i211 to the system time
after every reset of the adapter, for example when the MTU or the ring
sizes change, when the interface goes down, or after a Tx hang. A clock
that ptp4l keeps on TAI is 37 s off afterwards.

Read the clock before the hardware is reset and write back that time
plus the time the reset took, as igc does. After a resume and after a
PCI slot reset the clock is treated as lost and restarts at the system
time as before.

On an i210 with the clock set 1000 s ahead of the system time, an MTU
change put it back to the system time. With the patch it was 1 to 4 us
behind where it would have been without the reset, over 30 MTU changes
and three down/up cycles.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: e57b8bdb4833 ("igb: Add 1588 support to I210/I211.")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
The chips that keep the time in a timecounter (82576, 82580, i350,
i354) are reinitialised with the system time in the same place. They
are not changed here, I have none to test.

__igb_resume() and igb_io_slot_reset() mark the clock as lost before
they reset the adapter. The resume path is tested (runtime resume, 3
of 3: clock at the system time afterwards). The slot reset path is
not: I have no way to inject a PCI error on this board.

A clock_settime() or a time step that arrives while the adapter is
being reset is overwritten when the reset ends, as before (then with
the system time).

Test: clock set to CLOCK_REALTIME + 1000 s with phc_ctl, read against
CLOCK_MONOTONIC_RAW before and after "ip link set mtu" (30 runs, 20 of
them with the interface down) or "ip link set down; ip link set up"
(3 runs), with frequency adjustments of 0 and 100000 ppb. The step is
the clock after the reset minus the clock before it, extrapolated at
the rate measured before: -0.9 to -4.2 us with both patches of the
series, -1000 s without them.

 drivers/net/ethernet/intel/igb/igb.h      |  5 +++
 drivers/net/ethernet/intel/igb/igb_main.c |  4 +++
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 41 +++++++++++++++++++++--
 3 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index c49cb94d9ef0..ae852164fcbc 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -652,6 +652,10 @@ struct igb_adapter {
 	u32 tx_hwtstamp_skipped;
 	u32 rx_hwtstamp_cleared;
 	bool pps_sys_wrap_on;
+	struct timespec64 prev_ptp_time;
+	ktime_t ptp_reset_start;
+	bool ptp_time_saved;
+	bool ptp_time_lost;
 
 	struct ptp_pin_desc sdp_config[IGB_N_SDP];
 	struct {
@@ -781,6 +785,7 @@ void igb_set_fw_version(struct igb_adapter *);
 void igb_ptp_init(struct igb_adapter *adapter);
 void igb_ptp_stop(struct igb_adapter *adapter);
 void igb_ptp_reset(struct igb_adapter *adapter);
+void igb_ptp_time_save(struct igb_adapter *adapter);
 void igb_ptp_suspend(struct igb_adapter *adapter);
 void igb_ptp_rx_hang(struct igb_adapter *adapter);
 void igb_ptp_tx_hang(struct igb_adapter *adapter);
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 3ebbedbbb2d1..32c8f1081b30 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2449,6 +2449,8 @@ void igb_reset(struct igb_adapter *adapter)
 		wr32(E1000_VFTE, 0);
 	}
 
+	igb_ptp_time_save(adapter);
+
 	/* Allow time for pending master requests to run */
 	hw->mac.ops.reset_hw(hw);
 	wr32(E1000_WUC, 0);
@@ -9773,6 +9775,7 @@ static int __igb_resume(struct device *dev, bool rpm)
 		return -ENOMEM;
 	}
 
+	adapter->ptp_time_lost = true;
 	igb_reset(adapter);
 
 	/* let the f/w know that the h/w is now under the control of the
@@ -9917,6 +9920,7 @@ static pci_ers_result_t igb_io_slot_reset(struct pci_dev *pdev)
 		 */
 		hw->hw_addr = adapter->io_addr;
 
+		adapter->ptp_time_lost = true;
 		igb_reset(adapter);
 		wr32(E1000_WUS, ~0);
 		result = PCI_ERS_RESULT_RECOVERED;
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index b5adc1d1fe06..5d30267ff33e 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -1484,6 +1484,34 @@ void igb_ptp_stop(struct igb_adapter *adapter)
 	}
 }
 
+/**
+ * igb_ptp_time_save - Read the clock that a reset is about to clear.
+ * @adapter: Board private structure.
+ **/
+void igb_ptp_time_save(struct igb_adapter *adapter)
+{
+	struct e1000_hw *hw = &adapter->hw;
+	unsigned long flags;
+
+	/* After a suspend or a PCI slot reset the clock counts as lost. */
+	if (adapter->ptp_time_lost) {
+		adapter->ptp_time_lost = false;
+		return;
+	}
+
+	if (!(adapter->ptp_flags & IGB_PTP_ENABLED))
+		return;
+
+	if (hw->mac.type != e1000_i210 && hw->mac.type != e1000_i211)
+		return;
+
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+	adapter->ptp_reset_start = ktime_get();
+	igb_ptp_read_i210(adapter, &adapter->prev_ptp_time);
+	adapter->ptp_time_saved = true;
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
+}
+
 /**
  * igb_ptp_reset - Re-enable the adapter for PTP following a reset.
  * @adapter: Board private structure.
@@ -1525,8 +1553,17 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 	/* Re-initialize the timer. */
 	if ((hw->mac.type == e1000_i210) || (hw->mac.type == e1000_i211)) {
 		struct timespec64 ts;
-
-		ktime_get_real_ts64(&ts);
+		ktime_t delta;
+
+		if (adapter->ptp_time_saved) {
+			delta = ktime_sub(ktime_get(),
+					  adapter->ptp_reset_start);
+			ts = adapter->prev_ptp_time;
+			timespec64_add_ns(&ts, ktime_to_ns(delta));
+			adapter->ptp_time_saved = false;
+		} else {
+			ktime_get_real_ts64(&ts);
+		}
 		igb_ptp_write_i210(adapter, &ts);
 	} else {
 		timecounter_init(&adapter->tc, &adapter->cc,
-- 
2.98.0

