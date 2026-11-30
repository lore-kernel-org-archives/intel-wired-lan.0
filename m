Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393A0606A327
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 21:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=uWwyHdoV;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xpX6ZkeY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B95E80F35;
	Mon, 30 Nov 2026 21:37:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wh94aXvsFqAH; Mon, 30 Nov 2026 21:37:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5716580F39
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796074674;
	b=pHMNaAKvw9c+1wh8jkXv0Jdov0Q6erfj7dJNL2sV3IsPiGwW1WyhdCxNIUd5wlEIEtx4
	 PxU7r1HebvpQuyl+k7qgtXZbH96i12vRAF1BUWOz1I3TrS+4+6F6lYU/WNBeTxrBDkUz4
	 mj64p38PaAXfy0ohDdVdntp4z1yfG/1w4V6rde67wRGlChXyAywePuUDA854G6Tk1CY+5
	 m8kQRZbe2QxY2Tn6Xgq0/EHoycLaVsS3U17/fODy6QdUzIhZ2Cu/Fi5jtzsUR+cHX3bg5
	 eYyXU13Ml3yk3Ew+CGACZ4G/DQq3F1AYtkcTKNufHRou1qx8BQgnE3CIy26fr09G2vA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796074674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jnW/D4uqqVrrPAuwQjLFJ2n1KV6MvoY3sQ37ugxKyvU=;
	b=fX9KK3YH4qM+9mWG3axHvtZouJr0E91lrSWkseUK1HB+bveyQsehxxQ7ijS6MlUFmjDf
	 Qp76j5Ea4FRMrgEUJUENxCJdwjNgdzn7/BbE5hBsv9SGO14/x2qqG4sPQWcv1HA1McHH/
	 EWA8qbYhW0D4a8yZwTkHuOldjpx8Bx6pKNmc9bYcWLdct89SKW9LcP/et6FBEb9J3h97X
	 Jcd+ed/rh5Des6gCZtUV2PKJkj4zrE8Fke+qdBHwj+VLlp5tOGAaAmypOYizkG4tfESrz
	 Ahvb0MLTheFrd/7Rc3bNXAp2TNro2gOcqL3OxCXXHWNOVnrl+jIxiXDUJUIp98/wrXw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xpX6ZkeY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796074674;
	bh=jnW/D4uqqVrrPAuwQjLFJ2n1KV6MvoY3sQ37ugxKyvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uWwyHdoVeStkBxTxlgZllB8GHIl1h3iqZJblt7IWyNndhhy/U3ORvf8pI1nmN3qCC
	 5zlPJYKEFZnQuE+dvROA+hUEIiI0udvD4NTJn5XKQhWvBmn8FchmBb3sIqHDCTygvK
	 WwBEordVzOdYx9KWxK38aLLEl/pfrMbruHLJ/xq8dVZer1cdBwjPIccEamMCojKgm5
	 9waYHe2YXlPjRXLiiug2lWApkmkS7rLQm+S8W3osc9DB7mGknTBtBg6sQnJaDTBv6O
	 Bzebbs+pVDqsh4zz+aT3fJP9N7MfsPNeY4t5kOrLBIdtBVtRK42/tnDE6xCDH2X7aW
	 3cYTuFo8VnL3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5716580F39;
	Mon, 30 Nov 2026 21:37:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 70A29325
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 21:37:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4CE4680F39
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 21:37:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8PfwIbSfsRnk for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 21:37:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 92F9480F35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=195.10.208.52
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.52;
 helo=mout-b-203.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=xpX6ZkeY
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 92F9480F35
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 21:37:51 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA512) (No client certificate requested)
 by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jdcnR6PtRzLlyd;
 Mon, 30 Nov 2026 22:37:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796074667;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jnW/D4uqqVrrPAuwQjLFJ2n1KV6MvoY3sQ37ugxKyvU=;
 b=xpX6ZkeYwQ0DxE5QGuq5JVs+W62nP7LeEAx/Q92d8s9+nIu2W5nwP01HOOGq48VR122ZVt
 jVl7dwM6Bcv08vfPAD5JROOUp/g6KJn/C+ozTCJ6O61/Nv1KnywIy1HU3ACHZWQNsRNKg9
 VJeoA5YJUHJGhxIoksC0IBI0V+ms0yI1DsbTOIf5DxSW1haPBaCpDKjncmU3yLYeZdKwcw
 be/zdpTjhkfds+TthJ320LM6FtlvwBf/RKfbXVeAHbSw/dua2h0UnCfQuxVrl5ay9rq6O3
 2QMjGP5teadL1G6k1sGGl3cW7ErbmBojXlUcCoJcWFeWVHgIcPhbZ7dWPrTfzA==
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
Subject: [PATCH net v6 1/7] igb: don't wait for RTNL when runtime suspending
Date: Mon, 30 Nov 2026 22:37:31 +0100
Message-ID: <20261130213740.3323814-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130213740.3323814-1-antonio@mandelbit.com>
References: <20261130213740.3323814-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jdcnR6PtRzLlyd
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PM core marks the device as suspending before calling
igb_runtime_suspend(), which takes RTNL. An RTNL holder that resumes the
device meanwhile, e.g. ethtool, igb_open() or igb_close(), waits for the
suspend to end, and the suspend waits for RTNL: both hang, with RTNL
taken.

