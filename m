Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD71606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=b2GtUL4/;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=E9WU5txh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DD1340A93;
	Fri, 11 Dec 2026 08:31:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7IIQKu6Yez9L; Fri, 11 Dec 2026 08:31:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F78E40730
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977916;
	b=AVlTzEMn9AI+t29I+qcAlQMWYmbr3WfIFJNTCTwYeS0tKH843bXBCihNwAOyGzeCv3MO
	 xTLBCHyaoAOT+XidraTDYwvnChAJw07QamToerkeCYHt6BVoeKKnIam4rN7j7CYdxxbj5
	 IFIxZRkNJ7L5t5MdirnLcWON02ZTm4W+OnDyn/pPMfGcqgLGZL0Yz//rjyVbvYxAXSlqK
	 nCu6lukS1DXRI4ShTJWt7mf/+7RVuzkHkNMYExZZGUX47Yd2HX06wbbmhfmS/CwDolVT/
	 ruisW0Zg7BlQI9BLgMMtRycstRvY2Cw2G72rBjaI8yC8QvF3PwnjTAC3nHN6hFrggSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	b=ggbhJfzSQg8o/adFlQxC4vRU4f5nksJUaj/HnWwS91hmZQbFKJ1ljyjEn524+2ZgosvS
	 CxK/AM+uihHDhsNd+tjZA6+4TJpky4frLCKJfqxZFO+ihleGCOKLT/5OdUnYjEpb5DEZI
	 dvKKbScW0nGP9GVFW4ACZioZQigyxQ36ljbYfbEy5sERHEu+SHdrLsNEshrL+yqXccjKa
	 x5n220sT1xKXphiUkuTpc2c1kLapsVuyvGRNdbw6+PiRW1UwXFv2F4/b5v/V5F1pXG7F3
	 1lDyRjdscWk3uFHPk28QFOa4DN8b5W8EekGuqWAe9+yQX6EUxjN3jvB/sSaIMXd6zOQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977916;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b2GtUL4/2mlH+JT+hWtz2nBctGBS2fIvc6R25jzGbgBnP2tazEVwDnw0/oJh8pSEW
	 gc/bjr+BKpj1DhVKAOjOtBce3qjxCuekcnxa2Bl1JCfdy0MOGKg3/e6yWvtVjQ8aaR
	 Mkg4FKIpFox+6rb6ZcdEJbhjmOwhJxsirxexqxbrWGjB08fg6ZxwTEP5nGcj5mCBIt
	 XAahYvYWHH58qcv5JIxkVD6omQO3UsDiZVtWZJtUG4Vb4s6sT5KmxWLg+nipn9GsIK
	 ejFIgd16a2ySA4sw7+U5x1ddWzSmAJxeLSJY12pVUShdJ9Ly2xkaaatCamM4DveZzf
	 S7aFUB5x0RQ/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F78E40730;
	Fri, 11 Dec 2026 08:31:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 086F9D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 065AF80AF9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xnu1HhawpDm3 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:31:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1D73080A8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=E9WU5txh
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D73080A8C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0D8051A1A4C;
 Fri, 11 Dec 2026 08:31:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D786160223;
 Fri, 11 Dec 2026 08:31:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BEDED11ED12B6; Fri, 11 Dec 2026 09:31:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977909; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
 b=E9WU5txhuBOWl3VX4sbfA2xW9yMefjADMb/R190OzpExhaczEv6hICxFR1bN4ACPIlVsem
 Cr0rkuvrrnl/Y1vwyrmLW0OjQHUf2td7DQE0bSTJU90VYZyN/f8r+EHcpg9tYuBV+S5tN6
 BScjm2WCQ+gJslpeJMZMoCb7yjrQdLx77dFJK9u0b8kK0xdhQDEJk8EbpsOkhyh8ax6yQL
 Bz9qeQizpMTse0p3zpOMaS+/CSz2FAljwWkbBzu13B2NJpOw6Mz4jVq2k5IpwSnZhv7VWX
 +ds4ukAlJW39m4Jq/NqcOoL3v7DZvJgeeE5f04LgU9jGQ2rbYoFAlGy/eCh3ng==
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
Subject: [PATCH iwl-next v2 1/5] ixgbe: Take the user intent into account when
 pause autoneg is on
Date: Fri, 11 Dec 2026 09:31:37 +0100
Message-ID: <20261211083142.186032-2-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
References: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When pause autoneg is on, we still need to account for what the user
requested, instead of using the "rx on tx on" values by default.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..3f406918203b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -602,7 +602,7 @@ static int ixgbe_set_pauseparam(struct net_device *netdev,
 
 	fc.disable_fc_autoneg = (pause->autoneg != AUTONEG_ENABLE);
 
-	if ((pause->rx_pause && pause->tx_pause) || pause->autoneg)
+	if (pause->rx_pause && pause->tx_pause)
 		fc.requested_mode = ixgbe_fc_full;
 	else if (pause->rx_pause && !pause->tx_pause)
 		fc.requested_mode = ixgbe_fc_rx_pause;
-- 
2.56.1

