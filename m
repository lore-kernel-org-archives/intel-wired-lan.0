Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9B8606A683
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=53JIjKOW;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=fJj7hiVp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51B67406C8;
	Sat,  2 Jan 2027 09:40:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TaY_TQ81og5R; Sat,  2 Jan 2027 09:40:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 76D00406CB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882847;
	b=IGinezpIfCPIi6FSipAa78Yj4K3taNFPEQORf1UklQ/dckCYNRKcr+JVDnUzqMKaFuB1
	 CP9JMJgH0sHvyNBZ9Z4zWdyiXT6w+tm/bE5exy35XpJ1rPkKyiKFRp8CXOxpATp98AjGC
	 coe12KmZq6DK7ofxCUZ8GdTj6t9KiC99WBxghDQaW5tKnCIhpYlgKOwGqG85u0cx/uJtg
	 R594QMTeZdm+YdnJ0y1icg1Nt1w7AM/LpmZmqN5gUUSmpqSaHJ1V3Eo6NDioJsc8EYuWq
	 UEPfKrQVE1EOql6JsmgkLYISYB6T3oOhDqMph88F1HLjyogTsA2hl38jqs6B7ic4tBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
	b=B1tWy3xUd4MOii+2+tB0SaZq9naRLFIN6SVauWNa89l/yzZWKFxlk7+5F0cGjfyuqYST
	 ASZJclXyi2klioQxT75teNLSBD75mSeCA01za4FRqW2JMGCGKTMzNAsumoiqR66KL592i
	 PN3ruy92pQ89Zfv6nUullk91ESAhRA/Qu6hFeNLNicyIub/g2oqY4KA8tLj2fqUQYiO27
	 xHdK0sGwiogorFq8Wg1LdjmeQMTeLTUgcMRjOY0TOhxPWUk9uym0CWKs2nxbCbzd7DAFl
	 XJsSfauNCd1PjGJvGDsq8qEX1iGVeMl3rT6A1MAFdOv4ALlPbUuJNwuOpmoW6OfUt1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798882847;
	bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=53JIjKOW7kGA6IR30OLIvUXvRabnvnjPYVpdGvvm5WcmmwbuVrB3SCru622B4OULT
	 7xvafv0AHdZBVO5X3RYThqb/T8y+OAnYzbGkPHtXbQoJq2R+fkHBIxUKXu0sX4o+gN
	 KliJUUfleM8BKpzDCe2juv3veBFwncUnnfd5helcpikVk/WwFNfIvwqt5R0H9qYco6
	 YLJXlzZn8y++SnbZqOD+VgUTe3xxeI37fte+9X/RocnQ92wX81yeYojPZ2HQoceKJi
	 RPHxinFg+OYxC2Fyc17bi/tgrUbrKok79RGyJt8t00HdRzIwS/zhpaKXL+D/O7vaAP
	 QwdE6n9lb50lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76D00406CB;
	Sat,  2 Jan 2027 09:40:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DC71F2DC
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 09:40:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C209C80AB5
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 09:40:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zNDQFTqU8smN for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 09:40:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D777F8083E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.67.36.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.67.36.66;
 helo=mout02.posteo.de; envelope-from=nick.hainke@posteo.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256
 header.s=1984.8680eb header.b=fJj7hiVp
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D777F8083E
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 09:40:42 +0000 (UTC)
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 13BE7240107
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 10:40:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
 s=1984.8680eb; t=1798882840;
 bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
 Content-Transfer-Encoding:From;
 b=fJj7hiVpnfmctzmTmNVrs8DFR5TGqxeJyTlBKt/iLunCJLIppFwYyamGtTEc6+LiR
 mr/MZwEJiKlqIULqqhbc9nFXRbFT5ACTJ7lxvpSXOyxUm+8Hu0nxdSCQFsopjU6YVI
 COXBAqeiDw9lHTRNwIPIS6qBCIHGzHbrcppoGRSYxcwyL6f1Y84TuGBbgiXql61tOX
 cbZ6aLra/bzi2xBz6d49orN2TilOTyNV7xRsFlxHOi1gQC7iSZHmzrviFZbeA5xvY6
 rMKpe66m1SCvE9g2lMm9pCQJhSqMw9Nd/Kd8bVmrtu6nDSTSBtRtmegEiLgdbcp85y
 tB3PeWg2qGe9Q==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4k1bJk3r9mz9rxG;
 Sat,  2 Jan 2027 10:40:38 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net RESEND 2/2] igb: set the clock frequency again after a
 reset
Date: Sat, 02 Jan 2027 09:40:38 +0000
Message-ID: <20270102094021.2674884-3-nick.hainke@posteo.de>
In-Reply-To: <20270102094021.2674884-1-nick.hainke@posteo.de>
References: <20270102094021.2674884-1-nick.hainke@posteo.de>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A reset of the adapter clears the frequency adjustment of the clock,
and igb_ptp_reset() does not write it again. The clock then runs at its
nominal rate, while the PTP core still reports the adjustment it was
given last.

Remember the value of the last adjfine call and write it again in
igb_ptp_reset(). The adjfine callbacks now store and write the value
under tmreg_lock, which igb_ptp_reset() holds, so that a new value from
user space is not lost to a reset that runs at the same time.

