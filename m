Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD28606A32F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 16:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=F0D6pTqB;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JXtD1IsS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8631860850;
	Mon, 14 Dec 2026 16:23:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L22snolmuhcM; Mon, 14 Dec 2026 16:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 219B4605F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797265417;
	b=SAKzXyUT/6LJUgWtZ0T/hq7UWlolzr1TsDwnPWFndUh/CX1di2WZgY+Lk9udMaqDaBbd
	 pDwuR4tTn0p/fLOpt0VpHSLNORx5eFnlZhXQh2KQWikTN18NMOBqc3u6/KwDkO05RFOWh
	 8kce5PZ7hdu42z33tM4n5gl67XNUjLcc9UVfUMBVLVy9Hi4f2lpZNVMO1mid6+kleIUyN
	 T+FQfCDx+DC/QU5d2k6WOOQSxOXLDv1KKZuMfw1KH6HcpTzZ9ZCReVQS7uldPRAiuxBKa
	 arZOhFftvDXvj6ez0ffgHSHBlhKoo9zRMG9YitOpIHua9JIPEI9F8iWV5atSMonI9XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797265417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QqCLwlFYpuNb1lIg0U88LLkIEKesjHOhMKWKyfJLLXc=;
	b=MQ/FBHsXdN0PWDgwHSbSSEvJd7RIl6kN6gV7NElA+c1LXJ31v0Ntye0gTmD0L2v6iPvq
	 T0hDYHFxEXTpP4p31JT4OtCmS1zMam54y5t5eb+mJkMmbuCuRFAVHqzqHp3c1dzJcN433
	 QbQnepwxmju9YkfAbjw4SMJRyBsCxH1QkNOKDSa8XUZBHM5yI/hKC3k0nmNKhargR8WzV
	 xFF/pLJSIK76+am+CN3EXDHeQ9cv5zlrBzR88tDiHBYU/vvZAgdxLDGIpY6QCcLjoxQO3
	 BcuomiH54Q9p9ey+AZ8DWoxv5x+N8qdsPqBXNDN1rBZG6s+9b7fu81MBV9hakuJiljA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797265417;
	bh=QqCLwlFYpuNb1lIg0U88LLkIEKesjHOhMKWKyfJLLXc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=F0D6pTqBthGD+v9pRB4J1BQNvaizKfmYsuC7FdUU6GOZQ+2+75ue0peOqZgu+j/eW
	 m7aRU/Wb9fvXa3U7DQU+u1/BMGdzrGolJW02HXbNVYjpED/Az76NTs0KldCJlXIwSz
	 U3ZyoTtGKBVXdc/s4oqoY4Wff62+E0cYOlpYiKBKcHCgv9y15NzTdfXQ4IYPzJM3aH
	 9FSjh/CmsQzKxChO814TfBZMKIUeay5pqIXbGi8CKcQvU5HTuwVxH06BrTfFzoYZGA
	 gD0hNaXeDrTVmmYrom6gqa0s3L5c/NY8X3KbtWzL8CiehQ1eI1KNhB7WSQVrISipTL
	 NFcoUFvmCafQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 219B4605F3;
	Mon, 14 Dec 2026 16:23:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA8664AB
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 13:29:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C0CE780D2C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 13:29:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ak35uY-TD8Vg for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 13:29:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2433D80E96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=117.135.210.3
X-Greylist: delayed 151 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 14 Dec 2026 13:29:29 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=JXtD1IsS
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.3;
 helo=m16.mail.163.com; envelope-from=zihengw03@163.com; receiver=<UNKNOWN> 
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2433D80E96
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 13:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Qq
 CLwlFYpuNb1lIg0U88LLkIEKesjHOhMKWKyfJLLXc=; b=JXtD1IsSfIMCrtDz2l
 oZYWQ/r1edHBoihKkJejPPQ/tw7p9BYs49u43WqAMPoHcEP4C0JXHTEbXPXaxipr
 OxEGEt6pEsSZMS5AyDufp2/r8/EQ8GJoQsE5Wk+ns6TH9O5f3Uh3s3d7a23V9bgU
 DUQyRyRA6lWx8bVH2RHO72wEE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wC3lhJ97h9riGGlOg--.8191S2; 
 Mon, 14 Dec 2026 21:26:22 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net] e1000e: clear buffer_info on ring setup failure and guard
 ring free
