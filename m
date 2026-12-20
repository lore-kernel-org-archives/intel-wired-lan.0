Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E05606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 08:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mOUqaOxl;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KiyIxxcJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CAEE440B07;
	Sun, 20 Dec 2026 08:47:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ub7o6jEer2KY; Sun, 20 Dec 2026 08:47:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A941F40B02
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797756438;
	b=SPdZjIPaOPSuZDdUPR4GombzKJclwP0cWEGVW21o0fN9OaQ6bQUCcRGgCHMWQcGvrNi9
	 zkcigpMjjpRszuvMXQ13b+iqFSRWJp8c4olfqLuC8hm7JkQM/xfpvF9MbPsQxM32ZItcb
	 h7+4+iDVT382jfHSD7EuYWbUUiU3EGth0n0R1XoUcJ+tewzRaJmAgoVJzFPPs/5t37I0c
	 rz6j15rHLSea7NEz5+3IUcdZBJL0m1POYi5SOv+Tiyq6jJjaB9TB7ZAH15rXctshUky9G
	 LnxZkscdIgTPBRT9XUF1Lpymuhr+/rWPSgQ4hKXx7ntuvTJfqGGyRfFQrfYAo22ewIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797756438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1mvb4dbmjIXsoF/RjkHHtd++aOQtZrYtNGApmKCACp0=;
	b=Hi5tb20xeDEf9MZl+W41/SZNSuCLgybsyS1izSscNAqT3ZatB6kO6e6L6tPRnJm2ZiWk
	 6HEHOIs86SGl/AZ+wWvUblO6QV3YZnztzSRvaRlyiwLjM3jSfE1nc5kHHSQx70ErwTUOQ
	 Jj6WvbIlBJpFozaYWC8HzQc8TtaqSD/fANbB1hZu+ZoIOcwIGHi2r/3fd/yEG7ReqWyVZ
	 3OUt7e3hTBz/uSaBcya3Z+9Ydi17M7M26LUkFxajg1fcROD0PYT16l0KEMT62pVl82OtO
	 4LpeLWF1RlxmzrJ+cw/zut3mlh7udyBnjV49qIOvWNpx19ibZgMfecgcWWVw4cgYzoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797756438;
	bh=1mvb4dbmjIXsoF/RjkHHtd++aOQtZrYtNGApmKCACp0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mOUqaOxl5Js6wnHSdNCA308kO8sAOpnM4gvn6ZeAoJxjWpOAzEzsDv1QV6AFT4sCS
	 9tpQ7XBGtFhdqBJryjB6Gd98N+nX327p9Wfstfq4BLrSBB2KvKgT7J0/c8KzfTWl/i
	 liu3Hc2ozovO+j9oT9WLTwyymiT2V1hKQZ68CcWuajWY6a4G2PZgJb2ATZjG85q/bn
	 18t9I6l5OEeaoYV+ijI2BocSM5qJT1LcZ/H7LSKtxMMSsIE6WnwYdx1M/DGC2pwegB
	 WCWV5OwhHfZUxeVTRh/nv+tkJuVoltfbW0j35OGcDy2KzBSX7clVbL9/BHRVs72lGe
	 hh8g5FHqwovjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A941F40B02;
	Sun, 20 Dec 2026 08:47:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C41A105
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 08:47:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EECD3400E6
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 08:47:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yS0vrwoOZi4P for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 08:47:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 58E2A4009D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=117.135.210.3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.3;
 helo=m16.mail.163.com; envelope-from=zihengw03@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=163.com header.i=@163.com
 header.a=rsa-sha256 header.s=s110527 header.b=KiyIxxcJ
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 58E2A4009D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 08:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1m
 vb4dbmjIXsoF/RjkHHtd++aOQtZrYtNGApmKCACp0=; b=KiyIxxcJbOgivCFEhl
 mR3EUsuDehFoTLCKzRJ/ewOky++MH8YAmSl3nFWHVL3BhqjYyZ73I8DTYjAAOaht
 M+P5aPRHYddL+fTWII5SnX3Cu39AOHS6ad3ZuaeHgsbHk4KcTbJhqr+5sko2PI1v
 MaPZWr1DAi8PsqE4wrpGezqbc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wDnxhL5lSdrFrAIQA--.2474S2; 
 Sun, 20 Dec 2026 16:46:50 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH net v2] e1000e: close interface if reopen fails after offline
 self-test
Date: Sun, 20 Dec 2026 16:46:49 +0800
Message-ID: <20261220084649.83189-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnxhL5lSdrFrAIQA--.2474S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF15WF1UAF1UAF18ZFykGrg_yoWxGr4kpa
 1UKayqkrn5trnrWwn7Z3W8CF98Aa18ta95CF4fu3sI9Fy5Jr1FgrW3KFWj9F4Uuws7Xr93
 tw1DZw1fCFn8X3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjLvNUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RpImGsnlfpeAQAA3b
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In e1000_diag_test(), the offline self-test calls e1000e_close()
directly (keeping IFF_UP and netif_running() set so routes and
addresses survive a normal self-test) and later calls e1000e_open()
without checking its return value.

If e1000e_open() fails, its error unwind frees rings, removes the PM
QoS request, releases IRQs, and leaves NAPI disabled, while IFF_UP and
netif_running() remain set.  A subsequent e1000e_close() (from ifdown,
unregister_netdev(), or another offline self-test) or other
netif_running()-gated paths (e1000_set_ringparam(), e1000_change_mtu(),
e1000e_reinit_locked(), suspend) then call e1000e_down() on an
already-closed adapter: hanging in napi_synchronize() under RTNL on SMP,
faulting in e1000_clean_tx_ring()/e1000_clean_rx_ring() on !SMP
(use-after-free on dangling buffer_info or NULL dereference), and
double-tearing down IRQs, NAPI, and PM QoS.

