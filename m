Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FAF606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 11:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=a6cwE6I2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmL3+k4Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2ADC040D08;
	Sat, 19 Dec 2026 11:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i1XaT6qrZEEI; Sat, 19 Dec 2026 11:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5FD6740D04
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797680403;
	b=OzaSC7vr6HotRVvs/ZM2OpiL0kYVvh8oqa5w3Z0hrQ0Xu4RCsZBKXdZUHw4/YbyL1GXJ
	 BO+rzn9FPJeS+lOPnCgQwBSYCv917PuMaN3PtoYfYYpbGWw+skVSWKFRZnLd3X7900WRK
	 a141d2bEOHrjc6PNFpZsYAeZLgVNG+/FBsW6AUevQhkPUoNUqT5aovxSqlNde/VSzQkgf
	 f22uHT+S5ObZk+eqVZT8Yi6XJhrEcR6aFjdSIrQghtDaHfKkX71JCfLCMRiMI9u2ECL4L
	 4W6Fjh4wHrbAwLQri6clZFt4vXn7HF6dUm6s3ADpSaZnZT/ymvzSyboa1lgX01HdEmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797680403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xZjA7sCCQoK8+LPzwZHz1GPoHM24dR0YhbS8ri9SoMA=;
	b=i2WbJ0P/vipizY1oYnOfnD/Fs56Ree0/Z9U/knYru0Y6iwJi+8dcX0xSeh0762kVx0g4
	 HVE3isQtXv2S/qeR10WvatGPUxMV/IMDZr45PY05qp3suiehfA4uHz1gsB81MiDZILwhH
	 siY4lvX5ikT92a/To92YxPV5Pa6oz4MN/hRdMAnVTNKeTujaj90H0xHlU6rnAzO8IUB3p
	 LBu/YvmL/kWtlN7NGSkcQGtE0AeFmUU1qG5Z9yNoVw7OPXBJlaecnYlsX82QChWD1MOf4
	 95/Ly5pd1onHz3D9i5J1oWiznRHQ3HEPoKmlDSgCoPF21nvE1m8NCnEotooRTDOR89A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmL3+k4Q;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797680403;
	bh=xZjA7sCCQoK8+LPzwZHz1GPoHM24dR0YhbS8ri9SoMA=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=a6cwE6I2Ff/an7bSv4X8APwHMPBpDyEzwPcnFNHWJgvxSyHSr4PBJMdY0KMo+heY4
	 CWM8Y7USrTndjnrn/cio+jepqoOsfyKK7/Ezzb9v7SYQju3O9nt4YKEjNiz3Wqj9t2
	 PB3Tt/FsGWbBuBx7ofB/FQU9r9N81f48hnHi2Hy1BrqfTrXtWBRHxXHkxR0hhNckGT
	 0ZA+fDMv2SnHNZfBLa3grF2kCD+vk8G3FIhJnrOl20wmJ2SW5wQpCtOg8Hcmk4a3bU
	 9J+W0a0C/9UhkXYRYdGc4REGqCR3KHryMXf6GnteouX1OS1A+CGXvEJOvVduMO9Emc
	 7EenKfxh2vh8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FD6740D04;
	Sat, 19 Dec 2026 11:40:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A7BE5C6
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 11:40:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9990540D05
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 11:40:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x2hallFdmR9H for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 11:40:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7164A40CF5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=sashaneftin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PmL3+k4Q
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7164A40CF5
 for <intel-wired-lan@osuosl.org>; Sat, 19 Dec 2026 11:40:01 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so25694155e9.1
 for <intel-wired-lan@osuosl.org>; Sat, 19 Dec 2026 03:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797680399; x=1798285199; darn=osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xZjA7sCCQoK8+LPzwZHz1GPoHM24dR0YhbS8ri9SoMA=;
 b=PmL3+k4QuxZMvXbwGWT9L6TVRKBmpPUM0kCi33Rw6o3g5E1QdMsnXxjTWUBXuVOGqL
 pJHqm7UrB5yECjOwd/ozROXcAVHst92it8nycBVMdh3Ck1alTKwmGd7seWN8nplhMwrI
 MT9UaN1YXlqEua2Dlzs52Qcoss+qyNFFx5uYnfE1joaDnOrDxYuODkbMLmnLhEPO/Hw2
 jpeQuugrafo0Lnkj78LNk4JOkpPQVokvzq158RMdAnGoJDUUsPIv2qJlMuDa9pW1K9dk
 62TsBux5UdvLqgQj6YCZAwuVvLS/APL1ge1uTqWrzLfX+ETzyLpWwCdHN+JT7trHDy+8
 0fEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797680399; x=1798285199;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xZjA7sCCQoK8+LPzwZHz1GPoHM24dR0YhbS8ri9SoMA=;
 b=AoRXm1J9BXyja5e+LJi+Vzv3w0ftlESrbjviYqkN7+CiF+AuIvZOzesrKZP3NoweZj
 sTV3h9lWOvO5mDhJDU/l1CeuBdW2MEYy3+Cua694EZCf71gtmKxm4OusDUe5jCjRFUq6
 fSM++ex0qXr+qg00tjYuENdjOIQKgWcp+Xeuz8QHfO6LgAYrtrSW8A1lBC0eavQ0Z+Rw
 Xc3tJ8TqB8EU9GpRXy4+PtWcCvV98PbChZ86d1eHLYLKhepFJyIfVpHwsxZuY6JBQkbc
 hPwOEpQ+SjRX5gxaVy+o1AHFICFllRxrSp1jj31q/qzuLTs7cCd+fwzm+2MEiGWRWC5B
 VMeA==
