Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE7960A2620
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5WGultI0;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=y/hg2lVU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E792140C46;
	Thu, 10 Dec 2026 15:35:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YYIY0AsOipNE; Thu, 10 Dec 2026 15:35:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAF0140BE2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916908;
	b=S1ed2tv83FAIOW0xr1fkwDdVzY5dtq8qMeVB8TtykMmTEwZ2/YeG6+MR3im/93dGFllb
	 2ehsIhNz4xtJivKC7ZsNYczPu1UA4iFAO7uCa31CEB27Nrnz9QX/U/ypATn/Nm3yVOLuQ
	 y4Dt3NsoJ9Alyb/hwGZFG7leKefVQmEpLR+ZelP3bxBKh3CFPnJi36HrkRXfldsjBHcSd
	 Ta9LI1Ee9+Jw4WU+FUvbVV81YSiSF1XL3a0tnILHT1QPh78zdmYaLAsh7AtKYCZHthm+T
	 TALy4LdmEo7XP+80+JH/6aEaw5HROKnBiBE4kzcuP6cTqCLTO7q366rIKkErWrDuWxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916908;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=82Wjz0EKDSBVdtX+H4IQi5X+NjligrUiHxYR9cFyt9g=;
	b=deAZ2PiuSL2CdbDriri5F3DN486xhO8j84sFoRTILD80DGIk1nFneEeIBkLCSLJ7vH1i
	 TIam4zxU/40rVWAW8t2DAgjXFcyvHEA3vDopwypMdT6uUEofd9Ij7S4UAQf9aHUCXUP0w
	 Lf3+hrcoeeV9pO4JmAVeW2Ek2IZ1AMV9nJInEXxhEaCMVhv/glto87wRTu7ky6IQ/tppU
	 VuiY2WEkzmqsjrO1BAfY3naZ9DgbkfleYrT6vDSXcq8y+sXCyG9zVg27yIQeLqCMhI8z9
	 b0Y62yFk36ppEFOcY+to/jvE7yf72f+OQeJC6DKQTiIS8Ickz9qI3qhkvW5HZKBY6sA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916908;
	bh=82Wjz0EKDSBVdtX+H4IQi5X+NjligrUiHxYR9cFyt9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5WGultI0vgMOJA+tEDR8+TwzrFfttj30IQpxMvFs9zte2R1xF0e7JG69JKLqh+Wfx
	 Eef/sXMQFN9axbDC7znmg4EhfwRDtzhQAsBX3jqaW9cQbBKC7raGwzQW8tB4EGeq0D
	 0ZeLLQAZPpxV54dKrB7fxZeVAUppt2In8iF6VHyhM2L1xE+f/BR0lBmfDPFVhR02sS
	 +82m0EIDHVuLogXZY1N2Ftbs0qgqJYXzQxYwqMgOi2w50RN6VzBxDWzuAl49fzpsfT
	 EMcWtGTAgpZsmiUqS5QOFGLHsKBKdrMW8AzX64ASb6PeiY8MJlaLqv/Ofi282w/t/r
	 irCOgy/xSbPug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAF0140BE2;
	Thu, 10 Dec 2026 15:35:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 81D12478
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 67DCA60AB6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mYpNpk5pfAug for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:35:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F63160AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.52
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.52;
 helo=mout-b-203.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=y/hg2lVU
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3F63160AB0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:35:05 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA512) (No client certificate requested)
 by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jlcGF6vtvzLmBt;
 Thu, 10 Dec 2026 16:35:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916902;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=82Wjz0EKDSBVdtX+H4IQi5X+NjligrUiHxYR9cFyt9g=;
 b=y/hg2lVUBDIyruAkSCKp1qarFkbpFwwDu6KyebXDUWmq6X5SGs64sypGe9x53ibWZjqjsM
 0J3Jaenw7gyImB6ENh2DvBRaRUf7AzhRn4H3Vq+T6YRkuym47ibcRJevn350D+VKtkMinP
 2HqkNfiy0VUU/aKLOrmGIaPeLdHm3YxwT4D3xJ98Qp3OgpJlhufEWuYSsWbg2w5UB7ov7E
 TqcK6FW6Hd7vLzx9TDjrlN9CqO6RjVAEMo8Sl80CAYlBhvNcDBPbN6YI2cNiTDB+Tvnvi2
 u9a/7rYWHP5PXDUuooXggq+HHnULoFfN7uYu4MYSQKLitfDZBeZJp+sYkh77aQ==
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
Subject: [PATCH net v8 5/6] igb: resume the device before changing XDP or XSK
 settings
Date: Thu, 10 Dec 2026 16:34:47 +0100
Message-ID: <20261210153450.1913294-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210153450.1913294-1-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcGF6vtvzLmBt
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
it's detached: only update the software state when changing the XDP
program.

