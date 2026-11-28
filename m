Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD5606A325
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ABXUnSqI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8HV2LvV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05CD9406A4;
	Mon, 30 Nov 2026 16:22:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kdFgGdsuuGn2; Mon, 30 Nov 2026 16:22:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 570E0406D9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055727;
	b=MhY2RZtX9ERg0kbLIGtdM7tqev/2LT3mR2v8EKVePQAQXaC4vKTe9gw22RXYKf5Wkl/B
	 jSVhCW9iYsv0HyH8e7NPCMcDHZZ2Cm/LDnmg3omAhP9vaUzqxCq6XAy0dvbSeNxxT8p9i
	 jIxl2yqNHbhxgttjoniaf0PxRinbTb1HMYCG3ORamIh/fb9IkVJmuVMECFgKOQMw1AyG1
	 gCH1694VVF5R+rdYvIP2Afz2FIlPqjI/GRGZ0RqFpTFOZMmT+kKHcz2DReGuOeOtsZxS1
	 vaWSrzVYDFw3CP955idMnxDF8FCYtgk80Q6x6+ksnvd+V9xUpTtzFs/yMAoccYADM+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055727;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WLFznbBsCf+Ohaj/eYLW/BFxVjrxtoJhvpBPo1wlj3o=;
	b=qUFwlIE+7nnm7uMqauTqgnpgIzZlXcUQAtwkqT+lAxOWlqOumsztKLx9OV8XxQiI6o/M
	 nYnWjd5CHGb68GLNCAxLfjCvvUznhgqvpysXZERUnYK/dNWtILnrJgjxi5106zmOvcjcz
	 GbCXujCUgzHWo/BykALsV94ZEUK25GleClfV5O57Zp66pDOh+FZJz4PnIOdPLTgFPdrtX
	 PnpRZ8F597ozkC6UsEU3NqVtF+3CNTMydzk4rvG8IGpvCJZ6tTh+/Rp8ZY2XitS94GRSJ
	 xR8BgVG2pQRIK5lo9rQa4YacK5a3GbIOe2szrSezVculjX01/eATs6lOpdKJbEazNtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8HV2LvV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055727;
	bh=WLFznbBsCf+Ohaj/eYLW/BFxVjrxtoJhvpBPo1wlj3o=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ABXUnSqIOyHvWLpHCzqyGbm+JocO1OqiMofxpKoG3V3+9M+pZbWFgURbfc7GA0Qcz
	 Qs1lTMUjO8faTUbvWi6cbOrVv8VeRkD0d0+rRgI5c1CtWJaS7pw1il1s8g7/VFGTMM
	 9WEoAfILwD8qcW2+4Gq2vwo3uoQKB70vf2c0nPRjO8iQY70J4GHCaiOKM9iZRLnUrp
	 XcCfA62JD8QCIeWjtEK8OjBShWaugcC+Dc+QdS55fSSkqXVZW8b8iZO7aJcnD7pNfa
	 pda/Yriy1wHYIT2InMDGswtStgzvXCRaIAOqd35PYIqU8rXV33YTpw0uFzpsYv3omv
	 nIegBYdvVtPfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 570E0406D9;
	Mon, 30 Nov 2026 16:22:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E5268325
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 11:14:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AAF5240520
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 11:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z1VKz2VeHv5T for <intel-wired-lan@lists.osuosl.org>;
 Sat, 28 Nov 2026 11:14:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB29B403CE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=G8HV2LvV
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB29B403CE
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 11:14:22 +0000 (UTC)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so6389317b3a.2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 03:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795864462; x=1796469262; darn=lists.osuosl.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WLFznbBsCf+Ohaj/eYLW/BFxVjrxtoJhvpBPo1wlj3o=;
 b=G8HV2LvVS5YiC78D6L/SQd7BDD+M5n3YUChN5u8HDtZbmkobgs8yrwVWypFiNQKneg
 Jf82GKe1jCmDausTPMuYdxYmwwfUZ1reTEglus0p1MnyaIcqTpQA/5A55egolWgRP8Lk
 AxeJM7xFNimJIOBuUG6Sx6vGWHL/gU0Pfoyx90fiwk2WZ6ZcF/+hTKrtAbaj62Wk/3xe
 IvfOgkeZXrwX+psamBoe/IwKCWHiYqWzJCnRtfLMd2PshBWcvRnZpAQ/bSg9EQkWsGkI
 9TPnx4xzmlGc5pzeORFbS9JtdmlatDD87yEfBX6hwXbylT9tadgbOWW7J/YZmKqm4nZl
 B1lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795864462; x=1796469262;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WLFznbBsCf+Ohaj/eYLW/BFxVjrxtoJhvpBPo1wlj3o=;
 b=J2/fbRrpDAxBBzXbeDewFUzDlN39gWb9FkNu5IW9pRCMiGpujzquOqA0PUn5XzHcx5
 meukUpU3xXR1m0jLlu/wgwJZRYiN8L7xJOjWbJaeyNiv0OvCrW4Hk4+SpunZCuhKn47K
 OpY29iODqGJ5j3aHkA2ekW3P3T/X0atJnZAkl0s/SaB23VJS/qWYyVwU6ZGqjFzoA1nr
 HnkOac5UElc1+4Imga7ofAIH14yGD01sOuHwe07RQ8tdiDrJSaki+C6PrkavYNHR1XqX
 J/+hwi/pfk44R8cZN3oUSod2Yb3msMjRVx/YGFDiXZXBsdHwo4P5n1R4TBK9y3xQ8Hs2
 92Ag==
