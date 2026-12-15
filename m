Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA36606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 18:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=f0sUesJQ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=noorZWfk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4EF1881F69;
	Tue, 15 Dec 2026 18:31:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWDtBTMg4mFW; Tue, 15 Dec 2026 18:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3069481F65
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797359472;
	b=U97XoYk/NBLrxi49xTMXSURPJL7PpK5WwHOnCgsTL7VFgNu5if6UOV10Pv7Ww1vPyXmn
	 rzf7X724qK98HIJ3GFql/ER/t1S/YGV6rR40zmbKVpHjnHyZC9StClagaYScjyq4A1R5c
	 7t+MQbPnsoTA2vbDU+nBhUlaozmpWjOIxI3QG0Bv8esShme+WbPo2GP4Q2fwYFVLZFuBp
	 l1/LifRMut73QGg1miocxn3Nv3ASX4zRPovL7buyWFfI9iz3U7RIn6Mn5uznftrig4Q8Z
	 d2Gkwt/gPeDpNzFdWk8ENHGqw3BjqI5+rFYk5ae707tfshPZsubW+aiLxksuVQ+89rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=ReXSKUtD1mnrimtN/Ir75wwmP5FqFKctQGmzvCvNob21b4aqxEZh/psbzuo0N78tveni
	 BQ/ZeCYrv/JcN4yxfkFdOR1P3OAIxJ6J1uSsq/8mDpgRkl0ktEvH19u2ZiIZUcMzQ3ssN
	 njHwBHC8i/Vaq2H8n3NTyljOhytXSXj4qydZbLBz+4G9Ghk8uwEVMYWMESEeeLgm5vNks
	 QHxA2B3hX3uRSQVuPRKEGfSkFbyrSquOF/ofZ+kRATuX5pX7plHjdnF/m2ZHcOU3jGXRT
	 J37v/yxPgY/6qwieP4P9kT5HRlN2YpwMP1b/+dQ0tDlIy6Q7xRFw4iszEGJc+1MOP4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797359472;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f0sUesJQ17hlXJGjv1ZVqiLsuBH/bIuulC/ABwD/6V/lg/vT0ydt53rJfJNM7CGoG
	 L1GQyvOuOvZou//f1tgGKX1iPvaGHC42JgP9bH1fQBsXhNqL5ILu4649EkbiqJHZ14
	 E5ujvoQbI75Rv5pg0BloOnwKspTQn8CfPug/WNivFb4PqrNGdjNhoB9ZzAuKaVdsif
	 fSX38R2VS1XO5LpppI+JRnsN6fQ2gzUaX+JxYN1ZT9yDNCq81/q+f6YJaziqjPHAFj
	 2YNITVCL8kxxV2v6FibqDEilYUGqQnFzLsS0wGzh1cAYZHGFnaz3qWLimd2AvJDc7E
	 ipTGVXmRVYdtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3069481F65;
	Tue, 15 Dec 2026 18:31:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 162954AB
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 13E1260D4B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id byjWMMQi9jaq for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 18:31:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4226460D70
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=noorZWfk
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4226460D70
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id D11994E41899;
 Tue, 15 Dec 2026 18:31:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9E82960498;
 Tue, 15 Dec 2026 18:31:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 36909103C1116; Tue, 15 Dec 2026 19:30:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797359461; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
 b=noorZWfkpVCLfYj/7XsHC3/pgNNpxgizE6W8UrqPJCY6t/voDBIeWtYMXZAdiM/AyvTWGI
 Rq0mKJsGmSVm0R1ERX0A9XfNBoc6tC9ENd1Ry9mhKUFTOB01cevE0LW3QAnld/KOzXiAXw
 vA0N+aPW9Apf93IuvvbzvsRzcdEhZAy3JQQT5pnbYyGmfgkScu9EiU8zPCNHBMZq1uAqOI
 FZdS7suCj/ZeAhzI+TRPkd6/9KwnrL/Vcp7Vw9+ZeUlSnhtFrrJy2TdtNgVftb5O7vtmWe
 VvonoRGzxMm6C9MhkO8L02xMYSia90SsNruuNFcFt8/GAG8atjp4deVQcTg3Aw==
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
Subject: [PATCH iwl-next v3 2/3] igb: report asymmetric pause as supported
Date: Tue, 15 Dec 2026 19:30:38 +0100
Message-ID: <20261215183039.529753-3-maxime.chevallier@bootlin.com>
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

igb currently advertises Asym pause, but doesn't set it as supported.
Let's add it, the HW supports both Sym and Asym pause.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index d959007bbc32..178807a89c36 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -156,7 +156,8 @@ static int igb_get_link_ksettings(struct net_device *netdev,
 			     SUPPORTED_1000baseT_Full|
 			     SUPPORTED_Autoneg |
 			     SUPPORTED_TP |
-			     SUPPORTED_Pause);
+			     SUPPORTED_Pause |
+			     SUPPORTED_Asym_Pause);
 		advertising = ADVERTISED_TP;
 
 		if (hw->mac.autoneg == 1) {
@@ -171,7 +172,8 @@ static int igb_get_link_ksettings(struct net_device *netdev,
 		supported = (SUPPORTED_FIBRE |
 			     SUPPORTED_1000baseKX_Full |
 			     SUPPORTED_Autoneg |
-			     SUPPORTED_Pause);
+			     SUPPORTED_Pause |
+			     SUPPORTED_Asym_Pause);
 		advertising = (ADVERTISED_FIBRE |
 			       ADVERTISED_1000baseKX_Full);
 		if (hw->mac.type == e1000_i354) {
-- 
2.56.1

