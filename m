Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED847606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6VbPYw2h;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=bI5V3uOK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D117F60F91;
	Thu, 17 Dec 2026 18:43:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hofhu7XI5Kme; Thu, 17 Dec 2026 18:43:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1A42560F95
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533035;
	b=jxvqLpjZvo8HZO6hZPflbNw/6qZ5CJTTaMXkectUar0Dut+bzbB55Pv74MKFC33IgpIT
	 mYhpf2z2sWFNfUyqFSL2uKuWGdIrmRf3YR1QZe2KlaGnrOSHnvVCs0hSoToAkatXy8akv
	 knz8dRh1JC+nTz0MWU7bozv+1phV3yJ3XnTir76gM5iRTKY+tr/ZAUe6Vptz/eBiRwmdJ
	 ZYeYb0hpO0i2DjDaEhjQ6hkgjS7k+eskDAia5IBGfsKdCZFm0IutBkKt/iMqMoPWNcrWs
	 4YkgnhmAMyaBe2CIJhi0F/kzMCcqOMslSUzW7d0j0nq2I1mtN64rVTOzu3x3X/hp7gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
	b=V+8Qe+5D6r1qP+++rmLNLrxeXdHT2XFlSmmB74G77082OTXf37BZX70tbU71V0oMV0jx
	 qB/bxuHXyxScpLWSAJMT++fa2WR41oSrKD3AvP7V66HaA2Pl6qCfB68/sw4ari5qUPchB
	 t0cKFqR5DKDGnDsfP05rxK/2WPJGb8vxvMwM2D4hVaUR4V8EDNp5kscXJG8g9rSUUMI/g
	 o99JsedjTnQbiBZ3bGXdfbbWdQJm0PMf2kQxnbpmfHSTamb+AhwDeDNEJC7mKXNEPu+9E
	 LSogROCfKjJxI/ZK9pPxOvjqe25OlY7QwjGmAT7XUyOFnM2EKxAGMBZXNwr62Ah4uZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=bI5V3uOK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533035;
	bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6VbPYw2h5Al3vmWH7a1SxYBTxzU/Vup0IIgJ4Q9kLEYVZxAXOjJmBlFlDrnUY06iV
	 LJrojA6vtcDp3thm3f9nXhmEEfeSWYex4yslwMYbAxUVG+hrvWxlYnW6tBqZiO0FvR
	 Bw7jtyxdU0MqnsYt7eVqjigzIvnvAg0MrsXumpq1M/E6SuywzBiOYIX8Yoz1jr3FL1
	 v9zlczWwtm1mdK+Fvj4CIG9kKVasMttuVf75PsTfAjQr5dirbxOnb7YW257g+fk8WN
	 jadwZXiV52cfYgeQplTg0xLk+1mEe316SUGAK5MBP9taZ3wP7h/P0iJyhOUJrIry+1
	 iOS9BgM08qTfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1A42560F95;
	Thu, 17 Dec 2026 18:43:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BF5EFF3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD3F260F29
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jOkPf3kTY4GI for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E472B60F82
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=bI5V3uOK
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E472B60F82
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so474069b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533031; x=1798137831; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
 b=bI5V3uOKpdUuWLQR36X+c9dG5Jalb7vjhQdrF2sM9yp/lGonIjVWxBjIvaq/F3YyE9
 NCrOL9WZBEV/dGgIBvnC8aHI/5iJq8HhGcnR6OIuOfc3NrYKJ0+Xr0Mc0FMitli0+NHc
 /ztj3VltB6ooog3Q0bhb7ZmrtudcGmDTYR2D62sU5m9I8FKGOZUNpWGh6TlgA1IO7qgt
 KWQEvtODPjTN6WK1uh0Vw49umFqiWvJ+iS+fI6w63cX/yBj1FnVIBzTcM6sSeTw4tCZ9
 Z/EdWxrN0CixJEw08Zqax98XNslrTj4/W1bCcHdcicwnWZmB9mggFOGgTdKp3Av/Bs+X
 6NOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533031; x=1798137831;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
 b=mV6MTLcfvnDwLxooZnCqJBhn5FKKz/AzPx5CkdOPIsw2sleCi84LTYYfTfXD0axMJY
 OIkzRdYB0EncIKgBh+NV1lzmFFn/sUJl8T81BOWh++FrNolr4vUTCCVpDJm70P10uUUM
 6vHjqlKmZSauvywuAjEuzGukllA9wpLIN6MQ0cQOKYloIFaiwmrk7RoIAbEGyadvg4Li
 U/kUaipQ8t65CQplFim8RZlgt8NgPlJK13rvMowQ9ge7+lN853rIlkctR6/lnGM0MTlH
 MHxkHgcU5yl6xbvnAOMjMjFMUjSzI1iyWSnGjZTmU0PAaLVpUgZTVCCxnYLRapkBIkbd
 1KUA==
