Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512C3606A329
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 16:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oI0t1vyQ;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Cl6R+doG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29E6D60B0B;
	Fri, 11 Dec 2026 16:30:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jP7nZKluuGO0; Fri, 11 Dec 2026 16:30:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5CF6E60B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797006614;
	b=cPqBvX7YS2b4aFXNztnmRzrZfViNTK2954Mehfd0TylSE71RjEj0R5zsLrj1XbUPXA+o
	 hErojD/lwBG40DBRrnFwfXwk6P63uepl2SDMlDN5HrtWLGDPO+XsHyVn1i3SbN3vMgcLG
	 23LoQQHmTkpaht4q5gk83qdR1FLwmyoJfg6zBBUlVd9FGk6hlB4HxFuRTljVk1/Kx3mJR
	 /GeQZgLmBGIFIcuOioOjRGq9qhtBMER5uy3HzhldmShYgVzT3BhDTND3fl5dq3XsFwVRU
	 dBwTlPHSpSfQLttnSGfWS+OE8G3ZwOnPMWV8KbA5veHOEMI31CJGjpVFOsXs4lly6cw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797006614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Lj38iESltvGnpivyY2uK9UOVkcjcLuHf5d9y9jM0Ocs=;
	b=CkMbhBkhxheIte47wphYtorN8caQd5o6zwm5qx3wBbyg94XYyTmAQ7kNMdJfl2wwaWLY
	 aNirlK9tlrFad/kCLVk4oIkaeU2D0IA0r2ObqghIq3FUaXs/TZd4yEYVf9AJnjmV0ddcP
	 7fLvaWN16pqvAYLmM4FJea5ljTdDrLqi+WpKe7qfsm6csro71pus8Kap55lIG4xFFy2vA
	 cVhAZ5HUCGlWlHiEnDWGqk7N1f28sr+oRNDGqyYN22pC0jK2lW54K/ktxcgzX9kp7JLZ+
	 2LIl3Vi/OAihoJoL1bUtffQJh236SAEN2dyUY6cGCTXay5D1gv+T6mf0upwbQg7HRnA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Cl6R+doG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797006614;
	bh=Lj38iESltvGnpivyY2uK9UOVkcjcLuHf5d9y9jM0Ocs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oI0t1vyQqStwrYrcaBOZ1mOZfCTRkeX+y9kc0AFIMtzOrs5w1kz9aiZR56j5wBUIA
	 C6BtZDWMk8BBDa2ah2d4jCSWcFP6TGh2wl0EemJs1gjxfyeEBFVNdl0bYlmCGZDEQg
	 Rw+hshTNo6O2qUjSfcr8SIoV6lOgEeFr9JEc8PHxAvU4xwO9i6GbnuTlF0TFrdd+uZ
	 iaab2Cp/RAfVMLgyQ5zEOa5lMP/W0xBJTPBSsM0xTiOe0dhQWCOHaYjxU8AbcZz1M0
	 eH2qoasEVDPEZ+83ia5eSycSZX+xDesgU7cAsgPM8Np2TF0ItT5m0dIFSbBKATI4dx
	 PhaKFPGXYTUwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CF6E60B02;
	Fri, 11 Dec 2026 16:30:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ED7862FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:25:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D21BE60642
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:25:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WLNpLjyB5R7n for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 09:25:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9460A6063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=45.254.49.197
X-Greylist: delayed 306 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 11 Dec 2026 09:25:51 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=stu.pku.edu.cn
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn
 header.a=rsa-sha256 header.s=default header.b=Cl6R+doG
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.254.49.197;
 helo=mail-m49197.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn;
 receiver=<UNKNOWN> 
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9460A6063A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:25:50 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70965f87b;
 Fri, 11 Dec 2026 17:20:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Richard Cochran <richardcochran@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH net] igb: initialize PTP before publishing the clock device
Date: Fri, 11 Dec 2026 17:20:35 +0800
Message-ID: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa264678b5003a1kunm11b0bad8cf9d8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSRpKVkMYTBhLTExLS0hMGFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=Cl6R+doGXrA3KaQvsCI2KtZrhpaPMUb/8kj1gzD6LU28byai4evb+xyYSDIcI/63de4DKLSCacWugnZUbt4kCSJHwvusIFw3lznkNxynwZuYlxqO4ZuNgqSEAvJncNcLZou11vEQnO3p3lw0TVzc4JsyeJK5rkxOBMrSPswkyN0=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=Lj38iESltvGnpivyY2uK9UOVkcjcLuHf5d9y9jM0Ocs=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Fri, 11 Dec 2026 16:30:13 +0000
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

igb_probe() registers the netdev before igb_ptp_init() runs, and
igb_ptp_init() registers the PTP clock before initializing tmreg_lock,
ptp_tx_work and the timecounter.  The PTP character device is created
inside ptp_clock_register() (posix_clock_register() ->
cdev_device_add()), so /dev/ptpN is openable before the function
returns.

