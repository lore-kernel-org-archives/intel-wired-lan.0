Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A121606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2aYZx+Ll;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=choUFx3X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78228605EF;
	Tue,  8 Dec 2026 15:40:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y0ZLXhVMJVBl; Tue,  8 Dec 2026 15:40:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1B2360720
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744448;
	b=WUuEsH2WPbF62ODvJlQq9kiw4lEKyYfMpMCI8yODNAHTSzfVRjqH5VXoGaDR6ZSRUicD
	 WjPfHp3p3eIOT1707RhuYo7RVaCFHEnvWol2nfqTC0GpqG8L/zvBo2ETheoMNXcYVJMcj
	 9jao69hEpqoF06/WeBKDQGdBgpZIYuhpylY1402855Xc/S/xgDvAepshRCDtMdrB9OPjH
	 mZ4eYKKdN7/FCAut9vzH55gUblBIQ80ljGn02Zi+IWgak/2i7rFI56O2t/lHIh677ecqQ
	 MulMegrDHkGqa/hN55BNvWbSc0GBX4ngspoX1bRlmmnNpIKD5eymV7iuKALIIqQ2uTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	b=O38Do5I8lzAq+8yorSqPZPFL7twyqWYGjVrMGd7OedNN0XmJa+LgdZ8IHGTPQlxAbRW1
	 MIkvRsJYw9XkHPyxorchBPdV0URQhDtLqLTmdbjtdX9pIHEBAWyHrEQ+yCASGaGR/Bj7E
	 f2+HmsGZ1m5o/LEd40EZVTxdJ/lycUjHAleoZjEMqTnuh93OG6mABipH01YuyWfHrAQ7v
	 w9ZR48zdABT2zZTwJ8kkUP4rKOhaWw3BXWKF22WHFTjvxjcEjRFAhtlt4sNxMYh6/njQF
	 6WUGAedHqIdYFXBGg6G0PiM7cfgJp9fF8CHCUnmoNy0lwgWMGBmh+1SwTFSLwJjtfHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796744448;
	bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=2aYZx+LlD0TYGd7tZOQSzzi2K5Qv9YhUAWGjnw54pWz9dvsZENhoupXLjEvjwa3Qa
	 efeIWpSPMom1ajKcllsrPZr5ugmJm5TtqrEFrqTplramcl/kiLeezSauqx9qgOpUyY
	 7gufj0j4zOyXtvPeTdFEa0lNa3OLnLjNahWe5u86DLMjTWisH9cunNg0W0OsQOetCi
	 wVXhBMUMLhGcr47tgppSACupvHxamerbm+T21csKFSJW9jxXZSEfY0IlzlxHo522bI
	 7osumRYDkA1gZFqpWCc1pkZUdbl/qn1xYOwqLu3dHm6/P8PM7N4qaMWikkdzRTI2m9
	 pYYa93SYHQALw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1B2360720;
	Tue,  8 Dec 2026 15:40:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EAD281C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B632D405D7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c9E-2l40Ftlp for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:40:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0A1D3405CC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=choUFx3X
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A1D3405CC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8058CC08C98;
 Tue,  8 Dec 2026 15:40:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C404260259;
 Tue,  8 Dec 2026 15:40:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A017D11EA0CBE; Tue, 08 Dec 2026 16:40:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796744430; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=5+ab8Z8YJPuKTGhmW3ZOwlOD0Y0SSpUdGSKT+z49/n8=;
 b=choUFx3XoShE11B/cbgReOWz0knw4IeUf1k33W93IwCRE2rxMsX679SutKQilw9QV0Ypy2
 aZVA2Ume4DqdYpqs0z/+08RIovW9zYstFn9BAQNLM2gYM/CdHCMYAYWthZEXN8MmDbpgoz
 r4Kle+9Vl6dOCLJY+RMcqdYxaL65eevtvQe32ObSS1OoKEQzkmfR595bWjMARc3Q+mFKFK
 61cc17pWS9bbxHjw6a9uk2yPoFEiN1XXOKDGsYf902sIrMtEq/aelDY5SzDXIsZBxO1zhx
 hB7ZIFc84GwCDEU53tPbkOCA7ak2zkBFiNzug7A1r9KzDcNXHM1tj9sRIenPgQ==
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
Subject: [PATCH iwl-next 1/4] ixgbe: Take the user intent into account when
 pause autoneg is on
Date: Tue,  8 Dec 2026 16:40:14 +0100
Message-ID: <20261208154019.39592-2-maxime.chevallier@bootlin.com>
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

