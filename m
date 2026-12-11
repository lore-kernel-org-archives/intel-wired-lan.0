Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DD9606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Gldt4dEf;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jGvFWMLr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A3F7D80BD4;
	Fri, 11 Dec 2026 08:32:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jM4cTU-dxlYK; Fri, 11 Dec 2026 08:32:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BBDC80F37
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977926;
	b=nKMfMVNLjuzt0R53Q0N0hpZya32GL4CIfRakYymB1j6QnT+gcfxGVAAmMfvSJOCBO6mj
	 wVraIqbyrCMk5BlF/r/RGajMDzJGGMFnSD+Q0sfp648E9AU0y2zy+NiRb7BKI4zYR7UnQ
	 G8hpfDX4OE+Sw/uFkjV/ywUz4uyeUGpe5x+0IH9Yi5PM0uqKkHvS5HPdva+plU4LuJGwx
	 RMgBPG6KZzm6pUm/K5VuSCweUxsnHTeqplkeI/GkpntFzEPVg02v5bf6QHkmDqvVprBj7
	 +tToW1txZ5k8NKUzZUQYRgfhW+YosqvgwwQa0n/GC9dinKSLsHgETU3UfR16VFKVQcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977926;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n0PZdlkJE7nVwpgNEqhGNCgeO6yt+23VUDcBCVXwk1A=;
	b=C37s9+RoteJUAuUTlJii13cF49zKx9cn24m/hISetewGNHabvPNesOltx6ZtIzph1CV8
	 sDcZ/yipLKRGqFDyA0yhygBavy/tmixYV7QQJ4SAfiIE7f2pkPbBMyRzwcqDqCDX+XTPh
	 DfcH+jZedraP9B8RHhWCw7Y/L2xGM2NsH6E8C35Jr1gfAMV1G2dzSfrZQ3HVsEXj6r9Mc
	 3j3Jdk/Aixg7cvhQsNJowxuXI4rkCo+oUF+rl87XHPI+fb+496EnKEtl1A+KRu0A+nlzm
	 s9OebsQzp0EwDXB7Yk+9v6NSGsGkCrKdaamGP52fGxpUDHItZn5p84c0yK8JTv3MMcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977926;
	bh=n0PZdlkJE7nVwpgNEqhGNCgeO6yt+23VUDcBCVXwk1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gldt4dEf3Pdd3yOeffmtjqavmFLCoKxIZP/lWWoJGVAlJsDOO5FjvnXBR6oG57kdR
	 KFS8eH9EASxwQ8NkucX2HyWxbZXJTSaJFDHwlKE5ngz3V4wF8KWi2PoRpyk26C06zK
	 DTl4uR1NuoQK1CfdTA/GFI+2kUfag5Cp+nZw1DpPiks6wPB1PJ/QxAPtWwtxeP3ega
	 P+1j9WLwyWkcxZXgDPK9qTeO0j0Zccu1KutFei+0DOwEhD3tueJtiBXhV0J1WbsJIt
	 zdGo7vJCpDV1JuywXHATp93OgU/ZRfUEt0gqS2OCP0xOUiS5mN3DKSXEyJ04t7lrIV
	 sQTP0wdcBpLQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BBDC80F37;
	Fri, 11 Dec 2026 08:32:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9ED0BD3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:32:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9062D401A1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:32:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1VcQdIZU7Nbk for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:32:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 43404401CB
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=jGvFWMLr
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 43404401CB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:31:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 695C54E41953;
 Fri, 11 Dec 2026 08:31:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 350F760223;
 Fri, 11 Dec 2026 08:31:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2278B11ED13A8; Fri, 11 Dec 2026 09:31:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796977913; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=n0PZdlkJE7nVwpgNEqhGNCgeO6yt+23VUDcBCVXwk1A=;
 b=jGvFWMLrKGJeERMzC8BChyMxgh/H8qRjXjs5IuPrIcjYJBt3wb5B8maFZDe3P3WIjfa9J2
 h8gDx5n/Ce+U19G31aDsf7VOvwBVXOFmb/Xz3DZtaHEdL7vIcTIW0bep7nCnSck4+kCth8
 TYryrz15SiaXcCmhoSkILWvzYcfwPwPTvL7r/FZjk4h66y+1Skucjzc0s5gBtFGXI9rS3O
 FuqJHIE3b96r2gdHWNeLsxLQxNpsrL8papqsTh9ReK7dxlWYZdHfzph4diQ7D38lKcGc+l
 0XZzCrUMkZaNWbB1lbsHVDK8aTnqCCFr7CB5CYD519ioPCKnEzr8NKlyfnEerw==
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
Subject: [PATCH iwl-next v2 3/5] ixgbe: x550em: advertise symmetric pause only
 for full flow control
Date: Fri, 11 Dec 2026 09:31:39 +0100
Message-ID: <20261211083142.186032-4-maxime.chevallier@bootlin.com>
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
from rx+tx (Pause), following linkmode_set_pause() as in the more
generic ixgbe path.

This was compile-tested only due to lack of HW, it's not been
encountered in real life, rather reported by LLM review.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c
index 4a0ccbf448a2..14996f827448 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c
@@ -2886,15 +2886,16 @@ static int ixgbe_setup_fc_x550em(struct ixgbe_hw *hw)
 		 * disabled by software override. Since there really
 		 * isn't a way to advertise that we are capable of RX
 		 * Pause ONLY, we will advertise that we support both
-		 * symmetric and asymmetric Rx PAUSE, as such we fall
-		 * through to the fc_full statement.  Later, we will
+		 * symmetric and asymmetric Rx PAUSE.  Later, we will
 		 * disable the adapter's ability to send PAUSE frames.
 		 */
-		fallthrough;
-	case ixgbe_fc_full:
 		pause = true;
 		asm_dir = true;
 		break;
+	case ixgbe_fc_full:
+		pause = true;
+		asm_dir = false;
+		break;
 	default:
 		hw_err(hw, "Flow control param set incorrectly\n");
 		return -EIO;
@@ -3615,15 +3616,17 @@ static int ixgbe_setup_fc_backplane_x550em_a(struct ixgbe_hw *hw)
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
 		an_cntl |= IXGBE_KRM_AN_CNTL_1_SYM_PAUSE |
 			   IXGBE_KRM_AN_CNTL_1_ASM_PAUSE;
 		break;
+	case ixgbe_fc_full:
+		/* Flow control (both Rx and Tx) is enabled by SW override. */
+		an_cntl |= IXGBE_KRM_AN_CNTL_1_SYM_PAUSE;
+		an_cntl &= ~IXGBE_KRM_AN_CNTL_1_ASM_PAUSE;
+		break;
 	default:
 		hw_err(hw, "Flow control param set incorrectly\n");
 		return -EIO;
-- 
2.56.1

