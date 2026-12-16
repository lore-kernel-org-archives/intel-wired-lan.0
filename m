Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0901F606A695
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cQHHctE3;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=IuRC3opY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD881820CF;
	Wed, 16 Dec 2026 10:24:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RNBz_SH0Y_5J; Wed, 16 Dec 2026 10:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F3E5B8211A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416648;
	b=OBP4CYdmJMgdI/W9kYr4YfSCX28Bd23rAdS2R3HcYwxztzhY5XtGWao6c1eKFCUlTEtq
	 EFwDFM6wdw8DF7SLm34COTRIo2qKv3sQlis0ZVkslyCUjnxE5Q1ifkiDP6g8K/C1iNOTr
	 WweEGUoho9eoD42US4x8OeH6KgXth8dGfw80OJkFvAr1SYdoREcC3C1jJmxiG7n71pnUE
	 6tjdbSG53WaPmpAq1TH1dgrh1VOc5+94RYSUoM3YRWLe80wfkIbAEW5cg/CxfzbJ/KGnn
	 UXb7r3c0D1P2Y9S46rLHJDCamos+8FDwhktTurvkDbN70iS511n+iqWfre8w6XxkSEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416648;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=YraTwOEVm9McI4pcBTurQAqyXMeEvzVlbeqyNMTGTH0=;
	b=LDFqpHA4i8FQ/31Aiv91NPx1JJp9Ystk4GdqVJdYLDjBwV1f9WQqg6dXTZQXly5R/SCi
	 7sx52IRwyM+MMQ4VHYrLaiwQqSeuG1JI6L2fDgaykvztcMkDEfq3Q7RBH/OAcynzAPBuF
	 X9sk04gewM4S3n0AcfG/GTu+o/N0CsEaf2qmjtRJvfa3RvAcr+kR4NIV6JY8m9jnKUFgW
	 KQB7QPwYZByCRl7d/RiCSxBT5Y0w9cQoZh5E6ogsnax/omMeFDeRZJG78Yi6wfye5a7HC
	 /O6mwGgFgtqIkfSD8c6bWl2ks5zRtrA7tps9ZvW29vZfDnCiWmFaRk2Rk4WDRV/xmPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416648;
	bh=YraTwOEVm9McI4pcBTurQAqyXMeEvzVlbeqyNMTGTH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cQHHctE3BZ6qSK7KNud4qVtBHS69N9p6Kz6Hzo2X2nJydFVSlyXMaVjHGjcYjAj6S
	 L6KiASzI1qo8KP7MCV65ozKjTUjSaCuz6CLNfAouxiVj6E9RC+fbMtKdxYdInxwBe0
	 ZeJ54v5hR5YRwDNJyo0Pkz5S3XSiK6hldCeJXLAJeZHkHT0D4NP2Xogxe/K5lcoNGU
	 niZJ65YOnjH9GMF7MMfZXhF2Rr4uUOs4ZJa7+XnhP/wviNS2ZMmg/Fu5OrWfBEsMDI
	 ZOT/BXnzRps+t8nosvX0d8Z35kfZ3r0od9p4tpqgRchjY3UGVm7j0q5ETcIOF+cQ19
	 cpkG5aFDxXVRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F3E5B8211A;
	Wed, 16 Dec 2026 10:24:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 10C431BF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:24:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0253940103
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:24:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jp2mL93mkmTB for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:24:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 02021400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::202; helo=mout-b-202.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=IuRC3opY
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org
 [IPv6:2001:67c:2050:102:465::202])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 02021400F1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:24:05 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jq94f2twlzKnF8;
 Wed, 16 Dec 2026 11:24:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416642;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YraTwOEVm9McI4pcBTurQAqyXMeEvzVlbeqyNMTGTH0=;
 b=IuRC3opYG5N23nDVtF/ztaGhM3tEvsEl6y8oKqiUH0j8IkuHwVLRCGwTwXTMYXOGDsa5tY
 /yto8mXVlR1CQZXd3UDlS0jG8neiG+rJzozULRW0jhYhLKhQPJ14jOhxpphrqYo6qcJKAM
 v/cRbOLZwQ8BCDDXqPjCBTcgtjxV1Ybp4NH1C6kaCCuzJO09owO/ukf4/vYkjZHsgvA2sn
 ukw4cHm4ZaKpvtpW6JMn7tMzfE/xdUGUO66MW7yQFsFQkH9SaOJfyj5IKypM6nGh3CiD2o
 K5xVDDEKqkWjVncvoAETqpGcWtj7imeSMWYrvTVfgKSpvf5K48WHVPrs47boQw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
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
Subject: [PATCH net v9 6/6] igb: only allow runtime PM if the device can wake
 up
Date: Wed, 16 Dec 2026 11:23:44 +0100
Message-ID: <20261216102346.2580138-7-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216102346.2580138-1-antonio@mandelbit.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq94f2twlzKnF8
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
count balanced if the result changes while the driver is bound. Check
it again when suspending, as it can change after the suspend was
scheduled, e.g. through d3cold_allowed.

Tested with the 82576 emulated by QEMU.

Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v9: check pci_dev_run_wake() again when suspending, as it can change
meanwhile (Sashiko); comments; dropped Janis's Reviewed-by, as the patch
changed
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

 drivers/net/ethernet/intel/igb/igb_main.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 1e8972f..0e4ce7d 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5666,6 +5666,15 @@ static void igb_watchdog(struct timer_list *t)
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
@@ -5818,8 +5827,7 @@ no_wait:
 					return;
 				}
 			}
-			pm_schedule_suspend(netdev->dev.parent,
-					    MSEC_PER_SEC * 5);
+			igb_schedule_runtime_suspend(adapter);
 
 		/* also check for alternate media here */
 		} else if (!netif_carrier_ok(netdev) &&
@@ -9802,13 +9810,14 @@ static int igb_runtime_idle(struct device *dev)
 	struct igb_adapter *adapter = netdev_priv(netdev);
 
 	if (!igb_has_link(adapter))
-		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
+		igb_schedule_runtime_suspend(adapter);
 
 	return -EBUSY;
 }
 
 /* Once the failed suspend is over, igb_runtime_idle() schedules a new one if
- * the link is still down. A device suspended meanwhile is left alone.
+ * the link is still down and the device can wake up. A device suspended
+ * meanwhile is left alone.
  */
 static void igb_rpm_retry_task(struct work_struct *work)
 {
@@ -9821,6 +9830,12 @@ static void igb_rpm_retry_task(struct work_struct *work)
 
 static int igb_runtime_suspend(struct device *dev)
 {
+	/* Whether the device can wake up can change after the suspend was
+	 * scheduled, e.g. through d3cold_allowed
+	 */
+	if (!pci_dev_run_wake(to_pci_dev(dev)))
+		return -EBUSY;
+
 	return __igb_shutdown(to_pci_dev(dev), NULL, 1);
 }
 
-- 
2.56.1

