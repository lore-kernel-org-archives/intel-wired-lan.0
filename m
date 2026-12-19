Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7E8606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 02:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hzSV4Hj4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9V9PZ1+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AA2E82542;
	Sat, 19 Dec 2026 02:43:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i5wd1l8J77W7; Sat, 19 Dec 2026 02:43:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29A58824D4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797648223;
	b=K8qtwdHGNnj1asXMiCvc0r/IU+gpQ7w2RxEaqzH0YyNojDvVQA2v5jgQu2MRMG/RZ6mR
	 424H9a6xJT0tgwP6yzUDfQ8OZw3gaQeVL+GLPT093vaNQE1kbdEywC7ZdVP+Q3KqPerwn
	 9cAuShXXeezMxlBRWNq735TemS3vot3i2oqyxY3uWhHa71jbtMPtWk85KFbKdMczWg9tF
	 XuKs/NGnOZU2pYjJgdzn/woPhCI9bPVm3kYt9DiOo1EFXSCX41ph2GwujvQT4LCvUsk0E
	 F4HiuverBlJmOCIoHbnl3jXAxdLfFrDWNQhkUzJPVtZF0MwD3E9qbBFeascydmRD/RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797648223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
	b=k/jDCYFtynwd+wntEIt17TBGr9wAyt861FPRuzAqgl9fDErpjNFDei2KaX6q0aYjRsy4
	 kWjauNiWxSFlkkcG/yzokRmUPHNQYgFJ31Op+ATlhA9DQpbpb+vtdm2UpKJfaigaXFeix
	 4/5iFDnWnHSt2xW/DPlzdwNS0yLC6WNqrEu5P0ztXj+Wz5JJMgwpM/uTtV2h2j9cJLkHw
	 wpwV4tC8S8mfg/6mDweJcv6jtdk6M2NYiVabz0HCVY9pCTZf14iDBl3VGvihsAlhRbe/8
	 6WaQL+4eGUnUeN/bs19FwMklC+VRgEkB5OX+m0eTBUJ2w93Ttd2+8G+sp2rKWh5NEIw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797648223;
	bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hzSV4Hj4pvB9gVL2x7njV4mb47AQR4VeiApJwxx5Swgr+s3ZIG77NYORIGYV46Q53
	 JVrq9XQNTJjGmp/7/kiDC4+Cjl3rsJoFz4HG+Sd4Q2832yMpxarqHGXmQPC+XNEe4Y
	 GpmTeIixoFHg17ZgNGtEblZDhAmjO/k+pKoaeM6rNih3L+pvI57Ju2WykVyFZlklYr
	 XLQ95fYaMHoXP0V1ic01nnL4jEe2XFRFekLVogsMOI5UePLDL+MJ4AlcDJmylhd1Jw
	 oUNpNACfmb7RQb6t9TOnqlfzSIIk6sg2tmgcwSql4ugatAzV+wXrzPtE6zcs46WTTq
	 xi84OWN89ikaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29A58824D4;
	Sat, 19 Dec 2026 02:43:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2267F6C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 02:43:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1F29440D2E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 02:43:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JqEwrfstibcl for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 02:43:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2063840D01
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com;
 envelope-from=0xbeac@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=t9V9PZ1+
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com
 [IPv6:2607:f8b0:4864:20::102c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2063840D01
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 02:43:39 +0000 (UTC)
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so1502445a91.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 18:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648219; x=1798253019; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
 b=t9V9PZ1+yLNmNA/bKmpDnXdGO6dtnkklUZt9LfMnOvHkztn7j6hV77OfzIHJc4/Zfh
 C1kUq2v9zVKoq5w9q43LjhD3Ov4QyQSUvN2cJc7gtsA8macb4HpSdoVXhhpIyvBcLOj/
 i+9tHuRoU6Yd/9emJ4zuQ2lAqUU+2IIgxIrCCW9d4u/jsAIdO+O847Oy0gus2kMENvOt
 2GR5jkKReUqLiqA7u4F/4DbVXOucMTwe9ZS9Hb91/4YkajrwX6mXRD+2G/Vehz/nR7ml
 XrOYDE7TteLgl62nejh/1b6/dIjXUpR7nU48WBDDJQgtkE5CIRAEAcdGd1SxTcchytNq
 H2gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648219; x=1798253019;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
 b=ZPxM3JWhPrZ8UUNXdfACime8OlJfe8M63kqpDKADeB5HU6mGtji3SScNe2Uq0YIQ/d
 6NxwqtRSBxi5E8IU51gEo8qeFGxoHKF9fDXsX4rwJsgniCB0HWxsPwzIgKpwJUlP7Mw9
 FB9pPWN6zPAPut54hxSQ3UrwKk/95e0nVdPCuinZRdswwD9keo42o0/U9tT604IQdrxw
 YjYywWe7Y80xphMP+IalnuFB68Vb+o/0uFmkwUwDzALZdVvZZ94W8Trpz+m456c8zbAY
 ELmr10yBCHQFxAWLP/bM98orayRjzGvFcgikIDyAv2uY62pvSCmSzgrqlyweEDHOWPDd
 /W3g==
X-Gm-Message-State: AB4q+uGKis48/31gzbTqVNpg1NW4AExGPHjV1wME5/u1VevMtiQT36xb
 9ftWF+T4YLzXIfw1WFVmX+vFlG0grMMadqFaK//XxJ9clZlDGR0ns4QN
X-Gm-Gg: AZFdTZestSP6nKGUWKVGzNcoTAb4wjzuOxfm8b+KJM8INV2KPQj/scpPTIJ3ZxD181i
 wQ9jSBiEMsiSWGfq7eZzt9ddzWNmqLgR72hd+1q5Rq/RyLgVXlfpxoS+JhljHnqWqJAq5qHh8f/
 5RZJUWGr9KLgrLAjstoDbq2W69JpUWwbMpkA/dp+4G94Kslw1uD1+MKyaEBSU9BgLSmaClLo7dd
 rCMGaj9RFESjupbBMjy9S6NU/52DRjB7JJ4I6QdJKNEzBOfyfOaUGSdQb1MDgui/8sbcknWspPS
 51/ykLQKkZTfkuuOaDndA7dCpb2bG23Zyf6On2nv6SiOrPcSbO0KqiVtVX/QQU2N47JfiR/Ifgv
 ik+oaEPjU3U3ydihBpqdzuX4duA5BeEGWpZdehw8iKWqNRX9T8lFR9YgiKfk+T4PLMbJdVtcrtT
 27REZIpBRFvUi03XST8rKIxN0n5rYufJheVVQnoeVtuptwmBn0sJcyXEo99McR+q3MiudVWsGR2
 pXQOUZq3vhMqM7teWoh/WF/DlrQjDmichtgD4WgCQgIIztTAKZi2glJDPynvkbimh+Do33Qnor5
 /VoF/oG/zldX/MpsFFIbUwR0w/w5DPfD4v8Jvr1Z6wgYBF8ZY2poTqFQsaZHtPZ7UvVf1d5sBIV
 UYW3EejP5dPnOQQ==
X-Received: by 2002:a17:90b:1d09:b0:3b4:ac3:8af2 with SMTP id
 98e67ed59e1d1-3b9b405b58amr363124a91.27.1797648219007; 
 Fri, 18 Dec 2026 18:43:39 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com.
 [58.152.46.78]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246264330sm152366b3a.32.2026.12.18.18.43.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:43:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear
 tx_buffer_info
Date: Sat, 19 Dec 2026 10:43:31 +0800
Message-ID: <20261219024331.2242918-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When igc_request_msix() fails in igc_request_irq(), the driver frees the
Tx and Rx rings, falls back to MSI interrupts, and calls
igc_setup_all_tx_resources() and igc_setup_all_rx_resources() without
checking their return values. If ring reallocation fails (for example,
dma_alloc_coherent() returns NULL), igc_setup_tx_resources() also leaves
tx_ring->tx_buffer_info dangling after vfree(), and __igc_open() proceeds
or unwinds into err_req_irq, freeing the rings again and causing a
double vfree(), NULL pointer dereference, and vmalloc out-of-bounds
write in igc_clean_tx_ring():

  BUG: KASAN: vmalloc-out-of-bounds in igc_clean_tx_ring
  Call Trace:
   __asan_memset
   igc_clean_tx_ring
   igc_free_tx_resources

Move the MSI-X to MSI fallback from igc_request_irq() into __igc_open()
so ring allocation and teardown remain in the same function and reuse its
existing unwind paths, and clear tx_ring->tx_buffer_info after vfree()
in igc_setup_tx_resources() to match igc_setup_rx_resources().

Fixes: 13b5b7fd6a4a ("igc: Add support for Tx/Rx rings")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Move MSI-X to MSI fallback from igc_request_irq() into __igc_open() and
  drop the extra NULL checks in igc_free_tx_resources() and
  igc_free_rx_resources(), per Tony Nguyen's review.
- Keep clearing tx_ring->tx_buffer_info on error in
  igc_setup_tx_resources().
- Testing: compile-tested with W=1 (0 warnings, 0 errors) and verified in an
  x86_64 KASAN QEMU guest via fault injection on
  igc_setup_{tx,rx}_resources() plus normal setup/free round-trips (10/10
  iterations clean; no physical I225/I226 hardware available).
- v1: https://lore.kernel.org/netdev/20261206031215.2280320-1-0xbeac@gmail.com/
 drivers/net/ethernet/intel/igc/igc_main.c | 47 +++++++++++++++--------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3c..2dffc61 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -384,6 +384,7 @@ int igc_setup_tx_resources(struct igc_ring *tx_ring)
 
 err:
 	vfree(tx_ring->tx_buffer_info);
+	tx_ring->tx_buffer_info = NULL;
 	netdev_err(ndev, "Unable to allocate memory for Tx descriptor ring\n");
 	return -ENOMEM;
 }
