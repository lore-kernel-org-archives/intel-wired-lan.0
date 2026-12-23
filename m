Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3383606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 07:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=k/oYfoC4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5sjqxZj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5D2840ACB;
	Wed, 23 Dec 2026 07:55:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m8deooX82vmR; Wed, 23 Dec 2026 07:55:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FB8940AD0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012529;
	b=lhH14OZRoZBa2kuMjlG4y0TbuQUKVzN/kqYEBt+jz/j2x5ZW1z0wp5KMsX9bZ7DRvZ9u
	 1nLLUAERHUjMxLvrAljjswFAExPNunG/n4y8+hYkgdQG/zKmLhy/9j45i7oHxhJy7oHF8
	 o/z/ADDq2sUwMP5IBYh1+2KmcavfgobjEzUxw2TEyGPZB83sY/qAsurOBKbNVoW1DRwEc
	 oaEQ8SAr+lOKCwB2cRZ1VyeLZFKPCxD8uFjzKUHIYl4k2oLTgKkjbXoPafH6Y+2wJlJqu
	 Bt4YD3JEi56QIOGhPM19fYpm+vXW6o2PG/EDaykU6SCuSS6x74zWMG8Xq5b6bt6YhIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012529;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
	b=ecTASCJd1ez42L+6Rph9o2xMHBn1reu3yxquIsxJ1BeokCVMDi6XmH6byh6MAoXW6opT
	 +ePAVbzgqYZh3MZy98YMYpYKjZn5rAK6vE50goAyJt7S+XCXTPFIgQlbAcmFhHj/wS+WE
	 uJ6475CgOKd3WKgAkgklS+4EgS6kMg3aRKpILiwrPOUaHTQ2AB/cxoYQowOgms+zIs5O6
	 yz/IE3UZ8jOJFtcNrs1Pw1qBi3tZf2dGx0qhRGM0PIPwXDS566wyYmICslvg7wwgrrIHA
	 hI4oe1ycW4hTlAnTu3ey4jDC33T6gWgPUyrvHIfFrwRQtzyBhC2huh/OEFDdQSdv48Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5sjqxZj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798012529;
	bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
	h=Subject:From:To:Cc:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=k/oYfoC4FFl08b9pM0d48ibLEi85V5IrvD5xVDKs9aIA85M01vQTd7nqrHo2LnNkJ
	 JF1R6GALtNLoBRaX4Ssox8kVy1IjoqhZVsFjIIp8fL8QqryfmbK37lYLVFQOoc4Tv4
	 +agtEK8kXGAYHPoahosLsgTtyZHFYjHjRrpFbnggZwhb70b2rShA4+paQdg3RFBDSr
	 RFl1zr/N6gdE/H3Wf/XOP3SAleHs0+R4o+chdlctkk1i+5iCLZS2yycDMal93ed60e
	 +Gg2iq64KFri9B99cT5YTbOIIg/O4fk7rnX0UZmUkMg418OtvNL2+jt0Q8ka6rS1E7
	 4sJTpe5ZkHxoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FB8940AD0;
	Wed, 23 Dec 2026 07:55:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D1EF76C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:55:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C39CF40ACB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:55:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RIvi9jOvNg7O for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 07:55:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F08D540AD0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122b; helo=mail-dl1-x122b.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=c5sjqxZj
