Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B7E606A6A6
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qWxD8Ydo;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JiK5Dlge
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B761460A81;
	Tue,  8 Dec 2026 15:40:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id brJrZqQxWVsQ; Tue,  8 Dec 2026 15:40:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2721D60AA0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744444;
	b=oA0pXxNzPopjYufSevfW/GY665ZFzaN+spEgFX1srzb6rPn35aitHKSoIitSxlX5hkiO
	 v3+v+/XbuQoVJj5BWZ9ufJWlfdBBL6OGS2QQhWEdK0W0klcYowi0++TCnsxGHSpb6dC75
	 XIvXAuAN8YFlXC9Tbp1UxoByegkN46/Q4+6vF60V72aguey0Qk7GUAemFHd0GILGGmUrv
	 4mUku/XY/5CKLTl/N6b3H67V1RpY8aEGRjPm/dSUWT7r8daXSgpinfUFm8pQMVMaLhbpz
	 TuDq43aOlLGrTiNR7N7x76Z0/U8P95d9FAvqCkrucm04LhfFV8BoTC+SHojMujMvufg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9vcsfISzRGOYK7WdViEG5uTnd0z0Uqmzdg0cM7v9QrY=;
	b=Gxorg3RcR2EYg5ibREh89dCsKeHS3YC2yUdWxpc3YQkZW0HPyke3JrIVKu9IIp9Web1Q
	 TNR27++r7847zdAHPPZ+xRN9vNjv2aVlmOSfTDaKGOesjorTH14OiimyAGM+50X524l/9
	 qBu0n6izRqaZzucnKLAM7aG0Oee7cEe/2Y+RVZ1AUqDKwXefWiQqufbheZtJY6BfN4RDG
	 dIX7Im10g/pDtxNd43Uj0S7p2q6Eg+NP3qJ8G/LOf9TKvOvokF1RnD8exbYQk9dLzZMdT
	 /tEUVT8lYaEdzwGbw2JLnmTku64Fsqi57GZXvWh923RUw7NNv7FvUNB5db+Dro5RUMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796744444;
	bh=9vcsfISzRGOYK7WdViEG5uTnd0z0Uqmzdg0cM7v9QrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qWxD8YdopDl2/P7dlz7paqYgzOCMbUBTQ16iuOWuvua2jcz1ANn2xwuopq+ixtU5L
	 2aBw1L52qEBXxE2yzh9aHd9+KCdwi1TCqy+TT6Sp/Em4df/Z1+AfACkCznx0tlELHw
	 puwrEVXVntGm+WPp5j7VGURFn8IRe3wvx0CJjMgR/naWGzRqSlZbkKOVjq0kLtnW9J
	 LZo4wGGJqKm4nULEB9S33uOmSPLJvvlxQZ4tQ+9WqYeCuQ52Fp16eFrC6wAK+tFmUH
	 PAD1nEJ/tsOfBC5T1DwVJ7O3yllf7BFttCgZEi5d0pafxqpexnwWoLaQPyDD+abO81
	 BvPpCJI31zMXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2721D60AA0;
	Tue,  8 Dec 2026 15:40:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 283B81C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 062EF40497
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XGEmHHtLs0P0 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 15:40:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A78EA40462
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=JiK5Dlge
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A78EA40462
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 15:40:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id ABDB71A19CE;
 Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7B66B60259;
 Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5761711EA1633; Tue, 08 Dec 2026 16:40:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796744431; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=9vcsfISzRGOYK7WdViEG5uTnd0z0Uqmzdg0cM7v9QrY=;
 b=JiK5Dlge88Qykl7VnxKdea7KBRkY2EtyzeFBkLFPiM/SVHTJZvvd4h0aOK0thYpFSv3YUM
 Ip18/YEbwd+2WtKXEffLKHvD4V6La+T951kjXNDmWdutUmeDX5dI5UcJ8Kw1o6mQPdyx3z
 B/TC/2dT8kBG/asqRCgnRIV5YaYihPl4rMVvj0ssPPpKtJ/RdjC/fGB31KdFgtBd4PkqLc
 C7YU9/wnhr+tUsQrIugz0+slC3Emf35w83k5cfALhM3uSL5/YOZAk6qlhyl0AJ9opnKf3a
 D8s49yd2Mdc33PlrowsPU/gV2jqnPQ4EpiHa+irsAm93wuL/q64xoiTVAI45iA==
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
Subject: [PATCH iwl-next 2/4] ixgbe: advertise symmetric pause only for full
 flow control
Date: Tue,  8 Dec 2026 16:40:15 +0100
Message-ID: <20261208154019.39592-3-maxime.chevallier@bootlin.com>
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

When doing full flow control (i.e. rx + tx), we must advertise Pause and
not Pause + Asym. This allows differentiating rx only (Pause + Asym)
from rx+tx (Pause).

This follows the resolution done in linkmode_set_pause().

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_common.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
index 3ea6765f9c5d..001578327f9d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
@@ -207,8 +207,6 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
 		 * through to the fc_full statement.  Later, we will
 		 * disable the adapter's ability to send PAUSE frames.
 		 */
-	case ixgbe_fc_full:
-		/* Flow control (both Rx and Tx) is enabled by SW override. */
 		reg |= IXGBE_PCS1GANA_SYM_PAUSE | IXGBE_PCS1GANA_ASM_PAUSE;
 		if (hw->phy.media_type == ixgbe_media_type_backplane)
 			reg_bp |= IXGBE_AUTOC_SYM_PAUSE |
@@ -216,6 +214,18 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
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

