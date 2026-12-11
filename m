Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DAF606A327
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=h9PNE8J/;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mRmDb8Fr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 79A2E60651;
	Fri, 11 Dec 2026 08:19:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l7Vcd_fbS4HA; Fri, 11 Dec 2026 08:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA8BB6068C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977141;
	b=B1grpnIHnA4AtwffGg6X6s0cN1CV1XUo6mEmuHxoEtmku2I8XWbu7q4Q4BgJHp95N9FQ
	 u7v6Xu+kvkXSoY38crdC61QvOO9NW7N+PV0YDAX/aTpV0AGAZ5TB75cNyzzHmpg2RF6rn
	 kA0/yQU0Ux3qI8JFRalsGsNVzw6ohngGzAXaxOU4ZtKjJ8xJLdr0bwnwZQ1sSsgVRn7TL
	 TeLgW/mHgmmCD7dqF7Beiad6ESnTpQ1sRUQ3ZIpusLOIlte79ZInB37aYgailoun/DQJp
	 HLa+ONiBlM5BVNidkB/Hft7n1nc6lXWvKVHW72prnIQ7V9bNWAK6uv7YNkLY54bf0Xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	b=Xvd2YHkMlct6EVhuW23LCu7SAMria1osIesRbR3MkFmqkGh6GY/RNS4QPUOQSowFWKzP
	 LE1X/UpRdSMNqoC1s0kEuRbr+Yh0fTTmk2bOokpFqGarLTQaYc/0voqkNFBQOCrEv5/B6
	 CcXDFBX7g65mGtPQZVg6JZgqFiPDK7p1HtWy+ObD0u8SBSsFojJAOY92xfGRCgJUlbm7/
	 7VRyujkTnqJ7ZFum1EJ46KZpfRCF5SZuVQ97h0ZBez00CzaMrSLQHZ/GsPOWF0aS3qIVS
	 lkJCIs5kptTFvjVDS2BZP3yVfxddOP3g/g4V8KjVsbHkYcPDeknNwJIyQ2IQcDhqNAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977141;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h9PNE8J/ilFoKSgvdWli64HTLm1V5Ni3tfMRvUWwqNVMSl/ru3vNnj7Zp3IF10YYg
	 Mp3LkVs7CzVLjWSrJF3jmG61k/vsOHPRNDvzKKN8LPUH3zHXHMSfa5J/C8jKbsjGHA
	 p84iS9HTea6X+cxZk4HbuXhLylNNQFCM4zGB/oud3+8WuScPDVuYZH++xf8ZOYoMz+
	 a6KAJeqkOW0yOGVEOq65j0Ci0FYWrsdl1bWivdb1/XnMTI7MUuKq/5hWah621o+RTG
	 MY3lKfkvB0G6f0RTxrw2AzeiRak6pX1J2e6OYs4cxMquP2f0HxkMo16dKNHheTY9/J
	 YyiTEh8LGL5iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA8BB6068C;
	Fri, 11 Dec 2026 08:19:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E1CC778
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9040480D47
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NwfO_-a7vtUW for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E003F80CE9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=mRmDb8Fr
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E003F80CE9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1B20E4E41953;
 Fri, 11 Dec 2026 08:18:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DC18F60223;
 Fri, 11 Dec 2026 08:18:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5FFF811ED134A; Fri, 11 Dec 2026 09:18:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977135; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
 b=mRmDb8FraeRYikJmVBD5LbB04Ski09d4XOzNe5GLqTOFJsh270EGYcI3yctnvIv7vxpBt8
 7mGMc6yodXDPyYayLYsh99EoB/6NbDutGhQoRe480bGhuai+3D2Y8mbvw5yVLcxTQncFa8
 PCGBXXZN5WV74a9ut3+v0bNiP8F/V5gpY/mXfQvkNMfCCH2fTkgRjJ5MGpdsynRaaHY9RH
 I23po9YTfmy753KjiFpH2+BRTx84ptC2FjhyK4AbDAugCfJSwznCEXzgCBX1swHIUM4X0K
 5bwoBOStP/aUptxdTujfW6llLJapbsROD9U8gTLz7dEMkIEuDnS26/jSdGYN9Q==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 matttbe@kernel.org, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next v2 2/2] igb: report the requested pause settings when
 pause autoneg is on
Date: Fri, 11 Dec 2026 09:18:43 +0100
Message-ID: <20261211081844.185011-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
References: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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

When pause autoneg is on, drivers are expected to report the user
intent, and not what the actual pause params are currently used by
the HW.

This is the behaviour phylink uses, and that the ethtool pause ops
expect, failing to report that cause the pause reconfiguration to be
skipped if the user asks for parameters that the driver is
currently using.

This may seem legit to report what the driver uses, but we have to keep
in mind that Pause autoneg doesn't always resolve to the user intent.

For example:

 - locally, user asks pause RX on TX on, autoneg on
 - We advertise Pause
 - The peer advertises Asym
 - We resolve to "rx on tx off"

 - User changes pause settings to RX on TX off
 -> this is what the HW already uses, we skip the reconfiguration, where
    we should actually have reconfigured as we need to update our
    advertisement to "Pause + Asym".

This was found while using a i350-T4 as the link-partner for the Pause
kselftest.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index 178807a89c36..61919292ac11 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -379,15 +379,21 @@ static void igb_get_pauseparam(struct net_device *netdev,
 {
 	struct igb_adapter *adapter = netdev_priv(netdev);
 	struct e1000_hw *hw = &adapter->hw;
+	enum e1000_fc_mode mode;
 
 	pause->autoneg =
 		(adapter->fc_autoneg ? AUTONEG_ENABLE : AUTONEG_DISABLE);
 
-	if (hw->fc.current_mode == e1000_fc_rx_pause)
+	if (adapter->fc_autoneg)
+		mode = hw->fc.requested_mode;
+	else
+		mode = hw->fc.current_mode;
+
+	if (mode == e1000_fc_rx_pause)
 		pause->rx_pause = 1;
-	else if (hw->fc.current_mode == e1000_fc_tx_pause)
+	else if (mode == e1000_fc_tx_pause)
 		pause->tx_pause = 1;
-	else if (hw->fc.current_mode == e1000_fc_full) {
+	else if (mode == e1000_fc_full) {
 		pause->rx_pause = 1;
 		pause->tx_pause = 1;
 	}
-- 
2.56.1

