Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEB7606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 10:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bMnpnJUT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwZnAKf4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0DA660640;
	Fri, 25 Dec 2026 10:23:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7TdxMko0IMgA; Fri, 25 Dec 2026 10:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1A0376064D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194217;
	b=pNInz2RKrnEWOOmFwmSY4f2SX5E7J+jNT5jED1D27hcAxuv2af2oJTJk+lxpa45Gt/T1
	 qK+xvf2CVu5iFMx72dte1izqbS8XrSIsdvg2LlreTlZ7aNE9pQyhm09l7LBgL27Fz2+Br
	 dNKVEPqqzYw+Ha9px9KToeJ5kxL6gbNJlVDQnmkNYDkPq0s8T3LQEzA8J58MZi9sC5cWM
	 vsqnPzhgiz/UWpxiNAAk9RbjByrnMO5jPNvgykyNQuTGGpPuYvrD/MLx1FeI3AeKBhF3x
	 HEfesM2ToDhHUwFgMdocEc8b8f+MhLNBs7W/lgXQFqFZeYDqukPtPa6SfrIspjtxFJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4M4mas+fMiWySx7ZVnmiga17bTZkGsW/DWIf0SX5Tr4=;
	b=UN8rRYnI62vUHUQfUZqXkHQjrlq/bCKb4mxmaKxECSGpxg441tSBqHUD9B3YLNF6r7tn
	 DduixXPqos0i2BtfZlnWYt8y24zg9rMw7qs8IdYn6m5gJngjlrljvYZcYdbZF1VZtnpOd
	 uYmxY4RY9RO0Ys4qKB3C7WSgW9RU9Tip6vN8j4LOeg+YePiR2SeKNdUfTSE7YRusHiAbq
	 8oGrZRcnsr1pjWuQ0ZqhDHJSLMjdnacbh+j6dJN8FrDYMnsv8jvsia4B+ek9wNnZRZfUu
	 OjR6HVp0IQiRvt5+VOtrXdB0IAN7ZwY92ECjyKZ8fdAub6GBFnm/LjXyMWrhZzju+Cg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwZnAKf4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798194217;
	bh=4M4mas+fMiWySx7ZVnmiga17bTZkGsW/DWIf0SX5Tr4=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bMnpnJUT2qijfZGfUrFjXbuyaPWwwDCrCtLbLVOHR6bb8oO40wMMaeXrqugp22z5r
	 bGr0sOuhd2bxM18W0hzamh1R2mcJk1v3+gkdAPFwEeIqrGxxh8dbBrBKOHF28S5kwk
	 dOjzxqLitEPlN4dUg+xsQo6VKS6DqQF/M7zOKRv7b9ryIugr26ZyYL6SjRql0TdFQh
	 DzeF2JUS1lWNX3PupCH2DJqyeJT56PabqjYaxcpXteWjdzSY+rP6DNA3TbS8I5DAnh
	 8Nad1Bog+tDQGwvZMbg51qEASkc9wHwuQDFJdnBKdoPTtiXj9Pv3o76k6IAdZkK+ES
	 6qIHAjcTtGMDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1A0376064D;
	Fri, 25 Dec 2026 10:23:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C8B5E2A8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 10:23:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AE9FB60651
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 10:23:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pr_l-Ntp88Ar for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 10:23:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B5FF760640
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=sashaneftin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AwZnAKf4
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B5FF760640
 for <intel-wired-lan@osuosl.org>; Fri, 25 Dec 2026 10:23:34 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so1264176f8f.3
 for <intel-wired-lan@osuosl.org>; Fri, 25 Dec 2026 02:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798194212; x=1798799012; darn=osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4M4mas+fMiWySx7ZVnmiga17bTZkGsW/DWIf0SX5Tr4=;
 b=AwZnAKf42MUi4PPs/wFSnU8OWMYbIARtI8gpWCgWRJEyOFByeoz3SP9DTAOPYgJkLM
 aTF62wW1V6zeiu3dVhc7XI1xEhcDZr0HcHj9Xe758/hqnJfzYfE7fnFJTm1jjFv3eLX4
 nlPQaVVYwxRTJdAdYlt2Pvsp6t9+D3AQUIp/8ezQIEW5yef/5GPB2/LylS91BW+Nl9De
 k5kwiQGz+3xWytguRPeiJ694YBqAQap77wcGeywVtUBMRc8YU6SdKX1VEMnpA83ju3Tj
 qUbdjctFPaMp8+ujdnuNw03hvgPQil4UOP+zm62yUV/9d8CWJ7eJwxoJ9Wwritj1KdkV
 z9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798194212; x=1798799012;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4M4mas+fMiWySx7ZVnmiga17bTZkGsW/DWIf0SX5Tr4=;
 b=X6glikMgR+KCiYpnnF5Sn6vRGGRnGeLnXhtxywEzk3/EB1KfUXjyn0uHfAj3vnQtul
 V7VB1G8Zb5Ervq6+Hx1TJC8KYvflJy7nT8Fu75QebRHQciNjDiltyM1mgQrYz7ez7EY8
 kjukteogFnfSTu38zbgRCP4gJo3TPfHqcrxNdqUXvv32eO85JCwHiEOjdGV9yKe2JL16
 YrrViZLbl7IjCgdpFbtbNhtS4ODKRYU3BRDvQi10QqquiRPz/DioJ8pOz2pc6bgqTyPY
 7dg3l8xt7vYx7/5roZLuvzrKPtAiDNjM8AYXD0MxNqBebVl18s7lZ40oK9+wvi+776Ls
 bfWg==
