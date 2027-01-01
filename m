Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6F3606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Nkf77/hV;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lGCDVOtX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DF91808AE;
	Sat,  2 Jan 2027 14:12:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FPlT4Nvyy0Pq; Sat,  2 Jan 2027 14:12:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D8CCD80880
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899122;
	b=J9Ld0gaAKoC+f2evYFQY+hkMFE9/I3+bZfw6BU5hrMI4uWlyvUmc1GPt97Hw8Ib3iMdS
	 DlE4Vm0eMAoEYovCM2Bh75Fbda4VXAWQS22g/+WoAv09A7t+7ocuTc2SVuoEZAsi4zp29
	 hZb1cWqdPl9nsA8ssGugQymkD8R4Ydm4M2hqvWxSZdkPJyvA/d8HycH+9VW8Ki7Kxqoix
	 MpyJrqFpCiHZTCYZFAVQa/VLAKSQFuYICwKvpHVaq9EcxzuHs/VnhbREDGeROi6rCaAfK
	 GMqJRaJKkZ6+RleNNYE4Y+LEh0EkC/DHN6zAZR83ilV2bJKTwkxdO7bXSVCdq4WjEVw==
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
	bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
	b=TQRUn/aSSg747ACCgwg9fwj6k+ClmQYco8jBHQwvwbkN22HRpeOU6BtpgJNdjoDf0DSk
	 tyEUPffVp20ljG4fMIr4d54P0yAlnCCWpHdA1UfEJubOSmLPiq+EbnLsGaNG16lWCWsgH
	 y+i7nX0VGa9C+LNRkSGCwwyiCD+2PSiwNLU8O6ej+Ri6vBSc5/x2C7vp5IIIyaJRUBrPK
	 PWU9FZBYEJ3a1R83dWpFa5ODNkpqcFa9ZxS99y/Mq1KjClk94lySvm3JMU7SVRULJ1nXh
	 XGylkaKyCru7sUtMT59EpPWb9KC3tuQkKMBeFUbiMmorHSE8nkgARTIejr5onZUYSIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lGCDVOtX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899122;
	bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nkf77/hVqvkhSo6fX9aB8tOH6ZTWf7cZsWCu8MIwp7j3rel+7HT5w3lrFmOBVJBTC
	 XjPbYDuzmeUsjts1/f/ghWFwVtm8MUvrK+30DPQe/xyEDJjQYWgKsDtkLZiccERnLe
	 c8JF+8MuCq2IMsPIFpZdYlwlh4YUYAmpUxwaulPhYYJjKdlbWABnDBd+SXAeGB8DbY
	 KbVIjyrHfi1gt2Wmi4ezASlrsUQfZ6DuazWUaUbWg/galO5Jyy2EhBXSq/Lm5kQNN5
	 XGCePVakZoOtxkExsrSvkNGOzie3HcQCAWxWmNRx0hqaqKLQCgo9QCV1hn0HFu+a/h
	 vv5s2g9O6EIKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D8CCD80880;
	Sat,  2 Jan 2027 14:12:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1203CD7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0439180BB8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M9LjSPkFJwxs for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 12:04:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DA94280BB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.67.36.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.67.36.66;
 helo=mout02.posteo.de; envelope-from=nick.hainke@posteo.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de
 header.a=rsa-sha256 header.s=1984.8680eb header.b=lGCDVOtX
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DA94280BB0
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:51 +0000 (UTC)
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id A753B240101
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 13:04:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
 s=1984.8680eb; t=1798805088;
 bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
 Content-Transfer-Encoding:From;
 b=lGCDVOtXO4ujN4CR1WQqIaBeiTvK9CVLHdwaUSYNu7WkV5EGV+MjShirtlWb6vKPB
 L/bv6Qvb4ci0//RcyT4qr1x7FtXspZAmLxhjhklVaZGrBBF02xPF8AtAXLVMLavV5y
 qTtruQGqaSacMSrEI2+4zKeJjx2lHK66EFPZBgM5ZeDlCvWeNouQZvoYKT6KB3oaDu
 prkiv+Fpx6RrBjcgr+680hayxnqUFQrEjovtfXQcjdqQP5LatoPLiqzf8yvZcfSumh
 /AgLHc5YpHp0Ur62dU+lQb6vbp1e91fm4UJ4v7BK8QGx1s9/XLwsrucBFQGA1TPxLc
 MWMk4MO4+hLTg==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4k12YV3JTHz9rxQ;
 Fri,  1 Jan 2027 13:04:46 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net 2/2] igb: set the clock frequency again after a reset
Date: Fri, 01 Jan 2027 12:04:47 +0000
Message-ID: <20270101120406.77840-3-nick.hainke@posteo.de>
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

