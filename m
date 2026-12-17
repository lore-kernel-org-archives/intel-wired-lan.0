Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC95606A693
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=j4Sw5hHb;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=caO1ztPQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E56D641137;
	Thu, 17 Dec 2026 15:49:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0EYq_aqRzWuP; Thu, 17 Dec 2026 15:49:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACE0B41146
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522564;
	b=M43tI7v1CLsqBPcG2ETlBH0iC5sd/SwBUbIv7iGpbaOcg+y1GrMgUI7To80YrOYWbeIf
	 /IMSEGkWLVElxO7jHtz8zok+HEjoavepsK9MnJdjTy5nOUwCl2i72F5yJovcL42mAOuIs
	 rRgXo+PmK9SANHrmHYQUGkC9ODaDsh/09/B68/yqdWhfw37n65NTxjp8EPZzKf6SiHcKa
	 EwZZ15FfoN4kHw3F5f8dD4tmBGCGtiZ3y2ylExt0N6/hlzD4A64eZDHkCzIYiHGU+B9T5
	 jTkQQ9B8vVXYGjGwYrWl152rnLo7Rc8xvs9SQ1rbyNkmB6Vi6yoBHVoTx64R1t2GQ/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=a4megw2JeUp5Ohp0sfmwcSOG987Grav75ReZ8aWtqAA=;
	b=lPTkHTjINr72atM5rXjB507RCTrts1HFJUL+bLPf9HCfwp36JdJU8c3EpSPycJFp7rbl
	 6BRsvQPc0I89gOoDsNPRyeF1RY3x0bHS//ZIJTPuMkGtih0vYSDl/43rJS/8ifuxX1uBA
	 zQ5yDEb+jndkTUrWdQg3Sp0NNwoLAWPvlQjr3cAiQhR7poxHBgu1y8k7w3T/R/aKQI/9R
	 J4iLla27MuO0FZ9FN6n34IW0n1wgHtf65b8wYqm9SDLagJWvqzS3AesthyiDiWGdlxYAH
	 oSeA24udOHOU1uq06lxDNzKzoSCVE7D6Sy1sDxc3MPztdGnuZHo1TaU1woLnoRLC/LQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797522564;
	bh=a4megw2JeUp5Ohp0sfmwcSOG987Grav75ReZ8aWtqAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j4Sw5hHbFr6JdWFYmTkVQpJYYc9tgiI2GoM6MF9sxXkLtxu0tg1kQZwBRxmLzWwOt
	 qfUNczURFTNio9GUGSBF83YjXIwLI/oEkPEaH8Z6qGoDqJoKlTXZ7Xq226V7EeBeWE
	 RteXMiilIVr8KzZzpRuyhymnfY8ELshnhJiPAlZ7Cl5tE/7b2ixewkvVCn45lO9Vw6
	 TKAUU6C+f8V7GUfXdpwlpS629gzpTGUnOwleM9w7g3gmIvb5EMRfMV8jq98YEpMSRk
	 vVTeRmrpLD66mEoVTxyNc2KyMkEZO+NkjfoE7QSuMcoO73f6qZnqn06lm8o1N4Msd/
	 XiUMz0rg0/WiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACE0B41146;
	Thu, 17 Dec 2026 15:49:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A866C111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9A958608A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3FW7HNELCXdT for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 15:49:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4164360F36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.55;
 helo=mout-b-110.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=caO1ztPQ
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4164360F36
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:19 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jqwFR67F3zNkxT;
 Thu, 17 Dec 2026 16:49:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797522555;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=a4megw2JeUp5Ohp0sfmwcSOG987Grav75ReZ8aWtqAA=;
 b=caO1ztPQjP00u/jZwC23ggA3qoLRhRKrDsvDTmrLqtfc9GoO3rGlZxA9MgIfK5sgzQ/0pZ
 rxqEH/oKtG9nS8vlYlpPecdYniP6WRuCYBDP2FxNeRRndpI9d+wFYHRE+ouohMBp8uJV8t
 H2cxbj1JTHBocQCnHXmemjRk5ppwJr7lhu2nqCkJamV2mBBPr52yBhHRQUpEiy8iKeyUUo
 ob1C2zU/2nO4BR7QLbrQJ3jD/QpsN1HuRT7pLyEKLCh4oMp/bjmuyZF01XBFRcWdHYeMxL
 iJj2sSDX3dSr5+cHd5hHFJbYB/zdqMPbnjhYTor4N2L4LPEGEgjW2j4Vq6vOqA==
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
Subject: [PATCH net v10 1/5] igb: resume the device before changing XDP or XSK
 settings
