Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50365606A337
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6uW3Vsa2;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ca2UYV1e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 200CE40566;
	Mon, 21 Dec 2026 14:02:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BOpUNe5jPWM8; Mon, 21 Dec 2026 14:02:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2991C4055E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861772;
	b=IFD17LpfpLaMDg/HRCvwlnm9BjuTXsk4ph6IutR/3/fkYwpnI3P87IGGL8uD2YMlWIKk
	 9HyAzUddb/FhpoVnQj/oMlSkQp5gzoL8ayAcATxSEpSsgu3JYhRyQ4K/R1cfOdvANM49/
	 PHGBoAyfKnW+xXZV7zOwzZKyHKUPLp/7lEbBfntDBrRjwRxrWivdAqiqSvIc1IBLDT39H
	 TvBSHEDol4IHL+oBizVpQ7WG3ga58v0O015rQA/eRpwZNKfXS60lbmqxOKXrxr8iToEBZ
	 bsSuWkeEo/SCpb353/otSnOpx5b+hbYKBbyimiur7m95tv84goab5Rh1Yk/0OrXBtLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CM0nb1Zbcx8Q9jCyDevHhqaZ7ZWmcX2sO4vWOyHH0YM=;
	b=oIB9r4B3HQf8LAm4xHjLGbdZGZcGIshE0CNKhpd8uS8s/q3RxdrOaFI7O7cQenRmDlUq
	 C5vl7TJHxyONGHOgui4lNFqQ/bYr0Nq4SSD0UfJE33PXQbTfMtWR0ZbSPumfzA2VC7YGX
	 zmlBwyw5valSp33L3fLpJAZG9/zCDZ/4YCnPvxQOzzaO8ok3hSwOTxdMHWzoYhBTu3A8e
	 YHGhM57axcwGClH8FIjql+X2J8YAcdyr13HnaNBmKuwGUDLrYDZh+2JAFPY9FFNxGxN3h
	 CxwMgKaucaeoCahOEq9PhAQroNwK+fQCK0YbZICyo5+3vP8YIyNAS5gtnYFRZsjSEwQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ca2UYV1e;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861772;
	bh=CM0nb1Zbcx8Q9jCyDevHhqaZ7ZWmcX2sO4vWOyHH0YM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=6uW3Vsa2yFhIFrNztECky2F6ooJlccr17Afzlofr1Ugd5ePbd7bofeASGU8MZ9FZt
	 zAPqeKVZKDp3xtJYeqpoynTu4HEHBYfQq/6P2dES/YK1S01ARBy7r0I5z8acEsj6B6
	 0J3MGIUd/Rg65Fxju6N2QaSVSE8xz9owkueCMaMOTugbDu2mXoWUKSpEUKgA+aR3j2
	 NCqBuTscG7e1rbEyYZjhM8H+cFWTCwMuFUBxk9El20lwjxkRU9ppUbYLq4MMcADqdU
	 6WcEasM8FZRFeweuB4uOoYXC10jdAujXwEmMb6e29MYsfani7qu2ltzEdsTO9VRdwP
	 13V0b08zzHndQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2991C4055E;
	Mon, 21 Dec 2026 14:02:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B4DF736A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 09:37:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A6AF8408A2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 09:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id toOEGsnSuq1s for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 09:37:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 709F040756
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=220.197.31.2
X-Greylist: delayed 147 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 20 Dec 2026 09:37:42 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=Ca2UYV1e
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.197.31.2;
 helo=m16.mail.163.com; envelope-from=junlin_0118@163.com; receiver=<UNKNOWN> 
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 709F040756
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 09:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CM
 0nb1Zbcx8Q9jCyDevHhqaZ7ZWmcX2sO4vWOyHH0YM=; b=Ca2UYV1ewGSX/KExnA
 HCyY/+XdNpsbgBfnvadMUgweEZ7NGmi/rLsdJHjrj1YGVk7I5EwtAIu6sIjbmA6Y
 0gkw1kAPZF0eWmkRbWPKBBGwpJL23CpZx65TEpxJZXbsNOxFHzYWnBZUabBsNe8b
 h3bSn+tE+ufQrICfMAhu3olQ4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgAHPBs5oSdrsPWSMA--.34537S2;
 Sun, 20 Dec 2026 17:34:50 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net] libie: clear FW log state and guard data path on init
 failure
