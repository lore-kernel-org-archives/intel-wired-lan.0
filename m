Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CF960A261C
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=uYcCx6L6;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sBCtdAr2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2895605EF;
	Tue,  8 Dec 2026 15:40:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rxVdaGQnvSlb; Tue,  8 Dec 2026 15:40:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33441606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744439;
	b=GVGPpK8UP0mJ8rRPcb0CdY45g7LSmkGjmo1kbLIkeM983vFC7SZ//Wo5/vP92UDQHnBh
	 EJ8mRxUGqHj3y1/mCEfWz3Wdyr1Vtarzcal/OvVkhjqFEQfpJiC2K7H1UTPWk3YnB/k9V
	 rI63CzX1cC/heI8ZyYytZkBJzv7/rOH+8jvTBvpLvaGAFyzX1K8m/cCLM8LFg6xU0Iew4
	 pGcI7y2YgSj6qmsuWLWqLqcMhVj7SUoT+O3CB2/WdJJPsMAcxEA7Rd+Quox0/s0fNAxGa
	 RKhOlozHRZ0WTgSILKiJ2nFmIvKBcQ3yK6MLf2G8xrVORe+XTjl0jRYa7KQ3qRYWY7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	b=fMG5WAl9bJYYEDQmu30VT+a93IdpSlh5Hu6YtjbTDPWoIW5+A/sTeADE8TcyIw3sznSt
	 SVIi/T0HrNl89x30Wrt03GMPrM/QeEFTGsj+W6ztCKXjYDn2XZlOYBnPR8hMaPgo5H2kO
	 JK5zCWmJA/d/yaN1gnZPp4NjtX5r+1Ep80kBrjJp4IljjBK/juN1wQoipwSMrFY7JAJAj
	 lKqY/aEAos2RRgx7fH42fHn7WjlLx1v9NnZ9LNR6PHbguX3Zg5UTSmNdtaXn8ejurDwQM
	 Se7YkcN7QUSuTAuNgm8yVx5ZIxCt1ehtmp7/kgqmVvb50zE4V57aCm8Yzjz1iwDR1Bg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796744439;
	bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uYcCx6L6/wzjsMbpMiCQoul0nWeVPcc89g30IvWo2cCjrabBG25K4uIa9gvfyqdv1
	 GUy2BCXfVYoXPb8YfqY76pkUCYkNNpT1VGuCJHaXp0wRkvB68vRhVdH8nhfOn2kZjX
	 n2u6+BJrQlE1j4869gj+b6aRi96RnXcVvQbDVqcGUeB0OoSTkucYvzXirMkrKIAWOy
	 j0DmSfuV+YyYCSyYL3bIeMFfBWwD6i/6+WN2yNvPHTwZh3+DRMFUG+3P5WCKkAIwSB
	 3erNieuFXlUllQo/YpHnDERidxykezlJh2VUdyFT1FHLdJLFrUQ0z9Wr7hWyN+svdU
	 t161X/vRjzC4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33441606F1;
	Tue,  8 Dec 2026 15:40:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F1FD01C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D559B80D0B
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x91yE1icvg7y for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:40:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A83B80C97
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=sBCtdAr2
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0A83B80C97
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 5B3EEC08C97;
 Tue,  8 Dec 2026 15:40:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AE21E60259;
 Tue,  8 Dec 2026 15:40:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2F99511EA0861; Tue, 08 Dec 2026 16:40:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796744433; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=L2cGL/WrHx3qK/5fsaWP44P96Bp6jCIpZr7nbYuZ8k4=;
 b=sBCtdAr2pCJBh/s/BXKD17NtsqWZeQz9QU5Zq0i7u6TyjSpADCuUWdBmVAnhkr5oeommur
 UZL+p9h49miLEMkHtH063dE+Vv5wja79hLE74QBBvmuglFNs1bLqmxSqdjaVxa1OJzxUur
 xahm4tbiX6CFJzxSD/M17BQWWTeDRG+lQTCwEBp2rozeWJXrHbzvK3xqLIEK7RQ6m4yxX8
 TsH77PbKAJNQGeaHYe3WbiiYzD/k5T/84z0tIWcngUC++Wo8laJPDiBNFNOcBgqiCLkn4/
 FjR5PZ2QqeqTEMDhZ5TWkdAd4VcULlksCiBbCI0w7UNYiLVx8w9Nq8hKGqzWgA==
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
Subject: [PATCH iwl-next 3/4] ixgbe: report asymmetric pause as supported
Date: Tue,  8 Dec 2026 16:40:16 +0100
Message-ID: <20261208154019.39592-4-maxime.chevallier@bootlin.com>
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

