Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C63606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 21:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JomZG9DV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sej5SmbR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8AAF260606;
	Mon,  7 Dec 2026 21:50:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zhapcCKB-LxG; Mon,  7 Dec 2026 21:50:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4DC02605DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796680204;
	b=BeGBnIhfqRxpucf4yg53KLQAbJ+Mdah4PlY07tFLVoQgSLPoMyJIaUyamNApPV9/sLjV
	 Eg/4INe/S2IwE5nKMhhvgH0qrlBDmcRAAV+AToBT8l0vVNM+8cl7jb192wZMEqAhMjfIE
	 y1hN6c3wb4/leae9N3BNuK9FeEznYzXphQ3IC6yGvuoIn8llSfT+N2s0jTqc+0PbrFo2y
	 rKP2+uBlQhLqT3UAzvyDZ31hyQpVim6cgSm40xmeVneiAwk0YiC9UOPDnpIP/kJafKlHn
	 FHJSXreGulsG0U6BRmZdEIhCMGre21O2AtCk/dAJQ5tEbWu1HprXPD+Z5QrWgG3SUkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680204;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PLrM4WOzk5wm6WxSpNnXOsVHJ5uTZmQBWxIAN/Qgnrw=;
	b=kN6cVYEMikOl3vnjU9hfzYzVEchX+RK3ruTs0Jfm0+cGuPbQ78pflCvxz3PWavqVoAkv
	 Vl4oz+sYazxkbN26KrLDCrC3JWVj66lEVsOoUUF3NnSZLRmNT98TCDq/fx9gbhW3vGRuF
	 5mXjqPMIX2lIhRwXKMlEPLLuGaztXRnvjbUrBaGFoK2hmuZ83/C3O3tbf0APjMk4IoigZ
	 3Mtp08NMxl9DvuPEa1tT23sbVrRqP2sTsZABDvAWglcX87Ly3xRC0cugTO4qwUzJWtKk1
	 XBGdVcmkBtyE0+aCApcf9aBZZZltcW0eeeRANx9Z8ZDhiSyeKRpnuQrgzh/llJzw1nA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796680204;
	bh=PLrM4WOzk5wm6WxSpNnXOsVHJ5uTZmQBWxIAN/Qgnrw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JomZG9DVUMQ+QmWnpHhUNjvQpME6jGuQDcDEMLkzjPVtVHcb5KbcBZVqOnJAAbqiS
	 J3uJ1FYjNB7SHE7gnt+fsm3OUC2JiVezYvMAJ31vds9eSu3/bLoE2ArHG2rqMKyjZN
	 S8YGL7PvBulmSL6DHFq2S/IiqWobxvf1R/hIAE60w/NYOU31FMD0FlwxyJNAZe2grT
	 gO66s1CUTLdJDvjvKJdhAEBPSuaCrrjydn6kha/miLe/kx89zShliO0RORbAZhvMkI
	 GHngIYuQATCPnE/eKLl/YT4h1wosFfjkEy+SlWpuJpye/cyLdqqLf+PcBQsQjBU0ei
	 91wvN5hVBXRwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DC02605DB;
	Mon,  7 Dec 2026 21:50:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 32CDC2FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 21:50:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 18795403C8
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 21:50:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IuyIsTct1ehY for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 21:50:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 705B8403B3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=technoboy85@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Sej5SmbR
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 705B8403B3
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 21:50:00 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so30182605e9.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 13:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796680199; x=1797284999; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PLrM4WOzk5wm6WxSpNnXOsVHJ5uTZmQBWxIAN/Qgnrw=;
 b=Sej5SmbRYmhODhKjfN8IzLb5B309wMsU/YOXvfoflUpKsEShX/+qOXMFY3tdlwxx+5
 8Kmbz/jTgyfVZmJCWsBWarXS+n6aI+0ebKAiaTvUKuttLfeeyuM/dDLP68hm3U2gOGdE
 O8iLC866g3HXiAcolibnWdxt/icEHUDMptu2yy+IvglucXb6+Ab2r1krRpef/KYH5GIM
 RbQATYa470INyjKURHXXA+zFDR6yhMLi8qe6zz/MRwYBEGAOSHeA9qbWwAn7AcoPnIhl
 8bhBFwvTYUzmCM+7T0y9GIrB16HnOP10nV8b41QQfLLKm2NpWZQ8TubsU5VlPBwtbjmF
 4H/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796680199; x=1797284999;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PLrM4WOzk5wm6WxSpNnXOsVHJ5uTZmQBWxIAN/Qgnrw=;
 b=rqYKppKn3AJXbQUglK4Dyqz02UxnGMAXIztsnnfdA57mPsaYIWul1Fc30EJDekFFMT
 ZvDBpjcYG0xUgSlIUBKGl802YRAe3cLTnhlhTQBzp//u/5wRfpKVbTu466I5IhvbZIgW
 TkbKwN+RqI7+m4HLxGbBJiMppC2PYOA1jX9lkcLmhIp/d+b47BUeQnx/tkSFgK5ww5x0
 +U2ZbUQh42udQvYNQhTb3RIj8eL5ydaeNzfO+qXfZIRYVQ1N3+pn8FcIwESVFNGhj3sS
 cluG6OD9mhwNbPpe6WUZ5kobVw3fo+g6KB2vRomTkqhTPCqwzNpzolfc9aWIchSr+lne
 RdBg==
