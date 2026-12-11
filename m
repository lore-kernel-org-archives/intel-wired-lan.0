Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF09606A688
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 16:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fjvt4SZs;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U7NhzwTE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85FEB810A8;
	Fri, 11 Dec 2026 16:30:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mOPi_FiyaBmL; Fri, 11 Dec 2026 16:30:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1435E810BC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797006615;
	b=l3/ADjt2l3A3+A9BohxIybonHPgXq/yu7b5L+G43sf/7UqLjnBXVCBrjBHwEcWxyTOxP
	 AHLCTiEARDXa6S4a9JHRx3TW0IZskgDowcA9p4+AA1HTPaCi6gIQglVz38e+lK9mbMlua
	 z9oRvYijW+GkyM/60yefjWwxPJQI9SvzKJai+5XjqcjH4+OE1B2MXGYYSP0A8ZLlKRijc
	 /hG6J6Cu5odfg5Q12NGm0ju6+3eXJZZW9kqFA/NZFHsW7eIXrwhNc83NzHkfA9SEpDA7J
	 tJGPT4Po+JEO2Xzdfrg20acuM0SXKEqC01+h4ZtceEC6SG+SpeX/NYi1gF5ecz+iFrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797006615;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=s155imQXPK9jLKvdrTJPpYV8h15tomzRyTXS8gbWuTE=;
	b=Iwwk4QcppI273TFyUiZt9jhkWsZ8Wh+mQAvQ8PcfGyHeasjfZ/AacU/brr8TNKJdcyut
	 FpNZrj8pxFBqQoOKODYaYGKpQCOqF8D5ZpL1BZCVk407/IK6Lse2gOcTpzzj6ma/c5LnB
	 jZbamMLAZKEGomHl6zyRoZrdxcofCvCXrsk6DQP601ZKAvbfwa7wdtbUiYXXWgPBQXAIP
	 3TiPSSO+UBf0iZK4asP/tz0PHcmUT4vJ7+24fZ6F9MhqMTAyajK3l4pIqCsWE15qGSNQq
	 bbJRxovpkUbGt2N7DTpSODaI6VnezmQv1QRp8aWWQCKJyX8xIjWB8eEuBNW2epRm2XA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U7NhzwTE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797006615;
	bh=s155imQXPK9jLKvdrTJPpYV8h15tomzRyTXS8gbWuTE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fjvt4SZsL0P8MKmRp1nsc28J/3rrSPTbJu7V98p5sO9Tdi6XQo/+mwdCGwVhoglJH
	 F4rCH4ogPM+vfjyfoVfaASvO/bxecR9Mt4tZP7Ue7D5kXCDR8riqxxtDD9SPVQLjXj
	 AoUU8MbeiTp0R+FzBkttoIFz+LccbLw7dnKAGtk+4I7wL5WiQKzRw4fmomuSSAM71L
	 tQd0mFwg7U7QBsmHcVlqmyXvnfxqbfxRVYTRyPMqlt+OYyJBT9OFeG2Ox0VTYM6OCN
	 ESzbh9ApTE3lHIfQjFCfIxiznbhNZqKM9NnqI/EHXvizNcMmrFEYkRrDBcWLBYqAEx
	 7KEIWlFJXC+Zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1435E810BC;
	Fri, 11 Dec 2026 16:30:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C97472FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:34:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AB7B980E21
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:34:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QnZl2JVpSz1y for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 09:34:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 299F080E1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=45.254.49.198
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.254.49.198;
 helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=stu.pku.edu.cn
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn
 header.a=rsa-sha256 header.s=default header.b=U7NhzwTE
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 299F080E1A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:34:35 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7096fd334;
 Fri, 11 Dec 2026 17:34:32 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] e100: create the command block pool before
 register_netdev()