X-Gm-Message-State: AB4q+uHNW0toslm7lOptGQF0Lpbk+Xh66W/jhFUjnuU2dAcD6+KyHFp6
 WK7+4bxkHEa3G3LEh0aFI6vsAn1cU6AKBBySktk4obWw2puuF5uPC6Uj9t9yHA==
X-Gm-Gg: AZFdTZdg4+ajNai2p/UJiWa3yZpEYVwAo3KwjnF8RZfKuKGUXLqFBKhLYGWt65YSVbR
 2pI0Y5qd9+2t1pQuNxQuFA93MPHLlCeMPN2r7zWNYDdWlTi2IH2QfIOzO6ThuUpoKmSO3ll02VV
 3eeNBbBVo3DiHX8Wa4D5uNPPzZ+v8RgWKqc4a33iqmlEAKxQqJrgo3Gt5kcHSxS5GKJi0oCD4/R
 7B4OHqKl0CqMZ2ikTDlJK/Voq3zMkWTK5jx2gdQ1MWQCmqzIzxMMtDYTvX8jcJ2s57VIPcnSZBw
 JPFe/imf2iGpNFLoZVQHaQ6TTZ5etbWsDakSLiAFf5WSjomJxwc2I1JIRIBj8a75dniqO/1OzGW
 ieJpynEA0NuLGYBTbYYot30It/9hHJxhXLshMchg2yDnULLOSZMk86SltX+A6H5Ub2A0tAzN1/Z
 eYlo42SLzbENofCPhYWIOU50EsIZj9V/p8XOjpcliTBD7lrzhZxMoOXk/y8QuM2Cs3UmVnQINyh
 EYUz1TRAYRnh/INJQTp2mx/+nxxhCBeedFWGEWdpnClE4e5z0NgbRTAC4S37t2XfXNEWJt9RVSJ
 j2H9TzqoNO2YD49fAhsEZ3eKgp/apY4KDtnzzpKY9uTQ7+BFze+0hEZcZyVaTPQ2YuLuXk/TNxt
 BO5ifEFYoQWDvTE05PGAPTzy85b2FapsiRhikTHzA9YF6boNwu1badPBEJTAMwA==
X-Received: by 2002:a05:6000:40de:b0:4ef:d98b:c09b with SMTP id
 ffacd0b85a97d-4f00e0e0ac6mr18306551f8f.40.1798194211819; 
 Fri, 25 Dec 2026 02:23:31 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm24288531f8f.33.2026.12.25.02.23.30
 for <intel-wired-lan@osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 02:23:31 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: intel-wired-lan@osuosl.org
Subject: [PATCH iwl-next v3] igb: add support for standard ethtool PHY
 statistics
Date: Fri, 25 Dec 2026 12:23:28 +0200
Message-ID: <20261225102328.73405-1-sashaneftin@gmail.com>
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

Implement the .get_eth_phy_stats ethtool callback to report the SYMERRS
counter as SymbolErrorDuringCarrier in the standard eth-phy statistics
group, instead of adding a driver-private counter to ethtool -S.

