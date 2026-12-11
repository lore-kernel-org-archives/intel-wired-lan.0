Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B97C606A329
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=RE2vDqPG;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=u0OdQUTL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCF834072E;
	Fri, 11 Dec 2026 08:32:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LZ8ms6MRnkRF; Fri, 11 Dec 2026 08:32:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D69340730
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977923;
	b=ZT2goUdIgvlpbIPE1SJhLAHsW8GfTxYWSKP2+2XC8a5ovlU2Lx1TjJNvsM2U0H6ixQMd
	 2pYJSFfRDuMASan+PhQybnZ4xo+Io6y/g24Hko8ShMuyLGAyaUNRM+7+EQhMv59MOQyIb
	 880khJDwoyO2LseuQmuizkS7KZFlTaJPIQbEbCrOs1p2hMrELqX/GDZUnzoZMUsCfYnuu
	 G7ByPjEkBrB/+S6U9Ka8c+I8NkHvYdfxtj4p4Uck2AxYXec5x1PsxdvS4/NnVpwutNbSE
	 pCQrQETGEmanIvDUYPrOcOU8dwfqlhEmCio3DvekdUHfc8b9GLEEJYbNy1kXz7TRuAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	b=g0IvTVKX2Kun/DwAXZgWyB6O+QKJNFGqru0H7NnGtxMbwOiscoIElJSabe2YQsB6qGZV
	 eYx/8+EZugnraOn1l7urkrFzoy2vKIUJ7u7MiqhEWN0JkkvajXzT2esSC8BUm1V3xGtBj
	 UcK8fK6PXczB1GS+/H+0ce/kYnE35yCxLIxM+ytzE4oH9LMhH5N+XdroJTw/AQH54Fr/O
	 X7O4TcYWB1kqEjjO4QSCfEALFisvbtlNhSblBmCR9rEY3HgiA5fWWm2yEcYeYL5b2b24K
	 FBjqG7LmMAbnqaJqXoVKhW7miOYnlP5UbXv83P58mlxBlixvFY5QUzGPikaPna9w0ww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=u0OdQUTL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977923;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RE2vDqPGFCWMasPfvd5KhzyUSJemPy6dtxzY9frMisAbsZr1EaF0/zueynv2T+bUs
	 y7ESOuY6rp85dRjSqip0zY+4XwMy5SinRzPkf8VcxiMymtq2B2C1bAuDQhIiGYqdCV
	 Tmt4NMmBG5ZAcYZVNTjPjN04PQtmsokgDSIR6/I+efC8drDTu49r5L5n1qgK01zfUT
	 N9pNYtwakotzmNnYKrFKNvTQ9AqpYwO8HiEHF8KEIZuE6N9j5uzpo8UyYcxnUsfMF8
	 hP/tYYFM0Sim716lmOyI1l8Pme2+4nNeIlT+pDYnfyMioIAqR4wyaXT8A5PEFGMMY/
	 gWXBAGNzhiWmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D69340730;
	Fri, 11 Dec 2026 08:32:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A96E7D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:32:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A650440A93
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:32:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p80nkG14X7ph for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:32:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D85EE40730
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=u0OdQUTL
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D85EE40730
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 0AF8C4E41968;
 Fri, 11 Dec 2026 08:31:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CC7B660223;
 Fri, 11 Dec 2026 08:31:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 18EB111ED12B6; Fri, 11 Dec 2026 09:31:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977915; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
 b=u0OdQUTLs7CuQ0SV4SXXwGoO/SWnZ4EhQmRxldy34EE1w01ebTHaQXeL4hKkUPGnFwKAXD
 aegI5MNnCulDNpISU6NPlVcCFW6Igt60TpkFh3T/wglffYC5dNmOUZySuJFzwShR4PnDiE
 VElgvblxZaIW0Mld7nDlPcjhnYLN3EP2JPs7nI6S08I5TnmYzOgKfmsdkIf7f9d9z02PCY
 noCXQ0Bbw6z729WRRRdhyZAJyYNPp0rq+pftE9uXdqCIk60E1xTHcOsHiwfTZGbbU1Pxje
 dKERzNVyKVU/yfXofdtWzLOuoxfa5ZynnDVSjsLOkvGxjlgAUfRkgKK/3LPWVw==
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
Subject: [PATCH iwl-next v2 4/5] ixgbe: report asymmetric pause as supported
Date: Fri, 11 Dec 2026 09:31:40 +0100
Message-ID: <20261211083142.186032-5-maxime.chevallier@bootlin.com>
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ixgbe actually supports Asym pause, let's report it. We already
advertise it, which make it even more inconsistent.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index 3f406918203b..f052da4c948c 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -406,6 +406,7 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 
 	/* Indicate pause support */
 	ethtool_link_ksettings_add_link_mode(cmd, supported, Pause);
+	ethtool_link_ksettings_add_link_mode(cmd, supported, Asym_Pause);
 
 	switch (hw->fc.requested_mode) {
 	case ixgbe_fc_full:
-- 
2.56.1

