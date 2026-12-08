Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C864C606A32D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HLPtuvDr;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LwUyoYBS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D5B0606CF;
	Tue,  8 Dec 2026 15:20:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eWD5fHlFWByq; Tue,  8 Dec 2026 15:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1096C606DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796743203;
	b=gL/KTpjz33TOdH/UkKl+ZcRH2EeSvfBylIENP6Xpxyr0Tnz4Bd5p/Cd0WPv3diVJTY4f
	 b3wEN9BywWdPOxck/AggmySXntZFdU5GXfDaGHcevhueKgwRytFnGW3wKCqayPvasBhkt
	 2mDi+TlIimpyKdzZYoi2p3gxyIu9CG+1o7+7vRIszryX9obHwA1NXOuLzV1OLUSzNCF9W
	 DjCUhKR+FtOIdHEHaxbXlOwPEA7EinihKXrhpavXLAlz87A1u9Oo4s5EwKNmpAjStbuAF
	 I7ua/fFJoRb+6xm2YKAVpaRPlIXrMlCb/fYKGJneGXV0RYutHGWmbnMdw9M5PWxNZFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=Di52jiReB61LbvC+ircvtTeDbEjpwUoaGxu1FtPzymNhf766c+PsufvTqerNFjM4BXJn
	 8eZt2V+FigM7Y7zlzP4VgJVCBh+Yg80MyhfM7J05rkoD7avAwRybehUEiqpxpUPOM/6g+
	 BVGsGrwGOhPw2NKLgDCdao1jdE3+7lmM3EhI4zyFFMmoHpUW4Ja47Bk9p6i+JDae0Qzqk
	 iJLfS+BeUKyDTuJM/xqGk78xsSM1kFwezCjz6+O0IXrasMsrQ5+u0aDS7A/wztlrMKEzB
	 jM5rWwwFZBTa9AHZZkCv0wH6vCmNQEotqcXPBfApp05XtUCBaU/Y9yvPfs5wtpEAVxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796743203;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HLPtuvDrQTW+Fh0dCGxV4zFU63Jiio2Jnp8vQEGmWtoBcHOBtB1DriERdQzdYjoJG
	 BtGPz1EiqkkrtSg+T3c97GvfBHd6qrMMXCcFJ6VHTscx3fUH2q/HrPzvFuh8IHEkH7
	 3ztf/IxAJMROk1paFc7S+bXgtM2/tUsBdvc9JUjlU3MgwW3FVbFuvtUvRi+ZaauuSO
	 1Rc3jHNhc+V30zJBg3iFjYaq4S1do79jbqapGpkzpWWE6XI6XjSTpTx/gpjHiONTJo
	 wCFyjb7W/Byfz2g2kW++nEB2549R2b0ILLm1GVTVrJcATZZALqPNst2AP3PVpsLXgg
	 MhTXb+qS4FOkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1096C606DB;
	Tue,  8 Dec 2026 15:20:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 683191C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:20:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F0CC80E03
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:20:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xwN6aeRugWD8 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:20:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B86180DFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=LwUyoYBS
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B86180DFF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:20:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7459E1A19CF;
 Tue,  8 Dec 2026 15:19:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3E3EE60259;
 Tue,  8 Dec 2026 15:19:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E71E711EA0861; Tue, 08 Dec 2026 16:19:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796743196; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
 b=LwUyoYBSaFpGNcOn3KfDUW7r0IegDR27vvUa1elmE2LNKaF0AwG6NXuR3o73ILmIricRg/
 JkevXtGpr7G3chu4ET8SMl6YQlPx5P32fZttqYSCmbFV859Xuer+5CnK2GMen8acTywldf
 +ak1/Jiy7b9c6mClkCHGt3L5XV2GV0UtS0aSkImRqVMVYBS7tu+MtyFFKpmTvd8cqovp3J
 A6sn6Ur1DHKtWH/TG+UpJd4CBUMUz+lG5NW13OGk+WBOzzbiCVrGR6PnweGyOvulkOIVzI
 k5RbZBKyhjfOK56MvBw4SWR7tVCHLZAj6P+Ob7WBrzlBH9KAvRZL0HwjlXiNOA==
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
Subject: [PATCH iwl-next 1/2] igb: report asymmetric pause as supported
Date: Tue,  8 Dec 2026 16:19:43 +0100
Message-ID: <20261208151945.33686-2-maxime.chevallier@bootlin.com>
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

