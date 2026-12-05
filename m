Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2C6606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 19:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7QYsfEw+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwdT7IVu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 356E080E99;
	Sat,  5 Dec 2026 19:16:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hp-BdL45klQp; Sat,  5 Dec 2026 19:15:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75EB080E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796498159;
	b=rwBYSiHjKsd7JV6sYN8Hjj0l+9pq93MWboWD6wA2rYECU4LGscGFxuMscN1J6Mq3VRMR
	 g76pzeHs25fucalLGYb/UXSRmlhKaC5uUxihsKXSYakvsLxTv2i2Cg1HBOqnhPhcrShtK
	 G39XQk5jidzc1m7YS1eiFgD5J4PV/A0CxfPS0AjXEHvIT0vw2DrDBe41d1tcIssJDLq93
	 KDW4ccJJqSrWNncnIZhIiAlV5YJaxaPYLBqviBSsYRjnukxbP4B/E9oJDfF/dC99oVkNJ
	 C3rqZ7svy18R9duFtYAKr13j0lR26zY8lCLmtQuFl+tTMzghZF8lE4r2tktGd6rTVPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796498159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ysMQAbURTcN+SiobChsW70K3NCPnXKkX8+6DT+1gIhs=;
	b=dK4v3MDAZvRDj7KLIZncmc52Cci+PyLiiaI+j4zaNkc2H1iuql6sly2vVFqnya7Z6ikQ
	 WV+YFgBgVX0N27MS3lutaXOeOV4S2eTRSQXkkoDWlThUhj5/wVPR/IPiPkzLv7apVG6iR
	 eK6qw3HsmRRY2k16vyH3ao8k8pKABZtwbn6ZEi1wTZ/iCued3kPXQvPOZEnnYRvJ9bRXj
	 5z8LWNcV9Mz0A7aFmbO31Z42V1LJ302ILznQPcuZkrqP+RiUpeg4BSe4RtRVeGeivJsRh
	 ZS+MKYMjRPanxgPC4AMXoHTeSzsUdoq/dwwPuv6tR0uKtVd/JrR8TcdqwMRxzLz7WoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796498159;
	bh=ysMQAbURTcN+SiobChsW70K3NCPnXKkX8+6DT+1gIhs=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=7QYsfEw+r24Fz3yB6HnwucJ5/IJyoAUtXQ2R1vbVzkgUInIZGVtMk64Xs+HzNIzl7
	 xGf4y2WQ8HSG7NbrnRCBo0x4eTcPlkBHuprytZK4wi/QbqKdvFEn4WjFBkzUqp4zfg
	 cjtHG1F0ULxqb1L2Y7Eetw6bA+wDbGjkkeX4aSdtl+ltwK40VAhWLgCcerwa6V2oPC
	 0QlSpjH2kKlcTvRLWwIoqXRJ6jeeaJpZDVnfHe4vHEOeWCMcFX9enZkp4zyKkoL/1U
	 A8if+OKISM5CEVXYzbomHoCqttSjaBpxj5qbYBFjJinwjz3am1KNBw9lQx9KxnBFFB
	 oXz67fsabj2Sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75EB080E9C;
	Sat,  5 Dec 2026 19:15:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DDDF2C7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:15:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2C41C405F1
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ge99AVjdIQBw for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 19:15:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C8E9405C3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=sashaneftin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XwdT7IVu
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1C8E9405C3
 for <intel-wired-lan@osuosl.org>; Sat,  5 Dec 2026 19:15:56 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso17497675e9.3
 for <intel-wired-lan@osuosl.org>; Sat, 05 Dec 2026 11:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796498155; x=1797102955; darn=osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ysMQAbURTcN+SiobChsW70K3NCPnXKkX8+6DT+1gIhs=;
 b=XwdT7IVuX4iemdQGe7W6guvxxeCWZkqWd1RRiJ/DGV5gwaRbEAOqgjc16jRRJnyFrj
 3JhcFG5LOWjuHc+bS0+ah3z1kdTPdrVL5iNSs7l9fnG+W42nusWV1reNA6djiQskvX8T
 BgJBHyHcBGEetCsCSXrT92r84OdZeQJilv+3vyXHJeFeV8pdKTx9z1Nh9pau/ocpvOD/
 3ovjBdpWERj4RDfM3RlSixpyG6EMuEeD5gwX7idjwAyaoU81u/guglzLhDYbPQeXAoGg
 ILzqS4XIsoO9bE9CcUQw0GvKhiCJXgUgzUriifnJitgN2PSGU8TqOF34v9fDO62F+O2V
 t3Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796498155; x=1797102955;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ysMQAbURTcN+SiobChsW70K3NCPnXKkX8+6DT+1gIhs=;
 b=TV0+YraBiWAVU72EKDGJ7mZveH/6bLHqZpUM8+zcl/Nfa8cprw06fNdaQmnG0bqQ4l
 Ad7zn+TirrtsJdNlJNBLCJeZeL7pvWRuQ7NJpddw//2glM00A26Jul5A04PJfInlcqd3
 igHqYn6O7RZ6CQ26ctb1E0kOx6ud5IWY6N9laGekA8J9NBUCLJOITs5RLfnj4rtb7Nl6
 XaBGIeAt0lt417K734SasNMkZLJxiBEi5pXzZhk0SG+5GumAs6Cgn1XU0JoagDFpALsQ
 ltvZJN3X1xG47KbuS5BlfbWvkz49DDw23nyfwzAyZlG5YmGLTvw6OE7lf75VkLsPjQ2z
 839Q==
