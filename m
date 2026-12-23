Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130E8606A333
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 16:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bWIKLhz3;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Up0TL4nT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E14AF81026;
	Wed, 23 Dec 2026 16:16:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hYMbUrUH5k-O; Wed, 23 Dec 2026 16:16:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4431481004
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798042560;
	b=H2M0uA0hHLuQgCntkpZmVobz0sTVyyEtvTo3eXhnNyXjJCi06emReXxUQMVuoXV7GLD+
	 V58X/jOHjgpSBbJzS9Knr4bkcmUjTxEqXWRb4MFqQLkMG0ZoF709/pJwCl2AXBm8uHZqZ
	 SCp6E4g+0lrNTaQyrHDeU9Z75X2A/fp1BKLqlmMVWP4VtqhTrfQiS6ALGajUG8u42AJmT
	 ZrUSn2FM1zxaDxo2ta4U8ZsX9c3+eGTE5V87Js00oJUTZL5KAjY7w9hHg/aIcFlLiG8PR
	 BMs2QaDlB0aKnIRMaIakfaN0rI5Mlonh/NYsze6hpiuSkfATGvfK7X6lshqBo4S31yA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IgU9jiQzQbSbPnmcH5nlxBkm60exLTlCTD/8L5/b7DU=;
	b=kSxvJt/NkLh8VlhibrKzZBJiHMNkzdBj2TaEquXMbSweWq7iPoyQAJbhdZ65qbhRGh0k
	 nbcHVNBbE/feFQG/KArbvlUgdD/IFQp9W6VrKsPuW4jHyl2tHnHm8aFSJLfiBJZbqlB3T
	 4ygWwiONk3iPvv0b9oKfOWHJ8DcjIKLkPChIwKDo8sbN9PpKuvqX3VxuSMINdseWqiWG7
	 zj0AIq58E9/luvoaoO87keJ+Tdy2TI3G+gTpZGOR1rWgRxDp9vjFus/eLN6i4YG53j65C
	 HSNRfHiYSH4KLlVYcHxnNjT3OvQ674dZjFmRdkaOANhPfPeWhkPCAZy/NAOG7S4dN8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Up0TL4nT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798042560;
	bh=IgU9jiQzQbSbPnmcH5nlxBkm60exLTlCTD/8L5/b7DU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bWIKLhz3afEaJJQupq0xM+K9aQcuYvjs9VhwxFdZsRvcmsXDVSse/O0APfvJH987V
	 17NlOPIZiyGZN/lbNjT5kGeL7UEukpKv9s5ZfBEse5WhPUnVGcTfXZ8d8sxFweDnUj
	 N+x8XRPL7f9nmleBf2ojlxylP6Z4/lczRprF3zxcSwuEA/8aS0F0nVTdYpN7O4wC7U
	 59ZhxWujzWL7cMVk0hICqa+inrV7UWTpoVUXQL731c5eJy4CIXD/xFRXHs7EEK+1Kk
	 BDDtjydfWosEXGz4GancQLKcYQzYZRmgCNmp6+BfRdoyPlQNya9TOWvc1BqR224RZ/
	 cWCYuTVeSdbcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4431481004;
	Wed, 23 Dec 2026 16:16:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53192352
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 01:34:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 46B0280DE6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 01:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RZpOyuou-Y3V for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 01:34:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B842C80DCA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=m.kowalczyk@ieee.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256
 header.s=google header.b=Up0TL4nT
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B842C80DCA
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 01:34:12 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c566eb60272so228956666b.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ieee.org; s=google; t=1797989650; x=1798594450; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IgU9jiQzQbSbPnmcH5nlxBkm60exLTlCTD/8L5/b7DU=;
 b=Up0TL4nTHik6CQkGmVbiEOw+raUuOLlqBJIl7Jd84J1x7LuJD+uQhT7pdeHBLxq2ob
 uu+L+19C2rrSwSaSw025bSAdyt3QbEoXGzQmnXGp5LwblHXTfUn0uOY1cZuGXrFvJlVo
 +j9dFtxKd+QwTriq7OL0Pc6EP+TEwSdEpBCaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797989650; x=1798594450;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IgU9jiQzQbSbPnmcH5nlxBkm60exLTlCTD/8L5/b7DU=;
 b=UniUBxSWTITrD+OQ+lfzACzwYSHNm74p1thjBgMe1DgMXtpUkgRqFXloUHwWCnDkED
 IgAH7Y+coAYc6fvc9VsV4ZhxSOcd5zIceCXV5GFwaF6OSSXvtefH+mcIGtMJEV06m4rq
 w4O6P1KEum4FKYb2/rvwMq1ne6RbcNKBuMIRXP5K/0JJyaCW+NToOxf6yisf7jFwvFLF
 Ysa9URT9vxYVncz8iJZcqy1C4IHPgZsXmT8sfnnf8R5G2ze0WFyqBjC99tQNmJJKgonN
 fCXPvC+fgwTUrLRlClwh4xS0Q9kcRbFS9iueJtdc6p4iGXFWs7fKLjtEmvC86H8Xc7/O
 cVrA==