X-Forwarded-Encrypted: i=1;
 AL+hErHFwKlYRS7xgqmcKEYHLWMshfiEEfF5YyEwNOHYgbzn8GgBKwGCDeRso+vKu08hDYciZL8JfSYVLieAwLRnYM4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEcz/0g2Irki3XsxKzMBgHg1LlRXJYXm5eop0luDBrvx8D+DlMZ
 ME2kv2yi3EY9nT3Zl27Y8UiWga1RU3fYpoTZhmE8Ek5rwD3htKvALCIap+xcX7mX9K4=
X-Gm-Gg: AZFdTZfHcVPwe7fByW/ZX6tkjlYXhJfPUnZ3eCjrCbogS/7HNe3zNxZBQAkjS6fN4wU
 Pcs0Gdui8ebx/SWAlek1eGMJlz0R9qjIHJe3FSPluGJtKUo5zqbYb8OfgSNy1JrPLRQXE/LMHxN
 IBFbj2b5GSHXxXRqXbV48B/90UyKFJzGddSkuBy2ZfTuPzoE0jrJk7YI2HcaO9mm9SbhHYX50Ke
 tstf64Mzd0CscrFrfuAv67Z819oEa2IPm7MjYDaDnbFSncT3GMAet1s8X+YpYAlLDABWc0UA73O
 jYgVPW6PFiBfd3KP+bf3qr8/zD8s8bYo3K4k6do0Il22ozEawZzR8zlQetzBnomKdgW5UZJAlRK
 N9zBn1JllqQveJ44/NbMIhDKjd2+REgSSOY/78BygOS583oiIWw7eDX7AX54qndWpArZCrSzbFj
 nJKZY7Zj+g/RFrNVDDZJfjkckJErpZnQpF8dfUF8kSjNBrDjr22QTg3RF3usxM2o7RdZmRhBqHd
 pmL46Peypx0k4zklJBDY1FZCYfoocXIkGAKnFqR3UijM+YFB+NQxhCU/8Z93EW9NayLDjE0MO0Q
 ewFAn+v5//VHJ8ek4t4ShOVWgSBZ1/G1QiQquN6oT349H48AO2xZ9WztPICylT2/JRCPAW+pPiQ
 AhHOGLpbefPk=
X-Received: by 2002:a17:90b:1d0a:b0:3b9:54a6:5a5f with SMTP id
 98e67ed59e1d1-3b9702a214bmr2011416a91.46.1797533030913; 
 Thu, 17 Dec 2026 10:43:50 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:50 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 9/9] ixgbe: fix cleanup of multi-buffer XDP frames on
 AF_XDP Tx rings
Date: Thu, 17 Dec 2026 11:43:26 -0700
Message-ID: <20261217184316.28888-20-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An XDP frame with frags uses one descriptor per buffer, and only the last
one has the RS bit. The cleanup for rings with an AF_XDP socket frees the
frame when the first one is done, and treats the others as AF_XDP
descriptors: it reports bogus completions to userspace, and never unmaps
the frags.