Date: Thu, 17 Dec 2026 16:49:03 +0100
Message-ID: <20261217154909.2455384-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154909.2455384-1-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqwFR67F3zNkxT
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

igb_xdp() can run while the device is runtime suspended or resuming,
and __igb_resume() rebuilds the queue counts and the rings without
RTNL. igb_xdp_setup() and igb_xsk_pool_setup() can then see no rings,
or a queue count whose rings don't exist yet (NULL dereference), or a
NAPI that isn't enabled yet (napi_disable() never returns). Changing the
XDP program of a runtime suspended device also opened it twice, leaking
its rings and leaving IRQs requested for freed q_vectors.

Resume the device for the duration of igb_xdp(), as ethtool does. A
runtime resume can't take RTNL, and one that failed can be retried
without it while igb_xdp() runs, so serialize igb_xdp() with the ring
rebuild of a runtime resume through a new mutex, rpm_lock, taken after
RTNL. Like the other RTNL holders that resume the device, e.g. ethtool,
igb_xdp() can then wait for a runtime suspend in progress, which takes
RTNL itself; that deadlock predates this patch and needs a runtime
suspend that doesn't take RTNL.

If resuming fails, the rings don't exist, or have no resources and their
NAPIs were never enabled: don't touch them when disabling an XSK pool,
and refuse to enable one. igb_close() doesn't close the device then, as
it's detached: only update the software state when changing the XDP
program.

Rings that a resume allocated while the interface is down aren't
configured yet, so they don't know their Rx buffer size, and removing a
program, or adding one with an MTU that needs 3K buffers, failed. Check
the frame size only when adding or replacing a program, and for rings
without resources, or none at all after a failed resume, against the
largest buffer they can get, also when changing the MTU.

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
v10: a system resume takes RTNL only around the open again, as taking it
before rebuilding the rings could deadlock through pci_disable_sriov()
and serialized the resets of multi-port cards (Sashiko); also check the
frame size when a failed resume left no rings (Sashiko); "igb: don't
wait for RTNL when runtime suspending" was dropped (Jedrzej): igb_xdp()
can now wait for a runtime suspend like the other RTNL holders, see the
message
v9: moved before the XSK ring patch, so that a backport doesn't need it
(Sashiko); a new mutex, rpm_lock, serializes igb_xdp() with the ring
rebuild of a runtime resume, as a failed resume can be retried without
RTNL meanwhile (Sashiko); a system resume takes RTNL before rebuilding
the rings; the message describes what the double open did (Sashiko);
this patch needs patch 1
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

 drivers/net/ethernet/intel/igb/igb.h      |   6 ++
 drivers/net/ethernet/intel/igb/igb_main.c | 114 ++++++++++++++++------
 drivers/net/ethernet/intel/igb/igb_xsk.c  |  14 ++-
 3 files changed, 104 insertions(+), 30 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index 8c9b020..5b5f74f 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -676,6 +676,12 @@ struct igb_adapter {
 	struct vf_mac_filter *vf_mac_list;
 	/* lock for VF resources */
 	spinlock_t vfs_lock;
+
+	/* Held by a runtime resume, which can't take RTNL, while it rebuilds
+	 * the rings, and by the RTNL holders that use them while the device
+	 * may be resuming. Lock order: RTNL, then rpm_lock.
+	 */
+	struct mutex rpm_lock;
 };
 
 /* flags controlling PTP/1588 function */
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index d4a897a..21605e3 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2886,6 +2886,31 @@ static int igb_setup_tc(struct net_device *dev, enum tc_setup_type type,
 	}
 }
 
