Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87C7606A336
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 00:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Gub2Bi5G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 994B140663;
	Tue,  8 Dec 2026 00:23:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TQY6Gcos7K_u; Tue,  8 Dec 2026 00:23:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 00C3540667
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796689420;
	b=gjJBpf2ho9nInqNnHZp/fDVPleGZvJ+1I3pcM3SP8XoJ6dbK/Up8RbV3lrUpwQYZm3Q6
	 GenMHBJoBNfnGxjcV3tln1BlPFTRtN3y8ZX3Ag4KbosM00N8j1i0OJd9afdY7/LO+VxtP
	 6FnwDX7pd4AOAHWNsn/WRursdUQjfOl4RaSUT+okZDLAecPOqJ6IFzmPaS441BOdy6eLP
	 NZrX7SRJ26n+i5gb/gDkPZREz/YBAGBNhz3xaKBMln7ubxOpQQPVHJK71xZ26gqvdQCfZ
	 1zirY1oA/H6ZY7k4fNQtBdZD4peFexbVJzPmLDwcvV4FQSqQ1MxZe22u01+fp5VwJ0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689420;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
	b=quXx4ZGitFXMc0Mgk4WQ161YqkTIBQQrBiuM5INkFZopJjnq3V18bd8qhdMkHjSYb6vV
	 OHZKcircGa17s+snK0P1HVAUU8AVpX4G5Xg1rAjNSUoSC+ctrImdun+EJjEajibBXLick
	 1NemXZyVIFvgHCQq7zyi4Mf96mRRl7YSlgtHuQJdiwXfN063uAXJwT2HgDOt2cMPxc84N
	 4myoiOSTWoito5iuYtDLfAYG1/MpF1Uo/u1ivmZTzjLfdeoalc0cLpEDi0nW3bVENxGLk
	 57RKBPrjgrIxoTRfXYd4hdHEMy3+iMdEz1AhtWgEREW1cglDKXDHNcm60KyjplkvB3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796689420;
	bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gub2Bi5GY5KbplCtdXZAQAkaKOPCrh50E5BrlD29SmlY7DFhmAPVD+5KRFVrsNryZ
	 3Xg/Bb2WqUT19HL9c1LIuLn8BNKRdTn14bAoNQPiyOTIo/Ie0su6tkQl/SkNQYMKN9
	 eWgAtLE3bUKW3DSK3j22J5MWMu0Eav++Br2qgeyncKQEOj7JT9p57AGun2Lh4JCYXu
	 3vCo+eoAhTICz1H4039iNJT4u60HGVTs0R5kK94TEWy4FIRhnxpJBbWd9WdEZKOFSz
	 COdZD/u/f0BtN/VYq5m/T8jDLbLEntTgU8MzPHKjSo9hWo96Y3vArAxsLagWqbSk42
	 Gf+Aj2gDtQunA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00C3540667;
	Tue,  8 Dec 2026 00:23:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 65D6A1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4C972401A3
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NEv0fSI3bOZQ for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 00:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A2065400AE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=209.85.222.180
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.222.180;
 helo=mail-qk1-f180.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2065400AE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:37 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-9495d543c42so357319485a.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 16:23:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796689416; x=1797294216;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
 b=rtk7ETVyIJ3kORKaqypfKsTfGeB0cbwz9k82Q2hq/S/F7oeZ/wMliHd9ujySkFSRkl
 gXaZY8ypxd8cSZapbg3bqiVfziR5Omis7siUPUXche/dhjVbbrb8tCwW/OaYbIzH3bR0
 vY5+o+/UvesLMG0KtteDvjnCvW2yc1NM0jPT5MFK7lXR9DjB5DTMJ+XATM9YO6HXSiI7
 M1etZbPP4LUKbNsyTQM05Qb1OBrIs7ePJgmOPWW/OUPNIHKYRWOf4YNKH8m70YoUh9is
 suVtroDbqb63lBmeGLnMrbojp9gLD1Ktb0eXQ3lkTaKcy3JElyEXcDWeAttqLyauqDfP
 DObA==
X-Gm-Message-State: APuU4Z8A7S/HWObTR8p8DY0KP8PNIRgoDNOWyHJ19hF+db762blbd/5c
 BXWU1h1KHWo3EDD9sCPp6sVExltUrmHy6IqaoBzOzOXMZeIDbAI99SdE
X-Gm-Gg: AZFdTZezbLuCpK4ygL/dLJYonu60gWtAUsCi5G8PooWKngXkhtI1cRUiXnThog/pq0F
 qmDpNmO5gCFDcKsSnp27a++PtM+cAQbUeVr2hM7rQe/bDz548wlPuEEM4vghQAokocOgOG+VeQb
 FusVODxIs8yO+Gp3cYhysVQqriaVI7O2ZXQhZYnKZ6p732blCTChFT2AJL8qzEAD1dTD3ol77p9
 TFO4lNTHJpqpNZ4NxNKfExBA+geV6TE8XQV9Ljkbq4ksmECTWhWLHe0QP4cSGeHwUDAFYXHWJh/
 AwOr9+YhSiM2EplWLzG0VZEd1297VF/TN1PGa+Fv3l3pl4zKBCc85E5BzQ0Qm4hoe+0rXsNYKud
 E0igsKSrOquL6wZ3fabIVZouCAUEWJYKh29WY8uWyLZVB5RQ/UxioOvksUzc0XsP39KlnbrN4mT
 CMHrKq+Yxqeb3vIpEyiUES6bbDdII5Gviq++uvpJO04z4RkOahiSdkVe8eZ+jmI7Xl+DvvLcUct
 uoVCkLTUGdjT/vHQwO3WaJyhl4UkgkQyd67oYYjYO33xTffkF5p+Erq5OJRmQa/pTserVjs3+Hx
 dev8plnAaP+VOeNTVGCu9Hjt+yXt5f+7FiapPuVRIEOhKxkNqolCUm7caHPps/4c4+ZxAoBRLbl
 BD72wPNdY4e07qhGtpsrCM3jWdqxDpDUmHo5TSfERqPYZ8dIPsQiruQ/u6SO6qi5VxX7WOjfgW4
 UcIIp7XbSI68U8atuqkzgpjOFShndNod+UJd9pTaKgI5fx
X-Received: by 2002:a05:620a:46a1:b0:94a:70bf:23a4 with SMTP id
 af79cd13be357-94a82807145mr1801123485a.50.1796689416216; 
 Mon, 07 Dec 2026 16:23:36 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:23:35 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:23 -0500
Subject: [PATCH iwl-next v3 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-e1000-phylink-v3-4-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 7a23cc77e230..6c8b47f04a32 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

