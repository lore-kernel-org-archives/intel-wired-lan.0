Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50316606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FYteRLnV;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=GaVD/M78
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29E3260A6F;
	Fri, 11 Dec 2026 19:06:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0tcA4Tfll3B7; Fri, 11 Dec 2026 19:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F4F360AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797015968;
	b=O9rDIElBFtBnYtv+bsI3Xb8YTJvcLI/ZYkIloUrPNoM4kFaZzntJYj1o0Ypi2XfoJ4EN
	 sprKI7+BR5g0euvoV6ptRLOqbFrh/knYF7qlyVbImdBbu1wdCLNn1grWcqlZUL6M6v9bC
	 IzgUWj7L7xtroDEQfsab5gr5ueXY44jUP4NYWoWCawHXxY2U/XAFwGnV2fvkn5rFOUUPr
	 c7CCOa3UZhj05U/rEhXVH9q3KhkJyT9p/+QmQVJ8DpLAOcvncs68k3V7KNKHPMK3AyV64
	 K4Ffyc9WpDfsHqvxDDExwfR/MNcOow+Y6xwJaU3xPT2wmbYbnZqvxuAX4sjATC+IRsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797015968;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 Received:Received:X-Farcaster-Flow-ID:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=N9ex26cjI/5mRojgufn80I+igKawlRwQ8Yghu9i8KqE=;
	b=YBb79/wbnu0298hU8O/NmBab5Pg37JIYfl79mOHLBLLA2QEtp0FtoXhRko0sZLjlVaqP
	 wMGlfyiBFj3X3nSLIWmKSD7yPE6eRV8Hu90gqt3gFssc1fTuLfXC4vzkYYIe8wUS0R3XN
	 mZYj8DfIPiG6eoFMei1HCnd4oRVH4B0AftMg9EmYyoN4jHQGvocYaUGpwHMzxNuduOBHa
	 ytZxRZxNWPzImXWjMNPg0xkpG4mCp3duceG1XjbxSmyHHWkoepykRXYP2VK570quO90Ag
	 VNrt+bZ4eO19EhhkHzzaONn/KCAxVWhe9RD691x5tMmsGQe7jhKWa6Uc9EtLcNzMMGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="GaVD/M78";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797015968;
	bh=N9ex26cjI/5mRojgufn80I+igKawlRwQ8Yghu9i8KqE=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FYteRLnVw2qrHSf7eXWQYxIWWDRsKNm/lQvgjaVUxDEVCQ6DvLp0Y/0b9KWu7H8xt
	 tr0iANicP03jgK7pXYTIddMQ6T1thD6IxUblAcdziA6OUYNqkfNTmIqqds1piCMsC/
	 UBRwGWKan+DmREF/bkqCVEufPAgHQAl1/5SDbaC+nqS6qmSCxYU4VkzwzJcohwB0su
	 yGGw7BgQmNLiDsV6aKVI7MwuxG9wE0vUe3zPnxMEA6scKNNy6j1CPqi+DbYOvTuIaV
	 5F5Oxi4vaWHR9VVIiAsWCsIBUPVdEMZuVMPyfXmAj9L8VW7H/IStQbsi3NomlJZbId
	 mECAGG2te34eA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F4F360AC9;
	Fri, 11 Dec 2026 19:06:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B2485F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:06:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9845660AC9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qPpeMemRQ0pb for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 19:06:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32CF460A6F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=52.26.1.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.26.1.71;
 helo=pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com;
 envelope-from=prvs=7988d7cca=hagan@amazon.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=amazon.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256
 header.s=amazoncorp2 header.b=GaVD/M78
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com
 (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 32CF460A6F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 19:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
 t=1797015965; x=1828551965;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=N9ex26cjI/5mRojgufn80I+igKawlRwQ8Yghu9i8KqE=;
 b=GaVD/M78mfF1YgCNmxyeD0As9qXwVQpRmuiaWBmUv8TA31nufMK9y9Ll
 NlrX33qcw6Nv6TPGalLJsH1e9sqQniV28Q4NTGGEZfSs/au1tufPwCIRe
 /ibxBV4XEGMazR7hIEkuRYyo/20U3cjCyHc9fUAOzwoV1Be/buo+kLreq
 oRDYrUwdSn5JIX403FH3vNzJ2YHsxycZ3PW10IEplPV2I1O+P1X89uema
 Krks+hLAKcJrVD6ABBqakfGHfHTwWNQ+8s4ZkP8yLRzbFylCyf5eJ/cqU
 8z3VjDCaxdSeJD2aBKrpB85YpNsks1TNCUpijZPafSt2vfA+t2s6D2EHx w==;
X-CSE-ConnectionGUID: yGwsjGrGR9elERwWRXKC4Q==
X-CSE-MsgGUID: ELgpi7DRSPGXo06bqSh1Qw==
X-IronPort-AV: E=Sophos;i="6.29,94,1794873600"; 
   d="scan'208";a="36755344"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO
 smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
 by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 19:06:03 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:30412]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525]
 with esmtp (Farcaster)
 id ee42e471-8336-4192-8748-a3bb893ac83f; Fri, 11 Dec 2026 19:06:03 +0000 (UTC)
