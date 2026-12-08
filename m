Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60886606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kuYBTf/N;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NXrNFbvW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D9F1606CF;
	Tue,  8 Dec 2026 15:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rb4AnXUkoPr3; Tue,  8 Dec 2026 15:20:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 48070606E8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796743206;
	b=LZm/SqgJxpwZa5Zm9Gkq0ZR0gaC3GV6wA8SO0bU4YQHHrdFD2BE8KkuRdQAc+ySjdOED
	 BhagW1uuMyppyKfwbxGDG8h5BjUZApTNV34+JPBjDNfFsO0fDkqkSnQ4mcQ48UqsUayt6
	 ViZOkQwWjO2COD//pGBE7JW1rC+V4V9sIyfw0WOkqwBxAW5joPsH2MSysI5FO+y0dsvKZ
	 aDK8HpnXId9vtAKy5UmQAp/GGm+egaAHPift1gdQJ1aSgH37UYOviepT3xeHtDQ/sTpdt
	 99k7c/KuMdLE4DDSDKBVGwybtI71KjjakGbiqBUG3eIh8p15yNc6444VPDN/cQ6vl6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743206;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hsFelmSNOa70kvjeckjZfRuN1m8YWVmdGM+a2ATzeb4=;
	b=eHC6a0REtj6rsXoNOUyxJS3V0wB4TI/ZmOh67Y68/OmD/G23huXowXOAOCsMYj8l+L6p
	 q4tmvwhGZSV0wGnjPBYHJsjOSjmpgJHtgqzybBdlw2ZuY87wlyHqO40JEXWqTJmoSRVXo
	 UkfnafoF5wsqwekf5C8eK73ImITK7MYQLXiknECyQepJ6cQdz2UdASEulVxePBpZq2NRG
	 mGplry4rKg61vvhuWnNjY5WDwuGhHigvDOvdOIMeZKEsiiFElSTayENRRlExlaTmUXsVf
	 ipzmGbhUl3PR6qWVBrUO3dXQDD4C3jT40z99jVFbhseX+vnvLG040fuioTsS/xWjtKg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796743206;
	bh=hsFelmSNOa70kvjeckjZfRuN1m8YWVmdGM+a2ATzeb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kuYBTf/Ni2k3NpteVzhyNh3EXokvFUitjfkfPxmWhbmek2RI/w6BGVZm/yFD6xscy
	 MeuYWizzvzcV4+b8j048u2uNO5fm4Wkl3X344jcMiT1s0CvqwgVwgHFA5heuaxmVQO
	 iuf9H3ElWw2Pgnr7MKQCI00skrDzqDep8aeXriwNu3yebAAX5VIrxLbfUTSfcL3c1N
	 qWBTEUneZs3I4mYCtIPWvjvecwoGV7gcT0cO/qJNZWGJ3zmb8dDUuiYvS7JpIjdRgB
	 0LyrjFJ3nqC2n9qkMhy9tE1Z558KxHYAFHkp730hTaahqnj+RhdWcjvrW6I6kKGWL6
	 c7EhcEc4mwyaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48070606E8;
	Tue,  8 Dec 2026 15:20:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 49D221C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:20:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 30869405CC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:20:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id orILsjDrJT_l for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BF300400A9
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=NXrNFbvW
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BF300400A9
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:20:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E94521A19CE;
 Tue,  8 Dec 2026 15:20:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B222860259;
 Tue,  8 Dec 2026 15:20:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 93FCB11EA0CBE; Tue, 08 Dec 2026 16:19:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796743199; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=hsFelmSNOa70kvjeckjZfRuN1m8YWVmdGM+a2ATzeb4=;
 b=NXrNFbvWZ21i6ECBYrLCfnyXkejwPrfBgC4Ucg/N6vDACXTOuf/PhAxkPis148UXAMyOmu
 if1viVfVf5dr47B1jCCFgdIRTp4YTjt0f1ik8VFoLfAGeuOIa0ALkTrY7raO2yUZeLRPJ0
 4klBdj3yB5S+RJXLkwkTiE9ZyatAAQBbxDRxoLY3zz2wt0lwakK3jBrGEpN2M3KY4XMh/0
 ErRJuyJJTlY1mCNYvkxEXiZ6IavTllhbt9eTKWYfffi2ghUSWYIIstrA5LPUK4GWs6Reji
 g+z2/t3mdVWtUHcWVZCJ9tcScY9Xh8X6tXmVFXlD6LkihIhIymlXQ1qJ+CtACw==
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
Subject: [PATCH iwl-next 2/2] igb: report the requested pause settings when
 pause autoneg is on
Date: Tue,  8 Dec 2026 16:19:44 +0100
Message-ID: <20261208151945.33686-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
References: <20261208151945.33686-1-maxime.chevallier@bootlin.com>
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
 - We advertise Pause + Asym
 - The peer advertises Asym
 - We resolve to "rx on tx off"

 - User changes pause settings to RX on TX off
 -> this is what the HW already uses, we skip the reconfiguration, where
    we should actually have reconfigured as we need to update our
    advertisement to "Pause" only.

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

