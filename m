Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879B6606A33A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 06:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZLUSvTzl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9uXw6Rs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6260D60A73;
	Tue,  8 Dec 2026 06:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aJuUe3h7rxHG; Tue,  8 Dec 2026 06:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD45960A81
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796712885;
	b=kRaleE/ejiBi8wdCWDFY0tTIma+Rw6AH1iVKDjSz4rtVWYZ8ZOmapYBCmzhLoDfOJ1Bk
	 ZRnfXk/8e6yVp1z1PnWUdgBLpMhxM0iMfbc+A21sXTmCbWFjsH6OntPo7vscSJcHsiDEy
	 XESKmFu0cxFsqM1Y1UDaU1Qt3QNwvdXlLoxhGXyUY1qamsepT//48WihhUf9q4ReBmxMT
	 JPVzxXZNg4qakzWXYPeFQpmKugVOH44gZAhbDlfNvfptcEqdaqeOXLmc7x+KrsOICrfEs
	 i6+udjz6M90QJ6GoITtb3VWEbEH5LyFwxaWL+GJ6fJNuwAUKe4TN1diy78wjSQroRhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796712885;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Hq7TcrmCY2QgTcB9khQCrSwVIbV4tj37zrVABm1njUg=;
	b=MbOBRaqEgbfhiKhaUNH6X5BjfttBlplUaoN4ipWryCCFPMyOl1OBR2SPhA4hik5iQSMT
	 PTZkNcATUd1kIPsRrKr/g2qwUZBlBAHd739D2S3RRS9dODxkqK7e19F8zjmAMQadoU98c
	 /E6AejlL2Px7ZOOVTtzWCjuMHCFUVWn6xmKOnjvAZZ6uw2ZxrwNPoKHPpF/SWipVVqM9h
	 VSdorh0Fqu+XhDtYSDkfCv3XO5roZfNkMpMuskM9LzaistNEM1Vp0AEkYjD8dxo7HmtvY
	 wrr4yBEksaXQsE359J5KuJB5dbV1b+Gi52cOtH0FDK3cb2cTfabWhJzD0NZ5pNlWiHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796712885;
	bh=Hq7TcrmCY2QgTcB9khQCrSwVIbV4tj37zrVABm1njUg=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZLUSvTzl4VUdNi7V7cMcdJqwdLC1+qJqauVLFXTZFnjC0gnzu1HITBtVTbb8O3wky
	 9hvnBiCT5R5hjQ/ePM3z/8i0Z9dwy9YKCvIhZim55NfNLrRk5L5D5kTBeS5nO5RHDv
	 f1Em7tC7jPK+gngxVHQAFU75uHUgfG83v9OUxqebx3qsPGpsl15uUGR5Cua4VhKx9v
	 lPXFID69J9RBXVSJOLCi64I0LAxdPoDVmJIvQRmFoppzNDZnUM7tuhyS+aOEHgyHdM
	 av4QiJLRDcBFVt2dHKHJg1Yeeux7UInahyb8DdSbOiCe9RTDJ25gbLW9Ub37wk1s1q
	 Ek0M8ouvfVMwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD45960A81;
	Tue,  8 Dec 2026 06:54:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D727325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 06:54:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F56680E25
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 06:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rDMo5tY9GY80 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 06:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42775809EE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=sashaneftin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=U9uXw6Rs
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42775809EE
 for <intel-wired-lan@osuosl.org>; Tue,  8 Dec 2026 06:54:42 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so3030875e9.0
 for <intel-wired-lan@osuosl.org>; Mon, 07 Dec 2026 22:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796712881; x=1797317681; darn=osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Hq7TcrmCY2QgTcB9khQCrSwVIbV4tj37zrVABm1njUg=;
 b=U9uXw6RsPJXG7+Mg/NrnvK8zvORdD3R91Mm1GUfRvJuKpm4XRih1TCbrDyyR6EqK40
 U/1T68BHDyKHP5Ie4WRi0w7/UX01aPadzckaaMTtLB6IVoxEcf11FEE1mwb7xQdkQrEK
 xjgOzZKn3wF6XAVz35YgN4G8MhD6zMAVPw/vwUgNJZMXz5XRyJiFfoYiA6Q17PZzDwZz
 vRhj1ia+uq6/ap4y8Lqju4bM/eJU05polKJyixRYHUHC0PvFsY3SIqaAfDdunkm9gWzA
 FhLW0wgxPKReOUgjOnbcOKQFGdzBV5mkQr4wark2DxCFZYVQlB1C5V7fni/U6gk4uhJD
 d8hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796712881; x=1797317681;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Hq7TcrmCY2QgTcB9khQCrSwVIbV4tj37zrVABm1njUg=;
 b=Q0nmM/757nYSs1Q6navp98vlTL7zAOkGtPZNoS++XxgYjdEVIuupGryDRSWKzkXg6W
 TQCzpt+QNYGf8udO/3euG7kjxBlN/E9Z27kIC2y3hRUYtI8pFda29ph7wplkMCD3nnlQ
 iaX76omMuEv1rD5imQDUcE0oP5wA1hWBStvQnVqlpy+sIdx6fnAhjcU7mWw8UqwHkGJZ
 +YXFJBHB3C0uxUikDc3DXS/xN2GvmBKyD2/vduAFJX55Y6jsY3UHBxRVRY6T3gyRUsW3
 RoEawupe4YeQucig4Mxky+HN3+HkUbv097L3NTN0K3tIGDsdSoxzUXQiun//61z1AJJC
 7vdg==
