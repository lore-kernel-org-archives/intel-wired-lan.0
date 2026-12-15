Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C197E606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 18:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WvHnMysR;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qbLroiUu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A621181F1B;
	Tue, 15 Dec 2026 18:31:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nYKH7BboIY8L; Tue, 15 Dec 2026 18:31:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0EE6181F6B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797359478;
	b=U3E1o2o7Gh4Iwy2RPU57i5UtFGAh/+Y1mltLcqp9z3RgKcbvVHIxBryYKeBjGXhq8I8q
	 7CtwlJlGu4G1u6p7ISPR7QFvAYpUhC7nyzz7QdriWDnXZokmVziHEZUZUrQFT6priCsge
	 2FEjFHl0UDg4LefS32NwW8+x2PeGMZE87yc7U+2XIJ/YXlQjTJxH5b98MG0TciJYj1vrZ
	 JtF4iwN1Ama8iEftit6f3phEzemVfdanPSYp4bZ1/dYnWNehSNnXQi/wiT+NdBkkJmnCD
	 RweF6Nkq+V/TN3wexjt8B8PR1mPE81J+BZfgT6QKcOKotDZDAKE9cSK720yENjHXQPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359478;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	b=kzS+cmVJ3ksWjQg8lNyb4grfvqrTlzV/8TjpvwvXs9/0qmnNpLUbnqLC4cNN5KrWwthf
	 6GKh0/aNjVMgX//VQZSkqKGyFEpRh9UYLuui9m26LELvyTikJBSkgjcr3ZSxddbl/RGIc
	 f3jjZ2dS8GLUC/7gZjaNMXEIEK8FjjHipPGqlOHSebiMjI7JCIAz+v5tpYCEZfvFW/Pqy
	 CFPz0xyf78VGlarWMhfPaLS183lqxceDBZSw590xVkXefklmxhGTMgyVP6qItgWRVyjmE
	 rl0zhYqV+BAPPB2UkugU6RfNSngSoj0mimPpkwd+XZvapNEu+/kV6ld0QCo05eNAYkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797359478;
	bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WvHnMysRo5J1KxXC+xmM9NWKAMFw69YToWBjakJbMk8HVuLqI9A7ItABGdbuWum6I
	 t6Ya5fsHEKIekpwyUxjLvd6oqy+ktyTUfUa+rsWnFj4ujjYlJNHtgU8xXdEMDEssz2
	 J4pAqEe/T+4FHRxPTU3wmYCv7Foioo9+lf0OgjHZwc9fZG1iGVv6nHCxXkzIiNn5zu
	 Hrge8OqDk3Gba1ClxQUb/vXxa2cmFLSu27BRTIRKY3Kt+JBry8BxTneJtar8lHeY50
	 WqPoF8eGYbBm4sdp7I6PCvwQctv+UTOPTowZc3QCarpUKGbNbpWQwykKhyDvBviT2+
	 cUkNI/niali1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0EE6181F6B;
	Tue, 15 Dec 2026 18:31:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 605BCF3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 463F840E16
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TUEujStC7G84 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 18:31:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7054540E0D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=qbLroiUu
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7054540E0D
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9B916C08CBF;
 Tue, 15 Dec 2026 18:31:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D22F960498;
 Tue, 15 Dec 2026 18:31:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9CAE6103C116C; Tue, 15 Dec 2026 19:31:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797359467; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=QKO4dRiXp7WDY93yThc4z+SunoRLeFOPQNbksyv/ptk=;
 b=qbLroiUuz6PJRibi2Q51Tg1KeOppwKl0fvcFrZLlnBsWC+ZqXM7g333lbR9xiI+9y9BcXx
 cxXOsGx3mnN09eSyMYhI7Pvvtyk0ctG673kRCptbSP9DQ0jWc6mlArRsOsMqpDDQL7icvd
 rPiLhy96keBLc3I2EWe3/tFz37tJa/awg5egkOBByHExW/9mufdHCg3spmjd7tpAT4059G
 Zjq5+7WIUIuNSjM9H27f0PCNkSOQLky9OWDAr2tnGIhNVcINQVwdj4kpltQaXrBFQ1/wdZ
 Vn4kSPiJL1KMjeGRUMfVarEN8nCWdB8WwiSRc71ReLIEIYT81FeM+C5m5BHMlg==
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
Subject: [PATCH iwl-next v3 3/3] igb: report the requested pause settings when
 pause autoneg is on
Date: Tue, 15 Dec 2026 19:30:39 +0100
Message-ID: <20261215183039.529753-4-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
References: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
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