X-Gm-Message-State: AB4q+uHjUm91VFKYESg3yTJ720oHXk85N+R/BjwBprkA6GkUV+hMOAQW
 hmm62BefY1+QBynaRU63090zEP+QuBC+epsWXdFFjmiApWMKXnG+WWJvkiXyKqu9B2lcQ65jiei
 a8Bh0zfRmb7EO2r20SEo0oRGRomEyIOSC9khnNEryaP19fvYjBxHoKFDr/KyCBlCDYWOecv8O4d
 pzbeyb9i64l/NHh9oiKFwJlFQ/Awels614Ap60K6uMqfB7Zpd1aHMJ7CGfRw==
X-Gm-Gg: AZFdTZempZF7qok+e37UK+wlBzj5iIlP9NLebzLUF/clvQdmiaga8CI0C5iHk39a01H
 /h2ZWqBQFWCxmxwyJOTShU62D63QEWpwYAKmmUEKAE9iOQGpIzOSR7sicYafTBJ55w+3TqJaitD
 NCxxaEoX6RUpobkrgqspK/h5DRY6OqQ4JhOIU9EKLVTy/Zh0uW2rIp1dulhr6jcbks80G5FW1/d
 In4DRAGZxzsgT4sZBy3aVz5MkEtt6+PmqSu7OK9SDrEY0la1V22RW2I223NyK/fr404lR9/fxb7
 xHZVzr013Wa2SUq61sCbYWIRsnPzI5sqzdtVbLQ6eQGaYMkj/NoFvwnaeYwTSoMRwTw22cYgFdL
 OCDJI7ejcpcIHOnirsdUdTee+qeGQR7wMlA0qli+DNCAF3UZywZQvshDeIk4uefv1d/AMtLlSI4
 +jRLsYHGgab4LGgjWjnsj09f1VOvEffv+ZCfSgHLZKJfsD4slR71NhNNhEPnSG3M7P9OaqygJ54
 rqLHczZDrrVMoyIByXcX8V9zul4bh/5Xxi+q1/3QmhmAfTcxNY8y7JqSKgIzMJ+yeXEBnwLb1Sv
 1OB2pEtYrZ92xA6vj8fsZqh3jyYXhFgIlLESgWKV94SIyM+qQY7PF9DSIBPDlUFHEC+kCRbLnGm
 pGkvoEGa6uS15pIIWP0xGyA3/Tf97zaZUDsFG5or6OAYrX11OOFq8w3cXFvaRJbksFW2KDZTIaX
 jQtC98ygDw6twmfdUDTD1lykEoN2NkGlOeiPEbZIq0xWarBTyylVGSN41HxX97qDbBaeFRRYvQF
 rO4aeSUKcmfujE7HOsKLnszz00Wesw=
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id
 a640c23a62f3a-c59ea4a0363mr281233366b.0.1797989649986; 
 Tue, 22 Dec 2026 17:34:09 -0800 (PST)
Received: from localhost.localdomain ([89.174.254.11])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3368sm291633466b.38.2026.12.22.17.34.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 17:34:09 -0800 (PST)
From: Marcin Kowalczyk <m.kowalczyk@ieee.org>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: [PATCH iwl-net] e1000: avoid counting linear payload multiple times
 in TSO
Date: Wed, 23 Dec 2026 02:33:41 +0100
Message-ID: <20261223013341.12978-1-m.kowalczyk@ieee.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 16:15:59 +0000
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