On an i210 with an adjustment of 100000 ppb the clock ran 99605 ppb
fast against CLOCK_MONOTONIC_RAW before an MTU change and 352 ppb slow
after it, and phc_ctl still showed 100000 ppb. With both patches, on a
kernel without debug options, the rate after a reset was within 200 ppb
of the rate before it, over 30 MTU changes, three down/up cycles and
three runtime resumes.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: e57b8bdb4833 ("igb: Add 1588 support to I210/I211.")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Tested on an i210 only. The 82576 has its own adjfine callback and
register layout, the 82580, i350, i354, i210 and i211 share the other
one. On the older chips the frequency is probably lost for longer than
the Fixes tag says, but I cannot show it.

Without the patch the rate was also back to nominal after a runtime
resume (3 of 3), with it the adjustment was kept (3 of 3). On a kernel
with KASAN and lockdep the largest difference was 651 ppb.

Test of the locking: a new frequency written from user space 0 to
150 ms after the start of an MTU change. Whether the call and the
reset overlapped in a given round was not recorded. With an
earlier form of the patch, in which the adjfine callbacks did not take
the lock, and that place widened by 100 ms for the test, the new value
was lost in 10 of 16 rounds: the PTP core reported it, the clock ran
at the old one, also after the next reset. With this patch and the
same delay it was kept in 16 of 16, and without the delay in 31 of 31,
also on a kernel with lockdep.

 drivers/net/ethernet/intel/igb/igb.h     |  1 +
 drivers/net/ethernet/intel/igb/igb_ptp.c | 48 +++++++++++++++++++-----
 2 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index ae852164fcbc..a4ad33788a13 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -656,6 +656,7 @@ struct igb_adapter {
 	ktime_t ptp_reset_start;
 	bool ptp_time_saved;
 	bool ptp_time_lost;
+	long ptp_delta;
 
 	struct ptp_pin_desc sdp_config[IGB_N_SDP];
 	struct {
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index 5d30267ff33e..41468794d9cf 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -191,29 +191,29 @@ static void igb_ptp_systim_to_hwtstamp(struct igb_adapter *adapter,
 }
 
 /* PTP clock operations */
-static int igb_ptp_adjfine_82576(struct ptp_clock_info *ptp, long scaled_ppm)
+static void igb_ptp_set_incvalue_82576(struct igb_adapter *igb,
+				       long scaled_ppm)
 {
-	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
-					       ptp_caps);
 	struct e1000_hw *hw = &igb->hw;
 	u64 incvalue;
 
+	lockdep_assert_held(&igb->tmreg_lock);
+
 	incvalue = adjust_by_scaled_ppm(INCVALUE_82576, scaled_ppm);
 
 	wr32(E1000_TIMINCA, INCPERIOD_82576 | (incvalue & INCVALUE_82576_MASK));
-
-	return 0;
 }
 
-static int igb_ptp_adjfine_82580(struct ptp_clock_info *ptp, long scaled_ppm)
+static void igb_ptp_set_incvalue_82580(struct igb_adapter *igb,
+				       long scaled_ppm)
 {
-	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
-					       ptp_caps);
 	struct e1000_hw *hw = &igb->hw;
 	bool neg_adj;
 	u64 rate;
 	u32 inca;
 
+	lockdep_assert_held(&igb->tmreg_lock);
+
 	neg_adj = diff_by_scaled_ppm(IGB_82580_BASE_PERIOD, scaled_ppm, &rate);
 
 	inca = rate & INCVALUE_MASK;
@@ -221,6 +221,32 @@ static int igb_ptp_adjfine_82580(struct ptp_clock_info *ptp, long scaled_ppm)
 		inca |= ISGN;
 
 	wr32(E1000_TIMINCA, inca);
+}
+
+static int igb_ptp_adjfine_82576(struct ptp_clock_info *ptp, long scaled_ppm)
+{
+	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
+					       ptp_caps);
+	unsigned long flags;
+
+	spin_lock_irqsave(&igb->tmreg_lock, flags);
+	igb->ptp_delta = scaled_ppm;
+	igb_ptp_set_incvalue_82576(igb, scaled_ppm);
+	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+
+	return 0;
+}
+
+static int igb_ptp_adjfine_82580(struct ptp_clock_info *ptp, long scaled_ppm)
+{
+	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
+					       ptp_caps);
+	unsigned long flags;
+
+	spin_lock_irqsave(&igb->tmreg_lock, flags);
+	igb->ptp_delta = scaled_ppm;
+	igb_ptp_set_incvalue_82580(igb, scaled_ppm);
+	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
 
 	return 0;
 }
@@ -1530,8 +1556,8 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 
 	switch (adapter->hw.mac.type) {
 	case e1000_82576:
-		/* Dial the nominal frequency. */
-		wr32(E1000_TIMINCA, INCPERIOD_82576 | INCVALUE_82576);
+		/* The reset has cleared the frequency adjustment. */
+		igb_ptp_set_incvalue_82576(adapter, adapter->ptp_delta);
 		break;
 	case e1000_82580:
 	case e1000_i354:
@@ -1544,6 +1570,8 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 		     TSYNC_INTERRUPTS |
 		     (adapter->pps_sys_wrap_on ? TSINTR_SYS_WRAP : 0));
 		wr32(E1000_IMS, E1000_IMS_TS);
+		/* The reset has cleared the frequency adjustment. */
+		igb_ptp_set_incvalue_82580(adapter, adapter->ptp_delta);
 		break;
 	default:
 		/* No work to do. */
-- 
2.98.0

