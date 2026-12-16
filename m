Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E6D606E96F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lQmCeA6g;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=D1k2uyCB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 661DD82102;
	Wed, 16 Dec 2026 10:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GiDJ8jPWHakR; Wed, 16 Dec 2026 10:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4387C8210C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416643;
	b=kK9K74shdUB8a04XUhQ+7ErJeFlE1NzHWKBkZPxeHMWTktS/JFOrbkkgyDLy/3BvCRy4
	 FOB45Y8kUyMTInZSL7+TafOuxVVNAISG5t23iHCgeKJFGsdLmU5PsOOks9FAU001cggyM
	 pouI1IjHJz7ult+6FaaMlwmXG3tKbozjKl00y9qKOxEo/2O0wbnZOm3ndolbnNQaZ56WL
	 9j0YUyiAcdGNTh5U39YhfPFsVWJZnsL0KNcbAcaaFGT4T7VMFyKwdBN3aGQk9zTGmj6zT
	 +Gx7BNak+Mmy4yUziMsB8P0Rj/XHp5PHBJJjJ15Bw9O3UtLwhAakbH30LmvfH87XNLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416643;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=9ZKUlXmAd7FNJSzccuMvKWmlWTs2+ZfbQmiFbI+SD94=;
	b=GOrepJtLf/bjRSWnnjyra6yFn7Cd6itkJCUspuUYiMTwAR+UbL4GaBSpu+4VoayQWZbl
	 0btFHX0ZCxdK7P/y9Zr9ZRwDs2nX/r5y4O5OZ98hTt6skroXyanUUquqa9tfu3LlWSvV1
	 POkUIkC+7VFg05mpKdVxVvkB0Isf+Pof5V1NP5Vg8eGsaDOUKOC8aEpltGk1296LADtyu
	 hnCex71el4NczfnZmxS4nMaRR2c/yG18vNkswx2heQl08oxGsaqko4vJ/07wN3C/U2cMc
	 u4K5np1/zOCUiu8D9IhipJl6/3Y7sL4UjAhYMaPYF9Ha6WRWyQ/4aZ39aHJN9XDnpSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=D1k2uyCB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416643;
	bh=9ZKUlXmAd7FNJSzccuMvKWmlWTs2+ZfbQmiFbI+SD94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lQmCeA6gPKy/flIq6c3RxPRmYfSxGCngxI7yZL8HnVZMr1u0krqpr1tohFnnmbtSI
	 5jDxrXqmN7/uvwCmPUQ+G9bbyhpHa8dwF0BdrtKhlJqkowDLxICU4QbyfXwdfWreht
	 lhxE4hPEXSVncbzGyh2cUt8nPnaq/NrlMu/a5bNvt5jAAILQiopkliWkhZ5P4CuDqb
	 oZx+i85smPzWqaO4tsGAWHFxztL/Tgth2kjFX6CaEH8WyzI77nmmS51SbfDjVypHyx
	 laHefMrKnBwCvsf4D9tj3g+aulXqfP2+2R4X3mW6YUVt5abOAH3/uBJF7lw5B4CETp
	 yRPaC2y1e7Rdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4387C8210C;
	Wed, 16 Dec 2026 10:24:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 505921BF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:24:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 41A57820EE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D2T1upw0L0B7 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E9A6C82122
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=195.10.208.47
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.47;
 helo=mout-b-107.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=D1k2uyCB
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E9A6C82122
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:59 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jq94X2RXGz3wcx;
 Wed, 16 Dec 2026 11:23:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416636;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9ZKUlXmAd7FNJSzccuMvKWmlWTs2+ZfbQmiFbI+SD94=;
 b=D1k2uyCBLN14X3S8CfJ7tfeVX+RDTO80tQ7Fto9r5Dh1muC4rxq4RU4lN6NIBurnguldxJ
 wpNlq6MtTh4xBMSKksBYrycodZkpyoUvZaAMwVB3sf9dFlsYyRveWyouVcmNXJ7EeMXbbz
 SgJ3SXL/yrPG0gnan2q+DEyfoSw6Yp+HI54S4HYuiz32Y8EzJJRQ0D2mtigRM2TrkQWVVz
 kpJuTBx3bBLVKDAdP6DA2xkI0tMdOg8YD0R4hivHkbs8fbSXoBdub500kWSyEs48iWRsyC
 +eSaO6eyUThFCZ1ehtaccmm1Cykgx9JzXw1qd1kgr6Mq91/xuyFRAQ9FoRLO5w==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Joe Damato <joe@dama.to>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Sven Auhagen <sven.auhagen@voleatech.de>, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v9 3/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