Check the return value of e1000e_open() in e1000_diag_test().  On
failure, log the error, mark ETH_TEST_FL_FAILED, release AMT hardware
control if FLAG_HAS_AMT is set (skipped by the earlier close while
__E1000_TESTING was set), and call netif_close() under the RTNL lock
already held by dev_ethtool() (using netif_close() rather than
dev_close() since dev_ethtool() already calls netdev_lock_ops()) so
IFF_UP and netif_running() are cleanly cleared.

Track open state with __E1000_OPEN (set at the end of e1000e_open(),
tested and cleared at the start of e1000e_close()) so the ndo_stop()
callback invoked by netif_close() becomes a safe no-op when
e1000e_open() already unwound, without interfering with suspend/resume
or reset paths where __E1000_DOWN is set while rings, NAPI, and PM QoS
remain active.  Also clear ring->buffer_info to NULL after vfree() in
e1000e_setup_tx_resources() and e1000e_setup_rx_resources() error paths.

Fixes: d5ea45da1f04 ("e1000e: call ndo_stop() instead of dev_close() when running offline selftest")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on physical Intel hardware; runtime-tested in QEMU (x86_64
SMP, -device e1000e, KASAN + lockdep + hung-task detector) both with an
unmodified v2 module (up -> offline self-test -> down -> rmmod) and
with temporary fault-injection hooks in e1000e_open() (tx ring alloc,
rx ring alloc, and request_irq failures): unpatched left IFF_UP set
after offline self-test and hung on the subsequent ifdown; v2 cleared
IFF_UP, handled follow-up ifdown/ringparam/MTU/offline-test/re-open/
rmmod cleanly, and produced zero KASAN or lockdep reports.

v1 -> v2:
- Fix the root cause by checking e1000e_open() failure in
  e1000_diag_test(), calling netif_close(), and gating e1000e_close() on
  __E1000_OPEN instead of only adding NULL guards in ring free helpers
  (reported by Sashiko AI review).
- Keep buffer_info = NULL cleanup on ring setup error paths, update the
  crash-site description accurately, and point Fixes: to d5ea45da1f04.
- Leave the pre-existing e1000e_open() err_req_irq RX-disable-before-free
  ordering issue for a separate patch.

v1: https://lore.kernel.org/r/20261214132621.227871-1-zihengw03@163.com
 drivers/net/ethernet/intel/e1000e/e1000.h   |  3 ++-
 drivers/net/ethernet/intel/e1000e/ethtool.c | 14 ++++++++++++--
 drivers/net/ethernet/intel/e1000e/netdev.c  |  7 +++++++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index 63ebe0037..aa45c6153 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -476,7 +476,8 @@ enum e1000_state_t {
 	__E1000_TESTING,
 	__E1000_RESETTING,
 	__E1000_ACCESS_SHARED_RESOURCE,
-	__E1000_DOWN
+	__E1000_DOWN,
+	__E1000_OPEN
 };
 
 enum latency_range {
diff --git a/drivers/net/ethernet/intel/e1000e/ethtool.c b/drivers/net/ethernet/intel/e1000e/ethtool.c
index 6f45a37b1..28634b036 100644
--- a/drivers/net/ethernet/intel/e1000e/ethtool.c
+++ b/drivers/net/ethernet/intel/e1000e/ethtool.c
@@ -1854,8 +1854,18 @@ static void e1000_diag_test(struct net_device *netdev,
 		e1000e_reset(adapter);
 
 		clear_bit(__E1000_TESTING, &adapter->state);
-		if (if_running)
-			e1000e_open(netdev);
+		if (if_running) {
+			int err = e1000e_open(netdev);
+
+			if (err) {
+				e_err("Failed to reopen interface after offline test: %d\n",
+				      err);
+				eth_test->flags |= ETH_TEST_FL_FAILED;
+				if (adapter->flags & FLAG_HAS_AMT)
+					e1000e_release_hw_control(adapter);
+				netif_close(netdev);
+			}
+		}
 	} else {
 		/* Online tests */
 
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c..c4955da29 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -2370,6 +2370,7 @@ int e1000e_setup_tx_resources(struct e1000_ring *tx_ring)
 	return 0;
 err:
 	vfree(tx_ring->buffer_info);
+	tx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the transmit descriptor ring\n");
 	return err;
 }
@@ -2422,6 +2423,7 @@ int e1000e_setup_rx_resources(struct e1000_ring *rx_ring)
 	}
 err:
 	vfree(rx_ring->buffer_info);
+	rx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the receive descriptor ring\n");
 	return err;
 }
@@ -4734,6 +4736,8 @@ int e1000e_open(struct net_device *netdev)
 
 	e1000e_trigger_lsc(adapter);
 
+	set_bit(__E1000_OPEN, &adapter->state);
+
 	return 0;
 
 err_req_irq:
@@ -4767,6 +4771,9 @@ int e1000e_close(struct net_device *netdev)
 	struct pci_dev *pdev = adapter->pdev;
 	int count = E1000_CHECK_RESET_COUNT;
 
+	if (!test_and_clear_bit(__E1000_OPEN, &adapter->state))
+		return 0;
+
 	while (test_bit(__E1000_RESETTING, &adapter->state) && count--)
 		usleep_range(10000, 11000);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