Date: Fri, 11 Dec 2026 17:34:30 +0800
Message-ID: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26474488003a1kunm08ba54fdd1777
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTxkeVh1LQk0dSUsYTUwYQ1YeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=U7NhzwTE4tm5NjeknweLkM+nMTTtfR8y7aHe5yGXU2SvT5MJaP3vnO9PE5+dfr27OuJ1LAFZLrKYX44L4PGlO/DTy0vqrs51RHPPhaP07lfDbn+LE9md537GXDQ6C3VTojpy8ISHzxdqTZ+4YtJh1cDQUhMB97SlFrPPOyO78Dw=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=s155imQXPK9jLKvdrTJPpYV8h15tomzRyTXS8gbWuTE=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Fri, 11 Dec 2026 16:30:13 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

e100_probe() registers the net device and creates nic->cbs_pool with
dma_pool_create() afterwards.  register_netdev() publishes the device in
sysfs and releases RTNL before it returns, so the interface can be brought
up while probe() is still between those two calls.

e100_open() then runs e100_up() -> e100_alloc_cbs(), which passes the
still-NULL nic->cbs_pool to dma_pool_zalloc().  dma_pool_alloc() takes
pool->lock without checking the pointer, so enabling the interface in that
window dereferences a NULL pointer.

Found by a static analysis of probe() ordering in network drivers.

Create the pool before registering the device.  If registration fails,
destroy the pool instead of unregistering a device that was never
registered.

The crash seen when the device is brought up during the window:

 Oops: general protection fault, probably for non-canonical address
 0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
 KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
 RIP: 0010:kasan_byte_accessible+0x15/0x30
 Call Trace:
  <TASK>
  dma_pool_alloc+0x66/0x400
  e100_alloc_cbs+0xe6/0x260
  e100_up.part.0+0x17/0x1e0
  e100_open+0x50/0x90
  __dev_open+0x231/0x460
  __dev_change_flags+0x2e9/0x390
  flags_store+0x11e/0x150
  </TASK>

Fixes: 98468efddb10 ("e100: Use pci pool to work around GFP_ATOMIC order 5 memory allocation failure")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a Linux 7.3 debug kernel (KASAN and LOCKDEP enabled) with QEMU's
i82557b NIC: rebinding the device while the register_netdev() return path is
delayed with kprobe_widen and then writing IFF_UP through the sysfs flags file
produced "Oops: general protection fault, probably for non-canonical address
0xdffffc0000000005" and "KASAN: null-ptr-deref in range
[0x0000000000000028-0x000000000000002f]" with dma_pool_alloc, e100_alloc_cbs,
e100_up and e100_open in the call trace, in 3/3 runs.  The report is raised by
the KASAN check on spin_lock(&pool->lock) at RIP kasan_byte_accessible.
e100 is built into that kernel, so the patched module could not be loaded to
rerun the trigger; the changed file builds with W=1 and default flags without
new warnings and checkpatch --strict is clean.
 drivers/net/ethernet/intel/e100.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..27232358e65e 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -2945,10 +2945,6 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	pci_pme_active(pdev, false);
 
 	strcpy(netdev->name, "eth%d");
-	if ((err = register_netdev(netdev))) {
-		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborting\n");
-		goto err_out_free;
-	}
 	nic->cbs_pool = dma_pool_create(netdev->name,
 			   &nic->pdev->dev,
 			   nic->params.cbs.max * sizeof(struct cb),
@@ -2957,6 +2953,11 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (!nic->cbs_pool) {
 		netif_err(nic, probe, nic->netdev, "Cannot create DMA pool, aborting\n");
 		err = -ENOMEM;
+		goto err_out_free;
+	}
+	err = register_netdev(netdev);
+	if (err) {
+		netif_err(nic, probe, nic->netdev, "Cannot register net device, aborting\n");
 		goto err_out_pool;
 	}
 	netif_info(nic, probe, nic->netdev,
@@ -2967,7 +2968,8 @@ static int e100_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	return 0;
 
 err_out_pool:
-	unregister_netdev(netdev);
+	dma_pool_destroy(nic->cbs_pool);
+	nic->cbs_pool = NULL;
 err_out_free:
 	e100_free(nic);
 err_out_iounmap:
-- 
2.43.0