Wait for the last descriptor of a frame, and clean all of them together.

Tested on X520 by redirecting 1000 and 3014 byte frames to a ring with an
AF_XDP socket.

Fixes: 470bcfd6039b ("ixgbe: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 84 +++++++++++---------
 1 file changed, 46 insertions(+), 38 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 37ca74862331..ac46a71f4105 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -446,14 +446,34 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ring, unsigned int budget)
 	return !!budget && work_done;
 }
 
-static void ixgbe_clean_xdp_tx_buffer(struct ixgbe_ring *tx_ring,
-				      struct ixgbe_tx_buffer *tx_bi)
+/* Unmap and free the XDP frame that starts at ntc. Returns the index of the
+ * descriptor after the frame.
+ */
+static u16 ixgbe_clean_xdp_tx_frame(struct ixgbe_ring *tx_ring, u16 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+	struct ixgbe_tx_buffer *tx_bi = &tx_ring->tx_buffer_info[ntc];
+	union ixgbe_adv_tx_desc *eop_desc = tx_bi->next_to_watch;
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	union ixgbe_adv_tx_desc *tx_desc;
+
+	tx_bi->xdpf = NULL;
+
+	do {
+		tx_bi = &tx_ring->tx_buffer_info[ntc];
+		tx_desc = IXGBE_TX_DESC(tx_ring, ntc);
+
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc == tx_ring->count)
+			ntc = 0;
+	} while (tx_desc != eop_desc);
+
+	xdp_return_frame(xdpf);
+
+	return ntc;
 }
 
 bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
@@ -462,38 +482,32 @@ bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	unsigned int total_packets = 0, total_bytes = 0;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	union ixgbe_adv_tx_desc *tx_desc;
+	union ixgbe_adv_tx_desc *eop_desc;
 	struct ixgbe_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
-	tx_bi = &tx_ring->tx_buffer_info[ntc];
-	tx_desc = IXGBE_TX_DESC(tx_ring, ntc);
-
 	while (ntc != ntu) {
-		if (!(tx_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
+		tx_bi = &tx_ring->tx_buffer_info[ntc];
+
+		/* Only the last descriptor of an XDP frame has the RS bit */
+		eop_desc = tx_bi->xdpf ? tx_bi->next_to_watch :
+					 IXGBE_TX_DESC(tx_ring, ntc);
+		if (!(eop_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
 			break;
 
 		total_bytes += tx_bi->bytecount;
 		total_packets += tx_bi->gso_segs;
 
-		if (tx_bi->xdpf)
-			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_bi->xdpf) {
+			ntc = ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
 			xsk_frames++;
-
-		tx_bi->xdpf = NULL;
-
-		tx_bi++;
-		tx_desc++;
-		ntc++;
-		if (unlikely(ntc == tx_ring->count)) {
-			ntc = 0;
-			tx_bi = tx_ring->tx_buffer_info;
-			tx_desc = IXGBE_TX_DESC(tx_ring, 0);
+			if (unlikely(++ntc == tx_ring->count))
+				ntc = 0;
 		}
 
 		/* issue prefetch for next Tx descriptor */
-		prefetch(tx_desc);
+		prefetch(IXGBE_TX_DESC(tx_ring, ntc));
 	}
 
 	tx_ring->next_to_clean = ntc;
@@ -544,22 +558,16 @@ void ixgbe_xsk_clean_tx_ring(struct ixgbe_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	struct ixgbe_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_buffer_info[ntc];
-
-		if (tx_bi->xdpf)
-			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_buffer_info[ntc].xdpf) {
+			ntc = ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
 			xsk_frames++;
-
-		tx_bi->xdpf = NULL;
-
-		ntc++;
-		if (ntc == tx_ring->count)
-			ntc = 0;
+			if (++ntc == tx_ring->count)
+				ntc = 0;
+		}
 	}
 
 	if (xsk_frames)
-- 
2.47.3