Date: Wed, 16 Dec 2026 11:23:41 +0100
Message-ID: <20261216102346.2580138-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216102346.2580138-1-antonio@mandelbit.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq94X2RXGz3wcx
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xsk_get_pool_from_qid() checks the queue id against the stack's real
queue counts, which can be higher than the number of rings the device
has: on 82576, enabling VFs leaves a single Tx queue while keeping two
Rx queues. Disabling the pool of a queue bound before enabling VFs,
e.g. queue 1, then passes a NULL Tx ring to igb_txrx_ring_disable().

Only disable and re-enable the Tx part of the queue if it has a Tx ring,
so that the Rx ring using the pool still stops using it.

Tested with the 82576 emulated by QEMU and a zero-copy AF_XDP socket on
queue 1: closing it after enabling a VF no longer oopses and the Rx ring
no longer references the pool afterwards (checked with a debug print, as
QEMU doesn't spread traffic over the PF queues with VFs), and without
VFs queue 1 keeps receiving after the close. Not run under KASAN.

Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
Cc: stable@vger.kernel.org # 6.14+
Link: https://lore.kernel.org/netdev/20261116153041.3002666-2-antonio@mandelbit.com/
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v9: only about the missing Tx ring with VFs: the runtime suspended case
is now handled by the previous patch, which comes first (Sashiko);
dropped Janis's Reviewed-by, as the patch changed
v8: no changes
v7: no changes
v6: the message and comment name the runtime suspended case instead of
the MSI fallback, which only reaches this check with patch 4 (Sashiko);
no code changes
v5: the message also mentions the runtime suspended case (no code
changes)
v4: also handle queues with an Rx but no Tx ring, as with VFs (Sashiko):
tear down the Rx ring and skip only the Tx part; tested with a
zero-copy AF_XDP socket; subject was "don't disable rings that don't exist
..."
v3: new patch.

 drivers/net/ethernet/intel/igb/igb_xsk.c | 30 ++++++++++++++++--------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
index 39c0858..23ce4ee 100644
--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
@@ -31,15 +31,22 @@ static int igb_realloc_rx_buffer_info(struct igb_ring *ring, bool pool_present)
 	return 0;
 }
 
+/* With VFs, the device has a single Tx queue but can have more Rx queues */
+static struct igb_ring *igb_xsk_tx_ring(struct igb_adapter *adapter, u16 qid)
+{
+	return qid < adapter->num_tx_queues ? adapter->tx_ring[qid] : NULL;
+}
+
 static void igb_txrx_ring_disable(struct igb_adapter *adapter, u16 qid)
 {
-	struct igb_ring *tx_ring = adapter->tx_ring[qid];
+	struct igb_ring *tx_ring = igb_xsk_tx_ring(adapter, qid);
 	struct igb_ring *rx_ring = adapter->rx_ring[qid];
 	struct e1000_hw *hw = &adapter->hw;
 
-	set_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->flags);
-
-	wr32(E1000_TXDCTL(tx_ring->reg_idx), 0);
+	if (tx_ring) {
+		set_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->flags);
+		wr32(E1000_TXDCTL(tx_ring->reg_idx), 0);
+	}
 	wr32(E1000_RXDCTL(rx_ring->reg_idx), 0);
 
 	synchronize_net();
@@ -47,24 +54,27 @@ static void igb_txrx_ring_disable(struct igb_adapter *adapter, u16 qid)
 	/* Rx/Tx share the same napi context. */
 	napi_disable(&rx_ring->q_vector->napi);
 
-	igb_clean_tx_ring(tx_ring);
+	if (tx_ring) {
+		igb_clean_tx_ring(tx_ring);
+		memset(&tx_ring->tx_stats, 0, sizeof(tx_ring->tx_stats));
+	}
 	igb_clean_rx_ring(rx_ring);
-
 	memset(&rx_ring->rx_stats, 0, sizeof(rx_ring->rx_stats));
-	memset(&tx_ring->tx_stats, 0, sizeof(tx_ring->tx_stats));
 }
 
 static void igb_txrx_ring_enable(struct igb_adapter *adapter, u16 qid)
 {
-	struct igb_ring *tx_ring = adapter->tx_ring[qid];
+	struct igb_ring *tx_ring = igb_xsk_tx_ring(adapter, qid);
 	struct igb_ring *rx_ring = adapter->rx_ring[qid];
 
-	igb_configure_tx_ring(adapter, tx_ring);
+	if (tx_ring)
+		igb_configure_tx_ring(adapter, tx_ring);
 	igb_configure_rx_ring(adapter, rx_ring);
 
 	synchronize_net();
 
-	clear_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->flags);
+	if (tx_ring)
+		clear_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->flags);
 
 	/* call igb_desc_unused which always leaves
 	 * at least 1 descriptor unused to make sure
-- 
2.56.1

