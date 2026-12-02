Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3981D60A3838
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 00:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=URCbmUu4;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=D8bjBYDY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D26D60AC5;
	Wed,  2 Dec 2026 00:23:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZWzmUjvKy-uT; Wed,  2 Dec 2026 00:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3575B60ABA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796171017;
	b=YpGXnQjI/BI1a2QpK48ug6aluw/asQ8GiJnTQ1l9boMo7qpiuSAFJIC+bhp3L2e/wuq6
	 gmQPBiUQfHKYiEv1jD4aW8fm5kQA0mX2WlPN4S03MqlU44ozIWeBX9ukb978XgL3Lftb5
	 Z6Q8mPebKYowF4biuXqm5uetxrBJsJw8yzzW7B/I+77aHw2LVb+kqqGcJqb4HsuMhL7H4
	 qB8LECS1hl1gfkh+YZGoMWVnvLiyUeOWWr6G2LdufYHFlc9d1lp2cmXAlsvhyFByDFE+A
	 fIZ6K94Rzq3gbA1fFb22pZZP4ez68Amw++0rcty0mD0YWBb+2loGIJKFs/JWj+Lqyhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796171017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=YaSHoE8jt/2SITm9q9EVPFQBlwFeXQPys2l2BJ6Apr0=;
	b=RBjZYnezfHBIWcQ88aND9BpVvWvaTjhIgaQ4s9jl9LYvUHhtIqxtRcMn03ukquTFS6N/
	 2HjJ89qy6OjKIis98j+LmoD4vYC+qhzIEnv30555NMhZ3sGKOjVL2Lh4cb+YMFxKjkWVk
	 dVxFW6caSWpL8n0TFyKuSCA3JhPc7DMIrhPWq3P5WkJz82qbuGBg9EBI/t3HhbxObpKGc
	 v9X38/xdgiO4KHxag5tlKTbhADqujhq4RX7aGTYagAxwegKumXXXykaAnatwvCvMQKb89
	 0YIHspDaK13ZP5XZYJukQd2++VKV5lOfr/6ur8tv/ppMQY5ostu20Ax7nfrblfsVclQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796171017;
	bh=YaSHoE8jt/2SITm9q9EVPFQBlwFeXQPys2l2BJ6Apr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=URCbmUu4dthujAFVSlS1ycT/PmD0l1ITtA8R0296S0VBPMUTfOFtqjcqNNLtQVI+6
	 11Yo8IAz48z3UUgAg4H6HDhJ/tBLtbIuxx2ok56kK/SBr4hu5pfNg9Cm0jhzRWS3Vb
	 BiOh2JsnEcnVCbqMvsX8jOc9fhoESE2cfPOPTdF+JxXdsNUhzp7KbgSrXBafWGEJui
	 P0YyuawNuZSrMGV+qjYKWgMEILnWNKuQMohFpIJvFUs5xwjSIMjq9sti3FIK7qftki
	 iyhXIMs6hz7VW+isxKA2TlCrOdDn2syoEKajYAJ67MKTat5qEk4yYy55E2WN9pOVS1
	 Pqz0ID/ENg9gA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3575B60ABA;
	Wed,  2 Dec 2026 00:23:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CC48472
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 536E980F6F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L0xICM-xYVOR for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 00:23:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 416F481E9A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=195.10.208.46
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.46;
 helo=mout-b-106.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=D8bjBYDY
Received: from mout-b-106.mailbox.org (mout-b-106.mailbox.org [195.10.208.46])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 416F481E9A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:33 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jfJQ95BRhzNkH6;
 Wed, 02 Dec 2026 01:23:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796171009;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YaSHoE8jt/2SITm9q9EVPFQBlwFeXQPys2l2BJ6Apr0=;
 b=D8bjBYDYN5qmZXOIbroBrwMVZRHP+8Qkl8NAjNwySSyoh/FBjQllzVDwl2DSY4tetnZ1Kp
 oOLw6GesjeEaC9IsKhzwfejZqJF6Fp6kmRdryb0WluJ0h8dBZvEU570iMq9TlZcAmU0vVC
 voQr+WpVCgyo99Q4mqWxPiQVVRbxsSE2L1FTxWKy0VaWUpHoQF0ijV/wEToadzumtumNlV
 bHOfpX4neH+IGRXftFFQMjhPx1twT3oJksQ18jyiPtVCzsPhAx8If4dc65uFN8S87FcuUe
 GK8vhXClrslF/SnRMyNeaoUoxVmjNUmnY3/VMn9r5V6T4F4AXZCuQyIZwKKPBA==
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
Subject: [PATCH net v7 7/7] igb: only allow runtime PM if the device can wake
 up
Date: Wed,  2 Dec 2026 01:23:15 +0100
Message-ID: <20261202002317.3140591-8-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202002317.3140591-1-antonio@mandelbit.com>
References: <20261202002317.3140591-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfJQ95BRhzNkH6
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
index d7a4b41..6c29152 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5642,6 +5642,15 @@ static void igb_watchdog(struct timer_list *t)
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
@@ -5794,8 +5803,7 @@ no_wait:
 					return;
 				}
 			}
-			pm_schedule_suspend(netdev->dev.parent,
-					    MSEC_PER_SEC * 5);
+			igb_schedule_runtime_suspend(adapter);
 
 		/* also check for alternate media here */
 		} else if (!netif_carrier_ok(netdev) &&
@@ -9594,7 +9602,7 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
 	 * waits for the suspend to end: waiting for RTNL here would deadlock.
 	 * Only try to take it: -EBUSY keeps the device active, and
-	 * igb_rpm_retry_task() schedules a new suspend.
+	 * igb_rpm_retry_task() schedules a new suspend if it can still wake up.
 	 */
 	if (!runtime) {
 		rtnl_lock();
@@ -9764,13 +9772,13 @@ static int igb_runtime_idle(struct device *dev)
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

