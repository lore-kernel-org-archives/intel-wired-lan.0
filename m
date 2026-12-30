Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E00606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 07:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DzKqq6hf;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21D31403F0;
	Wed, 30 Dec 2026 07:22:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bEjUt3RisqQt; Wed, 30 Dec 2026 07:22:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2F7F3403F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798615336;
	b=gBzduMjeATg+aTsWpW7ZqPRoC5PAKxWEBghwg/6a4bv3HuHXwj/yH6vXl5AcbEvGTX8I
	 YlWBuV0gdx/3dLAU9aqKglaekXBzbvjtmncF7yQ8WlL1U7iWr/F1bDeqToNGp4NMNEkWt
	 WhmUXIL73vOfc9XJWRH0/kBW98DuTBYUnndMvzrpX6xc8YDtckBvnpchZgn4xZzoPeWn/
	 duARaVTnmrNBGKV3eV4FXrjQ9yZLEe1jKzgOLXQKhSaZoGlmaSdbDV24l6P7aUI5t/oZN
	 IQr1aFSFeCIkCqq/4tMVuPM0X9DQTmpu7/5i292v9v9NNVxPCj6pOkhO+ko4GJv1hfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798615336;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	b=pN2MvDDffMorT2Xw5iv73mqrNEQyKBuz7VihlAS/6z7sv+r2h6sFUB01bo8+DhKXTlC4
	 xJxoo7lQVVVCV+SEMU2UG4VN5nrYCUfUY9XEamDq2CIG4N8gXANat5WyMIp073OaSusZM
	 aszuIEzNd+bvXTdem5Xp+BOqsPEARFTAbIUyaUSPmECq6VIAWEVnv3iDNmPW9JlL2IQLN
	 CzkpXEOcDIwnCb+Pw0eBiA4rLcy/I4N8E3sbimdTggsubNaD5PXR5DA0hYntK7393U/HZ
	 1HjsN18bzj96X/2jh35TN6ymUxs17B6+nHr9PiEsoWFBY8nxdqyv98s4psNbYTU37Mw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798615336;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DzKqq6hfyzO99jVkQdITcnng7SD3JvuARdCFaArlKMtp4CmdUYcvcpEhcc40bwCI1
	 IUuaS+qv1AIrUWFK+tI2lbrpmoCyCCOnQDP4tmgZKBjQ3fxU7MKa3g9wCRkk59pvq1
	 7XMZvkEzHIbvC55x+jQfM94WQnC24tIpJIes5nmdHJgV+uoGaW2+r//5baCULm3ZCx
	 5Si2Qk8B9v9E3sWdrb03z6mOg/LcfX8qXPCZw9hdXRWTUPIq9Jm7miO8GsKxG6x1kU
	 12cDaRvwpggelAfgZtCIT4yag45Y33YGf+APdPVC9ap2Tq4utOm6gwewprAlswYcws
	 k0xtPRqEsGwZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F7F3403F5;
	Wed, 30 Dec 2026 07:22:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 83AFE3F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:22:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6901A403F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:22:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fx8Kw4w4tCEP for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 07:22:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A15ED403F0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A15ED403F0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:22:12 +0000 (UTC)
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 277E73F656
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798615330;
 bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=RmLQGsPq9YXCXpHGrvHB0RAVjkdDrG4CTS02Aw3N+I6iCInSdB2+tWC6sM3h/BRoE
 B0KKC07vNSfuSX5FExPzd5gtW9Jk5cAWw+662ttaZxT2hIPVgl6QfSrzvddms6YP2m
 yXluGbeDH0JREORJ99HFnIcAiBhfJnHjM8+UWOhaeV70oSJYMooZAkSftkRyOINMtK
 kWcuylAkdZcD2B3dyBYgOJoDJKN7TENL3GOdDydkPPwp70yEPCCVIFQlZsWP/8iBch
 ypNfB7htOBa6u4TZt7W26akSMXKDJO2bbfNukKY5BImojs6A0gUPc+zGAcvP1SYd9H
 8L+BDsUzms7SE8Yo3qC1AcgkW+kyOADADyM80SEeZNpV1NRt2bu4zise3WRkkAPkkE
 TQNBWt0J+0WBunuAxEJj844O+yhKJiiRsSTLBnhnP/ZBo6d6ARLY79tR8EjqOKlnWy
 1UcWMhI7ikhPXvREMhIFGI8aYjGuIezNiZ9/pZV/9KM34C9rvm86csj1ltXwSoFVn5
 yjwj/2G654FbE0tVMrLK6u6ZosdJFZkwywJJf4WcplfEdsFMN9UPT5mGgDMHKaMYzb
 PP6AuZ07ePldRCP7uEZ9ZC+DAlkcJdgQRh1y5Yp2+w2egDRLFAtr+MYDhQ3RXuxIOO
 FpkaI4t0sQj4H73aM+fKch1c=
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f7276a5572so17519295ad.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 23:22:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798615329; x=1799220129;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
 b=LT5A3hEG/n86sy5PzlAjuzCJ+NJaK07xiyy/2YqGQSZxj3CTFYJvBV+BSVlw1dYWpv
 Xivs7xr/ETL+05bOQuljFSbR9sB9rx7GloJR3mCoRGVP7VWdhlhmhU9haHQ2+z1poK6T
 UZ83xIemDJA91rCKfqqiI37ztt3jjU5WcIALw0NYXkPAl/Esk+gdHNipnSQqH9WPD8vl
 sCKnBtR2wFIiZbcPLn6oOZmSKU7LTKpVHX5Gd8M3zulmh31zA9eMqT0VKgv+qsfSUg4V
 cMWn+CCV2xPS0SwoYducwMfUa6QJ2wJOAiOJ9aqEcEzI2JUKPpLQyTsYptnQD+yFh6y0
 Yn2g==