X-Gm-Message-State: APuU4Z+CIBOxN4z3VlMJxfgWmPc1cMdXndrK6Khi7o/eMqquwvNCWSxg
 iJ7u4+RNhDmXTsyPmTpAR0HrJxEUHcUJi8/sEFm4WM6albxsNck+TP9e
X-Gm-Gg: AZFdTZcjdPcQPw/TyX98IjAnvWl/mPj1TiXg4r5VRZ4MZvSs2F0H9knf4pmDgl93Vnq
 R6v2328Vf463VyUVVK9s4KOcsnY3EsJMoyAkk04Xozyai5ChdGTzyP1GuNNPN23hpi4AdFhRCLL
 pQtqL3S8VvFNAr8h8ludBZcO4z/8h8/EO6nMgY9NWAGOMuhDLhqiNvZGSnmpkzIQZwXxhThPzWX
 BxoiXPYkpPk0BL+cL2cPutrcunx/an2CQzDM06gL1Co4XARV9tFady6rQfS4l3rKsVZWcYb2oFI
 LigCumk1TQ8O7A5TwG/yNCti0DAIKnfplSOT1xXJwEX1fBBFHYJA382BKjNl5Tdd3j3Cj5zrtGb
 +Vz7YSyDVlLi1x38Wut+KEzXleAZtX6DSymXEfhoDKviN2jwtThFXYifFjJ8iX+QxgKOQxov5Wc
 s2S1Oe85CtH21jbNEgoHcvkY/sdWpS8g5MYgQjT+uip8kpSdlN5xl3Q8ucOE/hnrH/YTck3geDH
 1QdVWBKxnPR/cEbCsfI0V2mqCaowyGU8zMu63fnk1UqcC04SJHnPzEV/6UrMY/uwkM9Cy0s1AeC
 iRIYbVlMsJPuHjFu50Ho9Hc/XAVjxGxyP4v6juJFewHmrigMLdoeio+DyEppfcp//V3+nmLKYgv
 DbDHAOa5OhOH0rhGqc57kZiiCXog82DyXhEOJdM2b1UEz9RxFKxY7dyBB
X-Received: by 2002:a05:6a00:1253:b0:8b5:7fc8:8679 with SMTP id
 d2e1a72fcca58-8c87bcb7868mr27155835b3a.21.1795864461901; 
 Sat, 28 Nov 2026 03:14:21 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87077bff6sm14098236b3a.3.2026.11.28.03.14.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 03:14:21 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Sat, 28 Nov 2026 20:14:15 +0900
Subject: [PATCH] e100: fix use-after-free of the CB list in
 e100_clean_cbs()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIa3CmsC/yXMMQ6DMAxA0asgz1iKIwKiV6kYkuBQd4AqLggJc
 XfSMr7h/wOUs7DCozog8yYqy1xAdQXx5eeJUcZisMa2RLZDJmMwBsXVJzRu7KzrY9sEgpJ8Mif
 Z/7vncFvX8Ob4/T3gPC9V9Df1cAAAAA==
