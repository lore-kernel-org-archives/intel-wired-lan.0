Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7845606A330
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Mpc3XUpn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chBd7tJA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4CF14069C;
	Fri, 11 Dec 2026 12:05:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z7GWchRZNBOE; Fri, 11 Dec 2026 12:05:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6807405EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796990704;
	b=DsyVorvu2DxRVjEGXMkoyw4W9gEE+clIW/an5nknX3ZnVObuYNIUxutLjUyNVdubDge9
	 t7iWdsGELxstEdinfDBwxBdKDpDFSR2aDo3lbu4Phq4LNrGKRAtAHJoQOEA0OeNGOduvQ
	 ADebmGK531Kkb5sg+xowJAuERTplL4ACtV4QYZAs59Y2GtCoH0DuVJQ/nk0wDpX/xUxhR
	 X2wKAJM13NVotNujrRGjFipgJzZ6jeUbZ9i1Sn8pdmbEgJA+RjSv3nLahegV2wS4K+pEl
	 pDIpY5K7sgV/wadCxb4BoACQqU7vLSSFzqBC9vV4FR7bbW2+Q8jw5a7n4VVchUJnUcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796990704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4ccLXsGuBc1poN70M+OJJVS/SCzWcmH+Hnbh5BHHov8=;
	b=szxSbxcu7baNg55wWpk/YOHjrED+uTiEV0B51DxPa1AAxE1jzOMCl0Sw8ohirsz9ab6I
	 2PZjdwTRtPGjDtpwiYE2x1xDfbqKq2CscOThTRCap/FD9GAEIpnoYHJMx701zbrQ5xSzn
	 kIcVFjm5qmSwGe4m8RtYb27GB6M4KadzfH0T/+29lVCvYsqz3oXYuGka/kaoENabuh+GP
	 wrIu1AvaCnBDwlBhjtOiiankpM7VPlWCYLul1CC1xD20yUdso9mJgaPsYOy4HxNCewweC
	 PSw3PLo0aD3YYCvCtau5jPOfS38KnVTnWPskuE4ngarBQwrsvEdZxXNQ2Tk4fko+sbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chBd7tJA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796990704;
	bh=4ccLXsGuBc1poN70M+OJJVS/SCzWcmH+Hnbh5BHHov8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mpc3XUpnPPvRoMxrRqGaif9TS9pKzBa2a3q9z8LK5a6/zgC08pAMfvQviFvVNU89c
	 XbbWvrormu5BpQWucywxv6TM44gyrN15cdUhYfC9chDimittPZ6x374gRCCSOqVJpL
	 fHMmCyCn+6D5N+ZC8JsY13a2s2uZhJVKzNss4LZMgQqYuu2cIQx6d7vrPfx/OmXTdn
	 W0CRBbPIpz6LyAQe/T6RJ9goxDPksQiM0aTHwAAFN+pBp5QQogbyf2ezezPVWyHkPp
	 PknRsy6pVrhQuG9rfyBaZtt0zja0qlP9qR34DUFAk+6ry9EOLjwP8GMYmWdWjcK2Y3
	 QGIs7vPqJf9RQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6807405EF;
	Fri, 11 Dec 2026 12:05:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D22BF1BF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C433F405EF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EI2vQhqAZzK1 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 12:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB14F405DE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=chBd7tJA
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com
 [IPv6:2607:f8b0:4864:20::1031])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB14F405DE
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:01 +0000 (UTC)
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso465359a91.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796990701; x=1797595501; darn=lists.osuosl.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4ccLXsGuBc1poN70M+OJJVS/SCzWcmH+Hnbh5BHHov8=;
 b=chBd7tJAOta+kQ+/8cu15KaWKhZX6w1qbSU/I6yq3CCXywFnIL/XS2sg2b3zG0iHKf
 PTAf0iatp/MHFwomhj/5d76YX6TI+CeI381xc9tRCtdlx5NgofHviuSjG5xkPvRnQxDK
 KBYi86syblz40sC2wak9gdE/4kOSzpPFscTT6xElLojCL9/Mow/TvHhOfbpION7ChxTT
 mUxyDiJQWXJAhQp0LgPUZxkPHs7tOlGZXxs/YZrwlmSh3KWKV2NKGbIO2hve1YnzWmtw
 Cj1bvAEvnNS/MFpEyDeok7TgKWjaUeTFAj5zO6trl7XY/Os+d2ADB2clO5K85uGTQPXV
 LYSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796990701; x=1797595501;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4ccLXsGuBc1poN70M+OJJVS/SCzWcmH+Hnbh5BHHov8=;
 b=tv6bPuX3L5E0jZYC/slHfa60UoP8FawOFxwsq+MsVwSAbILfj4+67+PFOLZ7IPMJlz
 GT3D03UWp9oLNkry7iyRDOYXg1NgA3TZVxrfcik0NmaeX8p12NzQI6BkzhZVRC9shCBg
 PE+2hLHJJwaQ3tQOcmhwgdOPHyMXFCRlaKpoPI/PCLdXCqaIDXQo1/mW70hiKJTDP8o9
 +VyqGBA+IFNjBXIvJwTomgSBz+LjAGLZoe8YOatzlJWSZjWCqqjhdlS+INkpdgZtafSP
 9sXLDOsIDJECWyBgtN4l/xgOPegrEE+OuXDjUfwUbsILJz7i0jAhxJB4LR3EivcsV5Y0
 bsWg==
X-Gm-Message-State: AB4q+uFXku8jC7++jwRgmFBT2gWCV+A+nvecSXLBvFvm6ZcC4AzoyI0V
 UIKpPART4PqazDr46KSD/h8i1zvEoduTRq4O3U60ijyQIDLNJnMVm/Wq
