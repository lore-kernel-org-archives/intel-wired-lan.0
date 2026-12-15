Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D464C606A32C
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 18:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gJbE7Rgk;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=whyk/HXw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A45F760D6E;
	Tue, 15 Dec 2026 18:31:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7J00nWfqu3l0; Tue, 15 Dec 2026 18:31:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47E3E60D4B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797359467;
	b=c9lzOG90KCJ9zPd+CK441o0gxn+bW2bgT6nRHEyTeVHnmJ7zNq+eQ2Tvfj5HgBUXT/3x
	 jCJFwv9jjb5/pggOARkClN/7sF8NDmUdK1/cuNsnTmqVWBCIlv5s82Re8JL+FWE88Uuvh
	 fxPZsLwZGDUSlK8RNXOXQfDhDOq/v2hFnJtgIjhH8uf4v6tUvotv2OAXVO2toBrQmfgj/
	 YGC29U9pfIG3LXc3uu1zZZCAfMwvsLx4x9dYl96LCPmst8ySrX1/HDYhaflBfGHTIFjSp
	 e1H8tySvE9oudEHPlMPLTklhSv0a1i55GfqMmoAzHEYDgI7CbHHBg2cFrdlcdjaCXAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aavWcRwa0OGRMWXJkvPbq5Y459DBl0+o/VP6Wj0b+hc=;
	b=ERQY6/KCTwBCpcR+pZ0sIL2R7LzRZ4qmhUeHzaEASFSiM4N4+MZjwiDpT8PDJAwUMA/g
	 LJMZkKdlNnaNf0rvjVALPz+kO58H5qBG905Yd/i3MrtPOYHjzVXuRAIW8jc0d393u1Aez
	 BvN4hsCjlbBFK7+onXxgsoKgFTFQaOhrhgFZ5U8WP9cE74MlMEJeAe2uJDoaoZJP0KQVa
	 /83ZmLmnIWLggQEwyRhdJcBY2Ece/VrSMiK/U+eWtN/iRpPzOzzD9jpMBNxKBltnYZEi6
	 CfoSjWNPmF5hky+q9GgA7WfBt70WOJAhH2BGcuZYlg4G7eZkXsH+9D/wn4/zWrWbBow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797359467;
	bh=aavWcRwa0OGRMWXJkvPbq5Y459DBl0+o/VP6Wj0b+hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gJbE7RgkMgPPU/3b943GPJ0HVGzRq9KY3UoLkTAybXlUHrOgPQvWRlWvDn3irgzmZ
	 jr6nFHOp0L7w9qhaLePiObw8WbLLdt3iTGcEwVncr0rGmfMU0L6dCYzoCIIYxwbXJz
	 eE7IMDSzF4XEkcZKUvVBQhcXkuiIYT2SL9uEzdazD+4KlKgU2iN2IIKbVATIE+8jS9
	 nA7QyZ6UgwGbYbGt0pg1LMUlwcp7KhKC7/A9QSP4gUqYhpDZK+9wNUgGdtObyUIT5Y
	 vDrrv/Iero7iSVmtOpNfSDxydq5z2CHharb7CrHm2+G56dl5n88OkPqNniBbU48imS
	 lM3kxOHjTypYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47E3E60D4B;
	Tue, 15 Dec 2026 18:31:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E681D7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3471C81F35
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gVSntvX1A2_a for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 18:31:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D702181F1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=whyk/HXw
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D702181F1B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 18:31:03 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id F21A24E41899;
 Tue, 15 Dec 2026 18:30:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BFDE260498;
 Tue, 15 Dec 2026 18:30:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ED500103C116C; Tue, 15 Dec 2026 19:30:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797359454; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=aavWcRwa0OGRMWXJkvPbq5Y459DBl0+o/VP6Wj0b+hc=;
 b=whyk/HXwzHBm8/2MbLBYPYobPYqhI0coxIlO2QXvVjlLWTK1aBs7ExX7C7CLq1gvc3D/Hs
 mLLwxzPZ5ir1Bkqdrj7nw+2+e4gqF8skEUTbW/jPfTDk9DK9s0uFPtKlAR6fqzaZmGYXlS
 YwfWOlhzlqEP4u9s68tXIPDENMakCljXp+COpKzbTzk2K3eX2gx1ZCdu9yQeaO+aWqFtcz
 syaVN0HSvjb+pcg0BJ/zbZO+JjaORTAE8VVwtj8N0Z2q5NGQmk1Mvn1GnwD04MlP0N9Hwy
 EgwDHwB81VB/49H+baC7Y1JpdDQ+B29VBxQD98aIOqj2RVt658qmmMgdSSLX0Q==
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
Subject: [PATCH iwl-next v3 1/3] igb: set up flow control even when the PHY
 reset is blocked
Date: Tue, 15 Dec 2026 19:30:37 +0100
Message-ID: <20261215183039.529753-2-maxime.chevallier@bootlin.com>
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the PHY reset is blocked, the current code skips reading the
default flow-control from the onboard EEPROM. This leaves the requested_mode
at its default 0xff value.

Let's populate it with the EEPROM settings, so that it's in sync with
what the hardware is currently using as its pause setting when the
device is setup.

This will allow keeping the .get_pauseparams consistent with the
hardware settings.

This hasn't been tested, it was found following a LLM review and
investigating the code.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/e1000_mac.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/e1000_mac.c b/drivers/net/ethernet/intel/igb/e1000_mac.c
index 2bcce6eef0c7..02d3032812f8 100644
--- a/drivers/net/ethernet/intel/igb/e1000_mac.c
+++ b/drivers/net/ethernet/intel/igb/e1000_mac.c
@@ -679,12 +679,6 @@ s32 igb_setup_link(struct e1000_hw *hw)
 {
 	s32 ret_val = 0;
 
-	/* In the case of the phy reset being blocked, we already have a link.
-	 * We do not need to set it up again.
-	 */
-	if (igb_check_reset_block(hw))
-		goto out;
-
 	/* If requested flow control is set to default, set flow control
 	 * based on the EEPROM flow control settings.
 	 */
@@ -702,10 +696,17 @@ s32 igb_setup_link(struct e1000_hw *hw)
 
 	hw_dbg("After fix-ups FlowControl is now = %x\n", hw->fc.current_mode);
 
-	/* Call the necessary media_type subroutine to configure the link. */
-	ret_val = hw->mac.ops.setup_physical_interface(hw);
-	if (ret_val)
-		goto out;
+	/* In the case of the phy reset being blocked, we already have a link.
+	 * We do not need to set it up again.
+	 */
+	if (!igb_check_reset_block(hw)) {
+		/* Call the necessary media_type subroutine to configure the
+		 * link.
+		 */
+		ret_val = hw->mac.ops.setup_physical_interface(hw);
+		if (ret_val)
+			goto out;
+	}
 
 	/* Initialize the flow control address, type, and PAUSE timer
 	 * registers to their default values.  This is done even if flow
-- 
2.56.1