X-Gm-Message-State: APuU4Z9rc1OKUWXhRxtOHb7PeNwtIdS3aqp7BpC6YO/YBRgnlGg4tFYq
 krHHUzzv+hAs0nqZDFYPuUMqGEM3M/BxAX+Az9WWDgg1T3Ec9Le+rmMhR69Y0TPr
X-Gm-Gg: AZFdTZe94aWpjgj5cC2R8KAKmNCJHqSZB4FQR+Uh898LSpEt/IClYWVnNhfvbF5k6XQ
 y85JHjK9nh3Q8QWQuVsH4P/OED5UdsMM9xw+CAazRYKW5KJoXfNuiCNdPRjvboWRE4w8DGBefeg
 UQPK/JnIV1BP9KEH03Cr3/QBB48QR6ZQUzJcAPk+Hlgi9Vnn4pOtvdh+8JyS5PSQM7odTw/Gtrw
 cknGN3Ff16Kq/QaKsa+OOg50qNTCMHdgZdqdBb2J8eB3gccadTm3nl6gOM98MaJ4IKARuxyQeyc
 ymxLDHL49Z30+gzr4FnhAZQQBQUtW0ce1I0UWJfkuOWeRpT6F/HeFBKB4rkgJ05nkKEbKCXDfFb
 4HVLLZhrjYVBFffShkt42hAiiFvJ6GaVWryoa0eSVIS7CmakARIvp4qvEknJcJ95r3zvLyj01TM
 13DczuWru3aptS2Ba80lz4Ub8UCcjkD6TYs2Q4Ucxk6epQgWr86/jh3prvgalwA3H65276mkltK
 5/BXMCmQq3NiMmUoI2rCGcfpn80z3IT1KZEIZUHdvqvCFIcB3ds2Vd59DQ3PQffa9WFJBputsu1
 B5vW1VNfUDKSv540mostGusOp9ChtACBgJVuwNVH4bJsM2BRQk+XnuaUxORhUXzDyYZxtQh6K13
 8qLGywMnNg3S0UnzB0t9rO4kYKWqRQBVbqY7aH3Q5
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id
 5b1f17b1804b1-4bbeb879de4mr118149505e9.5.1796498154343; 
 Sat, 05 Dec 2026 11:15:54 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172f3635csm12634647f8f.26.2026.12.05.11.15.51
 for <intel-wired-lan@osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 11:15:53 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: intel-wired-lan@osuosl.org
Subject: [PATCH iwl-next v1] igc: add support for standard ethtool PHY and
 RMON statistics
Date: Sat,  5 Dec 2026 21:15:49 +0200
Message-ID: <20261205191550.278371-1-sashaneftin@gmail.com>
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

Implement the .get_eth_phy_stats and .get_rmon_stats callbacks so the
adapter statistics are also reported through the standard ethtool
statistics groups.

The Symbol Error Count (SYMERRS) register is reported as
SymbolErrorDuringCarrier in the eth-phy group. The RMON group reports
undersize, oversize, fragment and jabber counters, plus Rx and Tx frame
size histograms built from the packet size counters (PRC64...PRC1522 and
PTC64...PTC1522).

The driver-private statistics strings, including "rx_symbol_errors", are
unchanged, and the standard groups read the same accumulated values.

The groups can be retrieved with:

  ethtool --statistics <ifname> --groups rmon
  ethtool --statistics <ifname> --groups eth-phy

Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_ethtool.c | 98 ++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_ethtool.c b/drivers/net/ethernet/intel/igc/igc_ethtool.c
index dead327baa17..159b14f79b02 100644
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
@@ -1921,6 +1931,92 @@ static void igc_ethtool_get_mm_stats(struct net_device *dev,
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
+/**
+ * igc_ethtool_get_eth_phy_stats - report IEEE 802.3 PHY statistics
+ * @netdev: network interface device structure
+ * @phy_stats: ethtool structure to fill with the PHY statistics
+ *
+ * Refresh the adapter statistics and report the Symbol Error Count
+ * register through the standard ethtool PHY statistics group, so it can be
+ * read with `ethtool -S <ifname> --groups eth-phy`.
+ *
+ * Only SymbolErrorDuringCarrier is reported. Other fields are left
+ * untouched, so they stay ETHTOOL_STAT_NOT_SET and are not exposed to
+ * user space.
+ */
+static void igc_ethtool_get_eth_phy_stats(struct net_device *netdev,
+					  struct ethtool_eth_phy_stats
+					  *phy_stats)
+{
+	struct igc_adapter *adapter = netdev_priv(netdev);
+
+	if (phy_stats->src != ETHTOOL_MAC_STATS_SRC_AGGREGATE)
+		return;
+
+	spin_lock(&adapter->stats64_lock);
+
+	igc_update_stats(adapter);
+	phy_stats->SymbolErrorDuringCarrier = adapter->stats.symerrs;
+
+	spin_unlock(&adapter->stats64_lock);
+}
+
 static int igc_ethtool_get_link_ksettings(struct net_device *netdev,
 					  struct ethtool_link_ksettings *cmd)
 {
@@ -2304,6 +2400,8 @@ static const struct ethtool_ops igc_ethtool_ops = {
 	.get_mm			= igc_ethtool_get_mm,
 	.get_mm_stats		= igc_ethtool_get_mm_stats,
 	.set_mm			= igc_ethtool_set_mm,
+	.get_eth_phy_stats	= igc_ethtool_get_eth_phy_stats,
+	.get_rmon_stats		= igc_ethtool_get_rmon_stats,
 };
 
 void igc_ethtool_set_ops(struct net_device *netdev)
-- 
2.53.0