e1000_tx_map() accounts for each extra TSO segment by adding
skb_headlen(skb). When a forwarded GRO skb carries payload in its
linear head, those payload bytes get counted once per segment instead
of once per skb, inflating tx_bytes and the byte count used for
dynamic interrupt moderation.

skb->len already includes all payload and one set of headers. Pass the
header length already computed via skb_tcp_all_headers() in
e1000_xmit_frame() to e1000_tx_map() so each extra segment adds only
its headers. Leave DMA mappings, offload setup, and packet counts
unchanged.

This discrepancy showed up during a TCP download through a MIPS router
guest. To reproduce it, forward TCP/IPv4 bursts between lwIP peers
with GRO, GSO, and TSO enabled on both e1000 ports, then compare the
egress tx_bytes delta with the sum of ingress Ethernet frame lengths
(including padding and excluding the FCS). No driver instrumentation or
fault injection was needed.

On Linux 6.1.195 under QEMU 6.2.0 (MIPS Malta, emulated e1000), one
batch of 480 segments carrying 1440 bytes each plus 16 SYN-ACKs (140
skbs at the FORWARD hook for 496 frames) counted 1230720 bytes
instead of 718080, an excess of (496 - 140) * 1440 = 512640 bytes.
With the fix, tx_bytes matched the reference across all 15 batches on
four egress ports, accounting separately for QEMU's extra empty TCP
frames.

The overcount was also reproduced on the net tree under x86-64 QEMU.
With the fix, tx_bytes matched the reference for TCP bursts ending in
full or short segments as well as small TCP and UDP packets. The
net_core KUnit suite and stats.py procfs_hammer kselftest passed, and
x86-64 W=1 builds (allyesconfig and allmodconfig) completed without
e1000 warnings. All testing used emulated NICs; no physical hardware
was tested.

Codex helped diagnose the counter discrepancy and cross-check the
patch and test harness.

Fixes: 7753b171c4e7 ("e1000: tune our dynamic itr transmit packet accounting")
Cc: stable@vger.kernel.org
Signed-off-by: Marcin Kowalczyk <m.kowalczyk@ieee.org>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index d7e279b739b8..e2f8de8b0db2 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -2824,7 +2824,7 @@ static int e1000_tx_map(struct e1000_adapter *adapter,
 			struct e1000_tx_ring *tx_ring,
 			struct sk_buff *skb, unsigned int first,
 			unsigned int max_per_txd, unsigned int nr_frags,
-			unsigned int mss)
+			unsigned int mss, u8 hdr_len)
 {
 	struct e1000_hw *hw = &adapter->hw;
 	struct pci_dev *pdev = adapter->pdev;
@@ -2940,8 +2940,8 @@ static int e1000_tx_map(struct e1000_adapter *adapter,
 	}
 
 	segs = skb_shinfo(skb)->gso_segs ?: 1;
-	/* multiply data chunks by size of headers */
-	bytecount = ((segs - 1) * skb_headlen(skb)) + skb->len;
+	/* TSO repeats only the headers. The linear head can include data. */
+	bytecount = skb->len + (segs - 1) * hdr_len;
 
 	tx_ring->buffer_info[i].skb = skb;
 	tx_ring->buffer_info[i].segs = segs;
@@ -3107,6 +3107,7 @@ static netdev_tx_t e1000_xmit_frame(struct sk_buff *skb,
 	unsigned int len = skb_headlen(skb);
 	unsigned int nr_frags;
 	unsigned int mss;
+	u8 hdr_len = 0;
 	int count = 0;
 	int tso;
 	unsigned int f;
@@ -3135,7 +3136,6 @@ static netdev_tx_t e1000_xmit_frame(struct sk_buff *skb,
 	 * drops.
 	 */
 	if (mss) {
-		u8 hdr_len;
 		max_per_txd = min(mss << 2, max_per_txd);
 		max_txd_pwr = fls(max_per_txd) - 1;
 
@@ -3242,7 +3242,7 @@ static netdev_tx_t e1000_xmit_frame(struct sk_buff *skb,
 		tx_flags |= E1000_TX_FLAGS_NO_FCS;
 
 	count = e1000_tx_map(adapter, tx_ring, skb, first, max_per_txd,
-			     nr_frags, mss);
+			     nr_frags, mss, hdr_len);
 
 	if (count) {
 		/* The descriptors needed is higher than other Intel drivers
-- 
2.34.1