The counter is reported only for the internal copper PHY and only for
the aggregate MAC statistics source. It can be retrieved with:

  ethtool --statistics <ifname> --groups eth-phy

The callback relies on media_type and sgmii_active, which are
temporarily overwritten while igb_watchdog_task() resets the adapter
after a media swap. Take rtnl_lock around that reset so the callback
cannot observe the intermediate values.

Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
---
v2: Report symbol errors through get_eth_phy_stats() instead of a
    driver-private "rx_symbol_errors" ethtool -S counter. Report the
    counter only for the internal copper PHY (not SerDes/SGMII), per
    i210 datasheet section 8.18.3.
v3: Address a race reported by Sashiko: take rtnl_lock around the media
    swap reset in igb_watchdog_task(), so igb_get_eth_phy_stats() cannot
    observe the temporary media_type and sgmii_active values.

 drivers/net/ethernet/intel/igb/igb_ethtool.c | 35 ++++++++++++++++++++
 drivers/net/ethernet/intel/igb/igb_main.c    | 11 ++++--
 2 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index 91b13aca0e45..6836697d1c41 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -3488,6 +3488,40 @@ static int igb_set_priv_flags(struct net_device *netdev, u32 priv_flags)
 	return 0;
 }
 
+/**
+ * igb_get_eth_phy_stats - report standard PHY statistics
+ * @netdev: network interface device structure
+ * @phy_stats: ethtool structure to fill with the PHY statistics
+ *
+ * Refresh the adapter statistics and report the symbol error counter
+ * through the standard ethtool PHY statistics group, so it can be read
+ * with `ethtool --statistics <ifname> --groups eth-phy`.
+ *
+ * Fields that are not set here are left untouched, so they stay
+ * ETHTOOL_STAT_NOT_SET and are not exposed to user space.
+ */
+static void igb_get_eth_phy_stats(struct net_device *netdev,
+				  struct ethtool_eth_phy_stats *phy_stats)
+{
+	struct igb_adapter *adapter = netdev_priv(netdev);
+	struct e1000_hw *hw = &adapter->hw;
+
+	if (phy_stats->src != ETHTOOL_MAC_STATS_SRC_AGGREGATE)
+		return;
+
+	/* SYMERRS is only valid with the internal copper PHY. In
+	 * SerDes/SGMII/1000BASE-KX modes the statistics are in SCVPC.
+	 */
+	if (hw->phy.media_type != e1000_media_type_copper ||
+	    hw->dev_spec._82575.sgmii_active)
+		return;
+
+	spin_lock(&adapter->stats64_lock);
+	igb_update_stats(adapter);
+	phy_stats->SymbolErrorDuringCarrier = adapter->stats.symerrs;
+	spin_unlock(&adapter->stats64_lock);
+}
+
 static const struct ethtool_ops igb_ethtool_ops = {
 	.supported_coalesce_params = ETHTOOL_COALESCE_USECS,
 	.get_drvinfo		= igb_get_drvinfo,
@@ -3533,6 +3567,7 @@ static const struct ethtool_ops igb_ethtool_ops = {
 	.set_priv_flags		= igb_set_priv_flags,
 	.get_link_ksettings	= igb_get_link_ksettings,
 	.set_link_ksettings	= igb_set_link_ksettings,
+	.get_eth_phy_stats	= igb_get_eth_phy_stats,
 };
 
 void igb_set_ethtool_ops(struct net_device *netdev)
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 23968e642d21..bc5e3a5ddd7c 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5719,9 +5719,14 @@ static void igb_watchdog_task(struct work_struct *work)
 	if (link) {
 		/* Perform a reset if the media type changed. */
 		if (hw->dev_spec._82575.media_changed) {
-			hw->dev_spec._82575.media_changed = false;
-			adapter->flags |= IGB_FLAG_MEDIA_RESET;
-			igb_reset(adapter);
+			rtnl_lock();
+			if (!test_bit(__IGB_DOWN, &adapter->state) &&
+			    !test_bit(__IGB_RESETTING, &adapter->state)) {
+				hw->dev_spec._82575.media_changed = false;
+				adapter->flags |= IGB_FLAG_MEDIA_RESET;
+				igb_reset(adapter);
+			}
+			rtnl_unlock();
 		}
 		/* Cancel scheduled suspend requests. */
 		pm_runtime_resume(netdev->dev.parent);
-- 
2.53.0