Userspace can reach the callbacks while the state behind them is still
zero: a PTP_SYS_OFFSET ioctl on /dev/ptpN goes to
igb_ptp_gettimex_82576(), which takes tmreg_lock and calls
timecounter_cyc2time(), and a transmitting socket with hardware
timestamping goes to igb_xmit_frame_ring() and calls schedule_work()
on ptp_tx_work.  On a lockdep build the first is reported as
"trying to register non-static key" for tmreg_lock, followed by a
KASAN null-ptr-deref in igb_ptp_gettimex_82576 when the uninitialized
timecounter is used (tc->cc is NULL).

Move igb_ptp_init() before register_netdev(), and perform all of the
PTP setup - lock, work items, timestamping config and
igb_ptp_reset() - before ptp_clock_register().  igb_ptp_reset() then
runs before the clock is registered, so cancel the overflow work if
registration fails, preserving the intent of commit b888c510f7b3
("igb: Avoid starting unnecessary workqueues").  Stop the PTP
clock when register_netdev() fails.

Found by a static analysis of probe() ordering in network drivers.

The crash seen when a PTP clock read is issued during the window:

 BUG: KASAN: null-ptr-deref in igb_ptp_gettimex_82576+0xe0/0x200 [igb]
 Read of size 8 at addr 0000000000000008 by task trigger_ptp/618
 Call Trace:
  <TASK>
  igb_ptp_gettimex_82576+0xe0/0x200 [igb]
  ptp_ioctl+0x18d/0xef0
  posix_clock_ioctl+0x82/0xd0
  __x64_sys_ioctl+0xc6/0x110
  do_syscall_64+0x116/0x5f0
  </TASK>

Fixes: b888c510f7b3 ("igb: Avoid starting unnecessary workqueues")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/intel/igb/igb_main.c |  7 +++---
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 26 ++++++++++++-----------
 2 files changed, 18 insertions(+), 15 deletions(-)

Tested on v7.3 (c03c1a14507d) with KASAN and lockdep, using QEMU's
e1000_82576 device model and the unmodified driver built from that tree.
A kprobe widened the ptp_clock_register() return by one second while a
PTP_SYS_OFFSET ioctl was issued on the appearing /dev/ptpN from the other
CPU.  Before the patch, 3/3 runs hit "trying to register non-static key"
followed by a KASAN null-ptr-deref in igb_ptp_gettimex_82576; with the
patch, the same ioctl returned 0 and no splat was reported (1/1).
The patch applies to v7.4-rc6 (292ac9b693fa) and checkpatch --strict is
clean; W=1 and default builds add no new warnings.

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..4302aeb38380 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -3535,6 +3535,9 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	 */
 	igb_get_hw_control(adapter);
 
+	/* do hw tstamp init after resetting */
+	igb_ptp_init(adapter);
+
 	strcpy(netdev->name, "eth%d");
 	err = register_netdev(netdev);
 	if (err)
@@ -3582,9 +3585,6 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (hw->dev_spec._82575.mas_capable)
 		igb_init_mas(adapter);
 
-	/* do hw tstamp init after resetting */
-	igb_ptp_init(adapter);
-
 	dev_info(&pdev->dev, "Intel(R) Gigabit Ethernet Network Connection\n");
 	/* print bus type/speed/width info, not applicable to i354 */
 	if (hw->mac.type != e1000_i354) {
@@ -3656,6 +3656,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	return 0;
 
 err_register:
+	igb_ptp_stop(adapter);
 	igb_release_hw_control(adapter);
 	memset(&adapter->i2c_adap, 0, sizeof(adapter->i2c_adap));
 err_eeprom:
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index 638d8242b66b..85b0df5b71d6 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -1378,27 +1378,29 @@ void igb_ptp_init(struct igb_adapter *adapter)
 		return;
 	}
 
+	spin_lock_init(&adapter->tmreg_lock);
+	INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
+
+	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
+		INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
+				  igb_ptp_overflow_check);
+
+	adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
+	adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
+
+	igb_ptp_reset(adapter);
+
 	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
 						&adapter->pdev->dev);
 	if (IS_ERR(adapter->ptp_clock)) {
 		adapter->ptp_clock = NULL;
 		dev_err(&adapter->pdev->dev, "ptp_clock_register failed\n");
+		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
+			cancel_delayed_work_sync(&adapter->ptp_overflow_work);
 	} else if (adapter->ptp_clock) {
 		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
 			 adapter->netdev->name);
 		adapter->ptp_flags |= IGB_PTP_ENABLED;
-
-		spin_lock_init(&adapter->tmreg_lock);
-		INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
-
-		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
-			INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
-					  igb_ptp_overflow_check);
-
-		adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
-		adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
-
-		igb_ptp_reset(adapter);
 	}
 }
 
