Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B76606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=29jlIsoC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvuB6uN7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8ACE280AD5;
	Tue, 22 Dec 2026 13:45:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id md4QBmiGKrne; Tue, 22 Dec 2026 13:45:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F1D5E80B7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947154;
	b=oQR8jfCxCDP9mO/YYJn5OUlgw1VBls4KEpsPIU4dQmrpX4exm8aZF519SdkVqJEVRKCu
	 ZkKx7uzxK6SSBx2igEUxiO240OZXJEH2n0yK/utcqtTvK6sRqNu1uBf+cnxM2l1UQJgFJ
	 kdZwWKcXl/R9m2IBNFNf218DTFgG7wAuPy/vVoqO3zKtUd3Ig9/vsAny9QBJEoIEx1AOk
	 tJVIBbZ0eDSmikUmszS0UcHozrZ8jZedN3ofIkPpUjlEELT7/c4RYVV2NvXDR9bSui6FS
	 95/T2huQprMFwrLstR7E0LqN+pKbc8TD2VP59g2nHR5fWG/htRWoNNGyej57KZM5Opg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RTJu3oc1+N9EcrNTwQ/yTDj3yqiMz2grl/WDdtpJukA=;
	b=S6/bECc87e3xAki6GYtFcsmkwO0xeT7qoEITindgQTHvDCdX/uviDobNnetK9TiV/pcQ
	 DT4TMTeBNkqcHYPsrmhtljpjGZMWUwj3KAVSe02J+nein12ytS0KQVl0N6lAD419VLe7K
	 MxS52wcuEtSjSmG+L3jhngVzpcqJUBVqg6w+RYB9TosfGg1bJOhrEn6DgihZQKzu9R8gX
	 gVlcZMsfBTM3qtTKHBOt/H2y3Xk4PXwrOldSoaSWAe4IulEY63b22s4mGg+8sPYR9l8VD
	 gIsCb4qwg0v1QbBnTgzt3zhw0R/lv9Ag9jheX445ErAyghzhvwe6htzlBQfggTxo6sQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvuB6uN7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797947154;
	bh=RTJu3oc1+N9EcrNTwQ/yTDj3yqiMz2grl/WDdtpJukA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=29jlIsoCV8kc8jdRn5TmPDrB3VIV6K0zIt8TTKty7zZnTlho5o3F0kkDo5kRXWs5C
	 xQgaT8bXNUyvLtOLOtN2QkOlxllytnF2+z5o886lks/f4eVJnDqWMFXmQNbiwJW2we
	 3vmZBWgqmZhJHrM/I8dYXqnMFaLnd1Dpdh0lT2eCCsxExiA+bqp/qnbc2D1txbC47A
	 iPd2jy/3AuyvvdSfEH2lCYp52pZqGTIkG1pTaoVoOp2+A8oXwUf+QRaJTtVeo1fqLT
	 vltaBz459q/nl2U11+kdHWV4rw2QB//EzO6GEyZ1PYFuJ2lWKYL8CM7b/jFHV7YNpf
	 1TV1qw5qoWq6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1D5E80B7D;
	Tue, 22 Dec 2026 13:45:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D0FB31A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 06:23:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C2B5B80BED
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 06:23:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n15b_oOYGUEK for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 06:23:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 20DCB80BCD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122d; helo=mail-dl1-x122d.google.com;
 envelope-from=ivan.fedyunin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CvuB6uN7
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com
 [IPv6:2607:f8b0:4864:20::122d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 20DCB80BCD
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 06:23:07 +0000 (UTC)
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso884927c88.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 22:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797920587; x=1798525387; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RTJu3oc1+N9EcrNTwQ/yTDj3yqiMz2grl/WDdtpJukA=;
 b=CvuB6uN7CCrqln/LA0+/NICGycR0D1gfDcJe6BfwPcEUCcTT6/wowlHXTREwejNyHn
 geW6zmgQcBMVJrysHBAtULFVgkJBjHWtN3EwG/oZkTB6PdGIVLLKNaLykPQFPKs5nBQu
 0c9z9m2IEmmjkMC6d8h6KvcgrV3lYLvkstHuraHTY8r8eBFApT/XnJE+hAe/eC57dmxq
 AW2SXmBvWG9yhWmkgziFCWDQpBNAATRtE+6hLSs4SzqIawUtZt9W8P+8j1RZ8NDvJyNr
 a6FEm86KDWCVV3bqgTDq42KS6GoP4OOOwvYxnbySoY0VQ7sMD0sf99UenAK5UeU1fqR3
 dBOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797920587; x=1798525387;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RTJu3oc1+N9EcrNTwQ/yTDj3yqiMz2grl/WDdtpJukA=;
 b=PP9S9cjGFyabsZEBUMNOMQ1fZP32cb+DW+PsttFQGVL1svCyREMqEIl6r3tJDWK0nn
 3ClByoUjY87kTrBOumWH4MgJHvC9vkhuTrfL/ZCwZSFD9dbutWNDxevAPHmHOd8akcvr
 KliD5ViUapNoBFsTQqzQDWr6T2xeL9OOPuINA2TLqICSGDLHcc9FYodGmX/hn/X5U6No
 BihSiLAu5c5IqNzrWMqSLqQNCrw82Me8lXJE0Qw+5JKc721uYsd2OfGbNNClpRStCIYr
 0ouR/P6VKGX+umIP7NY8VH050f/gbd9rpFh8+1Tch5+3FCfE0PSpXaJBk8rdBe55c7V6
 Dxzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFU0ZQnnpFln3KuGlN+HpQCXtI4Edar4Q3TVmwjvyPcLqUNMJ1G3xb3388gshQkbj/pH+0ncWE9TrSikpsnSBM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE1lRJbQgjCUYAfGBUcZKf1qID9n4svZaUOOoVR7wy1D0tg9qKb
 Y+B1tYm5Ai+psNfmxl2O2RAdn9GS1PT5YslbGAe3XsXWxTI54tbCAUWf
X-Gm-Gg: AZFdTZcQ70LEZHDo+XgRB0L2dnQJecz6yOfmLKI7bGqpzQqv7al8mIXSWCyjVQKJSHG
 sPV1IyvZVCa/n6TwPlCNN0MqWW7wfsOx7Vp4fpxGZEqAU2JpSieFdfaTKwJ673MY+Grs1kr1OTO
 aIxIRTO+OPMw1/cFF21Gf2Ud0aEKDh4lED41cxBbOZVLxRnGzbHtRdotVfhGqYhRPM/4dG5Cf6P
 gW6MQ0UpUudtprtlmBqKtE7CsiOIH24NCtpEvlSyrS7Ruynxq8ZZnbhbBoVffFTxVulFsXjKw2+
 tUdN7oi8KwO06SBmLzD/D8IpyOrUc+aeUhqqK7b9NCl4rcoqmGgvgafrTtl3Ol4UaC3vCYsmgi4
 r4UYtU4khM8DD5r7aQGoAxSNhhs80JRJwkdsNdHGfa+JKPq5IRW6ivc6F33WhYnandfqnhMgt/k
 fEou/d/WATtqc6+kP8Ss65if0Xs7qR1bmsf0/+Hy0CfnsAO7/Xjqlns4iAMnJD6JHa461dEZbfJ
 a21oKVKCcr2p6N6jguCC2Z+nbhwA8WZRNJmhQ6Ebrq0WjnHXKgrMHxBOSxtV21CswRKR5IJpxzY
 +CsFC2hDe6KfuA4tl8A6Sk6fo/ymO6wGBq/T/Cab5dyNfC1Sz4HrI5OxLx1A8EDHsaHUK2769+r
 uP7SIAYf5z8IPE5WPdqrvECr6
X-Received: by 2002:a05:701a:cb89:10b0:1b5:5699:6703 with SMTP id
 a92af1059eb24-1c9b7132df2mr1138168c88.17.1797920586738; 
 Mon, 21 Dec 2026 22:23:06 -0800 (PST)
Received: from lattop.tailc8f45f.ts.net (pc-132-5-241-201.cm.vtr.net.
 [201.241.5.132]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm32407764c88.10.2026.12.21.22.23.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:23:06 -0800 (PST)
From: Ivan Fedyunin <ivan.fedyunin@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>, intel-wired-lan@lists.osuosl.org
Cc: Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1 list
Date: Tue, 22 Dec 2026 03:23:00 -0300
Message-ID: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 13:45:50 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The I219-LM [8086:550a] in the Dell Latitude 5450 silently drops about
half of the received packets once the link has been down for ~25 seconds
and comes back, until the port is reset. Drops of ~2 seconds do not
trigger it.

Packet loss after a 25 second link loss, on 7.2.12:

  K1 enabled:   42-64%
  K1 disabled:  0% (0 of 2500 packets)

Disable K1 by default on this system.

The problem was diagnosed and tested on the affected laptop with an AI
assistant (Claude), which also wrote this patch and changelog.

Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Cc: stable@vger.kernel.org
Signed-off-by: Ivan Fedyunin <ivan.fedyunin@gmail.com>
---
BIOS 1.16.2. When it happens, the link comes back like this:

  NIC Link is Up 1000 Mbps Half Duplex, Flow Control: Rx/Tx
  NIC Link is Down
  NIC Link is Up 1000 Mbps Full Duplex, Flow Control: None

Disabling EEE does not help. Same loss with two link partners
(AX88179, RTL8153).

Built and loaded on 7.2.12: K1 is off by default with the patch and on
without it.

 drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -61,6 +61,13 @@
 
 static const struct dmi_system_id disable_k1_list[] = {
 	{
+		.ident = "Dell Latitude 5450",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Latitude 5450"),
+		},
+	},
+	{
 		.ident = "Dell Pro 16 Plus PB16250",
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
