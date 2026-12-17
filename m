Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A1F606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 08:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=uA6OYsKr;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=KrQOr3EI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12B7040B9A;
	Thu, 17 Dec 2026 08:20:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mi2cFK3vMyo1; Thu, 17 Dec 2026 08:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9FE8840B97
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495610;
	b=Xy6WThLD/7Bt0OfoT0qm/FmNPQ6gxXuDECE7vID9msafWeOjD6LX+7S2eZzNp8YbeMNu
	 B7hLHiFzVP/u2JKGcFl1oO2HWTOhf5hRGZMhc2A2KslGtUV5D39XK8XKCa2kagEWKm6e6
	 dYKK79WBi7v28HmPvtQzB6dcnBK6JtpfOotZqfc/+4jfJP4uMft37+8r4109FJDo3oIYm
	 Sh625vEwkZIKz2n9dbUMNnKGo1jDSR8t684Pjn2cnqCeScHity6b6LL3RjUa1pmG56uqW
	 WJrOcXEXfp6TEjgIuj6eaDSPmMcj0+SL3RoLL3/QQrMd5xFg0CZjWoanZCBoo3HLxfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495610;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4gANPXx2blnW2T2dmwOef63i/t2n8hh6uM08yLYUG8g=;
	b=qSOvNUoCdH5zcpRDFMmPZ5YkNzSfZkC/YSXACXqvfArEXHZNy32WP3o2hOYY6sNKwegx
	 15i8K+Sq3Ro5CQjDtprEsaOMd75RJ1ntGdUoVq6GZNBlvP3uDskR78rt2vM6iW+Scf2kZ
	 rEpF8MV4QFztmFT0/Iw4DOAUbq8w4Pj0zeEy/xbSFZeHouc73AvuxGUe4DO3bj1tfUe17
	 IwbNl4Gm4QWQRfuUU4Bo0rvdl3Onk2xxrIyeM0xRE5RTBpU4YNY8bMVPdYGjWaaU1GjOo
	 Tszf6Gg/W6y6H35wU1kOeGGBqAKEYq7JypBoKDXQvwW2EnS7RBjkmjcfSW+kwGmUlQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797495610;
	bh=4gANPXx2blnW2T2dmwOef63i/t2n8hh6uM08yLYUG8g=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uA6OYsKr+6/stx2xGQHXgFu/c7JlkYuJCfa5TbjFF+Oq9yw//JnkvHHzdl10SQQmK
	 rN5EZwVbKe/6LHOUG8s3CtMsps7gpJOwHPh0L2WZRrWfzbyxMeJsVwbchJFsLvMIXT
	 1n1SR80CM4HnCDu6LV+FNV5ylmXMxaLilCvmZgXxTZLeo9ghU5dICG3jOV9KbZxyoB
	 bhKppNRSxAyCbUxBozih+rCLI/bzgBplWwyMHOBCf9ORbnP3JUnJLkv5aLCayz4KAT
	 Hh0yEmNTPxm6S0zRS4SQmt2/wEmTW1FN5vwh6/1wJoYbmA4VILK3QlPyQdnF9irbnJ
	 x6+qkJFS4zYaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9FE8840B97;
	Thu, 17 Dec 2026 08:20:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BDD15111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 08:20:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AFC4C60B49
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 08:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NJIItI7A5FkD for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 08:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E49D60802
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.67.36.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.67.36.66;
 helo=mout02.posteo.de; envelope-from=nick.hainke@posteo.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256
 header.s=1984.8680eb header.b=KrQOr3EI
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6E49D60802
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 08:20:04 +0000 (UTC)
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 10AF1240104
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:20:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
 s=1984.8680eb; t=1797495600;
 bh=4gANPXx2blnW2T2dmwOef63i/t2n8hh6uM08yLYUG8g=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
 Content-Transfer-Encoding:From;
 b=KrQOr3EISxdU6OifNlWqDSNP3xn4WD7NuuCjwH7SivN6Ns+sbhObqAL9VcZMTNW/i
 t0quQ19reykyGC3oRhge+ZSLE5g/XcBhxg8ZiA5MAWDPJm9QzpIoDpvM/sfdFuSfzy
 pkEGwbftK8pFz3jCiSMs00VbrlwtT0kAwAMVPqCE5tbG54iQbeEEM4NgCjgDOf0CJZ
 Hr0wnYVX+T9SrN7A4P5jUUnK5jK39CQp2fhglsEXvE0vsklK8020T2+13d5akSHu4P
 XdeApeMiX2DH3sQneaGHi+D2Lo0UvODWMAMRB5Fd9R82GIyzScqIn8OTnqHsGBt7za
 WbESRl7WR9lhw==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4jqkGy5RtBz9rxX;
 Thu, 17 Dec 2026 09:19:54 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: Nick Hainke <nick.hainke@posteo.de>, netdev@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net] igc: return -EBUSY from getcrosststamp() while PTM is
 stopped