X-Farcaster-Flow-ID: ee42e471-8336-4192-8748-a3bb893ac83f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 19:06:03 +0000
Received: from dev-dsk-hagan-1f-c6b5e25f.us-east-1.amazon.com (172.19.159.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 19:06:02 +0000
From: "Craig I. Hagan" <hagan@amazon.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
 <przemyslaw.kitszel@intel.com>, <vitaly.lifshits@intel.com>,
 <dima.ruinskiy@intel.com>, <hagan@amazon.com>
Subject: Re: [PATCH iwl-net] e1000e: fix link stuck at 10 Mb/s after DMoff exit
Date: Fri, 11 Dec 2026 19:05:57 +0000
Message-ID: <20261211190557.24688-1-hagan@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-226237@kernel.org>
References: <20261119221548.10466-1-hagan@amazon.com>
 <sashiko-outbox-226237@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 22:15:58 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> This problem wasn't introduced by this patch, but can unlocked updates to
> adapter->flags in e1000_intr_msi() and e1000_watchdog_task() cause a data
> race [1]?
[...]
> [1] https://sashiko.dev/#/bug/linux-63b75aa0-7ff8-4f26-8fdb-d0ecb891cbfa

Sashiko, 

Apologies for the delay. The two writes in that condition are both under
FLAG_RX_NEEDS_RESTART, which only e1000_es2_info (80003ES2LAN) sets.
On I219 the interrupt handlers do not write adapter->flags and
e1000e_enable_receives() does not clear FLAG_RESTART_NOW, so it cannot
occur on the hardware this patch is for. This patch adds mac.dmoff_at_lsc
and does not touch adapter->flags.

For 80003ES2LAN, one way to address this may be to move the flag into
adapter->state, which is already updated with atomic bitops, as in the
diff below. e1000e_enable_receives() clears the bit before it re-enables
receives, so an interrupt that lands in between leaves the bit set and the
watchdog still schedules the reset.

Unfortunately, I can't test this. The only hardware I have is I219,
where these paths don't run. Someone who can test it on an
80003ES2LAN should take it from here, unless people are willing
to risk a compile only change. I am happy to coordinate if someone
has the ability to test.

Craig

--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -445,7 +445,6 @@ s32 e1000e_get_base_timinca(struct e1000_adapter *adapter, u32 *timinca);
 #define FLAG_MSI_ENABLED                  BIT(27)
 /* reserved BIT(28) */
 #define FLAG_TSO_FORCE                    BIT(29)
-#define FLAG_RESTART_NOW                  BIT(30)
 #define FLAG_MSI_TEST_FAILED              BIT(31)
 
 #define FLAG2_CRC_STRIPPING               BIT(0)
@@ -478,7 +477,8 @@ enum e1000_state_t {
 	__E1000_TESTING,
 	__E1000_RESETTING,
 	__E1000_ACCESS_SHARED_RESOURCE,
-	__E1000_DOWN
+	__E1000_DOWN,
+	__E1000_RESTART_NOW
 };
 
 enum latency_range {
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1817,7 +1817,7 @@ static irqreturn_t e1000_intr_msi(int __always_unused irq, void *data)
 			u32 rctl = er32(RCTL);
 
 			ew32(RCTL, rctl & ~E1000_RCTL_EN);
-			adapter->flags |= FLAG_RESTART_NOW;
+			set_bit(__E1000_RESTART_NOW, &adapter->state);
 		}
 		/* guard against interrupt when we're going down */
 		if (!test_bit(__E1000_DOWN, &adapter->state))
@@ -1896,7 +1896,7 @@ static irqreturn_t e1000_intr(int __always_unused irq, void *data)
 			/* disable receives */
 			rctl = er32(RCTL);
 			ew32(RCTL, rctl & ~E1000_RCTL_EN);
-			adapter->flags |= FLAG_RESTART_NOW;
+			set_bit(__E1000_RESTART_NOW, &adapter->state);
 		}
 		/* guard against interrupt when we're going down */
 		if (!test_bit(__E1000_DOWN, &adapter->state))
