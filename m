Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAC5606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 13:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=esju5ZTY;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mEv2uf/z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDBC56082C;
	Thu, 24 Dec 2026 13:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 34RLEy-E3wov; Thu, 24 Dec 2026 13:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 81726606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120634;
	b=mfAmoVoOw2hunVsRY+46huag33Q7oC+QyPbn/X44d2I0PiiphIBdtzNCyrbl1W8OhXAt
	 e55GNIgQiGNbKfaAOCcF8DpkUlIzo9GgwIMemrei5psenvPrQ/yxDjlEzH1TNgBBcxWQw
	 V6HbwuOAqm8AlrgbktwyMSjod37cogHYJKa+JCgDNztmJhk7FI3M7A29ov1C8i7ELq64G
	 78c2TgrpEbidqxLhx5jVm/wXzNW5c8Z0DqC/WzeCm67kT9rMZ7eHun/w/F30CHp26R9EO
	 wvRtBqqZelBc82RI/y1UHi7tppmC7FSVkDAAltrs6nInE/qg2yf4EgNLMJMNaOJm+OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120634;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HQHJxECXAL4TBvF04QhtUbj6AIGRoJbiz/zScu9Pxsg=;
	b=UklSg4oNRWNowLFPOIlF0mKkRZP6ar5BUFKgqSY9b/fITSHhRyCnYtmp5X4xCS0hljTV
	 K/u25Bc1GTdDtWxJN0ISbdCSHILSFedTsqalplPeVbb1te3PsnUjKVg9ftig0OZ3IvfPT
	 A/maEKv0R7vzeW95n3LDwPIRueDg6jJXo1mTXOP/C6WDJgRKvmI29OzbEykY1mryVUJBe
	 2e0NT0hk17lElle29yKgFx256suaokHAQwica1emAq9aNUaEe9Yk1Wi/nJ3xnccEbtaK/
	 HwBxl/oe7yUq+VcdrlLMJ+uhhhLRdRu6XqrBjMLFZ3PukNUiBPZ0iObgs6aHntLCCGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798120634;
	bh=HQHJxECXAL4TBvF04QhtUbj6AIGRoJbiz/zScu9Pxsg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=esju5ZTY4HduALKUYj6TTsPFSY72B+BYCN+EuxTA3fNuVCo6sZZsmzsao1EFpuEO7
	 qJ/Nu3PVCdXbrIf3Kg4HHTLmKu1Br51+9Rk74VTNWfmCV26yA4b+p/kIUGAhsAfxMb
	 xRmdet6rMgCdQL6vVDA0wvE4CfF95KCjwu93wpObfWFEmhNWEkZ/kKicYVjmKBqNiH
	 +CFS++fQMR0/kxmwimT5vg5WWkHhVXe+EgBkf2HN8QhAwqksWl+Ze/KwZyqT4Kdpdq
	 lR6kOq26ygHOc5VwyKyBz+StPw5/ijQtrFNY7FSS3MbTam79lVqAbBdUpN7tb3gXVt
	 NZLo81kGtbyRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81726606E5;
	Thu, 24 Dec 2026 13:57:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 31C8B330
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:06:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2361940CFA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:06:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kg55cHgfB_Zr for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 09:06:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4FBAE40C84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=220.197.31.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.197.31.4;
 helo=m16.mail.163.com; envelope-from=junlin_0118@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=mEv2uf/z
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4FBAE40C84
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=HQ
 HJxECXAL4TBvF04QhtUbj6AIGRoJbiz/zScu9Pxsg=; b=mEv2uf/zT61vpb/032
 xgqxlxU1iDioZHBizvqzEgMHvX4vlgY5/AOSqBWzQVkCBvuAI0wcnDMhzHcmPc9D
 Gm6FfAj5AE1ctVy+UQAX9I9rotKX+j4kMobdowTdcZDdbunp24zPEbybro3YIs3y
 xg8CSPjNkkLWl6MnqNq9t5TfQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id
 _____wD338Np4CxrE8FBQA--.2511S2; 
 Thu, 24 Dec 2026 17:05:46 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Aleksander Lobakin <aleksander.lobakin@intel.com>,
 "Anthony L. Nguyen" <anthony.l.nguyen@intel.com>,
 Przemyslaw Kitszel <przemyslaw.kitszel@intel.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v2] libie: clear FW log state on init failure and deinit
Date: Thu, 24 Dec 2026 17:05:43 +0800
Message-ID: <20261224090543.230473-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD338Np4CxrE8FBQA--.2511S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF4kXw13GFyftw4UKF18AFb_yoW7Cr45pa
 yrKrWUGr98Zr4xKF1DJF45AFyYyas8Wr4jgF4fA3y5Cr12kayUZa15t3W3CFykZFsxKFya
 vF1kuryUurn5Ar7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jX9N3UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9ws4y2ss4GvhTgAA3s
X-Mailman-Approved-At: Thu, 24 Dec 2026 13:57:12 +0000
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

In libie_fwlog_init(), if libie_aq_fwlog_get() fails, fwlog->supported
remains true while fwlog->cfg has been zeroed. If
libie_fwlog_alloc_ring_buffs() fails, the error path frees
fwlog->ring.rings without clearing the pointer or fwlog->ring.size.