X-Forwarded-Encrypted: i=1;
 AL+hErE8ycnU+lZdOqUzALX4H+XohWXypcDFKdefi6tafu9jONAKZ2kaBx5SxGKLUJVnYpDDq4EUyzSUSo79EaccAx4=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+q1Jl7uWTbJnWF2+lnFoJyUPnvaq+2T0Z+AoF9DOXWSgYf1oP3
 Dq2KUVVVpvOTKKP+S+9iTWB4Kr01/PG4ZDtLIXak5mNkGRA1WVKAq/kJ
X-Gm-Gg: AZFdTZds+sH/5bfu/6lAuq8uuXn8Qf6KH9PmYuKdWUQL1vCHGfzb7vW6ptIR6ydtOhO
 HC4Ln+koxb+yLgv2R9ZJRc/YtVdG1LRGEyR4NeGmM5BMGOUmj6vqdWjwT1Z7MUIdL4wtX49XJ9m
 Cj79gnosgeNoWiENVyKGZ+m6YmxmWNzay48D0VJHCpvPRWuk5HIrtxgvO3xOZVAuI3CPufbBHrI
 ujaB33rcBptRzIsLAEL4k8hk93lgaddEQiGXr9vIvaC8exVwvEzf3JJVQ0qzqE5tP5x4b1U3k0B
 2xBai5EIKKmOwUxAuU41rpQLq8EIrDHfy/2fBT2bgiDudwhxg89iuqCsW2AfV0Y43LlPlPfYwaZ
 Kc4ccS2kXK4+0CGF6vzqDdyXQ36gI+yKvWeaheaqfW72KGFoWqA/gEVuRvMyu/8xBehZ9rwgQ+l
 gbE6BlBfgGtLkmwvefA+YLPVbxPCZbmh2U81C9GvhQEalZ0rM6aohHWJxMbHKranE2ndr9wtYLK
 F7Vdh3Ho7oWSUhRWYO3kFLL1aFfkGEmULpJlGfso5rf9WjXsF5b5hMz+oyTq7sf21LSHbEbm4z4
 hMNbJ0CMqr20cS/7xocxjBYWpsKiN84v1X4SnnDjk1HevA==
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id
 5b1f17b1804b1-4bbeb8c97camr258414365e9.16.1796680198932; 
 Mon, 07 Dec 2026 13:49:58 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c51f77sm30631965e9.12.2026.12.07.13.49.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 13:49:58 -0800 (PST)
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
Subject: [PATCH net-next v5 5/6] e1000e: add XDP support
Date: Mon,  7 Dec 2026 22:49:43 +0100
Message-ID: <20261204204400.87468-6-technoboy85@gmail.com>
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

Add support for XDP programs, with the XDP_PASS, XDP_DROP, XDP_ABORTED,
XDP_TX and XDP_REDIRECT actions, including frames spanning multiple
buffers.

The XDP program runs on the xdp_buff built by the Rx routine. When an
XDP program is attached or detached, the interface is reset, so that the
Rx buffers are reallocated with the headroom needed by XDP and mapped
bidirectionally.

As the hardware is always programmed for 2 KB buffers, with jumbo frames
enabled a frame can span multiple buffers, so XDP programs without frags
support are only allowed with an MTU up to 1500.

