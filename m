Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEB8606A33B
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 20:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vQLUYW+U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2x90/Oo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F74F82F49;
	Fri,  4 Dec 2026 20:44:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LhqhgLCRZ5Sr; Fri,  4 Dec 2026 20:44:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1822F82F14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796417059;
	b=OsoFsntSIrDjN8D15hoyi4rkbbiEorbv9x+/70fEm3wNOPiehpNYhW/0vRFsTfWNc3fq
	 kiROai25chWKpPymP1nFUhhmCQvQFTJJ1QUHfgFyTG+UY74cbGzZ0UbiC/5q1QN0Pu/wL
	 90JBY+uclz3J1RUfC8hYk3Y8u21fGN5YnjoZBw9jlQUaxnqVXqJkcvMZCY6YtLa2TUl0e
	 jY9nmMLVWMONrIOPxzaegGt9YlhXd2Q9+qM5Kb8ACQgGNR4t90WW2Sbw0urLAHDSwoaF0
	 2tQKMs71vEZ92zU76xVN9D0Exbd5Mq2SlhgkSRlAhGdazK/CklOz804hRPaLLKMZK7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796417059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
	b=HbXIxWTtqizoTHpqka0N3OsHbeL+ePKMVJRrHGj4pSEIROW93/FG/VN2GTPyZKAi0qNE
	 l/CSD3HZIFForsjCjyAgBQ9mz/lQPRPHulhFniXox4/w7sashsZ4G4LzUGVi1rR2CFWud
	 8mMyz3lRW+1KvcsrFiCJFpqEcYK/BpiFS90lH0DAOtlxBz5lNdO2efL9QdYn5+JFABy/U
	 1dDArYAuNlQIdYCKnTX0LA+L4aC0z5DOao+YZpCSRhc2M2VFOlpA1Xq3xRUv+DtdzZ3s8
	 +saJqSiYzyfOUWKRj3Zhjf9K994+8iOlXxyYYGwxibT+hObrirC3qpn4EPRw7ILKLkw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796417059;
	bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vQLUYW+UjdR6UREolet4gNIzAG0KiPvo2ISMhKqep1EJuTDaK/n2DEd9Ph/KVaBTc
	 1deR1LKsEiVeajlEuQZOMZuDN0v1hXt9hMkcpQ+dfwYt3+nUDE+mqhYeQcedIVvyTL
	 yRBjbpLL6tVVAqQfKeRyIqnNZs9Sf4iZDuD6yxwU29BHaaQmFFhp1aWQ/6uE0n+UjR
	 seWLSA0y0uyxmg/HsNXm+gxt0x44DK8H8JYkqYJp+P/6CnYMCZdZTXX990FuRWBiaM
	 JolEoxmqNUWEZsccSd+9jT0np8Y0h6CQRaknTW4J7ALSj1ABgJP2g4Gw7fkJCfZ3ns
	 PLZr7rf2xeYEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1822F82F14;
	Fri,  4 Dec 2026 20:44:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4ECDF9BA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4CAAB605AF
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YYCFxFue_sqk for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 20:44:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2ED03608C6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=technoboy85@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=D2x90/Oo
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2ED03608C6
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so1086148f8f.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 04 Dec 2026 12:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796417055; x=1797021855; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
 b=D2x90/OoxoDxGXyMZQ6leQn9Xgxj9TO/wBrJ0lZAaZ3SaUAIPkcJ2wFEpTDe3eOAnE
 6UlDR3//tFDpKkkGdSBvEm6H0KJTdOf7YByl4biFsiM0JVfFwq0KO77Kkvxf3NW3iPVb
 OQIwkGGex/nNWY1YRe1DrQm98ww0Ij/bQRBxIFUKGGZ4KCj5vPcawMIFINDoQVQKA1CG
 z15yasLrRKUw4sMYgtzY1c+bCjrwwjmFpTPuQbhRr38pNXk+c5qidzNbCFMwbR2fcZdE
 fIJOhsio0SuS4bnD9zmJvbdNmjWwyt8qp0af28lY+1LY1qDlqTy48w+VAgQlmQCfJbx/
 PMhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796417055; x=1797021855;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
 b=qDyJk5jxmLO7WbJauTL1rEfSNVB4b7HwDPcgmcePEVldPht9DQrYjZfiUSRIBJPpBp
 30ZFpewndO7rSspprPSDSZadlLcVgvXK92HVTc5wLXfAsfnahpN3A4DKCbX4mveLCYe1
 Mm6hLhXuefvr0j5K5DhhKNueHoQxGKhB6pbyuZlC8mebl83DweQBGph6Ix8TdF3gh9Wt
 hnVIhV0rvl6hyCbMyZIZJGBup5JIRtuCd5FgpF22fjHeevcCM7TuvudC7ApCC7OAFPP8
 wIAFPEVHtaaVDUu5Tdde2aWI2W0/NtVt/AKAsYLUqQmy6+nkvdKIRi5UAhNoEVSuPkUU
 RQEA==