Date: Thu, 17 Dec 2026 08:19:57 +0000
Message-ID: <20261217081946.2014243-1-nick.hainke@posteo.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igc_down() stops PTM before it resets the adapter: igc_ptp_suspend()
calls igc_ptm_stop(), which clears IGC_PTM_CTRL_EN. PTM stays off for
more than 10 ms, until igc_reset() calls igc_ptp_reset().
igc_ptp_getcrosststamp() takes ptm_lock, but it does not know that PTM is
off. A PTP_SYS_OFFSET_PRECISE request in this window triggers a PTM cycle
that cannot complete, logs "Timeout reading IGC_PTM_STAT register" and
fails with -ETIMEDOUT.

Switching a taprio offload on or off schedules such a reset. phc2sys from
linuxptp exits when the ioctl fails with ETIMEDOUT. With 325 of these
resets in about 12 hours and phc2sys reading the PHC of an I226 once per
second, phc2sys exited 14 times, each time within 40 ms of the "Reset
adapter" message.

Record under ptm_lock whether PTM is active, and return -EBUSY without
touching the PTM registers while it is not. Other drivers return -EBUSY
when a cross timestamp is temporarily unavailable (mlx5, ice, stmmac).
Since linuxptp 4.0, phc2sys skips the sample on -EBUSY instead of exiting.

Some callers of igc_reset() do not go through igc_down(), for example an
ethtool or MTU change while the interface is down. Stop PTM in
igc_reset() before the hardware reset, so that they are covered as well.

Tested on an I226 with v7.3.5 by switching a taprio offload 200 times
while reading PTP_SYS_OFFSET_PRECISE every 5 ms. Without this patch,
every reset caused -ETIMEDOUT and phc2sys exited 13 times. With it, there
was no -ETIMEDOUT, every reset caused -EBUSY for less than 50 ms, and
phc2sys kept running.

Fixes: 822f52e7efdc ("igc: Fix suspending when PTM is active")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Not tested on hardware: system suspend, runtime PM, PCI error recovery
and the ethtool paths, these were only checked by reading the code. There
was no run with lockdep. The test ran on v7.3.5; the same change on net
was built (W=1 C=2), not booted.

Stable kernels before v6.15 have no ptm_lock (1a931c4f5e68) and need a
different patch.

Tool use: the analysis, the patch, the changelog, the test scripts and
this note were written with Claude Code (model Claude Fable 5.2) in a
longer session. Summary of the prompts: find out why phc2sys exits on
the sender of my test setup, find the right fix, implement, test and
review it. Two review passes by a second model (Claude Opus) led to the
stop in igc_reset() and to wording changes. The numbers come from kernel
and phc2sys logs of my test setup.
I went through the analysis and the test results, reviewed the complete
diff myself and agree with the change.

 drivers/net/ethernet/intel/igc/igc.h      |  2 ++
 drivers/net/ethernet/intel/igc/igc_main.c |  4 ++++
 drivers/net/ethernet/intel/igc/igc_ptp.c  | 18 +++++++++++++++++-
 3 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/igc/igc.h b/drivers/net/ethernet/intel/igc/igc.h