Both ice_init_hw() and ixgbe_probe() continue after a
libie_fwlog_init() failure and later call libie_fwlog_deinit(). On a
buffer-allocation failure, deinit sees the dangling rings pointer and
frees it again; on a libie_aq_fwlog_get() failure, leaving
fwlog->supported true allows deinit to send FW teardown commands for
an uninitialized cfg. In addition, libie_fwlog_deinit() frees
fwlog->ring.rings without clearing rings, size, head, tail, or
supported, so a deinit -> failed re-init -> deinit sequence (via
ice_cfg_tx_topo() or devlink reload) can still double-free rings and
issue FW commands on destroyed control queues. libie_get_fwlog_data()
also indexes fwlog->ring.rings and computes (item + 1) & (size - 1)
without checking that the ring is initialized.

Clear fwlog->supported when libie_aq_fwlog_get() fails, leaving it set
when ring allocation fails after libie_aq_fwlog_get() succeeded so
deinit still disables ARQ_ENA and unregisters FW logging. Clear
fwlog->ring.rings and fwlog->ring.size on the buffer-allocation
failure path. In libie_fwlog_deinit(), clear rings, size, head, and
tail after freeing the rings and clear fwlog->supported unconditionally
at the end. Finally, return early in libie_get_fwlog_data() when rings
is NULL or size is zero.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
runtime-tested in QEMU (x86_64, KASAN + lockdep) with a mock send_cmd()
selftest; not tested on real Intel hardware.

Fixes: 96a9a9341cda ("ice: configure FW logging")
Fixes: 9d3535e71985 ("ice: add ability to read and configure FW log data")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Changes in v2:
- Clear fwlog->ring.rings, size, head, tail, and fwlog->supported in
  libie_fwlog_deinit() so deinit -> failed re-init -> deinit sequences
  cannot double-free rings or send FW commands to destroyed queues
  (reported by netdev-bot+sashiko [High]).
- Keep fwlog->supported true on the two post-libie_aq_fwlog_get()
  allocation-failure paths in libie_fwlog_init() so deinit still
  disables ARQ_ENA and unregisters FW logging, and tighten the commit
  message accordingly (reported by netdev-bot+sashiko [Low]).
- Drop Reviewed-by: Sergey Temerkhanov from v1 because
  libie_fwlog_deinit() changed substantially.
- Add Fixes: 96a9a9341cda ("ice: configure FW logging") alongside
  9d3535e71985 to cover the second libie_aq_fwlog_get() failure path.
- v1: https://lore.kernel.org/r/20261220093448.183432-1-junlin_0118@163.com

QEMU (x86_64, KASAN + lockdep) runtime selftest details (temporary
in-module selftest calling libie_fwlog_init(), libie_get_fwlog_data(),
and libie_fwlog_deinit() against a mock send_cmd()). All 5 cases
passed with zero KASAN or lockdep reports:
- libie_aq_fwlog_get() failure (ret=-5, sup=0, rings_null=1,
  deinit_cmds=0)
- libie_fwlog_alloc_ring_buffs() -ENOMEM (ret=-12, sup=1,
  rings_null=1, size=0; deinit disabled ARQ_ENA, unregistered, sup=0,
  cmds=2)
- Normal init -> 2 events -> deinit (ret=0, sup=0, rings_null=1,
  size=0, head=0, tail=0)
- Second deinit + event after deinit (sup=0, cmds=0, no double-free)
- Non-zero head/tail -> deinit -> re-init (ret=0, head=0, tail=0,
  size=256)

 drivers/net/ethernet/intel/libie/fwlog.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/libie/fwlog.c b/drivers/net/ethernet/intel/libie/fwlog.c
index 96bba57c8a5b..66c3a74a1ea2 100644
--- a/drivers/net/ethernet/intel/libie/fwlog.c
+++ b/drivers/net/ethernet/intel/libie/fwlog.c
@@ -1032,8 +1032,10 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 
 		/* read the current config from the FW and store it */
 		status = libie_aq_fwlog_get(fwlog, &fwlog->cfg);
-		if (status)
+		if (status) {
+			fwlog->supported = false;
 			return status;
+		}
 
 		fwlog->ring.rings = kzalloc_objs(*fwlog->ring.rings,
 						 LIBIE_FWLOG_RING_SIZE_DFLT);
@@ -1050,6 +1052,8 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log ring data buffers\n");
 			libie_fwlog_free_ring_buffs(&fwlog->ring);
 			kfree(fwlog->ring.rings);
+			fwlog->ring.rings = NULL;
+			fwlog->ring.size = 0;
 			return status;
 		}
 
@@ -1097,7 +1101,13 @@ void libie_fwlog_deinit(struct libie_fwlog *fwlog)
 	if (fwlog->ring.rings) {
 		libie_fwlog_free_ring_buffs(&fwlog->ring);
 		kfree(fwlog->ring.rings);
+		fwlog->ring.rings = NULL;
+		fwlog->ring.size = 0;
+		fwlog->ring.head = 0;
+		fwlog->ring.tail = 0;
 	}
+
+	fwlog->supported = false;
 }
 EXPORT_SYMBOL_GPL(libie_fwlog_deinit);
 
@@ -1111,6 +1121,9 @@ void libie_get_fwlog_data(struct libie_fwlog *fwlog, u8 *buf, u16 len)
 {
 	struct libie_fwlog_data *log;
 
+	if (!fwlog->ring.rings || !fwlog->ring.size)
+		return;
+
 	log = &fwlog->ring.rings[fwlog->ring.tail];
 
 	memset(log->data, 0, PAGE_SIZE);
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

