Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD26606A32F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=V2ZGT3jL;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p+CnXHfg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E435760A99;
	Tue,  8 Dec 2026 15:40:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e6m6ua73YTCR; Tue,  8 Dec 2026 15:40:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 40A1B608D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744442;
	b=oZKn31Yl2I3Ef01RP0qY2t7XSiF5CZcE1T2Y4+p9escEe8AaCsE62x0IvckNGcUtMwSn
	 /Lndr+zs+Zdz4LObO3S9t8zE6kmmn9K5eHXXRiQx5ZoCuRZrR4hTzZp6QCxUQVTv7Lbuo
	 9BSWNYNkKtmwqhwVfUpHEVuFbcNyqeSRFCBnaHEyeGAkbHlUwe/SLeV1xOkccFvT1C2kM
	 tbdv1r6z26qkI0jS4jY2GKLYJYKuvKiv1Bd1OiOydFgvGXJE6pNJEEa6eNhxh/oYcw1DY
	 6j4LeUEzYAQ0Ll3No5bGKWyPj5ldfTDyVevWo2NFVWBHB3yXnKit9isVipTLTn02dsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1jiWbEy9HgHZuNI2XQO58PMS4Cv4OVetGFeCQ7aHJOk=;
	b=sHPKo55wQSvWvmqIEx66pF/AJQdPs/HnKhPos4vCb04vh8JGkfwzTyViYLqTK43Dl3aD
	 HagiSi5uLqBl/YG9HFY0COeBsGg7e6oGtyfy7Fn3gx68ThbtITSxeqB+yI1lxmM4qkUUK
	 Kd2zrqqCKNVAp2FSco6SunsbNx8ao9+SoVRn4kZa1NRJVg4qoVZky/AXCbUjSSexdyhqs
	 yGFySygaLhK5paFT4xTtNe2jagzH+gt2UQWhd4dZQvLu0Fh3kJOxCu1BZJ9qnpb8UG8Om
	 RQCtJy1fKgWLCYs9PksucbXynWKdEKLqJ8GQKymyN+ghS17XZOoB9pwWLb7pdI8bSxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p+CnXHfg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796744442;
	bh=1jiWbEy9HgHZuNI2XQO58PMS4Cv4OVetGFeCQ7aHJOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V2ZGT3jL2+iHoAYu+ezf48SQeSGCLMeWNhktBeiwWaOzbav9MqGx/WzGtq+CmDVzE
	 E3rVID0TxebaIKSCLZG8lBgxhgqaiic+PELn/pQnebX7udlH0R5TeRbNIZO9aspDCB
	 1rwIlw2WLmqE1i7xheZJrXt6bDZMwG78PAWEv22GlVq6SWjO+bgjZUJTAqvHXL3c0K
	 y+pbxIR10lKBtQVDtHIgiipaL07gyqdyfYeKXDr8q+QLWmMEHwsc1utFdGwY/bNw0P
	 1QMxJtF2NVyT9O7jraOPXDCx6dasj1hP0KDk6eqrYyXJyWqLYyX/HOAEId67ociE7J
	 bL0ki5tw106Iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 40A1B608D7;
	Tue,  8 Dec 2026 15:40:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A73A325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E03F5605E7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s9QFCvUFbu8n for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:40:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11C3260698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=p+CnXHfg
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 11C3260698
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 20167C08C98;
 Tue,  8 Dec 2026 15:40:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 70C1C60259;
 Tue,  8 Dec 2026 15:40:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5FD3E11EA1618; Tue, 08 Dec 2026 16:40:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796744435; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=1jiWbEy9HgHZuNI2XQO58PMS4Cv4OVetGFeCQ7aHJOk=;
 b=p+CnXHfgyLGVqSnt+ryteRCCVvBkRM4Fp9+pVFkqF52eNyWWQKT6Pln21a9cHsFlWZVo6z
 nkIeHySAicqFDAOPKtm6xwy8teDQyPWt8/2J4EBiKnT7hKydwRV8H697GneqM/jIu+Hs3S
 Z/NZV3VND7RMTylePh6atjalYshNCGNEjJ8apH/Mt5Tz9WDqnEJa4ZRLyykMX8/KYhs+gT
 yj8IyRwq81RDidAQHaUhNKxjAJLZBF/6fJlvOEd0wZsu/Vw+lZVtmRmJ78czkMQR5y5KU6
 PyfzyIB/JkovZRg8E325g2snjEdr0+ta/vHVqA/prmQ2kyjvd0r3IE2adFde5g==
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
Subject: [PATCH iwl-next 4/4] ixgbe: report the requested pause settings when
 pause autoneg is on
Date: Tue,  8 Dec 2026 16:40:17 +0100
Message-ID: <20261208154019.39592-5-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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

This was found while using a 82599 (X520) as the link-partner for the Pause
kselftest. A similar issue was found on IGB, hence the similar commit
log.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index f052da4c948c..5e5261dbf59c 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -551,18 +551,22 @@ static void ixgbe_get_pauseparam(struct net_device *netdev,
 {
 	struct ixgbe_adapter *adapter = ixgbe_from_netdev(netdev);
 	struct ixgbe_hw *hw = &adapter->hw;
+	enum ixgbe_fc_mode mode;
 
 	if (ixgbe_device_supports_autoneg_fc(hw) &&
-	    !hw->fc.disable_fc_autoneg)
+	    !hw->fc.disable_fc_autoneg) {
 		pause->autoneg = 1;
-	else
+		mode = hw->fc.requested_mode;
+	} else {
 		pause->autoneg = 0;
+		mode = hw->fc.current_mode;
+	}
 
-	if (hw->fc.current_mode == ixgbe_fc_rx_pause) {
+	if (mode == ixgbe_fc_rx_pause) {
 		pause->rx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_tx_pause) {
+	} else if (mode == ixgbe_fc_tx_pause) {
 		pause->tx_pause = 1;
-	} else if (hw->fc.current_mode == ixgbe_fc_full) {
+	} else if (mode == ixgbe_fc_full) {
 		pause->rx_pause = 1;
 		pause->tx_pause = 1;
 	}
-- 
2.56.1