Date: Mon, 14 Dec 2026 21:26:21 +0800
Message-ID: <20261214132621.227871-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wC3lhJ97h9riGGlOg--.8191S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr1xWw4Dur43GF1rKF43Awb_yoW5ury7pr
 WFgrWUJw10vrnrGrsrGFWrAFn5Aa15A3s5WFy2ywna9rWfAFy0qFyDAryj9ryUurn7W348
 tr15Zw1xCFyDWwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGhFxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h59zWsf7n6GOgAA3Y
X-Mailman-Approved-At: Mon, 14 Dec 2026 16:23:35 +0000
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In e1000e_setup_tx_resources() and e1000e_setup_rx_resources(), the
err path vfree()s ring->buffer_info without clearing the pointer to NULL.
The ethtool offline self-test calls e1000e_open() without checking its
return value and later calls e1000e_close(), which invokes
e1000e_free_tx_resources() and e1000e_free_rx_resources(), causing
use-after-free accesses and a double vfree() on buffer_info (or NULL
dereference if guarded without checking buffer_info/desc).

Set buffer_info to NULL after vfree() in both setup error paths, and
guard buffer_info and desc cleanup in e1000e_free_tx_resources() and
e1000e_free_rx_resources().

Compile-tested only on x86_64.

Fixes: bc7f75fa9788 ("[E1000E]: New pci-express e1000 driver (currently for ICH9 devices only)")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 39 ++++++++++++++++++------------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..36714aea8f6b 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -2370,6 +2370,7 @@ int e1000e_setup_tx_resources(struct e1000_ring *tx_ring)
 	return 0;
 err:
 	vfree(tx_ring->buffer_info);
+	tx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the transmit descriptor ring\n");
 	return err;
 }
@@ -2422,6 +2423,7 @@ err_pages:
 	}
 err:
 	vfree(rx_ring->buffer_info);
+	rx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the receive descriptor ring\n");
 	return err;
 }
@@ -2463,14 +2465,17 @@ void e1000e_free_tx_resources(struct e1000_ring *tx_ring)
 	struct e1000_adapter *adapter = tx_ring->adapter;
 	struct pci_dev *pdev = adapter->pdev;
 
-	e1000_clean_tx_ring(tx_ring);
-
-	vfree(tx_ring->buffer_info);
-	tx_ring->buffer_info = NULL;
+	if (tx_ring->buffer_info) {
+		e1000_clean_tx_ring(tx_ring);
+		vfree(tx_ring->buffer_info);
+		tx_ring->buffer_info = NULL;
+	}
 
-	dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
-			  tx_ring->dma);
-	tx_ring->desc = NULL;
+	if (tx_ring->desc) {
+		dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
+				  tx_ring->dma);
+		tx_ring->desc = NULL;
+	}
 }
 
 /**
@@ -2485,17 +2490,21 @@ void e1000e_free_rx_resources(struct e1000_ring *rx_ring)
 	struct pci_dev *pdev = adapter->pdev;
 	int i;
 
-	e1000_clean_rx_ring(rx_ring);
+	if (rx_ring->buffer_info) {
+		e1000_clean_rx_ring(rx_ring);
 
-	for (i = 0; i < rx_ring->count; i++)
-		kfree(rx_ring->buffer_info[i].ps_pages);
+		for (i = 0; i < rx_ring->count; i++)
+			kfree(rx_ring->buffer_info[i].ps_pages);
 
-	vfree(rx_ring->buffer_info);
-	rx_ring->buffer_info = NULL;
+		vfree(rx_ring->buffer_info);
+		rx_ring->buffer_info = NULL;
+	}
 
-	dma_free_coherent(&pdev->dev, rx_ring->size, rx_ring->desc,
-			  rx_ring->dma);
-	rx_ring->desc = NULL;
+	if (rx_ring->desc) {
+		dma_free_coherent(&pdev->dev, rx_ring->size, rx_ring->desc,
+				  rx_ring->dma);
+		rx_ring->desc = NULL;
+	}
 }
 
 /**
-- 
2.43.0

base-commit: 45bacdddb52a72fa32f4e46eb00b5f4219c46d97

