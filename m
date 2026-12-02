Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357FD60A2625
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 00:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=70/6OC0a;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=1TJuKhGT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1972960AC0;
	Wed,  2 Dec 2026 00:23:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q8oP0pHE23j5; Wed,  2 Dec 2026 00:23:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 647B660AC7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796171014;
	b=ZohCGLjm+wX/FKvNmZzzoA7bxWqTh7+1vwQjp5zScAgipdT+XIwBQdSathizTmxbBQjQ
	 dq/BVGX++iPEIHxWJu7gUpWM5k8JDZ5N9syvKcPnikU3PnXgxzrEbMB6C4QA313YZ18nq
	 z9kQkrwGhTY/Oqsb98niiT2Bs69uY9IUXvkkv79pFCAUkneKwcwBqnEvTxF4v38tK/xR+
	 gLnzoBtZD62k3nTk8UlXVR0PDgrYdmTL01Y+zzl124jQ2cbcFHp0TbnzWX+Edo57x3WsG
	 DDoi4PVMqihPUJhuwjAMpk8JShCSgAo7zfK6pV3FSfwFc3w9J0uK9lTaqE4HBP5fu4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796171014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=XuxEl4+yZMep1QCEkis9j2/nOcU6LNAovoQn92Gmr3s=;
	b=UejhdmVERPHIsuXdO5x5l+j+ltn7GoPnbqbYnawzifbQLN5Gn8peU8e466ommSpO2OyB
	 CUGqRhtLkVz6EV5Z3+3G/omOOVorRvkGyQtWIL+PhaOdqNTLdFeEA5/ICBs2U804NgZIq
	 KQde1oU0J5ErVoi6XSLM8QCLD3yyer8LXRV45S0jYM/AfVxHH+GoRWCEnggmd+vs4oWZa
	 Lk+NMJeTTd+rVZtdmD+Qb+P5lAsz4tcaoscDZFxrPJXOlKQW4Ol4Qf0z+2lFPhYPHpxrb
	 37waSpTrhFBN/tnakZWFuBiBFNbIXaQSXaciDp+dNTVMMe8IU8HnZAsvA5usRBNXJTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796171014;
	bh=XuxEl4+yZMep1QCEkis9j2/nOcU6LNAovoQn92Gmr3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=70/6OC0aYBXk1nrycRrHJ5Ubo1NayQnS2oE6sN/kAMvIlO4ZbaS/LYX6zHqaU4TFY
	 m5pTBVqzfmA0Fq8MIihmKYhJcmeeLpLEmOlGRuZR+GtrTT2N6ndbvGzFz7HvboT3Gj
	 6R6YgrHHChee4zMObPgW3c0CgycNiVM48ngLryLo+23ZkUYE1Us/XZMNmcZO6/1Wzz
	 DQZtbZrQvhhP1wadqrDZPPw/jN6bzVR6QG7s7lMcsxgKgL7+LusFsO6QFEwvIxmgYR
	 DDt1ZxO+lyxAifN00Bd+iOEOOBgRfp6x56GlDn9iQJFQ+8NISHFiU9kDOSXN7NAvlx
	 5723NK1ajzPdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 647B660AC7;
	Wed,  2 Dec 2026 00:23:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CA8F5472
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B12EA811DB
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8usLtdtUvY0f for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 00:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF75381E78
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::105"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::105; helo=mout-b-105.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=1TJuKhGT
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org
 [IPv6:2001:67c:2050:102:465::105])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BF75381E78
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:31 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jfJQ82jrRz9tgK;
 Wed, 02 Dec 2026 01:23:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796171008;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XuxEl4+yZMep1QCEkis9j2/nOcU6LNAovoQn92Gmr3s=;
 b=1TJuKhGTxtaPMK2/2T86viHt3MeGpA+6ewT957abjUIJf8Kyhf5Vx+eJPmz1I7JN6lfFPd
 ZnqUn/qHF/8/Bvgc1B9392LoexHJhNat8IeNu5BwiIQVZlUoZ5kmckUG3QcVdcHasRxVvO
 5CZ9gkw51CN01rtllVq9d3NiKRqTaHww2MwTai89KgxbuS4W1A8SWS3Uy9VuqrxOBAhekW
 hzZcQ1oTJRAhneUa5KudEj74dnEn2/8o2J/fvFWL15Vlg9w8Ym9kT4ZW1emnLS/BPEAO73
 6Q1vjAL0HGCaJuKzcKM5m1H9Tqm1+9SGSwUdxD2f9GU07ZvYIejf8gmlEXZz0w==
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
Subject: [PATCH net v7 6/7] igb: resume the device before changing XDP or XSK
 settings
Date: Wed,  2 Dec 2026 01:23:14 +0100
Message-ID: <20261202002317.3140591-7-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202002317.3140591-1-antonio@mandelbit.com>
References: <20261202002317.3140591-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfJQ82jrRz9tgK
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

