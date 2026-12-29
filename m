Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8F3606A685
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 23:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=j2jMIFs4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23D1E605E4;
	Tue, 29 Dec 2026 23:00:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yr1OD8_0pytz; Tue, 29 Dec 2026 23:00:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4924B6068D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798585238;
	b=co4begCz7N6YLoR8nJo54W2KYNL4sCzdTqfy396zejKc1HqP5oY1vcozXL0p/aIZd8dc
	 vjO1YNtJ/Nll6thYYl3GOU6vdwIzr93Zp7cHVPeNh4DMuvMd3qMP/ccCsVXdanT5mpfJN
	 iURTviRbPDs8/cgxoum2n+0phL/Ww2adnkJvFIECaiGl5tYv+mpxddIjxfZ42NMsDDMJ6
	 GXv4LebsEdIwa4aRxh6Xb3TxiktJIRamv2fywAojvB8F+oYwncsnieJCrkrKAMm3/OZy3
	 wIV1TXZYEz0zPnD71ZedByWkoX6CCr390ROgUaXnTIld0KQFj4EOxgkll8oa+Xjz3bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798585238;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=35kS/5ioOReFIOj2U64KFJXHUjjho+2/FQD5n5n6Sto=;
	b=aMZDC2G5jjSv/6RdPgjwBKV5p+uUnT2T+oeaTPD8xJ/Gm6OLQjTfdFWTH1j0enr8MFWg
	 vaj6fKVEyi93jZex4ayATppVmrTNX+qOB8pnCtNJg7pyN54N9hnEKfaQ3G8BtouVv5M7P
	 NnT7qK3im1jMSQ/EpWRHq57MXS9aRVwrUAiA8vVouwamIEsrIEWhsxcm9aTn1I9X6xuYe
	 TVHJ4FD89Ma/HRVVVZdfXNE6bqUzzhvxysS8jejKmYiUzZadQ1COlUyrE+MScbsjQ8SFG
	 JNeZ/T/slJlH27PxG3Z9z804KLLKspXaIYPs/ybW6Lv4mcJFZRAgfis1P29cLl0BcIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=telaak.dev;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798585238;
	bh=35kS/5ioOReFIOj2U64KFJXHUjjho+2/FQD5n5n6Sto=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=j2jMIFs45Jd4qg23JzkDeUxo59xIclS0FGjCToBr4mOBB2DjISeeB+WfP83AmlFf/
	 tcRUu4VzYCsySoWHD4oKF0ypezeXQ6wam5Q0APei6Wge3cSdTkWpvExlbVBaNuOj0E
	 TKxqAXIF+ixj6pAdc4nYQycHk2OpMLJKlY0Dh8HFJjOykluOWnRgyBYpm2IdJ5mdwP
	 jm+d6DGbwFfvx/j1jdwMIHC8pfIfDzuCUqOQSxMUX+eghnjKbQ30aAJUoqLMBU9U3q
	 KQOo6hL46oqw+hiZwoPmeCeau3iq3lo0UZ4yOTYgBipCklLOA8pk+zC1bBxcjMJ3JG
	 T+23SjEBldHzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4924B6068D;
	Tue, 29 Dec 2026 23:00:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D379B3F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 23:00:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D0C59605E4
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 23:00:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 29cYPilQmY37 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 23:00:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 924D3605DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.171;
 helo=mail-yw1-f171.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 924D3605DA
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 23:00:34 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b8fd3018cbso57755337b3.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 15:00:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798585233; x=1799190033;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=35kS/5ioOReFIOj2U64KFJXHUjjho+2/FQD5n5n6Sto=;
 b=2GwGLN2QeTJV7Fi5WKMEUD6oMYEBdI9JF7FUHxQJIEYBFkAn1++dyqvzd1QpHZekno
 5MAK6Ot9hA2A+mg+wN6W4kPsvC4BV2/vyjvISvec7TdDk+dqO6x87BREk7Kqe2wf0VBp
 738B7xwO+dze7qkwqPvgJc5scyor/lPeC/A4EvZdYihdKA3r8Iixou6NCXq+fCfMi13i
 CrRINawm7h5xIRo7eM/2K11aKjgOjZxepZnli4CoRkNpNT6RR82yNoU4EJLYUooL+Mer
 nAzbngQ8FkTEWQ27ixS9TNZY/vRRuOuvH15tlP9Ak/fBGDyW3IwFNEcD0tipK4Wxiiox
 5GhA==
X-Gm-Message-State: AB4q+uHueYCZFjjyfjhcnpPJm/4iEwO44g0+x9bFMYR3Hd16Ax2hXewk
 NSQiT82o8DT4E0b7tZMJ87oVBFK1vZ8ePdxIHznZIy/n54aeqzZEy3iA
