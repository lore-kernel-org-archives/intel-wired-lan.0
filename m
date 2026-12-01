Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA261606A69E
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 07:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ji4KIT/I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE4DF405F5;
	Tue,  1 Dec 2026 07:21:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SL6MB3_jFcv6; Tue,  1 Dec 2026 07:21:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4BAAA406C2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796109703;
	b=UolvFMSnrna6fvnpusTPCqaG/qO6WNUavJDBgtb9xj5LRm3Yib4AM14LnTpO/zA6uHO6
	 o2AUYfE1jrPw+6sBRr0A2GPZ2cRMU/wbL8yWhyZiN3q2ArOFpP0yTUBB3rSHR9//MU3Wa
	 xKo5xQ0KQqfZOOP1GRLjDE3HcNfH1g9UCeA1lcJU293IwXP0tav68rc67eCgQ28IoJUrs
	 X/sYGl8eAL00gmu7/z52gaQtsleJdmCCxYdeI7CNIo2tVyt5QcGolM+RC8L+2rZpgUrY3
	 k8iNn8LSKwmN0Mgsm3JbLAe/8oJHrbpZydfruDtUqRrez/DQK7HFBgxdt52fAD3ZhRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796109703;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=e1I/E/W0/0Dtj2T9W0RF3db3FuqpkIYp8YDTVPShuaY=;
	b=B3642U7MMEIm2wMkicZdz1bHa+M/1E7A0TTyZH6K186zvcijZeaOup/5fTaazBL3amex
	 zGprBMR2B6Z6a9kcSciKZnVmgEDkpJvKPpF+7q98lOB5QDw6ay6YYsSz6evVPnWDCFHWJ
	 VCBJboIByuTUCSJu+hsoDj/A10rwQdDsJa6WXgof2NSDsWRYKiT5EcObtKfzqLXvtLTvk
	 fZeQJ9B6sWWp/Gx6G3VU+/l5fmili7zw5lZocyMd4dBfuKmD2oPTB7n+WjObk5cA5kfMv
	 7TfCja1rrPH1yjVDJe7ZRZPJmDdyMfey1WPwGZEehIrPhBWnXRNJWuNA/3hqJsbtawA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796109703;
	bh=e1I/E/W0/0Dtj2T9W0RF3db3FuqpkIYp8YDTVPShuaY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ji4KIT/IBmJWUK6QxKXdmlLq/7QQ9xmcZrjjQQVtQYQpeX75mlBi0/XYsxBOXUcWC
	 E2b1rhrk0yKIz7y0Tj0ap4X/t13iMGUCny8ejx+M6KOzE7miUv0YKOcH4IpqUEtAqC
	 742M3tn812eAM7/ZOGiBKQ3bRvCRoykriJ1xzLPDdKZLAGwoWYx6CwKfevOpKNCJHw
	 6/XPSWXmUEApBqm06P4w6Xvgv1RZjVS0jR8lWn+LIHVJwisKr+mkQV69es2gjLpxyP
	 jGFQr+GvT/3fyyk6UtOHvyKfdq+gZ49zKk4Z1fBDEVDZptX8x7bGBGAjMHvWbZHA/j
	 mapvg4uMq5qvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BAAA406C2;
	Tue,  1 Dec 2026 07:21:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CCEA49E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2254C80A87
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F2IUO3CLp3tC for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 07:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7605080A5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.170
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.170;
 helo=mail-yw1-f170.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com
 [209.85.128.170])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7605080A5A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:41 +0000 (UTC)
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b5c0d8a835so21181177b3.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 23:21:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796109700; x=1796714500;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e1I/E/W0/0Dtj2T9W0RF3db3FuqpkIYp8YDTVPShuaY=;
 b=cYPHhqNYRzMpRTiKdJiArnOOk92d61gK6NSFRS/QUa99AgxVe/NSNrOPZO2+jTO3H9
 ehtN5UwGY0u0/AIvuMvdXv7Xhw8hxlOw9ka5DxbFQOE6EIRbU16mWF5rT6zzUWS2TDyn
 cHmCOlwLAWR71RgrW2eFq8T1wAGX8LEmT39eHM0pDoHKBqn/s3SsWZN7CW+HwctsO6W8
 cXSe+3UXUaHJTn/lDEbhYPSQNC2PgIYIPwL92NaGFyn4UHJFvji6a/khfZBmOmLsFRlv
 ybRE80/Exq42o47II9qLUJUyshbxF2xZAgTJccP7Wtr3SYsZOMQRDSuVsFqzNwmy0tA3
 X15g==
X-Gm-Message-State: APuU4Z8HrO4VPXzEYCiQiGbg9Y1DemUAtp4moKCeCsmEFbcC+Be60+Tz
 0tJIFyIE+rLc2Rsb9zDo0EyWSEhiv4JgR2Ob5TiyowvoQub0Sv9CWy+d
X-Gm-Gg: AZFdTZfVI0Rk3qO7VuUoG5eNKj4dyZt8zX1lCItlmSolyFI6+NNrrMTFvvlRAbJjyYH
 NVIGN+3H0Z4KwARL68EaPrrbQt8JG28PEqhrXuwCc8Ue8zn1uo6s0siFrPW/JnDeKONCiOOKhTZ
 YLEebHsZi68yh78MQrCcc9iPjAkR3aSBTntye2EPzzIq5P3FYBpF2/ayxjMCSfnRM89Hsip0ca5
 mJ9jjQUMZvx9b/p5p/hHGYuFmxnhm3duiOAxCrBHvtuOMfvvtFICWC+1biWL0Z5Ad22v/nsdnn9
 LPD4OI8Q29u2ZnjNCg5bcxAkZ6Jcz6U45hvV0xYCaG5jpnGUZdLuHy04wpSNWPEnW6vl82Y0kod
 RPUPHyBzh1WXK5FNPjZA2SVBJASAfvrytltAA82kp1EjRDXSMc/ztQ5JR5jFH7/4UM3V81KNyug
 RLhqOgj8vqDxZo8ioIREwlls+QETyOhBJO4rdzuWewNarjtC+YBoCszkWWHmkAHutlL7Osz9l2s
 Tko5So81dPprs2x9Wo3EP7ejZ9K74bt69sk92uyDQXe38CtWXMPFN1+an70b6B9UqdkT2wywgwq
 BSZ1EMBt6vPYBiXsg9Y6HCy1EZ92LPpEW9ez6dhy1E7z5FdBFCsjmp2tW6uw7LwcVDzzV4ju0ck
 4DpkQ6BmtnPhs0FQ/lHeNEN/vjANlqbFWqDW6fRJxESuchXFZXe9aNqScQPq6J25IaebWDAg30E
 PO37iPOek5cT1IdsiWpB/GGoU=
X-Received: by 2002:a05:690c:2a87:b0:8b3:3fe5:f6b3 with SMTP id
 00721157ae682-8b520537719mr163399887b3.50.1796109700161; 
 Mon, 30 Nov 2026 23:21:40 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:21:38 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:20 -0500
Subject: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under phylink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
disables EEE in the PHY.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 60ccfce3c889..914482f5256e 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1058,10 +1058,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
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