X-Gm-Message-State: AB4q+uG4okqV17pvxGaalru2nPJc2LgIOFHYEc//iwv5RRyFcLGXvzdT
 Z2doRcaEiXrAwenNVcvi7770tKfY5F42xL0vvD6G3AfuXv1cmAu84kc9RcgmMSO4
X-Gm-Gg: AZFdTZckaGDmpuI6hzNlQtmHbQgzASLZ9RPGZ8e85ITpFBYpXWFg6DGbMs9qgfYDHJB
 0+5P4an1+fVSzxoMzH2encdRzS8BQ7EJYievqxl2SzYWjN//iBVTCfnRBBXl/IQUHwSMaV3aIwu
 JXYl5ULb1a7B0onBasjP4t2k51q/cmT4Rd+8TFhbfLrew58O8aYbCnp6uQUfOiIS8QNgt9lM5lQ
 GWta5T37/FrF12W57FDRiTbangIdVrUYZVyVXUTPf+Yy/NxoNz2Ja+h1QDdVIPP7kBUusUz2em7
 +oe0zRo+52N7zXpIa7kdOWUMNKrAqfpMvLVWEIjw5uuKVw+tNNKlEIw06Aq7y9TLzd36NEusWL6
 7lZS6rOpHRqmXbS6FsHhJ26RL4yJpRSD8/2D46mdNh2HXV4fHoKjwkQf/x8o9qTmPGOyFdjejN3
 Q5Bw5VGvWigvPFRgY9cUSJeoY2AEk0YGkWSpmjfJGNIDS9PayCmU4Hh1azAFRVZh64HwrwF7h8D
 31k1IMglW7hoV0nGrRhWoj9MMsuYowmPnErLkomPPyexSidN3rV8yVQvSAKIpD8MpQMTJiUZ/qi
 Fo/kR+JGX/wPbmQKW7qA0dn0GsN/WuolpJiI+R29Q/QD1/T8k+Mz4758cGrsCgPUMsCV1BX85WQ
 tHUCUCtW+QVDzKEINP7BWNp+2kwTO9g2l3wmbJ31w
X-Received: by 2002:a05:600c:3f0f:b0:4bd:acdd:b37e with SMTP id
 5b1f17b1804b1-4bdb257cc34mr22168085e9.35.1797680398831; 
 Sat, 19 Dec 2026 03:39:58 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm1623918f8f.20.2026.12.19.03.39.57
 for <intel-wired-lan@osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:39:58 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: intel-wired-lan@osuosl.org
Subject: [PATCH iwl-next v3] igc: add support for standard ethtool RMON
 statistics
Date: Sat, 19 Dec 2026 13:39:55 +0200
Message-ID: <20261219113956.32049-1-sashaneftin@gmail.com>
X-Mailer: git-send-email 2.53.0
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the .get_rmon_stats callback so the adapter statistics are also
reported through the standard ethtool statistics groups.

The RMON group reports undersize, oversize, fragment and jabber counters,
plus Rx and Tx frame size histograms built from the packet size counters
(PRC64...PRC1522 and PTC64...PTC1522). The hardware has no separate jumbo
frame counters: PRC1522 and PTC1522 count all frames from 1024 bytes up to
the maximum frame size, so the last bucket spans 1024 to
MAX_JUMBO_FRAME_SIZE.

Only the aggregate MAC statistics source is reported.

The groups can be retrieved with:

  ethtool --statistics <ifname> --groups rmon

Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
---
v2: Remove SYMERR since register not wired in HW
v3: Extend the last histogram bucket (1024+) to MAX_JUMBO_FRAME_SIZE, as
    PRC1522/PTC1522 also count jumbo frames

 drivers/net/ethernet/intel/igc/igc_ethtool.c | 67 ++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_ethtool.c b/drivers/net/ethernet/intel/igc/igc_ethtool.c