+/* The Rx buffer an XDP frame must fit in. Rings without resources, e.g.
+ * allocated by a resume while the device is down, or no rings at all after a
+ * failed resume, aren't configured yet: they get the largest buffer that
+ * igb_set_rx_buffer_len() can choose, if needed.
+ */
+static unsigned int igb_xdp_rx_bufsz(struct igb_adapter *adapter)
+{
+	unsigned int bufsz = IGB_RXBUFFER_2048;
+	int i;
+
+#if (PAGE_SIZE < 8192)
+	if (!(adapter->flags & IGB_FLAG_RX_LEGACY))
+		bufsz = IGB_RXBUFFER_3072;
+#endif
+
+	for (i = 0; i < adapter->num_rx_queues; i++) {
+		struct igb_ring *ring = adapter->rx_ring[i];
+
+		if (ring->desc)
+			bufsz = min(bufsz, igb_rx_bufsz(ring));
+	}
+
+	return bufsz;
+}
+
 static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 {
 	int i, frame_size = dev->mtu + IGB_ETH_PKT_HDR_PAD;
@@ -2894,17 +2919,26 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 	bool running = netif_running(dev);
 	bool need_reset;
 
-	/* verify igb ring attributes are sufficient for XDP */
-	for (i = 0; i < adapter->num_rx_queues; i++) {
-		struct igb_ring *ring = adapter->rx_ring[i];
+	ASSERT_RTNL();
+	lockdep_assert_held(&adapter->rpm_lock);
 
-		if (frame_size > igb_rx_bufsz(ring)) {
-			NL_SET_ERR_MSG_MOD(bpf->extack,
-					   "The RX buffer size is too small for the frame size");
-			netdev_warn(dev, "XDP RX buffer size %d is too small for the frame size %d\n",
-				    igb_rx_bufsz(ring), frame_size);
-			return -EINVAL;
-		}
+	/* After a failed resume the device is detached and its rings have no
+	 * resources, and igb_close() wouldn't close it: only update the
+	 * software state
+	 */
+	if (running && !netif_device_present(dev) &&
+	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
+		running = false;
+
+	/* verify igb ring attributes are sufficient for XDP when adding or
+	 * replacing a program
+	 */
+	if (prog && frame_size > igb_xdp_rx_bufsz(adapter)) {
+		NL_SET_ERR_MSG_MOD(bpf->extack,
+				   "The RX buffer size is too small for the frame size");
+		netdev_warn(dev, "XDP RX buffer size %d is too small for the frame size %d\n",
+			    igb_xdp_rx_bufsz(adapter), frame_size);
+		return -EINVAL;
 	}
 
 	old_prog = xchg(&adapter->xdp_prog, prog);
@@ -2941,16 +2975,32 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
 	struct igb_adapter *adapter = netdev_priv(dev);
+	int err;
+
+	/* The rings only exist while the device is resumed, and a runtime
+	 * resume rebuilds them holding rpm_lock. If resuming fails, the device
+	 * stays detached, with rings that have no resources: igb_xdp_setup()
+	 * and igb_xsk_pool_setup() check for that.
+	 */
+	pm_runtime_get_sync(&adapter->pdev->dev);
+	mutex_lock(&adapter->rpm_lock);
 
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
+	mutex_unlock(&adapter->rpm_lock);
+	pm_runtime_put(&adapter->pdev->dev);
+
+	return err;
 }
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
@@ -3426,6 +3476,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	INIT_WORK(&adapter->reset_task, igb_reset_task);
 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
+	mutex_init(&adapter->rpm_lock);
 
 	/* Initialize link properties that are user-changeable */
 	adapter->fc_autoneg = true;
@@ -6707,19 +6758,12 @@ static int igb_change_mtu(struct net_device *netdev, int new_mtu)
 	struct igb_adapter *adapter = netdev_priv(netdev);
 	int max_frame = new_mtu + IGB_ETH_PKT_HDR_PAD;
 
-	if (igb_xdp_is_enabled(adapter)) {
-		int i;
-
-		for (i = 0; i < adapter->num_rx_queues; i++) {
-			struct igb_ring *ring = adapter->rx_ring[i];
-
-			if (max_frame > igb_rx_bufsz(ring)) {
-				netdev_warn(adapter->netdev,
-					    "Requested MTU size is not supported with XDP. Max frame size is %d\n",
-					    max_frame);
-				return -EINVAL;
-			}
-		}
+	if (igb_xdp_is_enabled(adapter) &&
+	    max_frame > igb_xdp_rx_bufsz(adapter)) {
+		netdev_warn(adapter->netdev,
+			    "Requested MTU size is not supported with XDP. Max frame size is %d\n",
+			    max_frame);
+		return -EINVAL;
 	}
 
 	/* adjust max frame to be at least the size of a standard frame */
@@ -9619,9 +9663,17 @@ static int __igb_resume(struct device *dev, bool rpm)
 	pci_enable_wake(pdev, PCI_D3hot, 0);
 	pci_enable_wake(pdev, PCI_D3cold, 0);
 
+	/* Don't let igb_xdp() see the rings being rebuilt. A runtime resume
+	 * can't take RTNL, as RTNL holders resume the device synchronously:
+	 * it takes rpm_lock instead.
+	 */
+	if (rpm)
+		mutex_lock(&adapter->rpm_lock);
+
 	if (igb_init_interrupt_scheme(adapter, true)) {
 		dev_err(&pdev->dev, "Unable to allocate memory for queues\n");
-		return -ENOMEM;
+		err = -ENOMEM;
+		goto unlock;
 	}
 
 	igb_reset(adapter);
@@ -9639,7 +9691,7 @@ static int __igb_resume(struct device *dev, bool rpm)
 
 	if (!rpm)
 		rtnl_lock();
-	if (!err && netif_running(netdev))
+	if (netif_running(netdev))
 		err = __igb_open(netdev, true);
 
 	if (!err)
@@ -9647,6 +9699,10 @@ static int __igb_resume(struct device *dev, bool rpm)
 	if (!rpm)
 		rtnl_unlock();
 
+unlock:
+	if (rpm)
+		mutex_unlock(&adapter->rpm_lock);
+
 	return err;
 }
 
diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
index ce4a7b5..39c0858 100644
--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
@@ -110,6 +110,10 @@ static int igb_xsk_pool_enable(struct igb_adapter *adapter,
 	    qid >= netdev->real_num_tx_queues)
 		return -EINVAL;
 
+	/* After a failed resume the rings have no resources */
+	if (netif_running(netdev) && !adapter->rx_ring[qid]->desc)
+		return -ENODEV;
+
 	err = xsk_pool_dma_map(pool, &adapter->pdev->dev, IGB_RX_DMA_ATTR);
 	if (err)
 		return err;
@@ -148,7 +152,12 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
 		return -EINVAL;
 
 	rx_ring = adapter->rx_ring[qid];
-	if_running = netif_running(adapter->netdev) && igb_xdp_is_enabled(adapter);
+	/* After a failed resume the rings don't exist, or have no resources:
+	 * skip them
+	 */
+	if_running = netif_running(adapter->netdev) &&
+		     igb_xdp_is_enabled(adapter) &&
+		     qid < adapter->num_rx_queues && rx_ring->desc;
 	if (if_running)
 		igb_txrx_ring_disable(adapter, qid);
 
@@ -169,6 +178,9 @@ int igb_xsk_pool_setup(struct igb_adapter *adapter,
 		       struct xsk_buff_pool *pool,
 		       u16 qid)
 {
+	ASSERT_RTNL();
+	lockdep_assert_held(&adapter->rpm_lock);
+
 	return pool ? igb_xsk_pool_enable(adapter, pool, qid) :
 		igb_xsk_pool_disable(adapter, qid);
 }
-- 
2.56.1

