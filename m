Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9E8606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 10:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Jft7eBMm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rf9Gqt6e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0CAD40642;
	Fri, 25 Dec 2026 10:50:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id txTKr_KLg8Sx; Fri, 25 Dec 2026 10:50:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 20AAE4064A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798195831;
	b=E/ecJ+o8YbRGNRjFJZqQOHNhIIxEWWuJjoLH1wd9Fg2EMN7rlWWLyH1sHwDXmeG5JvG9
	 AtLjTd+dSUs29sGftqbEdcyjNFx7D81xVUTk2NQ4gllGYcinsCYubfjLh4e0IHsc6yjKR
	 k7yaAx5VIqCd4ikzJTRLlIlVkgh6Q41Ljx3+fyfngKQUFqWa8rwLDr2CP8wIGM4QtVh+d
	 NfQcL5NdENEW9bzqnLr3KhfHv0w090uLadnYA/S7VcOu2Qyibd6x475lCpm7wtkb0GBER
	 8fwmk+BMbZdJloCSemAQRdzInc6eGNsvE4Gp4illxhC+7sHcQ4iBVKmwuz1hfdhmpCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798195831;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hyKLlV2lYxWvbACQSsGRYzGfu2adm1/vaPxXSOnCV7A=;
	b=dgYzUhuA9oEqbQ9iURTJ91anSxExxSBtfdjXNmCtTzUxm11Cqqe21MZIrLehulD+lcMm
	 UF9+MmuTRf0KEOhSUKUwYFK/sYeOGy7F3vVO7YnVq8oExiL4zZrRb700ybIFOZegjTxMh
	 a9/yUV2wvOjlZTQjYTx3h5DXj1z0b4cXaiRiv95RD0/fD2rFD++yI4QOk7CsKNU2b5WHF
	 ay5uj3QyLmc6smYi4UtYrKFBn64/0rsDqqFSant6Q3UuAp8y7r2JG5KLaemBOZEf74eAc
	 OmmqAb5twFieB8a7XypVs0ADU2XtaDnxo5yi+LZV14QtKZyr5ByjBbrpmWzByFBTujg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798195831;
	bh=hyKLlV2lYxWvbACQSsGRYzGfu2adm1/vaPxXSOnCV7A=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Jft7eBMm7r+Cpy6gEb2Z7FRAhEGNHDuCMxSaeQBXlZ7mJCy8wokzCPSjb+CXTruxu
	 sVKItyOoYv/FsGDA7G46nlPdpS3romSNPoiA7uqVlxQX2GEWU+KZ0XnBX85EYDFkRh
	 EFFICgjPgF5WwntslaePZBxfE5mqO+OERZWHaM9HhxD6ztFvNqwxZf+QVqdE9aZ89w
	 3Nc6b+lC8vEIxAnTuoDfLcNe5TIthSqzHUdt+N89NUozITMXOGA7O6cfchq0/Xomq3
	 MT/Zien2oFlXfTrPjflYSvpKQBuEPXC/LpfhKwcCSINy8DvxtQ8N+6G/Pd0ovou8F6
	 RTPDW15Ug53Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 20AAE4064A;
	Fri, 25 Dec 2026 10:50:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E44B6C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 10:50:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6B4E26064A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 10:50:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZpUvNmesH8xK for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 10:50:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6EFD760644
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=sashaneftin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Rf9Gqt6e
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6EFD760644
 for <intel-wired-lan@osuosl.org>; Fri, 25 Dec 2026 10:50:29 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so27191315e9.1
 for <intel-wired-lan@osuosl.org>; Fri, 25 Dec 2026 02:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798195827; x=1798800627; darn=osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hyKLlV2lYxWvbACQSsGRYzGfu2adm1/vaPxXSOnCV7A=;
 b=Rf9Gqt6e1IIkM3yzhpZl0GK3+qHA8YeBLqNPzYYy4ev57uIdLzuRYKZhjbfUE6HL4U
 +RyGJi0hRl6AL09CW6wSD2j/cUs6MzC4y86mW6rur2MfHTTH2+pxF9d0RMlWzyFq2/Sa
 Qs7iNLjV1V00WTHBu3lNn6VoFYBBu0/WWIALIyFUakBoYfYnXbuD5esOiUeNsW26W9vp
 5whYSNqfBKKhMgM5pgqDYFKZ4aGCU2DfNgteE6QUeItabnKwbOGnpl62XKSIvZrjHJQT
 STTp76UQTFgqJTKPepNRzbpisVX0HOyoEJTITmWIL6G0s/e2iEPAecQPxWGH3KVaHyeR
 JsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798195827; x=1798800627;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hyKLlV2lYxWvbACQSsGRYzGfu2adm1/vaPxXSOnCV7A=;
 b=SMpYV6dIdc9TWlf/LMmTJ8kp2yc6Mh1P73dodEtYAR7oC0/WPzi3Ojd/lZxFsLL3vA
 qsIHm42Xj7pgMSEbUkLSHZhWYLB4FDczGKA0ZjSK2leKxzmVKk+FUZKnNU4jpFlLqotm
 XkvYvl4giX6PtIjmuDmLEOY1VjSAb9R1q31ZWOwZPv6fzAqKi+gm3mCpnU+FvL2OaZrR
 uhMQGV0bLsd7nZ2yoQ42g2JfthDFBqO4uuhb0t9LB2Z8LkF9OvOEF0yIoRNTm63NIXiN
 lF88IXVOzJIimAfYIW3tI/vRHQ4kk06qrfAysiJLCQUcmQFdZSZa7m3934GgJkeD6ieH
 alfg==
