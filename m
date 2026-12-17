Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD61A606A333
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CmSP2mRn;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=R5RzXf2M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1D5841146;
	Thu, 17 Dec 2026 15:49:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XcHuNLlt_5dY; Thu, 17 Dec 2026 15:49:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B32D24117E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522570;
	b=Fv8b/HLh8s5sy+sMhmB3ZxQGm+dGuHp4oDMdZXlFeVaf4XcJXjIn85EAQmIzuZ/zq331
	 q8jPGym5HaeoLznPimy3cVOUY8IXLo+W8dohhLKxv1IoIIWQBB6bunQdInGU7FRaqI1it
	 CbyRWok2cdjso9Ku5dG+UyYiLlksZ2XNs+DnJSHnJx3QnL1KTppvy1xxQR/8HMLDTKwMq
	 BsxK98geO3He64qbBim8Fnotr1WeW0D5JK5ImdF8J1zRnU4R3clRQIRSwqnwJSZ0VfodT
	 rTVujtkXEU8Eph2Oj9p17cRUM0OEveToqU7IQx2OZvthvxR/4BmpMnPVpj4c8qBjPbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522570;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=1nwz4LbK4zngCFSaF1qCNbLC5ekP+0WdJYSRL3l+bSE=;
	b=iHvBPKr8sV0NRmDol4KMf1QtuQwE7dVCObypTZgGoFjADrH9PNkNxOLux4fXZ5Z5gGuC
	 1GfWTWvyxOPEtQO/ovWBr9flIzl/1nVztkyeEt4G5OYkLp0b5bU+7+n3lqDLQ/319NVGw
	 MmOUMs4UqvOVVnInFXgUoyRyRbEJDCFA1QaRzO7wRsqSNQ9h4STXIDYWBHFBr9Yhb0tz8
	 wIEEbNa52xeJY78lQzcrYJZNXsJ59spPKDsuzmbmrw1FZPQ6pFAuasnH9ZM172xc4LCb6
	 DMDvjRkbymVMuEuEbs6WccyRhlKcBe5gZy7Qg0F8Enmdbug9BvlcFB+vk9nXIlxQHTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797522570;
	bh=1nwz4LbK4zngCFSaF1qCNbLC5ekP+0WdJYSRL3l+bSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CmSP2mRnTgcw0jWbiIiilBEwN+0NHLoj2iAhJFMS+cqzPNQcw+z8tIrkPSUpHGzEv
	 GBdhS7ro8obPxfiLvK8+HaN2BaW19m6pG1rpV00EAgP5uoCvuhnraprN+0+qk9JqIE
	 TDT4bqUx/PbKzNGFQ+Aqjpi46zME5e/8CYaQr7v7M9VP3e+DS69vGcQmZ+K2THIASA
	 pJWpfoL6vNOyeyWjeWs7kNcNAA4ZITkeNrUae6VLhA7VYyqLvLHYHkWKMKGA5CI5YW
	 PXnL2zG284DU1JC2jpBgYjpfHXRku87DMF4cwBuvZtWAoqokiANEiG2ki3DkI7XafC
	 yjYRrmliVtBvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B32D24117E;
	Thu, 17 Dec 2026 15:49:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30EB7111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 22E6360F36
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SEy4J60YKG8o for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 15:49:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA50F608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.51
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.51;
 helo=mout-b-206.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=R5RzXf2M
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EA50F608A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:27 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jqwFb0W9kzcF;
 Thu, 17 Dec 2026 16:49:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797522563;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1nwz4LbK4zngCFSaF1qCNbLC5ekP+0WdJYSRL3l+bSE=;
 b=R5RzXf2Mgfl7ihtcWVXy/Fq5VXb0xGSVMKW5pPiYp7BbW49k5ALJm/U2p1lf+USMm87e6K
 tOsjyV+dez5DNi6wPzl+TSEsSCMx/D2cg5XfXmBJwnrSwA80sCeNkbJ8nOxpcawCNgCxrS
 PgOAfXZc9U/RGCAbVm4ajFTAMQHWP/w0VNzuxAcfvtA0g3VkuYA3UaTVZaRCcWiUBCyWqv
 eQzJUrDFXS1ViMZRA2AGtPvlg545sfKfB12G5KzDOE8qJfIkphMT0clPoi0ONe9hxRBhC8
 4FE+IJVQd27mqAaXlQmjl/a0hBrU94kEIV+UVynG3XGssYYtCtiHuf9AMdkj7A==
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
Subject: [PATCH net v10 4/5] igb: keep the stack's Rx queues that still have
 an XSK pool