index 17f213cc93e4..a3e5743d7586 100644
--- a/drivers/net/ethernet/intel/igc/igc.h
+++ b/drivers/net/ethernet/intel/igc/igc.h
@@ -330,6 +330,7 @@ struct igc_adapter {
 	struct system_time_snapshot snapshot;
 	clockid_t snapshot_clock_id;
 	struct mutex ptm_lock; /* Only allow one PTM transaction at a time */
+	bool ptm_active; /* PTM is enabled, protected by ptm_lock */
 
 	char fw_version[32];
 
@@ -778,6 +779,7 @@ void igc_ptp_init(struct igc_adapter *adapter);
 void igc_ptp_reset(struct igc_adapter *adapter);
 void igc_ptp_suspend(struct igc_adapter *adapter);
 void igc_ptp_stop(struct igc_adapter *adapter);
+void igc_ptm_stop(struct igc_adapter *adapter);
 ktime_t igc_ptp_rx_pktstamp(struct igc_adapter *adapter, __le32 *buf);
 int igc_ptp_hwtstamp_get(struct net_device *netdev,
 			 struct kernel_hwtstamp_config *config);
diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index a3b153bbb081..61d56a3d64bc 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -102,6 +102,10 @@ void igc_reset(struct igc_adapter *adapter)
 	fc->send_xon = 1;
 	fc->current_mode = fc->requested_mode;
 
+	/* igc_ptp_reset() below enables PTM again. */
+	if (adapter->ptp_flags & IGC_PTP_ENABLED)
+		igc_ptm_stop(adapter);
+
 	hw->mac.ops.reset_hw(hw);
 
 	if (hw->mac.ops.init_hw(hw))
diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index b40aba9ab685..1a5a9cfe9bbe 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -1103,10 +1103,19 @@ static int igc_ptp_getcrosststamp(struct ptp_clock_info *ptp,
 	/* This blocks until any in progress PTM transactions complete */
 	mutex_lock(&adapter->ptm_lock);
 
+	/* PTM is stopped while the adapter is reset or suspended. A PTM
+	 * cycle cannot complete then, so do not wait for it to time out.
+	 */
+	if (!adapter->ptm_active) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
 	adapter->snapshot_clock_id = cts->clock_id;
 
 	ret = get_device_system_crosststamp(igc_phc_get_syncdevicetime,
 					    adapter, &adapter->snapshot, cts);
+unlock:
 	mutex_unlock(&adapter->ptm_lock);
 
 	return ret;
@@ -1249,12 +1258,18 @@ static void igc_ptp_time_restore(struct igc_adapter *adapter)
 	igc_ptp_write_i225(adapter, &ts);
 }
 
-static void igc_ptm_stop(struct igc_adapter *adapter)
+/**
+ * igc_ptm_stop - Disable PTM until the next igc_ptp_reset()
+ * @adapter: Board private structure
+ */
+void igc_ptm_stop(struct igc_adapter *adapter)
 {
 	struct igc_hw *hw = &adapter->hw;
 	u32 ctrl;
 
 	mutex_lock(&adapter->ptm_lock);
+	adapter->ptm_active = false;
+
 	ctrl = rd32(IGC_PTM_CTRL);
 	ctrl &= ~IGC_PTM_CTRL_EN;
 
@@ -1366,6 +1381,7 @@ void igc_ptp_reset(struct igc_adapter *adapter)
 			netdev_err(adapter->netdev, "Timeout reading IGC_PTM_STAT register\n");
 
 		igc_ptm_reset(hw);
+		adapter->ptm_active = true;
 		break;
 	default:
 		/* No work to do. */

base-commit: 57f37cc793dcbf3dc40dd35493c128e2577eadd2
-- 
2.56.1