X-Forwarded-Encrypted: i=1;
 AL+hErF9hLP9L9SSkSTGPcusrwkluK6OsQ6vhBfErebiuj91ZLPGw++nsyg9BLyC4f/Y5alz1oQ9NfCB9x3ATOUNT5s=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFNf0zCYiMFiRM7bYSq1SnryXzDEv6rEXIk+KUJCtUPzljMRjxQ
 DUBcs/lD4qHcP7Mgq7l0C3LT/6GZqnAubcSXQoNcyoAR7NcVEJPYMdfNxRfKldDlZu26MKqZ1EH
 zTpo3E3De1pymRceIDo/AuUkledxRBtaA6NC2YjMdrrpHioOCX5bmIVvG03e82jr+Vieoe9aN/b
 sx3JDPpS65Hso=
X-Gm-Gg: AZFdTZeDVTHuO/aV5D4+WTlFrAp28bXbeaELLGghkdX6MMw0kYUXclSX5bwXQ5CQgyh
 GPRaTztXvtjY4gelHzWGKD4lRzKFEZL6GLEFhN/bERpB+ri0gPHD2AjLoofKOlxLBvJtaXHDlX6
 T15fomYLNq6eHPP8eodeb6JuLO9fSMeV4hz6pyCQITtCamGbToiBlTOlkBGWNgNH85eiEGBwsbt
 BnVXjPNvkQupTca/BNVO9lgP4rYDs1omAKhSAellb64r2lTuiM/EUcA6y9ERy0Xp2Tdi0XvkP1o
 EhO8j9+eJSLY2hMrf7JK9FcveOqSpY/vhkzdje8cfKNp4+h538M4Z8nEAwi7zSJR4H05wehfomv
 Ee8fPcM2U68dg3CefSJl53h3SjU0kB5awubzVp5O2lfaM6tTHuroN+Ncb4SzE/sdf9lIRWTZl41
 mWPTx3Rihf7e2U/XuFz8HynGanbkGJstCGatp6oCqs6TYgcisDdosDmRwF8fJ2cObfjkOrgXUOF
 bo/vKz6NGInNMztyyBAUdGvY+BaRfqUfH78gRYzGai7kstiArNBmOp7OHkaflPk6a91DmTJXThp
 hbYFThFXPqEPB/bkJSP4BYmEwg==
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id
 d9443c01a7336-2f771ac3733mr332302765ad.0.1798615328583; 
 Tue, 29 Dec 2026 23:22:08 -0800 (PST)
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id
 d9443c01a7336-2f771ac3733mr332302525ad.0.1798615328155; 
 Tue, 29 Dec 2026 23:22:08 -0800 (PST)
Received: from localhost.localdomain
 (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net.
 [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19dcd3sm222029135ad.11.2026.12.29.23.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 23:22:07 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: Vitaly Lifshits <vitaly.lifshits@intel.com>,
 Chia-Lin Kao <acelan.kao@canonical.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] e1000e: add more Dell Pro systems to disable K1 list
Date: Wed, 30 Dec 2026 15:21:24 +0800
Message-Id: <20261230072124.2122449-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout
and re-enable K1 on Meteor Lake"), the following Dell systems with an
I219-LM do not enter SLP_S0 during s2idle:

  Dell Pro 5 Tower P5T1270
  Dell Pro 5 Slim P5S1270
  Dell Pro 5 Micro P5M1270
  Dell Pro 7 AIO 27 P727270
  Dell Pro 5 AIO 24 P524270
  Dell Pro 5 AIO 27 P527271
  Dell Pro 5 14 P514270
  Dell Pro 7 14 2-in-1 P704270
  Dell Pro Precision 5 14S PW514270

The CPU cannot reach the deepest platform sleep state and the PMC
hardware sleep counters do not increase. Disabling K1 on these systems
restores SLP_S0:

  # ethtool --set-priv-flags <iface> disable-k1 on

Add the systems to disable_k1_list so that K1 is disabled by default.

This is a workaround until a proper fix for the underlying problem,
which appears to be a handshake issue between the driver and CSME on
I219-LM [1], is available.

[1] https://lore.kernel.org/intel-wired-lan/867b03c6-258a-4b0a-a79d-c67f35f60876@intel.com/

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c..38abab46c 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -74,6 +74,69 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 Tower P5T1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Tower P5T1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Slim P5S1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Slim P5S1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Micro P5M1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Micro P5M1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 AIO 27 P727270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 AIO 27 P727270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 24 P524270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 24 P524270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 27 P527271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 27 P527271"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
 	{}
 };
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1