Date: Thu, 17 Dec 2026 16:49:06 +0100
Message-ID: <20261217154909.2455384-5-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154909.2455384-1-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqwFb0W9kzcF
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

When igb lowers its queue counts by itself, after a fallback from MSI-X
to MSI on resume or when enabling VFs, xsk_get_pool_from_qid() doesn't
find the pool of a socket bound to a removed queue anymore. Disabling
it then fails ("Failed to disable zero-copy!") and the pool's DMA
mappings are never unmapped.

ethtool refuses to remove a queue that still has an XSK pool, but igb
can't refuse a VF enable or a resume fallback. Keep the real Rx queue
count up to the highest queue that still has a zero-copy XSK pool
instead, so that the pool can still be disabled, and lower it at the
next open. Copy mode pools don't need the driver to be disabled. The
Tx count follows the device: an XSK pool is always bound to both an Rx
and a Tx queue, and the lookup finds it through the Rx one.

To disable the pool of a kept queue, whose rings may not exist, it needs
"igb: resume the device before changing XDP or XSK settings" and "igb:
don't touch rings that don't exist when disabling an XSK pool", and it
builds on "igb: fix RTNL assertions when resuming from runtime suspend".

Tested with the 82576 emulated by QEMU and a zero-copy AF_XDP socket,
bound to queue 2 when enabling a VF, and to queue 1 across a runtime
resume forced to use MSI with a single queue (with a test hook): closing
it warned and leaked before, not anymore.

Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
Cc: stable@vger.kernel.org # 6.14+
Reported-by: Janis Edvarts Lacis <janislacis06@gmail.com>
Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v10: the message also names "igb: fix RTNL assertions when resuming from
runtime suspend", which it builds on
v9: tell zero-copy pools by pool->dev, as igb_xsk_pool() does, rather
than by pool->umem->zc, and say so in a comment; the message names the
patches it needs (Sashiko)
v8: the comment in __igb_open() mentions the kept Rx queues (Sashiko)
v7: no changes
v6: only zero-copy pools keep a queue: copy mode pools don't need the
driver to be disabled (Sashiko); dropped Janis's Reviewed-by
v5: new patch (Janis)

 drivers/net/ethernet/intel/igb/igb_main.c | 35 ++++++++++++++++++-----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index d0c15cc..747fb41 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -4177,6 +4177,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
 	return 0;
 }
 
+/* ethtool refuses to remove a queue that still has an XSK pool. igb can't
+ * refuse when it lowers its queue counts by itself, so keep the stack's Rx
+ * queue instead, or a zero-copy pool couldn't be disabled anymore: lower the
+ * count once it's gone, at the next open.
+ */
+static int igb_set_real_num_queues(struct igb_adapter *adapter)
+{
+	struct net_device *netdev = adapter->netdev;
+	unsigned int rxq = adapter->num_rx_queues;
+	struct xsk_buff_pool *pool;
+	unsigned int i;
+
+	for (i = netdev->real_num_rx_queues; i > rxq; i--) {
+		pool = xsk_get_pool_from_qid(netdev, i - 1);
+		if (pool && pool->dev) {
+			rxq = i;
+			break;
+		}
+	}
+
+	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
+}
+
 static void igb_link_queue_napis(struct igb_adapter *adapter)
 {
 	int i;
@@ -4203,9 +4226,7 @@ static void igb_rtnl_resume_task(struct work_struct *work)
 
 	rtnl_lock();
 	if (netif_running(adapter->netdev) && adapter->num_q_vectors) {
-		if (netif_set_real_num_queues(adapter->netdev,
-					      adapter->num_tx_queues,
-					      adapter->num_rx_queues))
+		if (igb_set_real_num_queues(adapter))
 			netdev_err(adapter->netdev,
 				   "error setting real queue count\n");
 		/* PCI error recovery unlinks them, igb_up() links them again */
@@ -4275,12 +4296,12 @@ static int __igb_open(struct net_device *netdev, bool resuming,
 	if (err)
 		goto err_req_irq;
 
-	/* Notify the stack of the actual queue counts. This needs RTNL: on
-	 * runtime resume igb_rtnl_resume_task() does it.
+	/* Notify the stack of the queue counts, keeping Rx queues that still
+	 * have a zero-copy XSK pool. This needs RTNL: on runtime resume
+	 * igb_rtnl_resume_task() does it.
 	 */
 	if (rtnl_held) {
-		err = netif_set_real_num_queues(netdev, adapter->num_tx_queues,
-						adapter->num_rx_queues);
+		err = igb_set_real_num_queues(adapter);
 		if (err)
 			goto err_set_queues;
 	}
-- 
2.56.1

