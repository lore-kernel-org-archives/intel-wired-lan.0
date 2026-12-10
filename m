Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B31606A330
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oYg6rUxV;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=NJpU2AsX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34A6E40C2D;
	Thu, 10 Dec 2026 15:35:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YIKx2vO-Z_I5; Thu, 10 Dec 2026 15:35:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BFFFB40AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916901;
	b=jj4OIH/x3p0jFkWiDU6K4+FXyH48ss/2C1Rh/OzIanJFFAf28VgyYyj1nskKSjTQW78X
	 uFmhMQgK6TqiLOHfrMU4qMFZAO8G9I3EAuuabf8AtGaCYsEEbexbzi7YKNN/TRKpKNl/I
	 9goGLMvQcgb7MczYyoYzo59+M/TiRw8ITvgjt/L+HGvMqQphX/f/2Pi3Rbcnw9WXCzUVo
	 Bs7zUWks2QudK2Q7/5lvQ8vzzoz7qxbJ4xKK557R8mT0ECsFjAm9GKY4F10N1VoC2IZnu
	 HqZI2wWIfQnO3epe0WQuL1Oel7PZ0okjkCUu3tzRuJ36UgU1uezczuXAA8FviQ2+RVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=SfT8nzJB17oqjajVhYlJqkwOcs20bz4dLCzJRYm0IO0=;
	b=ikbZocsrhjPsBgMH5DwAHbs5vjHbbmzKkaMWTpoj0kSK59yTtKay45CgUqOeFQAdjwdP
	 VlLcDbcLEqM+WMTlyr3ZLhSGTWClyoTN+cRMfFyTtoCAdARd8FUUDNNWiWRJAYFb4ge+e
	 A6pTVo6oB5Climk4D5UApXrOGqejobJAn4Uc6ATLyoQL2houC5LIN+D/C2SiCniRmvoZq
	 skoXBxXlKR+qzf8rGz5KXSEAPXVpnbR4BsO/7Yf1s8ct86N9+cSHMwytZOamgGuPbgYqi
	 +cHHekPX+zymP49NQn/Ze7vD4nKom1YuQMmpAGgHlEooWj9ZEy7CW14BVjZDIa8TReA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916901;
	bh=SfT8nzJB17oqjajVhYlJqkwOcs20bz4dLCzJRYm0IO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oYg6rUxV89UpBuvquPtSPos8F0OS9UUZCuQASKT1RUjBM6MqERM1Gzo2lAaMtUaEN
	 Cx3Nw6i3jec2bzsxgOCeQFq9/JE3iuw81o8Kajx4XP1S9d62b76+YeTeAXBMSh4xEc
	 p+fke5RMtUfgBfk1Hvyze/ok5ugw40aUP4oYicFctd098xgSqk2OdB8i1dfeu0rtSv
	 gdMiHZ0VIzcxce16Zu2O6HhnywZ37GC16B0U3jk4bW1BOIlbT/P0PRRbwL+vHeIj+T
	 Fp0ag6W6xdIViZRlYk1R2zv6O6bw4ZRknRF7Zy1gQv5fyMlJafXZVMHEKFXiu0ba/r
	 rx88Cw1QN1fgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BFFFB40AFD;
	Thu, 10 Dec 2026 15:35:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F93036A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 652CE8201E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LPuvHcCgUuCG for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:34:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1D13482004
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::105"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::105; helo=mout-b-105.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=NJpU2AsX
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org
 [IPv6:2001:67c:2050:102:465::105])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D13482004
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:58 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jlcG73X3Xz9s1x;
 Thu, 10 Dec 2026 16:34:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916895;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SfT8nzJB17oqjajVhYlJqkwOcs20bz4dLCzJRYm0IO0=;
 b=NJpU2AsX4XaoAv93xjGMke9oXk6QVE3ClYVjn4ozmMXllX1aLBTRoWjLN3OzcB9CFdSDbA
 wgy/TLk+fnsPdCIjxuUoCnS6Hb7BuucDHhpLERvjzZ1bs6RPobbvowcMOz/YKSUJ/YoVRt
 SsOdUx9/afLsprKVXPb/B+EjF9Ni2FA0jK1JMFBlLXDcHnXcgPxK6xtuJ6shKVngSYTBqS
 m+YoNJg10uXq0uFUbwnNCALuDCriUFboV3ykH/IXVUqX64A7pEab4Fpba4BGXZZcUCZaF4
 2Vz4ASMIwLLnFAP82KDZWoYks3/caTxvWYlKqZBWNN+cQ9YL/l/9dEpJzQt1EQ==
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
Subject: [PATCH net v8 1/6] igb: don't wait for RTNL when runtime suspending
Date: Thu, 10 Dec 2026 16:34:43 +0100
Message-ID: <20261210153450.1913294-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210153450.1913294-1-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcG73X3Xz9s1x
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
v8: move the new work item to the bottom of struct igb_adapter (Sashiko)
v7: no changes
v6: new patch (Sashiko)

 drivers/net/ethernet/intel/igb/igb.h      |  2 ++
 drivers/net/ethernet/intel/igb/igb_main.c | 28 ++++++++++++++++++++++-
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index 8c9b020..55c542f 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -676,6 +676,8 @@ struct igb_adapter {
 	struct vf_mac_filter *vf_mac_list;
 	/* lock for VF resources */
 	spinlock_t vfs_lock;
+
+	struct work_struct rpm_retry_task;
 };
 
 /* flags controlling PTP/1588 function */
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

