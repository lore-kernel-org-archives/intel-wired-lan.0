Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89119606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 08:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OsRGTD6j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54EA480971;
	Sat,  2 Jan 2027 08:30:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5O-Jgxy1xRyr; Sat,  2 Jan 2027 08:30:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 11C2B808AF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798878626;
	b=ZGzwSmDAOCUuoCL1Buh4cM+xdmDotvnYN+Qg7KoUCGDM4fypcHPOfliMEYpB6jxtAE1x
	 OyWL615kxPi9lvVCt9IHBULgeLXA5mn23OQVSkh56/wdJnAj99DDFOPI4SBxszSXTrT5R
	 KULm1x86z6PDG4tvJX5BAPCnTAwLZ2v3XhEx/b6XJH/RuS6JVa1+yuFQfXNJ9OGqPC4Ua
	 rqXexwhzab/YRGU4wGKVECwrH4leJa9qHfi+eQE4cHsb92vUWFbyXyrnz2Qqd/LtydGHm
	 H55EQUVxbJ9BzsAAQ7tpZLxYR3cPp0CjEfKfCVAD71bjHIXCiP9PAW6A+melKBqIJLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798878626;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Message-Id:From:Date:Subject:To:Cc:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i+wFNL2kkAg33jbyW0Z6WP8+1CLw5uqtWFrUItPZ8/w=;
	b=Eq9mAR1oPzs/kl19flIUaudtNxcCOrXHE1lXoc9IRD9Vmb0ksIdJA6oK447gd1xs2iqu
	 W9gxMoyhk11z7fqFstWJNzUwT08JmwJuxNda6QQYSRbWlXuoeNR0EfRTUV+qJ6dssq6JP
	 roca0519c4Q2q2WWNjkfJ+H9MKxS0wFrGoLvCYX+4ZSVZtNAR+i5+Evduo8yuq2PRZAD5
	 X2wLfNUIsVMVawCNjOXa0jXhYFcCtdrW0A+oHGY5fz3zc2WN/zWTKANmVO+HOm9sWXGyg
	 A5syRH4tdHjYzs8AwvACpBAPE5LEYDHEol7X73PVMvT108mwLJtmTZlhyOlnZmLTYpA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=wunner.de;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798878626;
	bh=i+wFNL2kkAg33jbyW0Z6WP8+1CLw5uqtWFrUItPZ8/w=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OsRGTD6jlb9T2etVcfhqle/P1B0AUal41eKQgCdQq9o37F3cmfUFabMyjs0lCaQoi
	 zB/krm6mhWt71bw+0FcJ9/+vRWOiZhIh9hDztljS793CO2msT/i3N66qTeojhIlWvJ
	 iPTGZmnvYrfsuQgZsf3FqXqIWYoVMQVyyPE+SPk30wh58GQhjJ53w1V3D26w2l54Jv
	 ee3aL9dYVpOoWOOuq4xdPm3rClyPEFhvEbCZpHYG2q/7LHtChqHkL/aL7fybNDwf1x
	 JuH1QfsKxqhb33WtmvgvAJPcbQNbkVFbVBwE4FUIaVUCMOGci67LNmG/5R5FzbLEP3
	 YyWmOwi1KOFcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11C2B808AF;
	Sat,  2 Jan 2027 08:30:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53382D7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:30:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 43F54808AF
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:30:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SXOAVk57VPA for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 08:30:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7575D808A6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=83.223.95.204
X-Greylist: delayed 461 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 02 Jan 2027 08:30:20 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=wunner.de
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.223.95.204;
 helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de;
 receiver=<UNKNOWN> 
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net
 [83.223.95.204])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7575D808A6
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:30:20 +0000 (UTC)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
 client-signature ECDSA (secp384r1) client-digest SHA384)
 (Client CN "*.hostsharing.net",
 Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
 by mailout1.hostsharing.net (Postfix) with ESMTPS id D21804B36;
 Sat, 02 Jan 2027 09:22:35 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
 id BE77D610D385; Sat,  2 Jan 2027 09:22:35 +0100 (CET)
Message-Id: <7a2194b6e30cf5b54d5229ebaccf0039ea726b54.1798877856.git.lukas@wunner.de>
From: Lukas Wunner <lukas@wunner.de>
Date: Sat, 2 Jan 2027 09:22:36 +0100
Subject: [PATCH iwl-next] igc: Deduplicate PCI state restoration on resume
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The igc driver does not call pci_save_state() in its suspend code path.
This tells the PCI core that it (and not the driver) is responsible for
saving and restoring state as well as handling the device's power state.

However the driver's resume code path calls pci_restore_state() and
pci_set_power_state(), which is superfluous because it duplicates what
the PCI core has already done.  Remove the calls.

It seems this was incorrectly copy-pasted from the igb driver by commit
9513d2a5dc7f ("igc: Add legacy power management support").

Signed-off-by: Lukas Wunner <lukas@wunner.de>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index a3b153b..995cc4b 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -7543,9 +7543,6 @@ static int __igc_resume(struct device *dev, bool rpm)
 	struct igc_hw *hw = &adapter->hw;
 	u32 err, val;
 
-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (!pci_device_is_present(pdev))
 		return -ENODEV;
 	err = pci_enable_device_mem(pdev);
-- 
2.53.0