The suspend still needs RTNL, as it closes the interface and frees the
queues. When runtime suspending, only try to take it, and return -EBUSY
if it's taken, which keeps the device active. Retry from a work item:
resuming and releasing the device schedules a new suspend if the link
is still down.

Fixes: 9474933caf21 ("igb: close/suspend race in netif_device_detach")
Cc: stable@vger.kernel.org
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v6: new patch (Sashiko)

 drivers/net/ethernet/intel/igb/igb.h      |  1 +
 drivers/net/ethernet/intel/igb/igb_main.c | 28 ++++++++++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index 8c9b020..4250b4d 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -586,6 +586,7 @@ struct igb_adapter {
 
 	struct work_struct reset_task;
 	struct work_struct watchdog_task;
+	struct work_struct rpm_retry_task;
 	bool fc_autoneg;
 	u8  tx_timeout_factor;
 	struct timer_list blink_timer;
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index d4a897a..fffcb31 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -119,6 +119,7 @@ static void igb_set_rx_mode(struct net_device *);
 static void igb_update_phy_info(struct timer_list *);
 static void igb_watchdog(struct timer_list *);
 static void igb_watchdog_task(struct work_struct *);
+static void igb_rpm_retry_task(struct work_struct *);
 static netdev_tx_t igb_xmit_frame(struct sk_buff *skb, struct net_device *);
 static void igb_get_stats64(struct net_device *dev,
 			    struct rtnl_link_stats64 *stats);
@@ -3426,6 +3427,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	INIT_WORK(&adapter->reset_task, igb_reset_task);
 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
+	INIT_WORK(&adapter->rpm_retry_task, igb_rpm_retry_task);
 
 	/* Initialize link properties that are user-changeable */
 	adapter->fc_autoneg = true;
@@ -3889,6 +3891,7 @@ static void igb_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&adapter->reset_task);
 	cancel_work_sync(&adapter->watchdog_task);
+	cancel_work_sync(&adapter->rpm_retry_task);
 
 #ifdef CONFIG_IGB_DCA
 	if (adapter->flags & IGB_FLAG_DCA_ENABLED) {
@@ -9501,7 +9504,18 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
 	bool wake;
 
-	rtnl_lock();
+	/* The PM core marks the device as suspending before a runtime
+	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
+	 * waits for the suspend to end: waiting for RTNL here would deadlock.
+	 * Only try to take it: -EBUSY keeps the device active, and
+	 * igb_rpm_retry_task() schedules a new suspend.
+	 */
+	if (!runtime) {
+		rtnl_lock();
+	} else if (!rtnl_trylock()) {
+		schedule_work(&adapter->rpm_retry_task);
+		return -EBUSY;
+	}
 	netif_device_detach(netdev);
 
 	if (netif_running(netdev))
@@ -9666,6 +9680,18 @@ static int igb_runtime_idle(struct device *dev)
 	return -EBUSY;
 }
 
+/* Resuming and releasing the device runs igb_runtime_idle(), which schedules
+ * a new suspend if the link is still down
+ */
+static void igb_rpm_retry_task(struct work_struct *work)
+{
+	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
+						   rpm_retry_task);
+
+	pm_runtime_get_sync(&adapter->pdev->dev);
+	pm_runtime_put(&adapter->pdev->dev);
+}
+
 static int igb_runtime_suspend(struct device *dev)
 {
 	return __igb_shutdown(to_pci_dev(dev), NULL, 1);
-- 
2.56.1