@@ -3233,7 +3233,7 @@ static void e1000_setup_rctl(struct e1000_adapter *adapter)
 
 	ew32(RCTL, rctl);
 	/* just started the receive unit, no need to restart */
-	adapter->flags &= ~FLAG_RESTART_NOW;
+	clear_bit(__E1000_RESTART_NOW, &adapter->state);
 }
 
 /**
@@ -5235,12 +5235,11 @@ static void e1000e_enable_receives(struct e1000_adapter *adapter)
 {
 	/* make sure the receive unit is started */
 	if ((adapter->flags & FLAG_RX_NEEDS_RESTART) &&
-	    (adapter->flags & FLAG_RESTART_NOW)) {
+	    test_and_clear_bit(__E1000_RESTART_NOW, &adapter->state)) {
 		struct e1000_hw *hw = &adapter->hw;
 		u32 rctl = er32(RCTL);
 
 		ew32(RCTL, rctl | E1000_RCTL_EN);
-		adapter->flags &= ~FLAG_RESTART_NOW;
 	}
 }
 
@@ -5327,7 +5326,8 @@ static void e1000_watchdog_task(struct work_struct *work)
 
 					/* MAC exited DMoff; do a full reset. */
 					if (!(pcim_state & E1000_STATUS_PCIM_STATE)) {
-						adapter->flags |= FLAG_RESTART_NOW;
+						set_bit(__E1000_RESTART_NOW,
+							&adapter->state);
 						goto link_up;
 					}
 				}
@@ -5425,7 +5425,7 @@ static void e1000_watchdog_task(struct work_struct *work)
 			 * the Rx packet buffer.
 			 */
 			if (adapter->flags & FLAG_RX_NEEDS_RESTART)
-				adapter->flags |= FLAG_RESTART_NOW;
+				set_bit(__E1000_RESTART_NOW, &adapter->state);
 			else
 				pm_schedule_suspend(netdev->dev.parent,
 						    LINK_TIMEOUT);
@@ -5453,10 +5453,10 @@ link_up:
 	 */
 	if (!netif_carrier_ok(netdev) &&
 	    (e1000_desc_unused(tx_ring) + 1 < tx_ring->count))
-		adapter->flags |= FLAG_RESTART_NOW;
+		set_bit(__E1000_RESTART_NOW, &adapter->state);
 
 	/* If reset is necessary, do it outside of interrupt context. */
-	if (adapter->flags & FLAG_RESTART_NOW) {
+	if (test_bit(__E1000_RESTART_NOW, &adapter->state)) {
 		schedule_work(&adapter->reset_task);
 		/* return immediately since reset is imminent */
 		return;
@@ -6056,7 +6056,7 @@ static void e1000_reset_task(struct work_struct *work)
 		return;
 	}
 
-	if (!(adapter->flags & FLAG_RESTART_NOW)) {
+	if (!test_bit(__E1000_RESTART_NOW, &adapter->state)) {
 		e1000e_dump(adapter);
 		e_err("Reset adapter unexpectedly\n");
 	}
