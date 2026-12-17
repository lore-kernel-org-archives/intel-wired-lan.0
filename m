Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114D7606A33E
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zJNMbQyy;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ePl9MZB6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9A0941131;
	Thu, 17 Dec 2026 15:49:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AkYyie4Fyncs; Thu, 17 Dec 2026 15:49:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 976FB41178
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522568;
	b=LJjayLqiKas4Ot2hnCCGmuk26bI/2fkQ2Xuiv3FG8uGAyW737RRG43/UgVAOAvoh1wor
	 yinleSJR+8fJf0LBTEJD1aXDJizo4JWfYD7pKhsmsFcmv4ABxumOULkY4WPk5CeYoxg6o
	 09DFCLMcooeYhhutLCHcblpdLsA8RIJHum2nZ/O7mLeVitbcJnB68PWhYzjHGhvrvNdUE
	 FwmVLN3zL1puN1uStW6KgJVAEUsCT2LcmA0FKVaPzBLj3p4ZywS/K2GmU8suwk6YV3g1d
	 a7xFdsvhRThr1yXRZj/LBipLVQSycIs9zLYkbhWqI9Ek6Dv6HuLggjN/zaPOdYta1Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=NoWj8CaNB5pwAj1wXJ9htc0Ivd6/Mi5wCXFa304Cu2s=;
	b=Xw1F7ldMF+Fj0wLbZFy6yrvwb/TTn44Ixu6EehNNKW7P3KpoPGOCNQQhLD4EohKsJV4H
	 L1on+aAJmvZAUYpw1c30oSbUDQB4lv+qzN9mglCFPkLeAuTbvCCFExYNkloPEISKMqe3k
	 +BFK1PnsBx3EoUJGAH2EuBYsp6QUzNWJrnEQMls20zbY8grgsBM3ZnpqGZi1b3Tnjw5ZQ
	 IlJn8NfJuqehdUT66C0QMDUU/WNIKjlDytMevPMXIa2Ww5NzyYBudgDVEAPrXSPGd20eo
	 dkJyEnUeJLuuiejtRKav2p68/3HtSts1nTPMI0HIg1QBTcUkiPlwvmJr90FOgGtNpuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ePl9MZB6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797522568;
	bh=NoWj8CaNB5pwAj1wXJ9htc0Ivd6/Mi5wCXFa304Cu2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zJNMbQyykbDAmzi2dZq/wMlEuHi0uAdOVzBqkwPYm4qIRA7Pmwnl3ptTLchLvTCpp
	 flJMVb+buCLVJrAx6A9k6uSFbJtI0FUBlEDVDcqPqjwbhdQpsOAEjdBPJcnyNhKDMt
	 GeIVUgFlnQ+hFgmc8JwN1NALzpkLV23jscUtvBtiOTcMEMbLx2BLy8iH3Kq9VegD6M
	 gIEyB35cnidk2BFGM6opdYJN4r6wIscPeg92FViMVU7OGpBa393In0T5r20h1R0uGl
	 1Tds+1zyi68ZGH0NEmkK6MXQaHZX3CaSy+307wUBLe7NDJplUvchseQ7H0FN9adnTQ
	 LXyp+2HXmBwRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 976FB41178;
	Thu, 17 Dec 2026 15:49:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 59A19105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4BCA441131
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1p0HfNi3Vpqv for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 15:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3132941163
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=195.10.208.50
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.50;
 helo=mout-b-105.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=ePl9MZB6
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3132941163
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:24 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jqwFX4BLzz9tRG;
 Thu, 17 Dec 2026 16:49:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797522560;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NoWj8CaNB5pwAj1wXJ9htc0Ivd6/Mi5wCXFa304Cu2s=;
 b=ePl9MZB6CxY56iqklYYuIt2lo2wyRDACCxnrdBNI/epATDaKX2PthcJoG8YFBfCzRlRGTn
 n2qoDAazX648mCLkSLK+RQ7v8HRKkIghUEXgnNBaUED0+jZk/GrzyglfcxUUc4bRYaPuRr
 IjOKfzl7sCeF++nIUkNficehTyjXkoENvDDy106IgEdv8fBA5ZstRAPBrDEC9wpKgw9ZI1
 PEJ348QFpQA4IoVjd3iNO8Wstl+o8q6BkF3CkSaFoq3kD7LKJwU+vaFYuIPo+sR1SrnLqS
 GolZpXGXa7qOODpgCjXZnW18gSdULs/IosagmxyRHReTfkSgBfWRVOQx16d7Rg==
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
Subject: [PATCH net v10 3/5] igb: fix RTNL assertions when resuming from
 runtime suspend