igb_xdp() can run while the device is runtime suspended or resuming,
and __igb_resume() rebuilds the queue counts and the rings without
RTNL. igb_xdp_setup() and igb_xsk_pool_setup() can then see a queue
count whose rings don't exist yet (NULL dereference), or a NAPI that
isn't enabled yet (napi_disable() never returns). Changing the XDP
program of a runtime suspended device also opened it twice.

Resume the device for the duration of igb_xdp(), as ethtool does. If
resuming fails, the rings don't exist, or have no resources and their
NAPIs were never enabled: don't touch them when disabling an XSK pool,
and refuse to enable one. igb_close() doesn't close the device then, as
it's detached (as during PCI error recovery, where changing the program
also opened it twice): only update the software state when changing the
XDP program. Only check the Rx buffer size when adding or replacing a
program, as rings allocated by a resume don't know it until they are
configured, which made removing a program fail.

Tested with the 82576 emulated by QEMU by closing a zero-copy AF_XDP
socket and attaching an XDP program while the device is runtime
suspended; the latter no longer warns in __netif_napi_del_locked()
because of the double open. Also, with a test hook making the open fail
on resume, by closing a socket and changing the XDP program after a
failed resume, and by removing a program that needs 3K buffers while the
interface is down and runtime suspended. The races themselves weren't
reproduced.

Fixes: 9cbc948b5a20 ("igb: add XDP support")
Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v7: igb_xdp_setup(): only update the software state on a detached device
(failed resume, PCI error recovery), and only check the Rx buffer size
when adding or replacing a program (Sashiko)
v6: handle a failed resume: skip rings without resources, refuse to
enable a pool or add an XDP program, and only update the software state
when removing or replacing one (Sashiko); dropped Janis's Reviewed-by
v5: new patch (Sashiko)

 drivers/net/ethernet/intel/igb/igb_main.c | 34 +++++++++++++++++++----
 drivers/net/ethernet/intel/igb/igb_xsk.c  |  8 ++++--
 2 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 55352df..d7a4b41 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2896,8 +2896,17 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 	bool running = netif_running(dev);
 	bool need_reset;
 
-	/* verify igb ring attributes are sufficient for XDP */
-	for (i = 0; i < adapter->num_rx_queues; i++) {
+	/* igb_close() doesn't close a detached device (after a failed resume,
+	 * or during PCI error recovery): only update the software state
+	 */
+	if (!netif_device_present(dev))
+		running = false;
+
+	/* verify igb ring attributes are sufficient for XDP, only when adding
+	 * or replacing a program: rings allocated by a resume don't know their
+	 * buffer size until they are configured
+	 */
+	for (i = 0; prog && i < adapter->num_rx_queues; i++) {
 		struct igb_ring *ring = adapter->rx_ring[i];
 
 		if (frame_size > igb_rx_bufsz(ring)) {
@@ -2943,16 +2952,29 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
 	struct igb_adapter *adapter = netdev_priv(dev);
+	int err;
+
+	/* The rings only exist while the device is resumed, and resuming
+	 * rebuilds them without RTNL. If resuming fails, igb_xdp_setup() and
+	 * igb_xsk_pool_setup() find the device down.
+	 */
+	pm_runtime_get_sync(&adapter->pdev->dev);
 
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
-		return igb_xdp_setup(dev, xdp);
+		err = igb_xdp_setup(dev, xdp);
+		break;
 	case XDP_SETUP_XSK_POOL:
-		return igb_xsk_pool_setup(adapter, xdp->xsk.pool,
-					  xdp->xsk.queue_id);
+		err = igb_xsk_pool_setup(adapter, xdp->xsk.pool,
+					 xdp->xsk.queue_id);
+		break;
 	default:
-		return -EINVAL;
+		err = -EINVAL;
 	}
+
+	pm_runtime_put(&adapter->pdev->dev);
+
+	return err;
 }
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
index b6234e3..e70f818 100644
--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
@@ -120,6 +120,10 @@ static int igb_xsk_pool_enable(struct igb_adapter *adapter,
 	    qid >= netdev->real_num_tx_queues)
 		return -EINVAL;
 
+	/* After a failed resume the rings have no resources */
+	if (netif_running(netdev) && !adapter->rx_ring[qid]->desc)
+		return -ENODEV;
+
 	err = xsk_pool_dma_map(pool, &adapter->pdev->dev, IGB_RX_DMA_ATTR);
 	if (err)
 		return err;
@@ -160,11 +164,11 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
 	rx_ring = adapter->rx_ring[qid];
 	/* The stack can know more queues than the device has, e.g. while
 	 * runtime suspended, which frees the rings: skip the rings it
-	 * doesn't have.
+	 * doesn't have, or that have no resources after a failed resume.
 	 */
 	if_running = netif_running(adapter->netdev) &&
 		     igb_xdp_is_enabled(adapter) &&
-		     qid < adapter->num_rx_queues;
+		     qid < adapter->num_rx_queues && rx_ring->desc;
 	if (if_running)
 		igb_txrx_ring_disable(adapter, qid);
 
-- 
2.56.1

