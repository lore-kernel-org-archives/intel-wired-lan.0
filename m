Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9885F606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 14:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Kq589QEs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VutuQpoF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7398C8204D;
	Sat, 19 Dec 2026 14:34:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ctCXrR-TyWMo; Sat, 19 Dec 2026 14:34:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D650D82079
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797690868;
	b=DxE1yWtjR8WjtP2SXzWx0miijMIFtmY5RmFUpIdzknKB0yXSXDxn+A2xou62b/eEKVdY
	 LWgCiR8UD6Rpu44Rxu0NVXiPV63ttIU+NBLRJhUDsRWzbi9agGopRbBuRxUxSU4XblXOB
	 aLeKH5ShqOaMn8zMBUbkd9bO5gTnjYYjYwSW+O1F4OOkM6e8cjrwPejUgo0XQTb/EpEQg
	 ckPS1Glyx8kK57gN/5LdqXTUayqdh1gmMOjpAf03XAuCiE4gfpwxiyLbvLOWAHE3Cpc40
	 DiCJx8g9/XX4OiRWiur1+2B7ayNv7eRO+ygOLa0eXO+T+H87JmoSktbtQikvAn6oJcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797690868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=b+uTVnTk6579uEGO/IpTWpDhwE0zKD+v3tT0aSUqkOM=;
	b=ALPFZyv+rzZ/sNbm4JHyRiKVYdKSbhnsLWRdbit1wKqZWdYphy6zUXOjMDiUdV/oBZAO
	 cEu0pqBOIT44baYkwjnsDP/A5POMxvj4ozJXiwcfpopYUlYc562wnDU+nf91YjmyitqJL
	 lB++Qqxum4HekWflQ0uIrNIYNndsx/KK5fcADhU0IFkKfbzakPx2g1aoG79rtfsAaCUgd
	 OY2jPxa/eM3bSDFODtQRRNwAthHYqyXOmFz5wYpbgn0SUdD5/R7eqA9LreE3G82iWbvxp
	 hafOYeyDjdF+0iTaKQFUFHBavNG8tx184ymc7PZQfijiHS1C9DpcljNJj6aNZ87dQ2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797690868;
	bh=b+uTVnTk6579uEGO/IpTWpDhwE0zKD+v3tT0aSUqkOM=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Kq589QEstzp3rEYPAsKvEKTGKs0qdORckkq2VVnmi+tJMs+tGOy7p+KR0/0MXCJpD
	 fxNg6O0WIoaXFEvTMiOkY/PxgkDuBmTlDINktPo0v1eK2CoSly8lhk+PgVOEMYRR6w
	 SpDdt48ffFs8k5LxbOcUNH7r1coW7FF1KonRIrojLnQ7KeQJ9E/E3XE3yrd0aV7ncY
	 42P499J17XnuVMZMg2qXSAcfPaszl7GQLXzaASG6vcAbBeANuumWJcSlGk+jx8QEak
	 RNmHtOx4DPMYT6qALkWECXHnhlDq8jiuNUaALtYVXT2tdmZEwlLfenScX+Achv3AWC
	 WOgPcpZkk+lbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D650D82079;
	Sat, 19 Dec 2026 14:34:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DEC0E6C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 14:34:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DC61960664
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 14:34:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 21umCrYM8Ti7 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 14:34:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1C9C6065A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=sashaneftin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VutuQpoF
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E1C9C6065A
 for <intel-wired-lan@osuosl.org>; Sat, 19 Dec 2026 14:34:26 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so2036190f8f.0
 for <intel-wired-lan@osuosl.org>; Sat, 19 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797690864; x=1798295664; darn=osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=b+uTVnTk6579uEGO/IpTWpDhwE0zKD+v3tT0aSUqkOM=;
 b=VutuQpoFsMoxUcpD90UZj5juOELNiM8rqFllinfy4CgFEbk/DXuDDkJsUsrDX8NPEJ
 98ixcDLVD4jevtUTtqTWO2zwPPrO1HR4dKOq6dK4P1wlyKGh8hg5WmsD0qqN8FVHFk63
 if6rC/6KYlTvOvbuJY02o5gwspG4C0i+ADF0ZV4WI/1Dj/F+sEWjAfVyTaPzTaMq50Js
 4rN+ozYg3CNRAPlHxLRytzUwQQi2rQx86mTO3Raq2xS+rkoz08eYt85RIhveTfy7Pyzg
 Ew7vZWJ/bOAqoWLsR2ca2I+4lJIxLy/CPUaxb1o2DKbqMlfdrf0b5yrtdYCq/vr4X61L
 jbQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797690864; x=1798295664;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=b+uTVnTk6579uEGO/IpTWpDhwE0zKD+v3tT0aSUqkOM=;
 b=oHvnMtoFySvhtJkYiyge5dG4sad/3ddFr7qldRZSHVczjJgIcqyKSJlIZlshhkdC/0
 2vr+sl25kygIw7GQw3bbHS+HiPYTHj/Izk0v5lt2bKkQVXoIg8ed8uvWfdUhU/wtZ0RB
 /459NLdonW7SMjzdZrW92GdYeOoXsXAuiXPiQNNU4/cP+uTMKiD9Jnvqly/QsrX1YJ+e
 FVgXyLSMW/1H1j7+yHyW25jeK2nJMoV2M/SdQukS+Ox5YYJBQQQWa0E2B/+cL1nkl+ne
 VPkajFz52Ji9U6+3KoVJMM9HlU4jK+ZeYTE9e9/7kVGf9IvwkGKcOVJkq0BVulLdeZ1q
 C+zg==