Date: Thu, 17 Dec 2026 16:49:05 +0100
Message-ID: <20261217154909.2455384-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154909.2455384-1-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqwFX4BLzz9tRG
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit ac8c58f5b535 ("igb: fix deadlock caused by taking RTNL in
RPM resume path") __igb_resume() doesn't take RTNL for runtime resume,
but __igb_open() still calls netif_set_real_num_{tx,rx}_queues() and,
since commit b75a1dea500f ("igb: Link queues to NAPI instances"),
netif_queue_set_napi(), which require it, as does igb_write_rss_key()
since commit dfaf57ef99cf ("igb: prepare for RSS key get/set support").
An asynchronous runtime resume (e.g. after the link comes back) then
triggers "RTNL: assertion failed".

Only set the real queue counts and link the queues to the NAPIs in
__igb_open() when RTNL is held (open and system sleep resume), and do it
from a work item taking RTNL on runtime resume. The links can't be kept
across a suspend, because __igb_shutdown() frees the q_vectors. The work
item resumes the device before taking RTNL, which a runtime suspend
takes too, so that it doesn't run in the middle of a later suspend or
resume. It sets the counts whenever there are q_vectors, also during PCI
error recovery, as nothing would retry the update then, but only links
the queues to the NAPIs if the device isn't down, as PCI error recovery
unlinks them and igb_up() links them again.

Until it runs, after a fallback to fewer queues on resume (MSI-X to
MSI), the stack can use queues the device doesn't have: drop those
packets in igb_xmit_frame() instead of mapping several stack queues,
each with its own xmit lock, onto the same ring. The stack can't be kept
off those queues instead, as __igb_open() and netif_device_attach()
start all of them and changing the count needs RTNL.

The RSS key only changes in igb_set_rxfh(), which ethtool calls with
RTNL held and the device resumed: assert RTNL there instead of in
igb_write_rss_key().

Tested with the 82576 emulated by QEMU.

Fixes: ac8c58f5b535 ("igb: fix deadlock caused by taking RTNL in RPM resume path")
Fixes: b75a1dea500f ("igb: Link queues to NAPI instances")
Fixes: dfaf57ef99cf ("igb: prepare for RSS key get/set support")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v10: the work item resumes the device before taking RTNL, which a
runtime suspend takes too now that "igb: don't wait for RTNL when
runtime suspending" is dropped; it only links the queues to the NAPIs if
the device isn't down, as PCI error recovery unlinks them (Sashiko).
Stable: the igb_ethtool.c hunk only applies from 7.3 (dfaf57ef99cf).
v9: don't assert RTNL in igb_write_rss_key() either, which is called on
runtime resume since dfaf57ef99cf (7.3) (Sashiko); the work item checks
whether resuming worked and for q_vectors rather than __IGB_DOWN, which
PCI error recovery can set meanwhile, with nothing retrying the update
(Sashiko)
v8: merged with "igb: link queues to NAPIs under RTNL after runtime
resume", so that no commit keeps one of the two assertions (Sashiko);
subject was "fix RTNL assertion ..."; the work item is at the bottom of
struct igb_adapter
v7: no changes
v6: the work item resumes the device first, so that it can't run during
a suspend or resume (Sashiko); dropped Janis's Reviewed-by, as the patch
changed
v5: no changes
v4: no changes
v3:
- set the real queue counts when RTNL is held (open and system sleep
  resume), and from a work item on runtime resume, instead of not at all
  on resume (Janis, Sashiko)
- until then, drop packets for queues the device doesn't have
- stable: netif_set_real_num_queues() needs 5.15+ and
  dev_core_stats_tx_dropped_inc() 5.18+; older backports can use the
  separate tx/rx calls and netdev->stats.tx_dropped
v2:
- keep setting the queue counts in __igb_open() after igb_request_irq(),
  only skipping them on resume (Sashiko)
- drop the reference to igc

Note: igc has the same issue: it sets the real queue counts only in
igc_open(), before requesting the IRQs, and never on resume. A fix will
follow separately once it has been tested on igc hardware (Joe offered
to test).

Notes of the merged "igb: link queues to NAPIs under RTNL after
runtime resume":
v7: no changes
v6: don't cancel the work item in __igb_shutdown() anymore: it resumes
the device first (patch 3), and a runtime suspend no longer waits for
RTNL (patch 1), so cancelling it there could deadlock (Sashiko); dropped
Janis's Reviewed-by
v5: cancel the work item before a suspend (Sashiko)
v4: no changes
v3: link the NAPIs from the work item added by the previous patch, and
in __igb_open() whenever RTNL is held (also on system sleep resume);
dropped Joe's Reviewed-by, as the patch changed
v2: no code changes; mention the tested hardware

Note: igc has the same issue: __igc_open() also links queues to NAPIs
(igc_set_queue_napi()) on the RTNL-less runtime resume path. A fix will
follow separately once it has been tested on igc hardware.

Stable: trees before 6.16 don't have igb_set_queue_napi(); their
backports drop the NAPI link hunks.

 drivers/net/ethernet/intel/igb/igb.h         |  2 +
 drivers/net/ethernet/intel/igb/igb_ethtool.c |  6 +-
 drivers/net/ethernet/intel/igb/igb_main.c    | 96 +++++++++++++++-----
 3 files changed, 81 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index 5b5f74f..651940f 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -677,6 +677,8 @@ struct igb_adapter {
 	/* lock for VF resources */
 	spinlock_t vfs_lock;
 
+	struct work_struct rtnl_resume_task;
+
 	/* Held by a runtime resume, which can't take RTNL, while it rebuilds
 	 * the rings, and by the RTNL holders that use them while the device
 	 * may be resuming. Lock order: RTNL, then rpm_lock.
diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index 65014a5..44039fb 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -3031,8 +3031,9 @@ void igb_write_rss_key(struct igb_adapter *adapter)
 {
 	struct e1000_hw *hw = &adapter->hw;
 
-	ASSERT_RTNL();
-
+	/* No RTNL on runtime resume: the key only changes in igb_set_rxfh(),
+	 * which ethtool calls with RTNL held and the device resumed
+	 */
 	for (int i = 0; i < IGB_RSS_KEY_SIZE / 4; i++) {
 		u32 val = get_unaligned_le32(&adapter->rss_key[i * 4]);
 
@@ -3387,6 +3388,7 @@ static int igb_set_rxfh(struct net_device *netdev,
 	}
 
 	if (rxfh->key) {
+		ASSERT_RTNL();
 		memcpy(adapter->rss_key, rxfh->key, sizeof(adapter->rss_key));
 		igb_write_rss_key(adapter);
 	}
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 21605e3..d0c15cc 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -110,6 +110,7 @@ static void igb_init_queue_configuration(struct igb_adapter *adapter);
 static int igb_sw_init(struct igb_adapter *);
 int igb_open(struct net_device *);
 int igb_close(struct net_device *);
+static void igb_rtnl_resume_task(struct work_struct *);
 static void igb_configure(struct igb_adapter *);
 static void igb_configure_tx(struct igb_adapter *);
 static void igb_configure_rx(struct igb_adapter *);
@@ -3476,6 +3477,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	INIT_WORK(&adapter->reset_task, igb_reset_task);
 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
+	INIT_WORK(&adapter->rtnl_resume_task, igb_rtnl_resume_task);
 	mutex_init(&adapter->rpm_lock);
 
 	/* Initialize link properties that are user-changeable */
@@ -3940,6 +3942,7 @@ static void igb_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&adapter->reset_task);
 	cancel_work_sync(&adapter->watchdog_task);
+	cancel_work_sync(&adapter->rtnl_resume_task);
 
 #ifdef CONFIG_IGB_DCA
 	if (adapter->flags & IGB_FLAG_DCA_ENABLED) {
@@ -4174,10 +4177,51 @@ static int igb_sw_init(struct igb_adapter *adapter)
 	return 0;
 }
 
+static void igb_link_queue_napis(struct igb_adapter *adapter)
+{
+	int i;
+
+	for (i = 0; i < adapter->num_q_vectors; i++)
+		igb_set_queue_napi(adapter, i, &adapter->q_vector[i]->napi);
+}
+
+/* Some settings need RTNL, which isn't held when resuming from runtime
+ * suspend: apply them from here instead, if the device is still up. Resume
+ * it before taking RTNL, which a runtime suspend takes too; then no resume
+ * or suspend can run until pm_runtime_put(). A failed resume is caught by
+ * pm_runtime_get_sync(); there are no q_vectors after a system suspend or
+ * shutdown that started after the runtime resume.
+ */
+static void igb_rtnl_resume_task(struct work_struct *work)
+{
+	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
+						   rtnl_resume_task);
+	struct device *dev = &adapter->pdev->dev;
+
+	if (pm_runtime_get_sync(dev) < 0)
+		goto out;
+
+	rtnl_lock();
+	if (netif_running(adapter->netdev) && adapter->num_q_vectors) {
+		if (netif_set_real_num_queues(adapter->netdev,
+					      adapter->num_tx_queues,
+					      adapter->num_rx_queues))
+			netdev_err(adapter->netdev,
+				   "error setting real queue count\n");
+		/* PCI error recovery unlinks them, igb_up() links them again */
+		if (!test_bit(__IGB_DOWN, &adapter->state))
+			igb_link_queue_napis(adapter);
+	}
+	rtnl_unlock();
+out:
+	pm_runtime_put(dev);
+}
+
 /**
  *  __igb_open - Called when a network interface is made active
  *  @netdev: network interface device structure
  *  @resuming: indicates whether we are in a resume call
+ *  @rtnl_held: indicates whether RTNL is held
  *
  *  Returns 0 on success, negative value on failure
  *
@@ -4187,7 +4231,8 @@ static int igb_sw_init(struct igb_adapter *adapter)
  *  handler is registered with the OS, the watchdog timer is started,
  *  and the stack is notified that the interface is ready.
  **/
-static int __igb_open(struct net_device *netdev, bool resuming)
+static int __igb_open(struct net_device *netdev, bool resuming,
+		      bool rtnl_held)
 {
 	struct igb_adapter *adapter = netdev_priv(netdev);
 	struct pci_dev *pdev = adapter->pdev;
@@ -4230,16 +4275,15 @@ static int __igb_open(struct net_device *netdev, bool resuming)
 	if (err)
 		goto err_req_irq;
 
-	/* Notify the stack of the actual queue counts. */
-	err = netif_set_real_num_tx_queues(adapter->netdev,
-					   adapter->num_tx_queues);
-	if (err)
-		goto err_set_queues;
-
-	err = netif_set_real_num_rx_queues(adapter->netdev,
-					   adapter->num_rx_queues);
-	if (err)
-		goto err_set_queues;
+	/* Notify the stack of the actual queue counts. This needs RTNL: on
+	 * runtime resume igb_rtnl_resume_task() does it.
+	 */
+	if (rtnl_held) {
+		err = netif_set_real_num_queues(netdev, adapter->num_tx_queues,
+						adapter->num_rx_queues);
+		if (err)
+			goto err_set_queues;
+	}
 
 	/* From here on the code is the same as igb_up() */
 	clear_bit(__IGB_DOWN, &adapter->state);
@@ -4247,7 +4291,8 @@ static int __igb_open(struct net_device *netdev, bool resuming)
 	for (i = 0; i < adapter->num_q_vectors; i++) {
 		napi = &adapter->q_vector[i]->napi;
 		napi_enable(napi);
-		igb_set_queue_napi(adapter, i, napi);
+		if (rtnl_held)
+			igb_set_queue_napi(adapter, i, napi);
 	}
 
 	/* Clear any pending interrupts. */
@@ -4293,7 +4338,7 @@ err_setup_tx:
 
 int igb_open(struct net_device *netdev)
 {
-	return __igb_open(netdev, false);
+	return __igb_open(netdev, false, true);
 }
 
 /**
@@ -6668,12 +6713,7 @@ cleanup_tx_tstamp:
 static inline struct igb_ring *igb_tx_queue_mapping(struct igb_adapter *adapter,
 						    struct sk_buff *skb)
 {
-	unsigned int r_idx = skb->queue_mapping;
-
-	if (r_idx >= adapter->num_tx_queues)
-		r_idx = r_idx % adapter->num_tx_queues;
-
-	return adapter->tx_ring[r_idx];
+	return adapter->tx_ring[skb->queue_mapping];
 }
 
 static netdev_tx_t igb_xmit_frame(struct sk_buff *skb,
@@ -6687,6 +6727,17 @@ static netdev_tx_t igb_xmit_frame(struct sk_buff *skb,
 	if (skb_put_padto(skb, 17))
 		return NETDEV_TX_OK;
 
+	/* After a fallback to fewer queues on runtime resume, the stack can
+	 * use more queues than the device has until igb_rtnl_resume_task()
+	 * updates it: drop those packets instead of sharing a ring between
+	 * queues, which aren't serialized with each other.
+	 */
+	if (unlikely(skb->queue_mapping >= adapter->num_tx_queues)) {
+		dev_kfree_skb_any(skb);
+		dev_core_stats_tx_dropped_inc(netdev);
+		return NETDEV_TX_OK;
+	}
+
 	return igb_xmit_frame_ring(skb, igb_tx_queue_mapping(adapter, skb));
 }
 
@@ -9691,8 +9742,11 @@ static int __igb_resume(struct device *dev, bool rpm)
 
 	if (!rpm)
 		rtnl_lock();
-	if (netif_running(netdev))
-		err = __igb_open(netdev, true);
+	if (netif_running(netdev)) {
+		err = __igb_open(netdev, true, !rpm);
+		if (!err && rpm)
+			schedule_work(&adapter->rtnl_resume_task);
+	}
 
 	if (!err)
 		netif_device_attach(netdev);
-- 
2.56.1