X-Gm-Gg: AZFdTZccfHdflW4VVtorDcejmfYVxcBJ27ja+cmj9wVBTNB1GclqzZ3duGeIsLdFT14
 ZTIAsPdE0gZy6DEFgnxcwZ1MSmlu0kdajekjheKMaVyCLzmdFhbu6xYUa+Epj5OR8foE1V18fAK
 TEa1+gn1xhlVAInPw3n70GyILQ1Gg/na0Mdu1S46Sfb0tw0FLFpvftRnxSOkTwQYLoz6X7ZHNoT
 TVI/wCUX3DpDX2+uf26C8cY0/GLNf4bwP0l+9Nx/1XVzRVkOzcbWqmfuiwyV2s+B4uwosXIXfK4
 v8spJptpUD+BEpE7/cgA7g6Sw7e5J7iguEZ5AJs7q4ElGV3gZTGAUuDQW4yn4pLyRiha7UDRPyb
 nHgQLiDWHS3jVTfRgDhHbL2UDsxbvQwr4b65B3W1H4kA91v8TD/IdDByvykO0BFJgy1g+mWKV0u
 dYMPAElJElzHEPXTMxzMrnT+kyPytbZ/b4Se+abfrTLah3z8ryCAZ9xZ+OmWwO3T1b07EDiBzzs
 NfLyy0HV4LZBctrB7mHJ0S1PEwvsRPf0Igz9DzxIyFtZdGCQqPP1zvLG0PS4VNNmLHi9kHYfcb0
 1xvcpuPrF2Xctda7ssOJDXIfo+lYZRiqWzRD0bfjnVGkO7LnXDvsTV6zxuAA8QVR2OSyNvnq5Se
 FRd61QnI/caHTRGzWglBnBgbnUkmcghvD2hPgvm1izTF8kgmo5YDSOs6Kjk8NXT/j4n1DZQOY8m
 AE
X-Received: by 2002:a17:90b:1a87:b0:3b4:52b:4dd with SMTP id
 98e67ed59e1d1-3b8ba810b2emr2160828a91.65.1796990700748; 
 Fri, 11 Dec 2026 04:05:00 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce19621ca2dsm1363929a12.14.2026.12.11.04.04.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:05:00 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Fri, 11 Dec 2026 21:04:52 +0900
Subject: [PATCH iwl-net v3 1/2] e100: fix use-after-free of the CB list in
 e100_clean_cbs()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-e100-cbs-uaf-v3-1-4e9f8b1380f8@gmail.com>
References: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
In-Reply-To: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2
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

Free the list under cb_lock, as e100_tx_clean() does when reaping them,
and use dev_consume_skb_any() since interrupts are off there. Publish a
new list in e100_alloc_cbs() under cb_lock as well, so cbs_avail is
never seen before the list pointers, and set cuc_cmd under cb_lock
there and in e100_load_ucode_wait().

Found with a prototype static analysis tool I am developing. The
analysis, the reproducer and the fix were written with Claude Code
(Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..29f203261025 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -1340,7 +1340,12 @@ static inline int e100_load_ucode_wait(struct nic *nic)
 {
 	const struct firmware *fw;
 	int err = 0, counter = 50;
-	struct cb *cb = nic->cb_to_clean;
+	unsigned long flags;
+	struct cb *cb;
+
+	spin_lock_irqsave(&nic->cb_lock, flags);
+	cb = nic->cb_to_clean;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	fw = e100_request_firmware(nic);
 	/* If it's NULL, then no ucode is required */
@@ -1352,7 +1357,9 @@ static inline int e100_load_ucode_wait(struct nic *nic)
 			  "ucode cmd failed with error %d\n", err);
 
 	/* must restart cuc */
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	nic->cuc_cmd = cuc_start;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	/* wait for completion */
 	e100_write_flush(nic);
@@ -1849,6 +1856,9 @@ static int e100_tx_clean(struct nic *nic)
 
 static void e100_clean_cbs(struct nic *nic)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	if (nic->cbs) {
 		while (nic->cbs_avail != nic->params.cbs.count) {
 			struct cb *cb = nic->cb_to_clean;
@@ -1857,7 +1867,7 @@ static void e100_clean_cbs(struct nic *nic)
 						 le32_to_cpu(cb->u.tcb.tbd.buf_addr),
 						 le16_to_cpu(cb->u.tcb.tbd.size),
 						 DMA_TO_DEVICE);
-				dev_kfree_skb(cb->skb);
+				dev_consume_skb_any(cb->skb);
 			}
 			nic->cb_to_clean = nic->cb_to_clean->next;
 			nic->cbs_avail++;
@@ -1869,16 +1879,14 @@ static void e100_clean_cbs(struct nic *nic)
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean =
 		nic->cbs;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 }
 
 static int e100_alloc_cbs(struct nic *nic)
 {
 	struct cb *cb;
 	unsigned int i, count = nic->params.cbs.count;
-
-	nic->cuc_cmd = cuc_start;
-	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = NULL;
-	nic->cbs_avail = 0;
+	unsigned long flags;
 
 	nic->cbs = dma_pool_zalloc(nic->cbs_pool, GFP_KERNEL,
 				   &nic->cbs_dma_addr);
@@ -1894,8 +1902,11 @@ static int e100_alloc_cbs(struct nic *nic)
 			((i+1) % count) * sizeof(struct cb));
 	}
 
+	spin_lock_irqsave(&nic->cb_lock, flags);
+	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = nic->cbs;
 	nic->cbs_avail = count;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	return 0;
 }

-- 
2.54.0