X-Forwarded-Encrypted: i=1;
 AL+hErEoC0S+yntEOiumyK171HMgve3TzSMwv+g16pyGP/J43EB8Oh5kOXW6w8CMwv9dCK01f/V0P9vM4dca5z5ox24=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHjX71+X8dduSSc5kFmXCcU0q2lknEgKA5EoZvrGgzmdjJT/VcQ
 MGUzJudDCa5gNBPyOZYP2cCib8jen70Fxf0HFa6sCIGBbZ+wpJcvwX83
X-Gm-Gg: AZFdTZekrghg0OXRQjQ5Jn1ztF9WG/t2LYaLoprCqszpdtnQBLDRevoKY3p9jC40fXV
 wSfyFIW3++0iCdv86Im4dSQ71kMnH9XJ+ZwM8rfLCeb+u9soByCzVNK0bsB1nyFwBiLXcAoKx/f
 PDX2CcO0vHg/Y9Cow3ecB7yRVoZx1iR2+jlGA5PJEfQPbH2NZHs41YHG4ePNlBZzt61Ec/JANk+
 0VcoMotWy6Oga/RoQO+XHm0RVov1m5r0vYzpF2YBVDnhWAovbZtEnXrmU09lLePFovv1buucffW
 ZRgWIaiTG9NNIOqC4+eNvNCRGw/PdEMI8m1/IJFw5+JYqk7GrfahxCQqg90ePTlZvuopMh+IsCl
 ZSziy+fi6LBiyRLOW3NU41vDoyk75c8itNDVqYrk7K4ryz+JBApheNQlkLSo0etvUKJ9mRgU8gK
 pBHN4m0R1FvZ0/MobE0jx/0tO6kD+rRgYeQtn1z3/sH+XZz32cjLjfrTEa2pEIRIvD6oie+HMDt
 fDQaJ1X8mjfURGvzwHa+2Smc7i0Fk2FaDl+eKvXNqHbFSfvHNzYFFwCSgmhur1OBHqVZmI+EhOK
 VsNz5FFD7H4LEadxPszQ5rs5ROqaE0cjesHqQqHCUtCv5eTDCZNS5DNg6b7NYem1O70=
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id
 ffacd0b85a97d-4d1dd3aed96mr5849326f8f.0.1796417054908; 
 Fri, 04 Dec 2026 12:44:14 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 12:44:14 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Mohsin Bashir <mohsin.bashr@gmail.com>,
 "Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 6/6] e1000e: add .ndo_xdp_xmit support
Date: Fri,  4 Dec 2026 21:44:00 +0100
Message-ID: <20261204204400.87468-7-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow the device to be the target of XDP_REDIRECT, by implementing
.ndo_xdp_xmit, including frames spanning multiple buffers.

The redirected frames are placed on the Tx ring with the Tx queue lock
held, as it is shared with the regular transmit path, and are returned
on Tx completion. As the Tx ring is always available when the interface
is up, the feature doesn't depend on an XDP program being attached.