index dead327baa17..f3d51b694b92 100644
--- a/drivers/net/ethernet/intel/igc/igc_ethtool.c
+++ b/drivers/net/ethernet/intel/igc/igc_ethtool.c
@@ -72,6 +72,16 @@ static const struct igc_stats igc_gstrings_stats[] = {
 	IGC_STAT("qbv_config_change_errors", qbv_config_change_errors),
 };
 
+static const struct ethtool_rmon_hist_range igc_rmon_ranges[] = {
+	{    0,   64 },
+	{   65,  127 },
+	{  128,  255 },
+	{  256,  511 },
+	{  512, 1023 },
+	{ 1024, MAX_JUMBO_FRAME_SIZE },
+	{}
+};
+
 #define IGC_NETDEV_STAT(_net_stat) { \
 	.stat_string = __stringify(_net_stat), \
 	.sizeof_stat = sizeof_field(struct rtnl_link_stats64, _net_stat), \
@@ -1921,6 +1931,62 @@ static void igc_ethtool_get_mm_stats(struct net_device *dev,
 	stats->MACMergeFragCountTx = rd32(IGC_PRMEVNTTCNT);
 }
 
+/**
+ * igc_ethtool_get_rmon_stats - report RMON (RFC 2819) statistics
+ * @netdev: network interface device structure
+ * @rmon_stats: ethtool structure to fill with the RMON statistics
+ * @ranges: returns the frame size ranges used by the histogram buckets
+ *
+ * Refresh the adapter statistics and report the undersize and oversize
+ * frame counters through the standard ethtool RMON statistics group,
+ * so they can be read with `ethtool -S <ifname> --groups rmon`.
+ *
+ * @ranges points to igc_rmon_ranges, a static table terminated by an empty
+ * entry. Each bucket describes a frame length range, and the matching
+ * hist[] and hist_tx[] entries hold the Rx and Tx frame counts for it.
+ *
+ * Fields that are not set here are left untouched, so they stay
+ * ETHTOOL_STAT_NOT_SET and are not exposed to user space.
+ */
+static void igc_ethtool_get_rmon_stats(struct net_device *netdev,
+				       struct ethtool_rmon_stats
+				       *rmon_stats,
+				       const struct ethtool_rmon_hist_range
+				       **ranges)
+{
+	struct igc_adapter *adapter = netdev_priv(netdev);
+
+	if (rmon_stats->src != ETHTOOL_MAC_STATS_SRC_AGGREGATE)
+		return;
+
+	spin_lock(&adapter->stats64_lock);
+
+	igc_update_stats(adapter);
+
+	rmon_stats->undersize_pkts = adapter->stats.ruc;
+	rmon_stats->oversize_pkts = adapter->stats.roc;
+	rmon_stats->fragments = adapter->stats.rfc;
+	rmon_stats->jabbers = adapter->stats.rjc;
+
+	rmon_stats->hist[0] = adapter->stats.prc64;
+	rmon_stats->hist[1] = adapter->stats.prc127;
+	rmon_stats->hist[2] = adapter->stats.prc255;
+	rmon_stats->hist[3] = adapter->stats.prc511;
+	rmon_stats->hist[4] = adapter->stats.prc1023;
+	rmon_stats->hist[5] = adapter->stats.prc1522;
+
+	rmon_stats->hist_tx[0] = adapter->stats.ptc64;
+	rmon_stats->hist_tx[1] = adapter->stats.ptc127;
+	rmon_stats->hist_tx[2] = adapter->stats.ptc255;
+	rmon_stats->hist_tx[3] = adapter->stats.ptc511;
+	rmon_stats->hist_tx[4] = adapter->stats.ptc1023;
+	rmon_stats->hist_tx[5] = adapter->stats.ptc1522;
+
+	spin_unlock(&adapter->stats64_lock);
+
+	*ranges = igc_rmon_ranges;
+}
+
 static int igc_ethtool_get_link_ksettings(struct net_device *netdev,
 					  struct ethtool_link_ksettings *cmd)
 {
@@ -2304,6 +2370,7 @@ static const struct ethtool_ops igc_ethtool_ops = {
 	.get_mm			= igc_ethtool_get_mm,
 	.get_mm_stats		= igc_ethtool_get_mm_stats,
 	.set_mm			= igc_ethtool_set_mm,
+	.get_rmon_stats		= igc_ethtool_get_rmon_stats,
 };
 
 void igc_ethtool_set_ops(struct net_device *netdev)
-- 
2.53.0

