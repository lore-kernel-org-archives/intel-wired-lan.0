Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73426606A329
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rMf7dcc1;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YpclfQ6z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5706A80AF9;
	Fri, 11 Dec 2026 08:31:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lt3Pwq9YULl4; Fri, 11 Dec 2026 08:31:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0CC680BB8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977917;
	b=a4ud5rQJczKqCgHgky2fkA6SILF7kyvUGmEAr2Uw0uprOeZoN91IfBVkhr1cKJ0COfGI
	 UB1sdCNQ59xJYiUVcqVRJjOpAueRS6cX3UxC3wU7rqF/SYSIp5JjEc+2tnBw1yep1zIIZ
	 WbJ/r/5V65/YAv0al8p/5C6LN0qCRZZdi41v0HXuCkmfWXD4Q93z1JervaIc2NzS1MF0f
	 E1IXVZfV3DOyhwpolQVsrxZvu4XQ3XvMKm3AsKzLVAAgM5VpJEFOyixJeXdRrxWSzkqaO
	 fzbnga6qqCyoD/iCtMMdq0KiS9O9pAaQpyM5ROqb9/Em8WOW1FwIX9R7Jnod/PAxfFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oKEWVlDbdVXPP9mV/EGY1Lqy55k8d6BaTVzWJx2/+7c=;
	b=fNSonuXjr8f6JxFv2vgkXp9kJuPqkmulU5tqUgvHTJeKmaX7JMVBIPZDycKpT/1LpGEn
	 mbrwBtAaRS5x7kis0Lz4GZyyNfJNf9H8SSOzQqRYV30rIuvLNcN7c7/AENGGqKE1M+erF
	 qqVLyFAK5tQM93FEC/zmMFaRKpg7DtDmn+Ycine274BXYd2LnlMYtezUm0CC2v3p8aJqU
	 TK17mwGZ0BtTTpWDpoixrl2YWWSpeM9o+nZR7t+iFFA1/LURCXgpOCwkC1Mjyg5cJOoSo
	 9LHzYk00xQ5Zw/PNkNUTCEWeuBdEDROYa93B7LBI9Smn/nR07vf8W3ER9maVFNFNa5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977917;
	bh=oKEWVlDbdVXPP9mV/EGY1Lqy55k8d6BaTVzWJx2/+7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rMf7dcc1TexvVJUidaX5GWhjBhKLqjS0zJ5rarrWReqpI4XCo5/WFT9I2A51zpZ6M
	 JxCEwo6B1lKcEbOSPNNPGabjFYw+qNxANtlViCJS+l9NzYPnFlzIZsqTgHAEkSWHAI
	 c0zYkid6jFIfxUEabTnrpXxQ4tm5D/0aZw7dLhWcg3bwQN39vDz615+T3lpRMhnIvt
	 UotmssXEkiTmTa6dsEDm2PfvwjbDB2Hkg+jbLwljQnZl8YLA4RyfsRcFQLQQCILBC2
	 LrpxxiOv2OcLtewAzJl2mAjFpXSMN+TbqvoDOXTX8IgL7TBofmdfsnTnzWmbJukdJe
	 i3aWiiecHrMhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0CC680BB8;
	Fri, 11 Dec 2026 08:31:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B4F24D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9AB246066C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iUCfA6ucuICS for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:31:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D14286064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=YpclfQ6z
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D14286064E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id BBDAF4E41953;
 Fri, 11 Dec 2026 08:31:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8807760223;
 Fri, 11 Dec 2026 08:31:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1F91911ED13BF; Fri, 11 Dec 2026 09:31:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977911; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=oKEWVlDbdVXPP9mV/EGY1Lqy55k8d6BaTVzWJx2/+7c=;
 b=YpclfQ6zyXsRZSHAQUHOAhLfzbhk5NEBY68Irt1nw787MgKoX/ObBUbvkfcyb5EnJhsgc5
 G5RQxIFJbWn4FY9kY51AtgnIjUmyW9r8eIK7OmJlvgJG2l2xA/XkisdYZcx1LpOy+E12mZ
 7oBwQs35SEpRwNswU2ioE7nkM6rhLUV2+NjqnaSxhxmWFyPjW63lEWqh2kJBKStmMUO8MB
 JN2hL0QGlMmJf9rV7TuheWRu+Pj5JjgwEyXT1565bcoVEY/S0eWzZnwz7kVMyti4eB6yyk
 u2hcWr8I6e2NvyR3zJ4X0LFef4R3qpWrvtt7O1Ff+rt334mRZTv1N5R+qTitIA==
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
Subject: [PATCH iwl-next v2 2/5] ixgbe: advertise symmetric pause only for
 full flow control
Date: Fri, 11 Dec 2026 09:31:38 +0100
Message-ID: <20261211083142.186032-3-maxime.chevallier@bootlin.com>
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

When doing full flow control (i.e. rx + tx), we must advertise Pause and
not Pause + Asym. This allows differentiating rx only (Pause + Asym)
from rx+tx (Pause).

This follows the resolution done in linkmode_set_pause().

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_common.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
index 3ea6765f9c5d..61f509352c8c 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
@@ -203,12 +203,9 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
 		 * disabled by software override. Since there really
 		 * isn't a way to advertise that we are capable of RX
 		 * Pause ONLY, we will advertise that we support both
-		 * symmetric and asymmetric Rx PAUSE, as such we fall
-		 * through to the fc_full statement.  Later, we will
+		 * symmetric and asymmetric Rx PAUSE.  Later, we will
 		 * disable the adapter's ability to send PAUSE frames.
 		 */
-	case ixgbe_fc_full:
-		/* Flow control (both Rx and Tx) is enabled by SW override. */
 		reg |= IXGBE_PCS1GANA_SYM_PAUSE | IXGBE_PCS1GANA_ASM_PAUSE;
 		if (hw->phy.media_type == ixgbe_media_type_backplane)
 			reg_bp |= IXGBE_AUTOC_SYM_PAUSE |
@@ -216,6 +213,18 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
 		else if (hw->phy.media_type == ixgbe_media_type_copper)
 			reg_cu |= IXGBE_TAF_SYM_PAUSE | IXGBE_TAF_ASM_PAUSE;
 		break;
+	case ixgbe_fc_full:
+		/* Flow control (both Rx and Tx) is enabled by SW override. */
+		reg |= IXGBE_PCS1GANA_SYM_PAUSE;
+		reg &= ~IXGBE_PCS1GANA_ASM_PAUSE;
+		if (hw->phy.media_type == ixgbe_media_type_backplane) {
+			reg_bp |= IXGBE_AUTOC_SYM_PAUSE;
+			reg_bp &= ~IXGBE_AUTOC_ASM_PAUSE;
+		} else if (hw->phy.media_type == ixgbe_media_type_copper) {
+			reg_cu |= IXGBE_TAF_SYM_PAUSE;
+			reg_cu &= ~IXGBE_TAF_ASM_PAUSE;
+		}
+		break;
 	default:
 		hw_dbg(hw, "Flow control param set incorrectly\n");
 		return -EIO;
-- 
2.56.1