To make sure the Tx ring is not cleaned while frames are being placed on
it, e1000e_down() now takes the Tx queue lock when stopping the queue,
after flagging the device as down.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +-
 drivers/net/ethernet/intel/e1000e/netdev.c | 158 +++++++++++++++++++--
 2 files changed, 156 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index b11b0bb38d5e..fd33ed337248 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -129,6 +129,7 @@ enum e1000_boards {
 enum e1000_tx_buf_type {
 	E1000_TX_BUF_SKB = 0,
 	E1000_TX_BUF_XDP_TX,
+	E1000_TX_BUF_XDP_XMIT,
 };
 
 /* wrappers around a pointer to a socket buffer,
@@ -137,8 +138,12 @@ enum e1000_tx_buf_type {
 struct e1000_buffer {
 	dma_addr_t dma;
 	struct sk_buff *skb;
-	/* XDP_TX buffer, returned to its page_pool on completion */
-	netmem_ref netmem;
+	union {
+		/* XDP_TX buffer, returned to its page_pool on completion */
+		netmem_ref netmem;
+		/* frame from .ndo_xdp_xmit(), set on its first buffer */
+		struct xdp_frame *xdpf;
+	};
 	unsigned long time_stamp;
 	u16 length;
 	u16 next_to_watch;
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 9926cd84ce21..607da8121d42 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -987,13 +987,21 @@ static void e1000_put_txbuf(struct e1000_ring *tx_ring,
 			dev_consume_skb_any(buffer_info->skb);
 		buffer_info->skb = NULL;
 	}
-	if (buffer_info->type == E1000_TX_BUF_XDP_TX) {
-		netmem_ref netmem = buffer_info->netmem;
-
-		page_pool_put_full_netmem(netmem_get_pp(netmem), netmem, false);
+	switch (buffer_info->type) {
+	case E1000_TX_BUF_XDP_TX:
+		page_pool_put_full_netmem(netmem_get_pp(buffer_info->netmem),
+					  buffer_info->netmem, false);
 		buffer_info->netmem = 0;
-		buffer_info->type = E1000_TX_BUF_SKB;
+		break;
+	case E1000_TX_BUF_XDP_XMIT:
+		if (buffer_info->xdpf)
+			xdp_return_frame(buffer_info->xdpf);
+		buffer_info->xdpf = NULL;
+		break;
+	default:
+		break;
 	}
+	buffer_info->type = E1000_TX_BUF_SKB;
 	buffer_info->time_stamp = 0;
 }
 
@@ -3790,7 +3798,8 @@ void e1000e_down(struct e1000_adapter *adapter, bool reset)
 		ew32(RCTL, rctl & ~E1000_RCTL_EN);
 	/* flush and sleep below */
 
-	netif_stop_queue(netdev);
+	/* also waits for .ndo_xdp_xmit() to release the Tx ring */
+	netif_tx_disable(netdev);
 
 	/* disable transmits in the hardware */
 	tctl = er32(TCTL);
@@ -6875,6 +6884,138 @@ static int e1000_xdp(struct net_device *netdev, struct netdev_bpf *xdp)
 	}
 }
 
