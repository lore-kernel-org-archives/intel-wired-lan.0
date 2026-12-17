Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7081606A336
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MwPTuz+G;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Z50SAt7n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4BC78212F;
	Thu, 17 Dec 2026 15:49:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qKnr5gGAwEiV; Thu, 17 Dec 2026 15:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB68C8207D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522572;
	b=pvpiJfKpx6fu9YAFCvACZtryC4TUO/Rn8YkZ1dQL/mUPfrpWTzSm7Bh48F6e4uLcH8AC
	 YEfWK1bgYtkzYAwXsperjkNZtFxgkUsl2r1KJFwSSJFe+G0XkcsXA4gQWkTepA+tEK9rw
	 nbZbhTV7mtSyA+Y73PKv5ADSqM4y2BQRyWHKE8bXYc02MD1BoBW+aNGBEMKj0S0F7B01Y
	 wi9fCjsoHuQi0Gl/fm9JNjMoTYLrE4o7RWb3zmO4C8cFBzGBTB/nLmz9gmcTXSvnCg9d0
	 L2D8boLTxkWfl+Q50hQYA1/CqvZ1v2CMCXrGKvZ6LjkCBU9HJH3gWArP/VMeRrPkelw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=oEZWd7j3jpqUzD/Z8+V/HLZ3Xc3ROqCDWiW3FEyPmZo=;
	b=fAWMtkQtT6vr2K2z18G94ONQy1epaRzXqPY3yuY4Krz3AKMHT4rRW7KKqGTVCj+BpO17
	 10GeSmKMZjduBXEe8iW3WoY9JLXPryl9xziXnFeJm175kXOpdZ0xgvdFN7GfC/YUF6Ev5
	 IFdDCZRBAmMPeuvv7EmoiXhEldQ5Ug3DPwI1lyYi1tlh02UgV9C91g8PfbVzd2kNic8uL
	 ZBIJAIGlIQVA1Tr8VBnkkF9ZZaCzn4Yrw+pgeiHXW5ECSAbRpk2A1qrs8t3eiHyMuObbV
	 JjDnqSnVgnNRemQ7j4BCONDYjipdTcJEdiK0HeRWZG9ozWXaFtrqNU+C0oAcZidpCcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797522572;
	bh=oEZWd7j3jpqUzD/Z8+V/HLZ3Xc3ROqCDWiW3FEyPmZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MwPTuz+GCGXZRMn90rIu9xK+5K7d2DVr+dYaRzRlQqHDDFM7T4JXYbz6SSgXtnBTm
	 GFEW7nVsrKUvIS+4Rgp4U2X3aOejLowM/OMOCdj/5Hcqgeo4Id7wKlOF6x4htYz/+r
	 y5ukaOAMyK9ylowquaNE62gs+jLKbAZrcm/eVXghgeqMWfHSV6diApXnhmEbVwrid4
	 RB5dTiMmiTao4HNg7sth2OLYOP7+nPqB8sBRyCNvs4VNmibGFzuMFB7qhEs5KFu/qH
	 4iSzJ9ORKPQ/YLxxq8ZMuKTKewg1QsKsqmWcORD9jSZMDv91D2hyw+MW/YoOanLQbR
	 Oma0FAOAvKe9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB68C8207D;
	Thu, 17 Dec 2026 15:49:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E1AA1105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C7B8760F36
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cqbS6RYgo05Z for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 15:49:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C8080608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.55;
 helo=mout-b-110.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=Z50SAt7n
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C8080608A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:29 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jqwFd2q2czNlhk;
 Thu, 17 Dec 2026 16:49:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797522565;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oEZWd7j3jpqUzD/Z8+V/HLZ3Xc3ROqCDWiW3FEyPmZo=;
 b=Z50SAt7nzv1uCld3t9xIQhsaqPC2XAZRGrfAn0Jr9sFMu7TGmjrfaXbOe73Mb9XcWQGs8v
 GtFfomXjq+MmXeZ04OcuxO2lxYS9v5aCzRtJD3VJarO/tjU7WzpxBcC319MrKgQY5Mibou
 xDBl+xnMEw8DgoDUSnIJE+cvO6ndJY9I3IlwWO80p0Pfn6e7UoisgAsqjpcR5AAVuwInkL
 49QnJaZOP+baexIBRo5TtHmk561Xx4deJhGLJU4RGFgNswIqI+gGqvOuIKMkhYMNYEId7z
 IlwLJNq5wV4UKhFdCPhm8s/VxJbI6BYYK2TAKgdf1092TpyRoJ/uKNHohhzw9w==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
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
 Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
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
Subject: [PATCH net v10 5/5] igb: only allow runtime PM if the device can wake
 up
Date: Thu, 17 Dec 2026 16:49:07 +0100
Message-ID: <20261217154909.2455384-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154909.2455384-1-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqwFd2q2czNlhk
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
count balanced if the result changes while the driver is bound. Check
it again when suspending, as it can change after the suspend was
scheduled, e.g. through d3cold_allowed.

Tested with the 82576 emulated by QEMU.

Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v10: removed a comment about the work item of the dropped "igb: don't
wait for RTNL when runtime suspending"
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

 drivers/net/ethernet/intel/igb/igb_main.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 747fb41..272d482 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5676,6 +5676,15 @@ static void igb_watchdog(struct timer_list *t)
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
@@ -5828,8 +5837,7 @@ no_wait:
 					return;
 				}
 			}
-			pm_schedule_suspend(netdev->dev.parent,
-					    MSEC_PER_SEC * 5);
+			igb_schedule_runtime_suspend(adapter);
 
 		/* also check for alternate media here */
 		} else if (!netif_carrier_ok(netdev) &&
@@ -9792,13 +9800,19 @@ static int igb_runtime_idle(struct device *dev)
 	struct igb_adapter *adapter = netdev_priv(netdev);
 
 	if (!igb_has_link(adapter))
-		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
+		igb_schedule_runtime_suspend(adapter);
 
 	return -EBUSY;
 }
 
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

