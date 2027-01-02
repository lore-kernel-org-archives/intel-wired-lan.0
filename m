Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7BE606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 08:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DYyDx4lw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97EBB8098A;
	Sat,  2 Jan 2027 08:34:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fX2hmHQC1ZV7; Sat,  2 Jan 2027 08:34:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D729F808AF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798878893;
	b=O08IQWkOe3k9yQLlcVAVeNnZWP8GdQQKo6olOfe6Z0kXYkLeP5NAKqbbCVo+VChu620H
	 gtepb5scmwvrt4wZVjbLir9APXrNGQSSucTvqC638FwZyMcFQvxkKSVBG27P2gnm5xdy+
	 ZYHcKvnZ3GLD3o/T47pIBvAJfot042dwoqSws/Q45YfKYRzyCct52AvcQhobKZT8bUKjS
	 Zx2sT2LniAeWgzcLwyY96i5QoYyNRQ4ZtZVkxMwaUiOLZoGAYD6c9X7pz84ZC0+uf1vt3
	 0rJzwy0jl93EAtF36rE4vrvSqKy678nehMbhJ+7k1l1rG+qLpAdwlzRf3JCPhqW7wCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798878893;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:Message-Id:From:Date:Subject:To:Cc:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=A50TxFwR8m0H39T+QtGp3xquHWlMUkYK9L2VwGxSVDk=;
	b=PA2chflj6tgGKzD/pEcMLKlb3PMDFYBxHktwbWLb/lj7ledFtvjdBq34uYsN96qjK5dL
	 0cMuOT+0WtgDnCLh50FLAbtNcM4N9jnTIt2ZrAx4FmIvK0OUVTA9tPKXfBnX/15cXESkQ
	 v19xnE5jv2ZuE/KxJPiWBrVKtYogUR0mIeYZgqgQidTJSKXWHO8pXfmCMTs6rU4y+utCk
	 5yuZV4zNNkYS4xYyK3XzBBHowPaKOWCRI8ojuMEPqmuGW11wYef5wvMcKlzkRoyXJ8t55
	 G4FGRzExVMEiD8Tlxcdz5qIxDWyC2vGzUauXZM+oH2TGjCk8Vf0rdFi0emYvO5X5QFQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798878893;
	bh=A50TxFwR8m0H39T+QtGp3xquHWlMUkYK9L2VwGxSVDk=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DYyDx4lwETITXXhOb+mO27EFd61d6LGqZRVVx5SBFuhqzk0Z+BP8TIlejVT3ouejw
	 pNcTztHzjs5EsHugiIRgPHsm3AF/NwphwT5TtZYnVHU9xtk4XYT/dAX92XI0TzlGDE
	 tmfBhQ0fsvgazp0Droyp3OwZmpqkvrZslPsTGHxRwz7/gHb43j27QEcNjAioSVKmey
	 V097tz/ziIgwIAycMQ6VNLqHAFyiRZk0k7LUol3onweClFj5DZ5RTC9t0hjalH5PXq
	 QhxlfU6nK4pY5Qge4oRzcs8BmvbDrMsialOfFbhUDAdPu2aNzq9nByZRuVkp+ac1bY
	 CRaJMOYcIMCsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D729F808AF;
	Sat,  2 Jan 2027 08:34:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 39298158
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:34:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F13C400C7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jTTWNpgWd8GF for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 08:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 27546400B7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:fff3:b8::104"
X-Greylist: delayed 1179 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 02 Jan 2027 08:34:50 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=wunner.de
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:fff3:b8::104; helo=mailout3.hostsharing.net;
 envelope-from=lukas@wunner.de; receiver=<UNKNOWN> 
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net
 [IPv6:2a01:4f8:fff3:b8::104])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 27546400B7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 08:34:49 +0000 (UTC)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
 client-signature ECDSA (secp384r1) client-digest SHA384)
 (Client CN "*.hostsharing.net",
 Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
 by mailout3.hostsharing.net (Postfix) with ESMTPS id F144BC96;
 Sat, 02 Jan 2027 09:15:06 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
 id BE4BF610D385; Sat,  2 Jan 2027 09:15:06 +0100 (CET)
Message-Id: <dc5ca30e9700d3758a141b5d1434d7cf5efdf5da.1798877416.git.lukas@wunner.de>
From: Lukas Wunner <lukas@wunner.de>
Date: Sat, 2 Jan 2027 09:15:06 +0100
Subject: [PATCH iwl-next] igb: Deduplicate PCI state restoration on resume
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Commit 1fb3a7a75e2e ("igb: Fix an issue that PME is not enabled during
runtime suspend") removed the invocation of pci_save_state() from the
igb driver's suspend code path.  This tells the PCI core that it (and
not the driver) is responsible for saving and restoring state.

The commit neglected to also remove the accompanying invocation of
pci_set_power_state().  This was later made up for by commit
dabb8338be53 ("igb: Fix WARN_ONCE on runtime suspend").

The commit further neglected to remove calls to pci_restore_state() and
pci_set_power_state() from the resume code paths.  They're superfluous
because they duplicate what the PCI core has already done.  Remove them.

Signed-off-by: Lukas Wunner <lukas@wunner.de>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index b2efa0a..5a9bc6d 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -9602,9 +9602,6 @@ static int __igb_resume(struct device *dev, bool rpm)
 	struct e1000_hw *hw = &adapter->hw;
 	u32 err, val;
 
-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (!pci_device_is_present(pdev))
 		return -ENODEV;
 	err = pci_enable_device_mem(pdev);
-- 
2.53.0

