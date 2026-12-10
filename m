Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47476606A32F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8Nq3qSsH;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FIViL0f8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A7F160AE4;
	Thu, 10 Dec 2026 15:35:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M2AsbHyk-Phk; Thu, 10 Dec 2026 15:35:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AFCA260AB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916909;
	b=L8WO4sXwf9N8FTWdLDlmxN4VyhPmwsuqpL5an/eUoRbZZbPblZKpHuX2cXZQv72HNqrz
	 j1LM8dTl5QyCXHSEg0JyIw+qAFLGyChAcv1RY766kRGhtA4IolY4/TQswbquihAQjHgrg
	 ar3Y9u3dK2jmn/oolOJfAj4yLU3F4rjAs5sWu6rZ1Y5bjCNtWoUx5RIe3fcmtxyUhQSx7
	 +U0Q6mW2SetVK0e6EvrpxKrQfedxtnCA94Ij80OdoOhfHTzc/GLqGgNKl73hAqzQjm/U6
	 EWk8gZGUsaX3JYSSK2tyaUVh8cP9+T611LjkU0p6edHwfQUe3rwU1OvjisR/kte+6mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916909;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=f8cduq5cJ4HjmyRSZ72bXurhZ03K9BKlNRMPKUB/I30=;
	b=sGF7QAx+/Tx75iV//+5x82RANRl9UWYyo6DqMNfNFCPc2uJmrZdVXngFhf2JymWZkfmF
	 dUL3ajo9f1+Svm1J+9hAD9TFGFR+/FTQ2MwBsbuv9roPCO5UqOyTjRK6GMnaKOW5FT1oL
	 9t2BQcB7LHk5TSFStexfNGAr08UX/uF8p0May8d4VQTKu7zZRZc2dCpTYHvnw+LXP+0ai
	 r+/AJdcwWMsKhvT/wkRVlBK7Kgd/CGdqksOMy0YrzO9e3d+Z0TSTIFTTygtnNb7+TU+4J
	 IEK1YPHhfBk4xX3buidSAG4+kaCr64ir9gMNX26KvedAohOfrb+Ov2BsH4J0Hgw1tJQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916909;
	bh=f8cduq5cJ4HjmyRSZ72bXurhZ03K9BKlNRMPKUB/I30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8Nq3qSsHee7Kl1ahti6kJ9j2zHOGaqtDIAvBbQ3HwM996xcGQ1z38blgO1SEyEYI9
	 yANnYWL1I0bmRmTiHDH/vCfCL7FU7yPd45HBwXvaVO2/6kMROwEyVms4WFCTBx84y7
	 AGwT7HLZ+tQvqwt1xN9NGbWJWxeuKWvulDi0so6zR9Uz9KQOoQlyuC878F+FnXKCT9
	 EAsShzacQi5fqA/DgV52xGr7qoWPMajSIy+HOk4FHD3Z8sX2C1ZbyjYun4sWRuRLpB
	 aTAgvgI4Jn+4/MT6HS4kb44+ZD5Pe5lRRO3yQncPftqSD1CCizrGtD5/cRQQtDm3oa
	 27ve699AvYOUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AFCA260AB9;
	Thu, 10 Dec 2026 15:35:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D4A0E36A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C39E28201E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OPNeAkEFDW4s for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:35:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C78282004
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::112"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::112; helo=mout-b-112.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=FIViL0f8
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org
 [IPv6:2001:67c:2050:102:465::112])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7C78282004
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:06 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jlcGH3thDz5w9W;
 Thu, 10 Dec 2026 16:35:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916903;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=f8cduq5cJ4HjmyRSZ72bXurhZ03K9BKlNRMPKUB/I30=;
 b=FIViL0f8mnE1fUjxUK89csFpf71WAV2yceAFJqPjh+EvMWrPHj783bq2GhOUxOkShTDqCM
 9jsgukvfMczp4Ooo2tQahPu1jmiO2LXeOhjhNz8sbLlkTXcRnrGhwFLcsSeddkyfRlgfav
 E1h7vbKo8bKEklj29Thl7/upQFU/SWDeKRKJ29xMvGrh+MZF8QQaySLwJe6dg411kGz5aS
 545yWI+wSdQrKwy1T6oWwRzz8Q9k9Vx/cLTqN/QOaD1O2m2DfLVra7bELVnvBP8bGHQqwg
 v2IGJkhad48IXU5SR6CjFpUV8ONRhWV3jimcP795JkUPZK25Ft1AF9c8OxueDg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Joe Damato <joe@dama.to>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Sven Auhagen <sven.auhagen@voleatech.de>, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v8 6/6] igb: only allow runtime PM if the device can wake
 up