The device has a single Tx queue, which is shared with the regular
transmit path: XDP_TX frames are placed on it with the Tx queue lock
held, and the tail is updated once at the end of the NAPI poll. The
buffers are already mapped by the page_pool, and are returned to it on
Tx completion, which is skipped for XDP frames when polling with a zero
budget, as page_pool APIs can't be used from netpoll.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +
 drivers/net/ethernet/intel/e1000e/netdev.c | 315 ++++++++++++++++++++-
 2 files changed, 319 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index 41c96edf1a9c..b11b0bb38d5e 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -126,18 +126,26 @@ enum e1000_boards {
 	board_pch_ptp
 };
 
+enum e1000_tx_buf_type {
+	E1000_TX_BUF_SKB = 0,
+	E1000_TX_BUF_XDP_TX,
+};
+
 /* wrappers around a pointer to a socket buffer,
  * so a DMA handle can be stored along with the buffer
  */
 struct e1000_buffer {
 	dma_addr_t dma;
 	struct sk_buff *skb;
+	/* XDP_TX buffer, returned to its page_pool on completion */
+	netmem_ref netmem;
 	unsigned long time_stamp;
 	u16 length;
 	u16 next_to_watch;
 	unsigned int segs;
 	unsigned int bytecount;
 	u16 mapped_as_page;
+	u8 type;
 };
 
 struct e1000_ring {
@@ -248,6 +256,7 @@ struct e1000_adapter {
 
 	/* Rx */
 	struct e1000_ring *rx_ring ____cacheline_aligned_in_smp;
+	struct bpf_prog *xdp_prog;
 
 	u32 rx_int_delay;
 	u32 rx_abs_int_delay;
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 155dc8d32348..9926cd84ce21 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -664,6 +664,211 @@ static bool e1000_rx_populate_skb(struct sk_buff *skb,
 	return true;
 }
 
+/**
+ * e1000_xdp_tx_desc - fill a Tx descriptor for an XDP frame
+ * @tx_ring: Tx descriptor ring
+ * @i: index of the descriptor to fill
+ * @dma: DMA address of the buffer
+ * @len: length of the buffer
+ * @last: whether the buffer is the last one of the frame
+ **/
+static void e1000_xdp_tx_desc(struct e1000_ring *tx_ring, u32 i,
+			      dma_addr_t dma, u32 len, bool last)
+{
+	struct e1000_tx_desc *tx_desc = E1000_TX_DESC(*tx_ring, i);
+	u32 txd_lower = E1000_TXD_CMD_IFCS | len;
+
+	if (last)
+		txd_lower |= tx_ring->adapter->txd_cmd;
+
+	tx_desc->buffer_addr = cpu_to_le64(dma);
+	tx_desc->lower.data = cpu_to_le32(txd_lower);
+	tx_desc->upper.data = 0;
+}
+
+/**
+ * e1000_xdp_tx_buff - place an XDP_TX frame on the Tx ring
+ * @tx_ring: Tx descriptor ring
+ * @xdp: frame to transmit, made of buffers from the Rx page_pool
+ *
+ * Must be called with the Tx queue lock held, as the ring is shared with
+ * the regular transmit path. The buffers are already DMA mapped by the
+ * page_pool, and are returned to it on Tx completion.
+ *
+ * Return: true on success, false if there are not enough free descriptors.
+ **/
+static bool e1000_xdp_tx_buff(struct e1000_ring *tx_ring,
+			      const struct xdp_buff *xdp)
+{
+	struct device *dev = &tx_ring->adapter->pdev->dev;
+	const struct skb_shared_info *sinfo = NULL;
+	u32 i, first, last, nr_frags = 0, bytes = 0;
+	struct e1000_buffer *buffer_info;
+
+	if (unlikely(xdp_buff_has_frags(xdp))) {
+		sinfo = xdp_get_shared_info_from_buff(xdp);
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
+		netmem_ref netmem;
+		dma_addr_t dma;
+		u32 off, len;
+
+		if (!f) {
+			netmem = virt_to_netmem(xdp->data);
+			off = offset_in_page(xdp->data);
+			len = xdp->data_end - xdp->data;
+		} else {
+			const skb_frag_t *frag = &sinfo->frags[f - 1];
+
+			netmem = skb_frag_netmem(frag);
+			off = skb_frag_off(frag);
+			len = skb_frag_size(frag);
+		}
+
+		dma = page_pool_get_dma_addr_netmem(netmem) + off;
+		dma_sync_single_for_device(dev, dma, len, DMA_BIDIRECTIONAL);
+
+		buffer_info = &tx_ring->buffer_info[i];
+		buffer_info->type = E1000_TX_BUF_XDP_TX;
+		buffer_info->netmem = netmem;
+		buffer_info->time_stamp = jiffies;
+		buffer_info->next_to_watch = i;
+		buffer_info->segs = 0;
+		buffer_info->bytecount = 0;
+		bytes += len;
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
+	tx_ring->buffer_info[last].bytecount = bytes;
+
+	tx_ring->next_to_use = i;
+
+	return true;
+}
+
+/**
+ * e1000_xdp_ring_update_tail - notify the hardware about new XDP frames
+ * @tx_ring: Tx descriptor ring
+ *
+ * Must be called with the Tx queue lock held.
+ **/
+static void e1000_xdp_ring_update_tail(struct e1000_ring *tx_ring)
+{
+	/* Force memory writes to complete before letting h/w
+	 * know there are new descriptors to fetch.
+	 */
+	wmb();
+	if (tx_ring->adapter->flags2 & FLAG2_PCIM2PCI_ARBITER_WA)
+		e1000e_update_tdt_wa(tx_ring, tx_ring->next_to_use);
+	else
+		writel(tx_ring->next_to_use, tx_ring->tail);
+}
+
+/**
+ * e1000_xdp_xmit_back - transmit an XDP_TX frame
+ * @adapter: board private structure
+ * @xdp: frame to transmit
+ *
+ * Return: true on success, false if the frame must be dropped.
+ **/
+static bool e1000_xdp_xmit_back(struct e1000_adapter *adapter,
+				const struct xdp_buff *xdp)
+{
+	struct netdev_queue *nq = netdev_get_tx_queue(adapter->netdev, 0);
+	bool ret;
+
+	/* The Tx ring is shared with the regular transmit path */
+	__netif_tx_lock(nq, smp_processor_id());
+	txq_trans_cond_update(nq);
+	ret = e1000_xdp_tx_buff(adapter->tx_ring, xdp);
+	__netif_tx_unlock(nq);
+
+	return ret;
+}
+
+/**
+ * e1000_finalize_xdp - complete the XDP actions done in a NAPI poll
+ * @adapter: board private structure
+ * @act: mask of the XDP actions done
+ **/
+static void e1000_finalize_xdp(struct e1000_adapter *adapter, u32 act)
+{
+	if (act & LIBETH_XDP_REDIRECT)
+		xdp_do_flush();
+
+	if (act & LIBETH_XDP_TX) {
+		struct netdev_queue *nq;
+
+		nq = netdev_get_tx_queue(adapter->netdev, 0);
+		__netif_tx_lock(nq, smp_processor_id());
+		e1000_xdp_ring_update_tail(adapter->tx_ring);
+		__netif_tx_unlock(nq);
+	}
+}
+
+/**
+ * e1000_run_xdp - run the XDP program on a received frame
+ * @adapter: board private structure
+ * @xdp: received frame
+ * @prog: XDP program to run
+ *
+ * Return: LIBETH_XDP_PASS if the frame must be passed up the stack,
+ * otherwise the frame was consumed and the action done is returned.
+ **/
+static u32 e1000_run_xdp(struct e1000_adapter *adapter,
+			 struct libeth_xdp_buff *xdp, struct bpf_prog *prog)
+{
+	struct net_device *netdev = adapter->netdev;
+	u32 act;
+
+	act = bpf_prog_run_xdp(prog, &xdp->base);
+	switch (act) {
+	case XDP_PASS:
+		return LIBETH_XDP_PASS;
+	case XDP_TX:
+		if (unlikely(!e1000_xdp_xmit_back(adapter, &xdp->base)))
+			goto out_failure;
+
+		xdp->data = NULL;
+
+		return LIBETH_XDP_TX;
+	case XDP_REDIRECT:
+		if (unlikely(xdp_do_redirect(netdev, &xdp->base, prog)))
+			goto out_failure;
+
+		xdp->data = NULL;
+
+		return LIBETH_XDP_REDIRECT;
+	default:
+		bpf_warn_invalid_xdp_action(netdev, prog, act);
+		fallthrough;
+	case XDP_ABORTED:
+out_failure:
+		trace_xdp_exception(netdev, prog, act);
+		fallthrough;
+	case XDP_DROP:
+		libeth_xdp_return_buff(xdp);
+
+		return LIBETH_XDP_DROP;
+	}
+}
+
 /**
  * e1000_clean_rx_irq - Send received data up the network stack
  * @rx_ring: Rx descriptor ring
@@ -678,9 +883,12 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx_ring, int budget)
 	struct net_device *netdev = adapter->netdev;
 	struct libeth_rq_napi_stats rs = { };
 	u32 ntc = rx_ring->next_to_clean;
-	u32 cleaned_count = 0;
+	u32 cleaned_count = 0, xdp_act = 0;
+	struct bpf_prog *xdp_prog;
 	bool strip_fcs;
 
+	xdp_prog = READ_ONCE(adapter->xdp_prog);
+
 	strip_fcs = !(adapter->flags2 & FLAG2_CRC_STRIPPING) &&
 		    !(netdev->features & NETIF_F_RXFCS);
 
@@ -710,10 +918,23 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx_ring, int budget)
 
 		/* errors are only valid for DD + EOP descriptors */
 		if ((staterr & E1000_RXD_STAT_EOP) && likely(xdp->data)) {
+			u32 act = LIBETH_XDP_PASS;
+
 			if (unlikely((staterr & E1000_RXDEXT_ERR_FRAME_ERR_MASK) &&
-				     !(netdev->features & NETIF_F_RXALL)))
+				     !(netdev->features & NETIF_F_RXALL))) {
 				libeth_xdp_return_buff_slow(xdp);
-			else
+				act = LIBETH_XDP_DROP;
+			} else if (xdp_prog) {
+				len = xdp_get_buff_len(&xdp->base);
+				act = e1000_run_xdp(adapter, xdp, xdp_prog);
+				if (act != LIBETH_XDP_PASS) {
+					rs.packets++;
+					rs.bytes += len;
+					xdp_act |= act;
+				}
+			}
+
+			if (act == LIBETH_XDP_PASS)
 				libeth_xdp_run_pass(xdp, NULL, &adapter->napi,
 						    &rs, rx_desc, NULL,
 						    e1000_rx_populate_skb);
@@ -731,6 +952,9 @@ static int e1000_clean_rx_irq(struct e1000_ring *rx_ring, int budget)
 	rx_ring->next_to_clean = ntc;
 	libeth_xdp_save_buff(&rx_ring->xdp, xdp);
 
+	if (xdp_act)
+		e1000_finalize_xdp(adapter, xdp_act);
+
 	cleaned_count = e1000_desc_unused(rx_ring);
 	if (cleaned_count)
 		e1000_alloc_rx_buffers(rx_ring, cleaned_count);
@@ -763,6 +987,13 @@ static void e1000_put_txbuf(struct e1000_ring *tx_ring,
 			dev_consume_skb_any(buffer_info->skb);
 		buffer_info->skb = NULL;
 	}
+	if (buffer_info->type == E1000_TX_BUF_XDP_TX) {
+		netmem_ref netmem = buffer_info->netmem;
+
+		page_pool_put_full_netmem(netmem_get_pp(netmem), netmem, false);
+		buffer_info->netmem = 0;
+		buffer_info->type = E1000_TX_BUF_SKB;
+	}
 	buffer_info->time_stamp = 0;
 }
 
@@ -890,11 +1121,12 @@ static void e1000e_tx_hwtstamp_work(struct work_struct *work)
 /**
  * e1000_clean_tx_irq - Reclaim resources after transmit completes
  * @tx_ring: Tx descriptor ring
+ * @budget: NAPI budget, zero when called from netpoll
  *
  * the return value indicates whether actual cleaning was done, there
  * is no guarantee that everything was cleaned
  **/
-static bool e1000_clean_tx_irq(struct e1000_ring *tx_ring)
+static bool e1000_clean_tx_irq(struct e1000_ring *tx_ring, int budget)
 {
 	struct e1000_adapter *adapter = tx_ring->adapter;
 	struct net_device *netdev = adapter->netdev;
@@ -915,6 +1147,12 @@ static bool e1000_clean_tx_irq(struct e1000_ring *tx_ring)
 		bool cleaned = false;
 
 		dma_rmb();		/* read buffer_info after eop_desc */
+
+		/* XDP frames can't be freed without a NAPI budget */
+		if (unlikely(!budget &&
+			     tx_ring->buffer_info[i].type != E1000_TX_BUF_SKB))
+			break;
+
 		for (; !cleaned; count++) {
 			tx_desc = E1000_TX_DESC(*tx_ring, i);
 			buffer_info = &tx_ring->buffer_info[i];
@@ -1000,6 +1238,7 @@ static int e1000_rx_fq_create(struct e1000_ring *rx_ring)
 		.count		= rx_ring->count,
 		.type		= LIBETH_FQE_SHORT,
 		.truesize	= PAGE_SIZE,
+		.xdp		= !!READ_ONCE(adapter->xdp_prog),
 		.nid		= NUMA_NO_NODE,
 	};
 	u32 len;
@@ -1986,7 +2225,7 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 
 	adapter = netdev_priv(poll_dev);
 
-	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
+	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring, budget);
 
 	work_done = e1000_clean_rx_irq(adapter->rx_ring, budget);
 
@@ -5310,6 +5549,13 @@ static int e1000_change_mtu(struct net_device *netdev, int new_mtu)
 		return -EINVAL;
 	}
 