X-Gm-Message-State: AB4q+uE1tMozC39TMAT1SHkZ+w7sDq6hOuwg8/9rhS0VocRI/h0OBl4c
 h2wTXVC7gghkZISCvskmwd0m/oXgjNGlcbU+/L89/Hsb1bNcx8OtPk1xJhuY6+WL
X-Gm-Gg: AZFdTZejlE1VkXLuVE0Kd3/2wkdGiKezOiF1aR6l/kL5dSQM7HqNmOJogOcofrfLfQp
 ySXMg8OOUluFfrs343aipQqy2gC2dS7UcYlidR4D/CObakgxL0zd0fKM/keBU61WJJT1NnvODuY
 tJzKwkWwQOJcDUHNnhbNXx5fM+3GSbmgnjGyEmGPhnm/6XJIQX55Lz8ZrGD6GdU52Zc8aSuO8qW
 wkCZrD8RXxoEHMYW2TKxxGHFJlL3cJ7ba+hPaqMarFUQWjsELA8bFtEd5rmDrPTJ0TsVB70qFRa
 x9PR9X5qfLRhVwefTF26vWUl0V9NMBqfClLDHCTBQvbCR8zdd84hi1kfEYctTgkCzApc5VFevJR
 PVj2oI1UvwDYyEXZoGKtHk/Ae3pnux8duHKE5gzyG2OImT+lz9El/89NfQIu3dqh9CxF/Ccjt2T
 oOJmQEEevAAnb2wKrOqPpUxNnEf3hYSkGgk/aUwzGHGEoZhODW56bXs3npq6kF9Ni1uS5DnPqYK
 Av7+U3BG/EB72ePYi5ra/YdsCKFs5MzGWRfKPmlKcmsiZtDulHZ+HMUWeQBFx+TTdy/+HvTXHhv
 DRiELLoDiWIwdcNW9Uy5dahbrpGyzKu5pteHY8EeL6X6dCyQGNl9FjuYxyEdLtTsgijEE06lfrL
 c5TMJqFc+766e7ixqdvZN5XkYTVHz0tt9rLEep79o
X-Received: by 2002:a05:6000:18a6:b0:4eb:a977:cb96 with SMTP id
 ffacd0b85a97d-4eef349f615mr3107799f8f.7.1797690863980; 
 Sat, 19 Dec 2026 06:34:23 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f461f8sm4701089f8f.13.2026.12.19.06.34.22
 for <intel-wired-lan@osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:34:23 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: intel-wired-lan@osuosl.org
Subject: [PATCH iwl-next v2] igb: add support for standard ethtool PHY
 statistics
Date: Sat, 19 Dec 2026 16:34:21 +0200
Message-ID: <20261219143421.58242-1-sashaneftin@gmail.com>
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

The Symbol Error Count (SYMERRS) register is already cleared in
igb_clear_hw_cntrs_base() and accumulated in igb_update_stats(), but the
value is only visible through the register dump.

Implement the .get_eth_phy_stats callback and report the counter as
SymbolErrorDuringCarrier in the standard ethtool PHY statistics group,
instead of adding a driver-private counter to ethtool -S.

Only the aggregate MAC statistics source is reported.

The counter can be retrieved with:

  ethtool --statistics <ifname> --groups eth-phy

Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
---
v2: Report symbol errors through get_eth_phy_stats() instead of a
    driver-private "rx_symbol_errors" ethtool -S counter. Report the
    counter only for the internal copper PHY (not SerDes/SGMII), per
    i210 datasheet section 8.18.3.

 drivers/net/ethernet/intel/igb/igb_ethtool.c | 35 ++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index ea7fe174adde..ae1ca2e927f0 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -3486,6 +3486,40 @@ static int igb_set_priv_flags(struct net_device *netdev, u32 priv_flags)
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
@@ -3531,6 +3565,7 @@ static const struct ethtool_ops igb_ethtool_ops = {
 	.set_priv_flags		= igb_set_priv_flags,
 	.get_link_ksettings	= igb_get_link_ksettings,
 	.set_link_ksettings	= igb_set_link_ksettings,
+	.get_eth_phy_stats	= igb_get_eth_phy_stats,
 };
 
 void igb_set_ethtool_ops(struct net_device *netdev)
-- 
2.53.0