Date: Thu, 10 Dec 2026 16:34:48 +0100
Message-ID: <20261210153450.1913294-7-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210153450.1913294-1-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcGH3thDz5w9W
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb lets the device be runtime suspended even if it can't signal a
wake-up from D3. Such a device doesn't notice the link coming back, so
the port stays down until it is resumed from user space.

Only schedule a runtime suspend if pci_dev_run_wake() is true. Devices
that can't wake up no longer runtime suspend, even with power/control
set to auto. Checking it when scheduling the suspend, rather than at
probe and remove as e1000e and r8169 do, keeps the runtime PM usage
count balanced if the result changes while the driver is bound.

Tested with the 82576 emulated by QEMU.

Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v8: no changes
v7: mention the wake-up condition in two comments (Sashiko)
v6: no changes
v5: check pci_dev_run_wake() when scheduling the suspend rather than
at probe and remove, which keeps the usage count balanced (Sashiko)
v4: no changes
v3: no changes
v2: no code changes; mention the tested hardware

Note: igc has the same issue: igc_probe() also allows runtime PM
regardless of pci_dev_run_wake().

 drivers/net/ethernet/intel/igb/igb_main.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 6e96461..d5e16eb 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5659,6 +5659,15 @@ static void igb_watchdog(struct timer_list *t)
 	schedule_work(&adapter->watchdog_task);
 }
 
+/* A device that can't wake up wouldn't notice the link coming back while
+ * runtime suspended
+ */
+static void igb_schedule_runtime_suspend(struct igb_adapter *adapter)
+{
+	if (pci_dev_run_wake(adapter->pdev))
+		pm_schedule_suspend(&adapter->pdev->dev, MSEC_PER_SEC * 5);
+}
+
 static void igb_watchdog_task(struct work_struct *work)
 {
 	struct igb_adapter *adapter = container_of(work,
@@ -5811,8 +5820,7 @@ no_wait:
 					return;
 				}
 			}
-			pm_schedule_suspend(netdev->dev.parent,
-					    MSEC_PER_SEC * 5);
+			igb_schedule_runtime_suspend(adapter);
 
 		/* also check for alternate media here */
 		} else if (!netif_carrier_ok(netdev) &&
@@ -9613,7 +9621,7 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
 	 * waits for the suspend to end: waiting for RTNL here would deadlock.
 	 * Only try to take it: -EBUSY keeps the device active, and
-	 * igb_rpm_retry_task() schedules a new suspend.
+	 * igb_rpm_retry_task() schedules a new suspend if it can still wake up.
 	 */
 	if (!runtime) {
 		rtnl_lock();
@@ -9783,13 +9791,13 @@ static int igb_runtime_idle(struct device *dev)
 	struct igb_adapter *adapter = netdev_priv(netdev);
 
 	if (!igb_has_link(adapter))
-		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
+		igb_schedule_runtime_suspend(adapter);
 
 	return -EBUSY;
 }
 
 /* Resuming and releasing the device runs igb_runtime_idle(), which schedules
- * a new suspend if the link is still down
+ * a new suspend if the link is still down and the device can wake up
  */
 static void igb_rpm_retry_task(struct work_struct *work)
 {
-- 
2.56.1