X-Gm-Message-State: AB4q+uFpIi9n+BLG04XKpcQKZ6LUQNFbrJO4Z5Dff+wjfuqmdj+Q8sxL
 GKUzd8/c9CvPTy28otIQrVGi6rWjQXPWGD/qJfanNmHxbEMoCRJU9SZtBztn+g==
X-Gm-Gg: AZFdTZfY5acpX14UdrqOz2208I3oCgOgYpcJuKwbq7FhgLr2qfGIsUlkDKQByWDa2HE
 TA/eH1Wn1XOJLXytSstyWgJUSgLinTjkDFu3LsRHKjNp+3dL0qYa+W1Z1Zo4FDN2Po0+ECd2j0E
 D5JHcNtds/suI90Qsye0UaiFc4WMW7f4eG2eWtN6+/RL9qFoJh42IoqT3K4TJPo8dBpicbZw6fa
 XUXAO/mE9HgRuYSR7UtAUoL31lTCU694hRe4s1up5GClx0NDabjwQHK9rYV7VxEIu0FX5nTBNsT
 2qMHYDJbHj7T1WM9WoA502/g1PV+Jh4xLRW1DL1stdJMAHwW7WhUF0ojvdLICc//w6JPLloNyI6
 p69b0eumj/SighxTeZEPvJI13Ng11nn5ezAViHUtyfiKDiFYJpHOApfoXBUM35dJz4hWGJHBfCT
 EXkIwAP3h+GjkD7LhlPR2vOz/nnQSP8aFy8R8BEztzeRxW807F5694zb4ohnubnWK2yQ7TFcXrv
 nkhwm06VlBZeTL7+1F/iVNscr/8jzBARgfgzgMfsb3xQlk1iEMUpZbCz0jhl/U2H2KrBmubUfLm
 kFqoO1svxRtRv32U/AjCW0DHHlgGQmu7XFtWCGDmPRWhx3No7x9LDvHcJFOtW9mF4Tkpz7ZCNlL
 pEYqGEmF+Hx5d1Bi4ksKnXGygl1Fr8aFg7syTyLLx
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bdcf8c1d01mr195043315e9.16.1798195826831; 
 Fri, 25 Dec 2026 02:50:26 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm21407815f8f.7.2026.12.25.02.50.25
 for <intel-wired-lan@osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 02:50:26 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: intel-wired-lan@osuosl.org
Subject: [PATCH iwl-next v4] igb: add support for standard ethtool PHY
 statistics
Date: Fri, 25 Dec 2026 12:50:24 +0200
Message-ID: <20261225105024.81460-1-sashaneftin@gmail.com>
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
v4: Return from igb_watchdog_task() if the adapter is down or resetting
    after taking rtnl_lock, to avoid accessing freed rings.

 drivers/net/ethernet/intel/igb/igb_ethtool.c | 35 ++++++++++++++++++++
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 35 ++++++++++++++++++++
 drivers/net/ethernet/intel/igb/igb_main.c    |  7 ++++
 2 files changed, 42 insertions(+)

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
index 23968e642d21..7958606a4a86 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5719,9 +5719,16 @@ static void igb_watchdog_task(struct work_struct *work)
 	if (link) {
 		/* Perform a reset if the media type changed. */
 		if (hw->dev_spec._82575.media_changed) {
+			rtnl_lock();
+			if (test_bit(__IGB_DOWN, &adapter->state) ||
+			    test_bit(__IGB_RESETTING, &adapter->state)) {
+				rtnl_unlock();
+				return;
+			}
 			hw->dev_spec._82575.media_changed = false;
 			adapter->flags |= IGB_FLAG_MEDIA_RESET;
 			igb_reset(adapter);
+			rtnl_unlock();
 		}
 		/* Cancel scheduled suspend requests. */
 		pm_runtime_resume(netdev->dev.parent);
-- 
2.53.0