Rings that a resume allocated while the interface is down aren't
configured yet, so they don't know their Rx buffer size, and removing a
program, or adding one with an MTU that needs 3K buffers, failed. Check
the frame size only when adding or replacing a program, and for any ring
without resources against the largest buffer it can get, also when
changing the MTU.

PCI error recovery, which also detaches the device, isn't changed.

Tested with the 82576 emulated by QEMU by closing a zero-copy AF_XDP
socket and attaching an XDP program while the device is runtime
suspended; the latter no longer warns in __netif_napi_del_locked()
because of the double open. Also, with a test hook making the open fail
on resume, by closing a socket and changing the XDP program after a
failed resume, and by removing and adding a program that needs 3K
buffers while the interface is down and runtime suspended. The races
themselves weren't reproduced.

Fixes: 9cbc948b5a20 ("igb: add XDP support")
Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v8: only update the software state after a failed resume (rings
without resources), and leave PCI error recovery as it was, as v7
replaced its double open with an out-of-bounds write (Sashiko); check
rings without resources against the largest buffer they can get, also
when changing the MTU, as v7 refused an MTU that needs 3K buffers
(Sashiko); fix a comment in igb_xdp() (Sashiko)
v7: igb_xdp_setup(): only update the software state on a detached device
(failed resume, PCI error recovery), and only check the Rx buffer size
when adding or replacing a program (Sashiko)
v6: handle a failed resume: skip rings without resources, refuse to
enable a pool or add an XDP program, and only update the software state
when removing or replacing one (Sashiko); dropped Janis's Reviewed-by
v5: new patch (Sashiko)

 drivers/net/ethernet/intel/igb/igb_main.c | 58 +++++++++++++++++++----
 drivers/net/ethernet/intel/igb/igb_xsk.c  |  8 +++-
 2 files changed, 55 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 94c8b83..6e96461 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2888,6 +2888,16 @@ static int igb_setup_tc(struct net_device *dev, enum tc_setup_type type,
 	}
 }
 
+/* The largest Rx buffer that igb_set_rx_buffer_len() can choose */
+static unsigned int igb_rx_max_bufsz(struct igb_adapter *adapter)
+{
+#if (PAGE_SIZE < 8192)
+	if (!(adapter->flags & IGB_FLAG_RX_LEGACY))
+		return IGB_RXBUFFER_3072;
+#endif
+	return IGB_RXBUFFER_2048;
+}
+
 static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 {
 	int i, frame_size = dev->mtu + IGB_ETH_PKT_HDR_PAD;
@@ -2896,15 +2906,29 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 	bool running = netif_running(dev);
 	bool need_reset;
 
-	/* verify igb ring attributes are sufficient for XDP */
-	for (i = 0; i < adapter->num_rx_queues; i++) {
+	/* After a failed resume the device is detached and its rings have no
+	 * resources, and igb_close() wouldn't close it: only update the
+	 * software state
+	 */
+	if (running && !netif_device_present(dev) &&
+	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
+		running = false;
+
+	/* verify igb ring attributes are sufficient for XDP when adding or
+	 * replacing a program. Rings without resources, e.g. allocated by a
+	 * resume while the device is down, aren't configured yet: they get
+	 * large buffers if needed then.
+	 */
+	for (i = 0; prog && i < adapter->num_rx_queues; i++) {
 		struct igb_ring *ring = adapter->rx_ring[i];
+		unsigned int bufsz = ring->desc ? igb_rx_bufsz(ring) :
+						  igb_rx_max_bufsz(adapter);
 
-		if (frame_size > igb_rx_bufsz(ring)) {
+		if (frame_size > bufsz) {
 			NL_SET_ERR_MSG_MOD(bpf->extack,
 					   "The RX buffer size is too small for the frame size");
 			netdev_warn(dev, "XDP RX buffer size %d is too small for the frame size %d\n",
-				    igb_rx_bufsz(ring), frame_size);
+				    bufsz, frame_size);
 			return -EINVAL;
 		}
 	}
@@ -2943,16 +2967,30 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
 	struct igb_adapter *adapter = netdev_priv(dev);
+	int err;
+
+	/* The rings only exist while the device is resumed, and resuming
+	 * rebuilds them without RTNL. If resuming fails, the device stays
+	 * detached, with rings that have no resources: igb_xdp_setup() and
+	 * igb_xsk_pool_setup() check for that.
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
@@ -6780,8 +6818,10 @@ static int igb_change_mtu(struct net_device *netdev, int new_mtu)
 
 		for (i = 0; i < adapter->num_rx_queues; i++) {
 			struct igb_ring *ring = adapter->rx_ring[i];
+			unsigned int bufsz = ring->desc ? igb_rx_bufsz(ring) :
+							  igb_rx_max_bufsz(adapter);
 
-			if (max_frame > igb_rx_bufsz(ring)) {
+			if (max_frame > bufsz) {
 				netdev_warn(adapter->netdev,
 					    "Requested MTU size is not supported with XDP. Max frame size is %d\n",
 					    max_frame);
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