@@ -6138,22 +6139,8 @@ static int igc_request_irq(struct igc_adapter *adapter)
 	struct pci_dev *pdev = adapter->pdev;
 	int err = 0;
 
-	if (adapter->flags & IGC_FLAG_HAS_MSIX) {
-		err = igc_request_msix(adapter);
-		if (!err)
-			goto request_done;
-		/* fall back to MSI */
-		igc_free_all_tx_resources(adapter);
-		igc_free_all_rx_resources(adapter);
-
-		igc_clear_interrupt_scheme(adapter);
-		err = igc_init_interrupt_scheme(adapter, false);
-		if (err)
-			goto request_done;
-		igc_setup_all_tx_resources(adapter);
-		igc_setup_all_rx_resources(adapter);
-		igc_configure(adapter);
-	}
+	if (adapter->flags & IGC_FLAG_HAS_MSIX)
+		return igc_request_msix(adapter);
 
 	igc_assign_vector(adapter->q_vector[0], 0);
 
@@ -6227,6 +6214,28 @@ static int __igc_open(struct net_device *netdev, bool resuming)
 	igc_configure(adapter);
 
 	err = igc_request_irq(adapter);
+	if (err && (adapter->flags & IGC_FLAG_HAS_MSIX)) {
+		/* fall back to MSI */
+		igc_free_all_rx_resources(adapter);
+		igc_free_all_tx_resources(adapter);
+
+		igc_clear_interrupt_scheme(adapter);
+		err = igc_init_interrupt_scheme(adapter, false);
+		if (err)
+			goto err_hw_ctrl;
+
+		err = igc_setup_all_tx_resources(adapter);
+		if (err)
+			goto err_hw_ctrl;
+
+		err = igc_setup_all_rx_resources(adapter);
+		if (err)
+			goto err_setup_rx_fallback;
+
+		igc_configure(adapter);
+
+		err = igc_request_irq(adapter);
+	}
 	if (err)
 		goto err_req_irq;
 
@@ -6254,9 +6263,13 @@ static int __igc_open(struct net_device *netdev, bool resuming)
 	return IGC_SUCCESS;
 
 err_req_irq:
+	igc_free_all_rx_resources(adapter);
+err_setup_rx_fallback:
+	igc_free_all_tx_resources(adapter);
+err_hw_ctrl:
 	igc_release_hw_control(adapter);
 	igc_power_down_phy_copper_base(&adapter->hw);
-	igc_free_all_rx_resources(adapter);
+	goto err_setup_tx;
 err_setup_rx:
 	igc_free_all_tx_resources(adapter);
 err_setup_tx:
-- 
2.53.0