X-Gm-Message-State: APuU4Z8dqwWeuNHDB+N5WeyA7D864+OJOKPOlTLmkmEwJ2BZI8UMl1N4
 aRCxQTxuaVqJcQhMusyhJ/Iq+HhoTqYChQNhcVSs+EvasQrafhT0IjXL/JxhUKTW
X-Gm-Gg: AZFdTZfWMHcrXPetXFY/AHKbPUoWmYJ4KTth8ft6TzFutbM58y9IyauMyLoZrxMkSf2
 kyJyceCoad+krbSFNWtgyx6pWwu/y1proEooMmcTFk28NtvuiBXEGpomANfP33Gle+50W8GjfI9
 a9sBJ5WmZ3PhA4bZ0MrceypsYa1dTr//IDr7B7z0Sz5GObbo8mn3kAyB1DiZbyvTdtyPRrL2xQV
 Y1kygQQiJGESbvz1wLhRl41pHYdOMiAEs1O6rOXnH3eUiwmISprjYEDc20ZeXa2ihoQ1EAlEiUJ
 LzXEQBxC16aq2wXFqo/YBg7+CvKhZduefp/YFpmkAb72MGQc8ZTYALqOYVo998iXkgnTE8JAn9c
 IRfWuJc6Yd/8guLltJ8vpg0Sf2xlbFlin1lgVMXQqFnCiTpAPMP82LkkviwlzQodPVwEgxoBT12
 cqxG6Zbm6LlUWphr+3nGxXPSuuHr5P/aHnFGaeEObk3Pg3ismXJ3YO7+s1y0YA+1905SlAV8oPd
 PKXkwNhrGlr0rsZ3pU4tTdS7x6Poy+TpMBuLoRq9Vye31ZLWHbZ38yxvCMQ/eaUbb52CzX2lTkC
 Tt9U0GAKTaejgcOcgtZS4FUVHunck19Fxc2lSddjB2/j/rFXv6W6hG+cH6x6QlTHHV05dBxB/Q4
 yjSVbCRSnOCa+DkM5q10getqKyyt0zUsK6E6X3eSx
X-Received: by 2002:a05:600c:8b23:b0:4a2:59:f568 with SMTP id
 5b1f17b1804b1-4bbeb899f1cmr245562545e9.14.1796712880537; 
 Mon, 07 Dec 2026 22:54:40 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bec7cesm48337795e9.10.2026.12.07.22.54.39
 for <intel-wired-lan@osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 22:54:40 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: intel-wired-lan@osuosl.org
Subject: [PATCH iwl-next v2] igc: add support for standard ethtool RMON
 statistics
Date: Tue,  8 Dec 2026 08:54:37 +0200
Message-ID: <20261208065437.434972-1-sashaneftin@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the .get_rmon_stats callbacks so the adapter statistics are also
reported through the standard ethtool statistics groups.

The RMON group reports undersize, oversize, fragment and jabber counters,
plus Rx and Tx frame size histograms built from the packet size counters
(PRC64...PRC1522 and PTC64...PTC1522).

The groups can be retrieved with:

  ethtool --statistics <ifname> --groups rmon

Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
---
v2: Remove SYMERR since register not wired in HW

 drivers/net/ethernet/intel/igc/igc_ethtool.c | 67 ++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_ethtool.c b/drivers/net/ethernet/intel/igc/igc_ethtool.c
index dead327baa17..84efc061d406 100644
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
+	{ 1024, 1522 },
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