Date: Sun, 20 Dec 2026 17:34:48 +0800
Message-ID: <20261220093448.183432-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgAHPBs5oSdrsPWSMA--.34537S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFW8AFykXw1xWF4kGF4fuFg_yoW5trWkpa
 yrKry5Wr98Zr4xCF1DXF4rAF90yas8WrWUKF4fZ3y5Cr1jkayUZw45tFy3GFyDuFs8KFya
 vFyDur1UZrn5AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jptC7UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BobrmsnoTr25wAA3R
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:02:50 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In libie_fwlog_init(), if libie_aq_fwlog_get(), the rings allocation,
or libie_fwlog_alloc_ring_buffs() fails, fwlog->supported remains true.
When buffer allocation fails, the error path also frees
fwlog->ring.rings without clearing the pointer or fwlog->ring.size.

Both ice_init_hw() and ixgbe_probe() continue after a libie_fwlog_init()
failure and later call libie_fwlog_deinit(). On the buffer-allocation
failure path, deinit sees the dangling non-NULL rings pointer and frees
it again; on all three failure paths, leaving fwlog->supported true also
allows deinit to issue FW teardown commands against an uninitialized
instance. In addition, libie_get_fwlog_data() indexes fwlog->ring.rings
and computes (item + 1) & (size - 1) without checking that the ring is
initialized.

Clear fwlog->supported on all three libie_fwlog_init() failure paths,
clear fwlog->ring.rings and fwlog->ring.size after freeing them on the
buffer-allocation failure path, and return early in libie_get_fwlog_data()
when rings is NULL or size is zero.

Fixes: 9d3535e71985 ("ice: add ability to read and configure FW log data")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real Intel hardware; runtime-tested in QEMU (x86_64,
KASAN + lockdep) with a temporary in-module selftest injecting -ENOMEM
in libie_fwlog_alloc_ring_buffs() and calling libie_fwlog_init(),
libie_get_fwlog_data(), and libie_fwlog_deinit(): unpatched triggered
KASAN slab-use-after-free in libie_get_fwlog_data() and a GPF; patched
cleared supported/rings/size and exited cleanly with zero warnings.

 drivers/net/ethernet/intel/libie/fwlog.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/libie/fwlog.c b/drivers/net/ethernet/intel/libie/fwlog.c
index 96bba57c8..48aaa684e 100644
--- a/drivers/net/ethernet/intel/libie/fwlog.c
+++ b/drivers/net/ethernet/intel/libie/fwlog.c
@@ -1032,13 +1032,16 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 
 		/* read the current config from the FW and store it */
 		status = libie_aq_fwlog_get(fwlog, &fwlog->cfg);
-		if (status)
+		if (status) {
+			fwlog->supported = false;
 			return status;
+		}
 
 		fwlog->ring.rings = kzalloc_objs(*fwlog->ring.rings,
 						 LIBIE_FWLOG_RING_SIZE_DFLT);
 		if (!fwlog->ring.rings) {
 			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log rings\n");
+			fwlog->supported = false;
 			return -ENOMEM;
 		}
 
@@ -1050,6 +1053,9 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log ring data buffers\n");
 			libie_fwlog_free_ring_buffs(&fwlog->ring);
 			kfree(fwlog->ring.rings);
+			fwlog->ring.rings = NULL;
+			fwlog->ring.size = 0;
+			fwlog->supported = false;
 			return status;
 		}
 
@@ -1111,6 +1117,9 @@ void libie_get_fwlog_data(struct libie_fwlog *fwlog, u8 *buf, u16 len)
 {
 	struct libie_fwlog_data *log;
 
+	if (!fwlog->ring.rings || !fwlog->ring.size)
+		return;
+
 	log = &fwlog->ring.rings[fwlog->ring.tail];
 
 	memset(log->data, 0, PAGE_SIZE);
-- 
2.54.0 (Apple Git-157)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