+	/* frames bigger than a buffer can't be handled by every XDP program */
+	if (new_mtu > ETH_DATA_LEN && adapter->xdp_prog &&
+	    !adapter->xdp_prog->aux->xdp_has_frags) {
+		e_err("Jumbo Frames not supported by the XDP program.\n");
+		return -EINVAL;
+	}
+
 	/* Jumbo frame workaround on 82579 and newer requires CRC be stripped */
 	if ((adapter->hw.mac.type >= e1000_pch2lan) &&
 	    !(adapter->flags2 & FLAG2_CRC_STRIPPING) &&
@@ -6575,6 +6821,60 @@ static int e1000_set_features(struct net_device *netdev,
 	return 1;
 }
 
+/**
+ * e1000_xdp_setup - attach or detach an XDP program
+ * @netdev: network interface device structure
+ * @bpf: XDP program setup structure
+ *
+ * Return: 0 on success, negative on failure
+ **/
+static int e1000_xdp_setup(struct net_device *netdev, struct netdev_bpf *bpf)
+{
+	struct e1000_adapter *adapter = netdev_priv(netdev);
+	struct bpf_prog *prog = bpf->prog, *old_prog;
+	bool running = netif_running(netdev);
+	bool need_reset;
+
+	/* with jumbo frames enabled, a frame can span multiple buffers */
+	if (prog && !prog->aux->xdp_has_frags && netdev->mtu > ETH_DATA_LEN) {
+		NL_SET_ERR_MSG_MOD(bpf->extack,
+				   "MTU too large for an XDP program without frags support");
+		return -EOPNOTSUPP;
+	}
+
+	/* the Rx buffers need to be reallocated with the XDP headroom */
+	need_reset = !!prog != !!adapter->xdp_prog;
+
+	if (need_reset && running) {
+		while (test_and_set_bit(__E1000_RESETTING, &adapter->state))
+			usleep_range(1000, 1100);
+		pm_runtime_get_sync(netdev->dev.parent);
+		e1000e_down(adapter, true);
+	}
+
+	old_prog = xchg(&adapter->xdp_prog, prog);
+	if (old_prog)
+		bpf_prog_put(old_prog);
+
+	if (need_reset && running) {
+		e1000e_up(adapter);
+		pm_runtime_put_sync(netdev->dev.parent);
+		clear_bit(__E1000_RESETTING, &adapter->state);
+	}
+
+	return 0;
+}
+
+static int e1000_xdp(struct net_device *netdev, struct netdev_bpf *xdp)
+{
+	switch (xdp->command) {
+	case XDP_SETUP_PROG:
+		return e1000_xdp_setup(netdev, xdp);
+	default:
+		return -EINVAL;
+	}
+}
+
 static const struct net_device_ops e1000e_netdev_ops = {
 	.ndo_open		= e1000e_open,
 	.ndo_stop		= e1000e_close,
@@ -6593,6 +6893,7 @@ static const struct net_device_ops e1000e_netdev_ops = {
 	.ndo_poll_controller	= e1000_netpoll,
 #endif
 	.ndo_set_features	= e1000_set_features,
+	.ndo_bpf		= e1000_xdp,
 	.ndo_fix_features	= e1000_fix_features,
 	.ndo_features_check	= passthru_features_check,
 	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
@@ -6808,6 +7109,10 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	netdev->features |= NETIF_F_HIGHDMA;
 	netdev->vlan_features |= NETIF_F_HIGHDMA;
 
+	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
+			      NETDEV_XDP_ACT_REDIRECT |
+			      NETDEV_XDP_ACT_RX_SG);
+
 	/* MTU range: 68 - max_hw_frame_size */
 	netdev->min_mtu = ETH_MIN_MTU;
 	netdev->max_mtu = adapter->max_hw_frame_size -
-- 
2.56.1