Received: from mail-dl1-x122b.google.com (mail-dl1-x122b.google.com
 [IPv6:2607:f8b0:4864:20::122b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F08D540AD0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 07:55:26 +0000 (UTC)
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so1530215c88.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798012525; x=1798617325; darn=lists.osuosl.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
 b=c5sjqxZj7WTRK9wC6WdXDWnpUO3p+nXsff2jb1OFuKtqyZqfzgWhORbRRAIIi2sE1V
 6hwGn/+ZQonIw5uto1SMt0RbisdERQUy2RytcJgyq2Bb7W8N7EzI78Il9hNyEJpsqf+j
 yUbOTRR6bq0r5LaTlAwmDi3L71F7h2cHiYaqMtSJsXGIHXsKgHH+2z+UfZ41BMmZEKKF
 6weLHCYK7O6gMR+02j0/+PtOKNXK2DBdllHM5gBxahbSOyxsGx0k/wE6RqZ2z2rhGzSV
 dlRxAOPk69c43JflyJuQUWf83vvg/FUakPLpkgo5xR76aLl7c2ehLQcnG8o7IzpMtkGA
 /3fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798012525; x=1798617325;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
 b=M4BuT/Ye915BT/LaTCbUzOWq/RFmG4pQxWcdyPqu2CuA9a4/oR+0H495ruagbqJ84v
 8nmYS7yRSUx+Iafcs5eovWL983UzmRLaXYv5A+7JwXMG5gB/Tk8s6ibd0jX+ARf0qL3W
 bBUzAnRnMx5x4GUVUOI3j02/8alnHsJ7EQRQEQSF3REBKIXW2zpFm5oNZsdmwpT92eep
 a9nZxZ/8m/2x6p/+z0wyW2UTJebKweXBFBsY9d+9n2z1ZfgBSka3pK+YGRRqoD2PFKvU
 TogHIjQpq9dP3sA2vRDS+9GJ+RxJZOkDdJWEQlW1YHB5GrCxADxiGBUoJvuknsmuXXWM
 AnDA==
X-Forwarded-Encrypted: i=1;
 AL+hErFV0GgDa4Eo01Brql8++4uICtOkWyo2y61UOn58F/fsrKQTJ54cia56UmyrZ6QcE4KUDb7bNPC2x8NwlnOSjM4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFY58BoNS40uAexhbGF7OXujF3lh+LeOKoEGY+g+ju5/q/rQeqK
 3j7MyvhXntw6Ho0U4ArnDS8nPmF/ghkPk4FeogzNbHdixblOPqXM4jnH
X-Gm-Gg: AZFdTZdQjyzi3QxGWnjedTIVZufs1SxwUM5UKB8uf1uO7Kd7Rqo0851xvXGGkzzY/wE
 j4agXuwdtNt1IXOkTsy6QcSw0v6OD+jVxxW2/jq0FjHMuIS/LsaMaWwiCyEoXOiZ/939SGml1G8
 4xTxhgZIXhJG/QcQsuk5swcpCaGuZcmYsrOtgDfL1VId8tDFGAhOkvWpBOc0AJL/hRy1xqY34M5
 H2sW8dKtfRKpDVMgPKIOF2ARVTd8UC9H6qY4Mev1uTy9hlw8JReVw3Zi9Nd1aSfB5VJDylUaVTV
 Cl+fH95GvfY2JXb5JurSak5To+NHJFcxAKo4oqNdKUH0n9ARMOSLVouJu9XorVxgm07OWIeHX39
 fwys59MpIp9X8wHwr6rinhHiNIWA/vQR63lMGz9y/hv9vDMVhyKFWohym4TFL0XEZXCbvFaHOTL
 iHSNI2Ac2mSP0QnJDy7MOHFEZqv85MbqZDaeG/9eMg+NBV5I6nVCmGJxicoVscnFRlRYk3tlMpn
 SDmN4cjKZNyoBwAlaxkoKLzv34FFaWixf2z5tahqXrVMXhXFBLbS94NSv6xIfX/Cm8aRv+w3DZl
 MhwftHuAzHgLQE33AcyBAj0zGNM5S6AoKihyFDAR2WHUq6StZNXBA0H8GtK+bw==
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id
 a92af1059eb24-1c9b80913b4mr4273317c88.13.1798012525397; 
 Tue, 22 Dec 2026 23:55:25 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm40198105c88.5.2026.12.22.23.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:55:25 -0800 (PST)
Subject: [PATCH iwl-net] ixgbe: release PCI resources when devlink allocation
 fails in probe
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:55:18 +0000
Message-ID: <179801251857.3138179.5550762032080124813@gmail.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

If ixgbe_allocate_devlink() fails in ixgbe_probe(), the device has already
been enabled with pci_enable_device_mem() and its regions requested with
pci_request_mem_regions(). The error path jumps to err_devlink, which sits
below pci_release_mem_regions() in the unwind ladder, so the regions stay
claimed. In addition, 'adapter' holds an ERR_PTR at this point, so the 'if
(!adapter || disable_dev)' check before pci_disable_device() is false and
the device stays enabled.

A later probe or rebind of the same device then fails in
pci_request_mem_regions() with -EBUSY.

Clear 'adapter' on the failure and move the err_devlink label above
pci_release_mem_regions(), so that both the regions are released and the
device is disabled. The err_pci_reg and err_dma paths still land below it,
as before.

Fixes: a0285236ab93 ("ixgbe: add initial devlink support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ixgbe_probe() (ixgbe_main.c:11612-11615): pci_enable_device_mem() and pci_request_mem_regions() succeed, ixgbe_allocate_devlink() returns ERR_PTR(-ENOMEM) when devlink_alloc() fails; goto err_devlink lands at ixgbe_main.c:12072, below pci_release_mem_regions() (12071), and pci_disable_device() is skipped because adapter is an ERR_PTR (non-NULL) and disable_dev is false.
    
    Similar fixes:
    - 85308d999c4b ixgbe: fix memory leak and use-after-free in ixgbe_recovery_probe() (recent ixgbe devlink/probe unwind fix)
    - The existing err_pci_reg/err_dma labels show the intended order: release regions, then disable the device when adapter is NULL.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee13..b12865db644b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -11612,6 +11612,7 @@ static int ixgbe_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	adapter = ixgbe_allocate_devlink(&pdev->dev);
 	if (IS_ERR(adapter)) {
 		err = PTR_ERR(adapter);
+		adapter = NULL;
 		goto err_devlink;
 	}
 
@@ -12068,8 +12069,8 @@ static int ixgbe_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	free_netdev(netdev);
 err_alloc_etherdev:
 	devlink_free(adapter->devlink);
-	pci_release_mem_regions(pdev);
 err_devlink:
+	pci_release_mem_regions(pdev);
 err_pci_reg:
 err_dma:
 	if (!adapter || disable_dev)
-- 
2.43.0

