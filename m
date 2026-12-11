Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F30606A325
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wy7EXcgC;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hcx81Vd0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E251B60687;
	Fri, 11 Dec 2026 08:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GgmIYt2EqxpX; Fri, 11 Dec 2026 08:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DED6760651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977139;
	b=Hqhew3aJXiMyOzW2fjePrhjN2bZ6ML3CqFOrxa6aLLtv8ltX0y+LT4+9gmRbf0a7Zg9a
	 OV72LJHKZKZ+Mwmh4ZKR5GkdTQXEVovl72WUo/UiQLfbsrQKDpDHOZafH//jyHhsf0qQ4
	 fVr+wOLlaCX7TxesHDmtaCDNYTiVitWieQdWX951+BNJogR/D8aPUuBJEWKw7Ef3LVoBx
	 zDIpKqKwDY3aUO2GnYCFY2zNViESC0mc5VMbpdbvZ/jOeDzEwAin/qFIDVKaUG1040Rlh
	 Wylz1x3CJiQCsXeHGr7oU8/ii7E3JX079qK8WPlf7+/jjw5+3gLQTofTg3vNM3P7C9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NbnhU/9kZU/+g5qHdF2d5dIK7xO94FqJ75hZdNrqQ4Q=;
	b=JThtV7S7NKbU6t5otOq6y9MKvg+CEdd/I8esBBO1M6VXqwbkA0AihmcZ2khk93a9ezb+
	 MKLnfj3JyArJh8t0EQ0bjXyY8t5tjee+B2yCzyaZK6Xi5Ogs6KO05lXjvxcKy9fNJcelb
	 RuWMl0J+W6gg1c4nsE1K7b18yNAuJyNFXG/3mPsSLQtHpwPpiri5hDv4+6DZ1kyB7unKI
	 k+fYupLwyguKGrYjJmtzXX/+td4eYdKjpe13ppohahAAgZzTG0j6UxL7Wx1Ik1f7xz7su
	 9lbUU/P55PhV+klu5rG9/l8TFMZYaxXkzRSec+mIs6Cv1IqKzjODp5xxexAzHU09/ug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977138;
	bh=NbnhU/9kZU/+g5qHdF2d5dIK7xO94FqJ75hZdNrqQ4Q=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wy7EXcgCqxso0f463QUNZO3WZDxY7LoaLn/zRp4z04WwCvUc1qX0nolVkyUPA052+
	 TDE7FrFoyZ08pJciwsCm60sZASMcvgCOCStxo1wgmMtgcXF2uKaZPf4D/dpFJuLDrY
	 4gq8JmBWLw8rbQmr54VnKDfFKRipBwEimiSsQAIfQj4Jxw2n92mIcBLf6TSkKknO0H
	 3sWb+HEwdJ9eDIdkcTxQGPgNwL681GiI4QcJNO8wOMwjPzhgrA9EhIT2Xn7vcD4SCw
	 CK225wvJtqw4MReaFvmnBT+4P5h/QxCMvcadnUULd0mrZfWDrRoO4KdMho49YRQP+C
	 fSZnAib3mSTmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DED6760651;
	Fri, 11 Dec 2026 08:18:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FAB9778
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 75CB84053E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w3h38bb8Rtks for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:18:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 66E7A404F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=Hcx81Vd0
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 66E7A404F4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:18:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id F30994E41953;
 Fri, 11 Dec 2026 08:18:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C716860223;
 Fri, 11 Dec 2026 08:18:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5EE5B11ED1253; Fri, 11 Dec 2026 09:18:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977131; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=NbnhU/9kZU/+g5qHdF2d5dIK7xO94FqJ75hZdNrqQ4Q=;
 b=Hcx81Vd0VENIm7vkGV99XuCEx+gYdLYHCT7rO5nNM1dr5qmpm4dZ4HE9bbiudI7GDoCgR9
 B0c6byM6Zprt1g8d4jG7Yn3u+6WmwJM5DFgi8RnPJP3SQt4wrF4kLRc9VQcey3J3/4Z8yL
 VA+aV06zK1cMwVi5IzpEOwo7vTsu9eUHAjRqA0hgE6xpraPBoXjxOuzyfEE/AJ74nI/onV
 q7Rpx77a3A2mjatJd1ynXLcEJLXylNNilem3Q+8Mukm5d4FyoXqh5ftCRNvqhIkNMawhR7
 W1Lw5+ZsYkEiBofVpbUB4VNDYVnkTjCsbJlSwKrFRSYWko3ms4vTzW1PjyGTQw==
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
Subject: [PATCH iwl-next v2 0/2] igb: more Pause support and reporting fixes
Date: Fri, 11 Dec 2026 09:18:41 +0100
Message-ID: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is V2 for some more flow control updates on what IGB reports
through the ethtool pause API, found while maintaining the stmmac CI
setup.

V1: https://lore.kernel.org/netdev/20261208151945.33686-1-maxime.chevallier@bootlin.com/
 - rebase on net-next
 - Reword commit log for patch 2, no other change

Maxime Chevallier (2):
  igb: report asymmetric pause as supported
  igb: report the requested pause settings when pause autoneg is on

 drivers/net/ethernet/intel/igb/igb_ethtool.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

-- 
2.56.1