+/**
+ * e1000_xdp_xmit_frame - place a redirected XDP frame on the Tx ring
+ * @tx_ring: Tx descriptor ring
+ * @xdpf: frame to transmit
+ *
+ * Must be called with the Tx queue lock held, as the ring is shared with
+ * the regular transmit path.
+ *
+ * Return: true on success, false if the frame was not placed on the ring.
+ **/
+static bool e1000_xdp_xmit_frame(struct e1000_ring *tx_ring,
+				 struct xdp_frame *xdpf)
+{
+	struct device *dev = &tx_ring->adapter->pdev->dev;
+	const struct skb_shared_info *sinfo = NULL;
+	u32 i, first, last, nr_frags = 0;
+	struct e1000_buffer *buffer_info;
+
+	if (unlikely(xdp_frame_has_frags(xdpf))) {
+		sinfo = xdp_get_shared_info_from_frame(xdpf);
+		nr_frags = sinfo->nr_frags;
+	}
+
+	if (unlikely(e1000_desc_unused(tx_ring) < nr_frags + 1))
+		return false;
+
+	first = tx_ring->next_to_use;
+	i = first;
+
+	for (u32 f = 0; f <= nr_frags; f++) {
+		dma_addr_t dma;
+		u32 len;
+
+		if (!f) {
+			len = xdpf->len;
+			dma = dma_map_single(dev, xdpf->data, len,
+					     DMA_TO_DEVICE);
+		} else {
+			const skb_frag_t *frag = &sinfo->frags[f - 1];
+
+			len = skb_frag_size(frag);
+			dma = skb_frag_dma_map(dev, frag);
+		}
+
+		if (dma_mapping_error(dev, dma))
+			goto unmap;
+
+		buffer_info = &tx_ring->buffer_info[i];
+		buffer_info->type = E1000_TX_BUF_XDP_XMIT;
+		buffer_info->xdpf = f ? NULL : xdpf;
+		buffer_info->dma = dma;
+		buffer_info->length = len;
+		buffer_info->mapped_as_page = !!f;
+		buffer_info->time_stamp = jiffies;
+		buffer_info->next_to_watch = i;
+		buffer_info->segs = 0;
+		buffer_info->bytecount = 0;
+
+		e1000_xdp_tx_desc(tx_ring, i, dma, len, f == nr_frags);
+
+		last = i;
+		if (unlikely(++i == tx_ring->count))
+			i = 0;
+	}
+
+	/* the frame is completed when its last descriptor is done */
+	tx_ring->buffer_info[first].next_to_watch = last;
+	tx_ring->buffer_info[last].segs = 1;
+	tx_ring->buffer_info[last].bytecount = xdp_get_frame_len(xdpf);
+
+	tx_ring->next_to_use = i;
+
+	return true;
+
+unmap:
+	/* the frame is freed by the caller */
+	tx_ring->buffer_info[first].xdpf = NULL;
+
+	while (i != first) {
+		if (i-- == 0)
+			i = tx_ring->count - 1;
+
+		e1000_put_txbuf(tx_ring, &tx_ring->buffer_info[i], false);
+	}
+
+	return false;
+}
+
+/**
+ * e1000_xdp_xmit - transmit XDP frames redirected from other devices
+ * @netdev: network interface device structure
+ * @n: number of frames to transmit
+ * @frames: frames to transmit
+ * @flags: XDP_XMIT_* flags
+ *
+ * Return: the number of frames placed on the Tx ring, negative on failure.
+ **/
+static int e1000_xdp_xmit(struct net_device *netdev, int n,
+			  struct xdp_frame **frames, u32 flags)
+{
+	struct e1000_adapter *adapter = netdev_priv(netdev);
+	struct e1000_ring *tx_ring = adapter->tx_ring;
+	struct netdev_queue *nq;
+	int nxmit = 0;
+
+	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))
+		return -EINVAL;
+
+	nq = netdev_get_tx_queue(netdev, 0);
+	__netif_tx_lock(nq, smp_processor_id());
+
+	/* e1000e_down() takes the lock after setting the flag, so the Tx ring
+	 * can't be cleaned while the frames are being placed on it
+	 */
+	if (unlikely(test_bit(__E1000_DOWN, &adapter->state))) {
+		__netif_tx_unlock(nq);
+		return -ENETDOWN;
+	}
+
+	txq_trans_cond_update(nq);
+
+	while (nxmit < n && e1000_xdp_xmit_frame(tx_ring, frames[nxmit]))
+		nxmit++;
+
+	if (flags & XDP_XMIT_FLUSH)
+		e1000_xdp_ring_update_tail(tx_ring);
+
+	__netif_tx_unlock(nq);
+
+	return nxmit;
+}
+
 static const struct net_device_ops e1000e_netdev_ops = {
 	.ndo_open		= e1000e_open,
 	.ndo_stop		= e1000e_close,
@@ -6894,6 +7035,7 @@ static const struct net_device_ops e1000e_netdev_ops = {
 #endif
 	.ndo_set_features	= e1000_set_features,
 	.ndo_bpf		= e1000_xdp,
+	.ndo_xdp_xmit		= e1000_xdp_xmit,
 	.ndo_fix_features	= e1000_fix_features,
 	.ndo_features_check	= passthru_features_check,
 	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
@@ -7109,9 +7251,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	netdev->features |= NETIF_F_HIGHDMA;
 	netdev->vlan_features |= NETIF_F_HIGHDMA;
 
-	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
-			      NETDEV_XDP_ACT_REDIRECT |
-			      NETDEV_XDP_ACT_RX_SG);
+	libeth_xdp_set_features(netdev);
 
 	/* MTU range: 68 - max_hw_frame_size */
 	netdev->min_mtu = ETH_MIN_MTU;
-- 
2.56.1