X-Change-ID: 20261127-e100-cbs-uaf-05d7259c64b1
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ndo_set_rx_mode() can run without RTNL. An unprivileged IPv6 multicast
join reaches it that way since commit 1767bb2d47b7 ("ipv6: mcast: Don't
hold RTNL for IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP."):

  setsockopt(IPV6_JOIN_GROUP)
    __ipv6_sock_mc_join()
      dev_mc_add()
        e100_set_multicast_list()
          e100_exec_cb()

e100_exec_cb() queues a CB under cb_lock if cbs_avail is non-zero.
e100_clean_cbs() frees the CB list without cb_lock and zeroes cbs_avail
only afterwards, so a concurrent e100_exec_cb() writes to freed CBs.
This hits every e100_down(), not only ndo_stop.

Looping IPV6_JOIN_GROUP/IPV6_LEAVE_GROUP as an unprivileged user while
toggling the link down and up crashes within seconds (QEMU -device
i82557b, SLUB_DEBUG_ON):

  Oops: general protection fault, ... address 0xf4f4f0f4f4f4f53a
  KASAN: maybe wild-memory-access in range [0xa7a7a7a7a7a7a9d0-...]
  RIP: 0010:e100_exec_cb+0x219/0x410
  Call Trace:
   e100_set_multicast_list+0xf1/0x2b0
   dev_mc_add+0xb3/0x100
   igmp6_group_added+0x145/0x5e0
   __ipv6_dev_mc_inc+0x60e/0x8a0
   __ipv6_sock_mc_join+0x3da/0x620
   do_ipv6_setsockopt+0x16cf/0x1f80

Clear cbs_avail under cb_lock before freeing the list, so a later
e100_exec_cb() fails with -ENOMEM, and publish a new list in
e100_alloc_cbs() under cb_lock as well, so cbs_avail is never seen
before the list pointers.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
Fixes points at the initial import: dev_mc_add() was called without
RTNL before 1767bb2d47b7 too (rxe, DSA, and IPv6 itself before v3.17).

I found this with a prototype static analysis tool I am developing. It
flags drivers whose ndo_set_rx_mode() and ndo_stop() share no lock
while ndo_stop() frees state.

The analysis, the reproducer and the fix were written with Claude Code
(Claude Opus 5.5). I reviewed every line of the patch and the commit
message, and re-ran the reproducer myself.

The tool flags more legacy ndo_set_rx_mode() drivers with the same
pattern; tulip is also confirmed in QEMU. Would a core change that keeps
ndo_set_rx_mode() from running concurrently with ndo_stop() be preferred
over fixing drivers one by one? This patch is needed either way, since
e100 also frees the list in its other e100_down() paths.

Tested in QEMU (-device i82557b) only. Before: 5/5 runs crash within
seconds. After: 0/5 in 5 x 120 s (12,809 down/up cycles). No real
8255x hardware was tested.
---
 drivers/net/ethernet/intel/e100.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..7923239a2b35 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -1849,8 +1849,16 @@ static int e100_tx_clean(struct nic *nic)
 
 static void e100_clean_cbs(struct nic *nic)
 {
+	unsigned int avail;
+	unsigned long flags;
+
+	spin_lock_irqsave(&nic->cb_lock, flags);
+	avail = nic->cbs_avail;
+	nic->cbs_avail = 0;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
+
 	if (nic->cbs) {
-		while (nic->cbs_avail != nic->params.cbs.count) {
+		while (avail != nic->params.cbs.count) {
 			struct cb *cb = nic->cb_to_clean;
 			if (cb->skb) {
 				dma_unmap_single(&nic->pdev->dev,
@@ -1860,11 +1868,10 @@ static void e100_clean_cbs(struct nic *nic)
 				dev_kfree_skb(cb->skb);
 			}
 			nic->cb_to_clean = nic->cb_to_clean->next;
-			nic->cbs_avail++;
+			avail++;
 		}
 		dma_pool_free(nic->cbs_pool, nic->cbs, nic->cbs_dma_addr);
 		nic->cbs = NULL;
-		nic->cbs_avail = 0;
 	}
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean =
@@ -1875,6 +1882,7 @@ static int e100_alloc_cbs(struct nic *nic)
 {
 	struct cb *cb;
 	unsigned int i, count = nic->params.cbs.count;
+	unsigned long flags;
 
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = NULL;
@@ -1894,8 +1902,10 @@ static int e100_alloc_cbs(struct nic *nic)
 			((i+1) % count) * sizeof(struct cb));
 	}
 
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = nic->cbs;
 	nic->cbs_avail = count;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	return 0;
 }

---
base-commit: d4a07bc573c33e72a69445741f53b9105579328a
change-id: 20261127-e100-cbs-uaf-05d7259c64b1

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

