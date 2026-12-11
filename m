Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25779606A325
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0JYQXGPs;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wYGbB15T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A2AB80F88;
	Fri, 11 Dec 2026 08:19:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rY0Oib1TrBpr; Fri, 11 Dec 2026 08:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB74580D47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977140;
	b=XvUU4CvMwek1JdmnrlbOFI/BFq/IXk7hnh/WEjOIe6x92grLOfLPFlI2OnSiUGbi5UQz
	 VZuqE9EdRwGjXcRBqp3l/YVzQkFZyFMM3DWipDOxo/Z9kk5dR/KEGM9u+y89oxFnn2KVz
	 ruZbZGzuSavbAnlXS4Z6uZ+rtNoGVRva1WkMd5UupKjE+K3OlOHoXMSXYoVwaxFDV2vGi
	 o2YiN48BRywGrrWhWfqIvlXBDSS9YhBKx4jLnR5vkzFbLiQ/GXHlmPOYjUiE7wmEQSIa1
	 sN6qtvh345JRrmh152w0ENmAUSnwCassVCbNwTMNV/ElbpSlzTwwijUqtbOkUSZAHjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977140;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	b=GIHCxp6Necx3dkO77MWo6brfL9wraqcSl0QJGUhrfoDA9Fx7Ik4idPbAELirZly+qL2+
	 qYnvUP30yluHhM7+o7z2MGo1aF7A4/ubbIY/8XetC1f4lRtLo2rZFTckU/YLTa5l9xBp+
	 djGaDmfts0WSwlqKMaIpfWn3gXOOnnELu6xpDcRxfW+FNylNuc5Uj2qcMWMzRbAqexW97
	 CLgTHnQF12lcKqiSBOQqQF41TPJk46AHaqyGttoVBew0OcolubWOpCD/aPARts3J8yr3L
	 IGU1IrlXarBfW2EY92CwogRJL0QNy/Z975062Ck0/bl74cx254X1qMK+V/O/bfkTiHQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wYGbB15T;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977140;
	bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0JYQXGPs2H2uSvKiNAJXu/KH5abNDianPxDEgTs1z456z4CxglZW4D7M4QM7THDG3
	 dIRG8sL4lO0UM1ITOWCg5EB8N6XJQl+jZi/2NSLwOvJOxTfLJG3kSYTBzKnrm+Ee6i
	 K/ZHILGONGScXxjOJ42f+GGSOFywE4KCFrJQbDp7EbYn8/vjBqduBfd0uS64u8lesN
	 VhUEmX4CdWFgI8nJLeJ0lYCLgM30jQ3BIigjmy7n5X5XDiPiGxkaUzrmPhjIErw31M
	 NlpeKWpe1SO59fr9GWRhVDfmax+DQxquZtu5/sOtI3Q/O6DwtMUyDb/wmh3Yu74mdg
	 z5Tlk0EEUp1fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB74580D47;
	Fri, 11 Dec 2026 08:19:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CFA82372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD7A680D47
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ujzhQo5ST2Lt for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:18:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7F38C80CE9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=wYGbB15T
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7F38C80CE9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 025EB4E41968;
 Fri, 11 Dec 2026 08:18:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CB68560223;
 Fri, 11 Dec 2026 08:18:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4A24711ED13C6; Fri, 11 Dec 2026 09:18:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977134; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=AtEOnr0G852F+RXeroDK6eIfDTAIdoM4MUdmwG1+USc=;
 b=wYGbB15T7glUU/ZUnkUYifXoQ2ZNl3iC9V0vtp6jIzLn+z8ODIIWf7XW+XCAmrFzQnLjSq
 +npFuMoSvj0QlF+TxH76gE6v/15wp0Q3bifYEbHikUyf0Cswd367gR8FsmtJw3HOL7+8d4
 tpPc6EnWhGWTEhSfnWGNffMGDw15Nvjj9jeK6YvjLM6TW/5zub2Fal0Mx0Hdv7bIWp0Khq
 NdUE6VBeJXttfX1wwCz1zOF96oySQA72NkTejygFK+zxdWVjvgPvZtWejwMqM2Dq86PNFz
 5pde87pFxr/vfG+OKI/SPdUP8//tvgSRjveLEuyAFYnQM8GEKKWYs+XLuWnUGg==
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
Subject: [PATCH iwl-next v2 1/2] igb: report asymmetric pause as supported
Date: Fri, 11 Dec 2026 09:18:42 +0100
Message-ID: <20261211081844.185011-2-maxime.chevallier@bootlin.com>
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