X-Gm-Gg: AZFdTZdLy8NWu2O8QteAltcYjJNy21CRNIzB2wPF4LBhXrxjyjcqSHqish+f0S0Mip3
 OymGm3rFqkeHqjFZuR8RHdTm4rwPU7ft9bSBaWDG7yLvO8rSSiwgtPGz1QDccEgBNkUl7HSmqZo
 ql8jDV/y3EKr1qnjQ6VdiJQOK9TpOfK+MsTaU9pc4bWMmCi1sHQXbVTqD6p0qdsgfJBk8HSttnH
 xWgK1McRyko4wkf191Ipsa522H4CLODvpQcC/mMGeSWdMd4/2nPI+pqQZx1FplyrmIKGWG3MClU
 UFtq1evAg19M5+NTuAzIUY07Z0YZ/jjvE3PP0n4joOc3cWi19tSWuAXNz8nQwtogwlmyiCx5bSG
 kW9kmoTDqrxJLnOs+wltPcuxoBWzGuvG5Zo/iaVWvEOy/CB8vowZbyG1OY0rCdKaD5TBI+4nNfh
 3wpiei6I0OX3yY52neoNYKeiMeqPO+aFgfqIvyqt0mvI3cc6ijuFJf8W0WaA5P704TK1EMXv1Gf
 CEmfT/6FVfBAqzjVKeXR0u60xoSkQFsP+32c8N3nfCZBlA4ivuB7NAcyy+8UdBEGcNO0dr4DeDK
 grHLk0XIS1mzEFUHxjKKxJYNGwfhXPOhPLACFyf+Zz6qOI3uO3y4i+b6SCgiGkHmyfUPqqDJRNn
 TnFj7RLY4wZPoaz0whrpRRQEnuSCjIco6vg6b3LTqknyuKHuILdl0kS5zlBXmx/RTU2V9ydmFw1
 ICZ7SFnXqE0hLBPbjvwjaw050Vnby39GKtt2bupqytD9jd
X-Received: by 2002:a05:690c:30e:b0:8b9:139f:e474 with SMTP id
 00721157ae682-8b919320a49mr77016587b3.31.1798585233240; 
 Tue, 29 Dec 2026 15:00:33 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b9615e8640sm44633037b3.1.2026.12.29.15.00.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:00:32 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 29 Dec 2026 18:00:30 -0500
Subject: [PATCH iwl-net v2] e1000: fix RTL8201N 100 Mb/s detection on
 CE4100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-e1000-rtl8201n-100mbit-v2-1-ede5cd656454@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WOSw6CMBCGr0Jm7ZhpQSiuvIdhwWOQKhbT1qoh3
 N2CB3D55X/O4NhqdnBMZrActNOTiSB3CbRDbS6MuosMkmQupFTIgojQ+lFJEgYj3RvtsaQDcy9
 6pfIMYvhhudfvrfgM+jWiYQ/VT3DP5sqtX2tX66Cdn+xnuxDEFvi3FgQKVDKjtCgKkVJ58jzW9
 W3fcYBqWZYvKg22PNgAAAA=
X-Change-ID: 20261228-e1000-rtl8201n-100mbit-905eef1f8864
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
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

e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
16-bit register matches, so the MAC is always forced to 10 Mb/s. When
the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
no frame gets through, though the link is reported up at 10 Mb/s.

The RTL8201N updates the speed and duplex bits of BMCR with the
negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. Test them with
BMCR_SPEED100 and BMCR_FULLDPLX from mii.h, and drop the driver's own
RTL_PHY_CTRL_* defines.

Tested on a CE4100 board with an RTL8201N: the link comes up at
100 Mb/s full duplex and passes traffic.

Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Changes in v2:
- Use BMCR_SPEED100 and BMCR_FULLDPLX from mii.h and drop the
  RTL_PHY_CTRL_* defines (Andrew).
- Link to v1: https://patch.msgid.link/20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev
---
 drivers/net/ethernet/intel/e1000/e1000_hw.c | 4 ++--
 drivers/net/ethernet/intel/e1000/e1000_hw.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
index 0e5de52b10670..c018d443b5a6f 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
@@ -1927,12 +1927,12 @@ static s32 e1000_config_mac_to_phy(struct e1000_hw *hw)
 		if (ret_val)
 			return ret_val;
 
-		if (phy_data & RTL_PHY_CTRL_FD)
+		if (phy_data & BMCR_FULLDPLX)
 			ctrl |= E1000_CTRL_FD;
 		else
 			ctrl &= ~E1000_CTRL_FD;
 
-		if (phy_data & RTL_PHY_CTRL_SPD_100)
+		if (phy_data & BMCR_SPEED100)
 			ctrl |= E1000_CTRL_SPD_100;
 		else
 			ctrl |= E1000_CTRL_SPD_10;
diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 95cdd17134e5e..8d134bdd31b45 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -2901,8 +2901,6 @@ struct e1000_host_command_info {
 
 #define RTL8211B_PHY_ID    0x001CC910
 #define RTL8201N_PHY_ID    0x8200
-#define RTL_PHY_CTRL_FD    0x0100 /* Full duplex.0=half; 1=full */
-#define RTL_PHY_CTRL_SPD_100    0x200000 /* Force 100Mb */
 
 /* Bits...
  * 15-5: page

---
base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
change-id: 20261228-e1000-rtl8201n-100mbit-905eef1f8864

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

