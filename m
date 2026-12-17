Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD1F60A2603
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3CCu0z58;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Dd+bixnF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9166360F89;
	Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WYmXGNtyRKj4; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C21DC60F3E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533027;
	b=Ry7IIEWaGOYkyq6o6S/+a77XujL3MMRGu7yGmAqkJo5pAbwqqIradc/jcBEurQuYXu15
	 KIWq0jCy9oN10i7P0xZqulefcWsQmUDEC0ps7LtU4tHhJGt6yoX6USulI+rz8ieiYDnzo
	 qT+Ox18cqMi8wcoqFDLZYIoLDX0rR7dtEKcOzX1684q2g5st/PDZ8Czvqy0yn/AzIKBph
	 9W3uBMdxNvaz6o5yXUPxdqG0tS5WGj3hOo2ZgC7Vi+0bLuvlzDm2GDRk75BuS4Bdi7Pa/
	 X0t22PGT+oXXoe/KvN/PWAltwzJuDzGTb1QjIbZyhQfZH6o0FwIGh0vpDf9V16c9FSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
	b=aFINuYo7T3d5K8tF/COLsGwAV498btPvEHNcmUitmsVaRcL5EGFfs8XnAyEKsOp/Hb9o
	 /khcKV/wOzgnf7TgWPaUZcN/PrLORPTn1pvXPS6A5APYSnfAoEzcFiGV7jWBhExIaNq+1
	 D1eiT2UTk7bu5DKJAJRQ6uB28fWJH27oHsekjrYddt5sY/5xGWhCHekOImx99uZkwNqVC
	 A+GNnfCUed1bHohtDESPxkg+2kObKv+TXl5IfctEoYOFeifbPedHhS2xFrbH3iAWvafAl
	 YA981rlNXsrg90du618cwqq0yHrvCZAYdVYrKM1HdOHgcwOCLGyKgNjItoQ5adYLk2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Dd+bixnF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533027;
	bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3CCu0z58GF2CF94/DH12/bSmDlqDSJZynW3EoR0kNh8itRkujm5yhc0IPN8tsg5HH
	 TLTKaEwtbu3eCcaEEB626QKc6XN6daj6PVhZczU2CfPctlLgnAkzh1hlTMImdvOHcb
	 F+TgdcFm1rpT8c3dS9kz+oWSR0dvmJ4io74d+8TmOVlkSC9zFHIZrz0AlRhjVmVIUF
	 6Mft4SG6Ymr9gKFjL0I9WK3zUCWcwOh7LkBQnHzGKcGQW8m3sWus3DTDlAI6OPnnfZ
	 rqB9vLAmTJxemArIhgLdhbeZcd2vUdg9Y/JEPVjO83pdgCbhAH/sDmFSTs/9XL5ydo
	 ueumt6IAQW1KQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C21DC60F3E;
	Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 23E291BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 161C060F72
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2h963WhXbjOf for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4AB18608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=Dd+bixnF
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4AB18608B9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:43 +0000 (UTC)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso463046a91.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533023; x=1798137823; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
 b=Dd+bixnFaV/yu6RXsFuGE3HpuJUzjIkk870SeDRo9oUjSB5dc44ce/ms53Qs31RAAV
 bu4MJtp6Omb6IFfOpp1F+JHwJIqHiHOEp+4eDz8cu3FaA4zEfzs63UkOxzgnCnZv7dfP
 IGwAllvg7CR3l2dbJZ2A/gy3OXSKgEB2rLs+CXaAp00bJxW1v8oEFw6aRzGkb9JoMRA3
 7N3Qb96JiN91NLExNkyIOv+2inshZ9EXRyYz6hOuNUJ3aHbWgzoVZJVEVWpcygQ5CfO9
 snL3YN938UTC6ThBHSmLd5JjW7/YcSns9jD29t8Tp/a9auWRTn5WYTjLhBcjXWPwKQT2
 9ahQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533023; x=1798137823;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0TeyuDSeQ+uFepHJe03U6pt2Fj0Pdb5uLALIdCAabYk=;
 b=VoPaHeFZfw3pxY663+mbVKnnpAgZoQKRV3i/CQvXwx/B8b0a1OWC+YnshobiT81SLM
 Xl9C4CKbKeVWqGGScXNxIFhKQXDJKzqCaA7cfjETVYIsCEwa8ffPR5upWdBTAJomTDHB
 u7rE3Zpu4Dvsxt5XAhVL+3jPF/Q32EUJjyBwj4mccoCTfumYWkwUCHgsN3Oy5Vx1ICtz
 eciob4oxNVCyLAvCDgOCMVf2nUvZFcTc/C0fhZ1xSilRaZiSYBCtQixZ5z7jGApMPUtc
 4Fw1rdsova8aqbB1EzN9x8YCFVpDF3Rkttrs1nPjeTzUiGHOFAGViHubiJWhYxa2LTZb
 SCGg==
X-Forwarded-Encrypted: i=1;
 AL+hErFTI6XwK+z3E5yTVAwgx6SOeznO7ka2guTTciNTEUCM3oimOdYSkaYMqSyJKm7pjIunBa+F9EmdBQoN22jKEfw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFVp7WExiBKnNg2F99Nx5VP8RaGOsMqFFZPgpfm6f2JoJJ/oMSd
 Jb0N0IJNRfSmLBVIk8pzNxhms51g2ChwjvB3/GFpebU8UDSNP2wQpWtvKCVO2M0d2dU=
X-Gm-Gg: AZFdTZekJZwTJd1oD8Rnw4N+cYjc0pEJU8boXxxxcq8KpfvAvXuw5y3V5A1g/FH4E7z
 KREzWe1z9670c+cJonjNUdp537i2KDgjCXXZVHEITn+90lZHNKdXbf6f7ZMJPIxBIk2ZTk06A2g
 l+idhqbf++j7mgbydSBMf4+lS0UIrH668GuQmgFZSVrm0d22N2HVPOIj1UrSLrUwVmp5G6/peuM
 ppVNU52G6KxZc8xQcAoxMRDT9J6PJUmJ9Tyo5PYrZJEJ1SMsFBESrmTysQN8lNaVwXGrKDUzhxW
 CnGsOaGgI2roQwCPnf258yFEqNyB0eKX0Tqvc++ebsMeAOhFD0L3yfbDLVa2JSEA4Xoqy7ZU1F0
 wHwCTcsGQVhIyb2BUKpW1dzUwN8MBzR+sWZnzFzi0R4vua2SadTFaG7tuY79yrPQ+rlcp7olQbR
 sIU1zANI/HuRHMqxkLxWAMFOREtlOZFU6ALYODfnQhq7g5LqfvZI+lNlgDxwreqZ/kFG/BSfsEc
 Sk9LhFCt2357hA9EMqGJFAhTHOHPB9jaYDuerHawqEhhNXDAe8h4KWwkuIMQfpdLssa5FqbTPdO
 BbSfuATMhS+W+ngeRqnD6qm609ZrHeWyLJy9q5e0hLKLcaJjCylU2hL0aR8qWaW5PkrlKZx+j8u
 4MwwehKqyZjs=
X-Received: by 2002:a17:90b:48ca:b0:3b9:4928:6161 with SMTP id
 98e67ed59e1d1-3b97013e0ebmr2185143a91.23.1797533023292; 
 Thu, 17 Dec 2026 10:43:43 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:43 -0800 (PST)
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
Subject: [PATCH net v2 3/9] i40e: fix cleanup of multi-buffer XDP frames on
 AF_XDP Tx rings
Date: Thu, 17 Dec 2026 11:43:20 -0700
Message-ID: <20261217184316.28888-14-gsmecher@t0.technology>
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

An XDP frame with frags uses one descriptor per buffer, but only the
first has tx_bi->xdpf set. The cleanup for rings with an AF_XDP socket
treats the others as AF_XDP descriptors: it reports bogus completions to
userspace and never unmaps the frags.

Clean all of a frame's descriptors together.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c | 71 +++++++++++++---------
 1 file changed, 42 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index 03dd949a16b5..580d0002938d 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -621,19 +621,38 @@ static bool i40e_xmit_zc(struct i40e_ring *xdp_ring, unsigned int budget)
 }
 
 /**
- * i40e_clean_xdp_tx_buffer - Frees and unmaps an XDP Tx entry
+ * i40e_clean_xdp_tx_frame - Frees and unmaps an XDP frame
  * @tx_ring: XDP Tx ring
- * @tx_bi: Tx buffer info to clean
+ * @ntc: index of the first descriptor of the frame
+ *
+ * Returns the number of descriptors used by the frame.
  **/
-static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
-				     struct i40e_tx_buffer *tx_bi)
+static u32 i40e_clean_xdp_tx_frame(struct i40e_ring *tx_ring, u32 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
+	struct i40e_tx_buffer *tx_bi = &tx_ring->tx_bi[ntc];
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	u32 i, nr_descs = 1;
+
+	if (unlikely(xdp_frame_has_frags(xdpf)))
+		nr_descs += xdp_get_shared_info_from_frame(xdpf)->nr_frags;
+
+	tx_bi->xdpf = NULL;
+
+	for (i = 0; i < nr_descs; i++) {
+		tx_bi = &tx_ring->tx_bi[ntc];
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc >= tx_ring->count)
+			ntc = 0;
+	}
+
+	xdp_return_frame(xdpf);
 	tx_ring->xdp_tx_active--;
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+
+	return nr_descs;
 }
 
 /**
@@ -646,9 +665,8 @@ static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
 bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 {
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	u32 i, completed_frames, xsk_frames = 0;
+	u32 i, nr_descs, completed_frames, xsk_frames = 0;
 	u32 head_idx = i40e_get_head(tx_ring);
-	struct i40e_tx_buffer *tx_bi;
 	unsigned int ntc;
 
 	if (head_idx < tx_ring->next_to_clean)
@@ -665,18 +683,17 @@ bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 
 	ntc = tx_ring->next_to_clean;
 
-	for (i = 0; i < completed_frames; i++) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf) {
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-			tx_bi->xdpf = NULL;
+	for (i = 0; i < completed_frames; i += nr_descs) {
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			nr_descs = i40e_clean_xdp_tx_frame(tx_ring, ntc);
 		} else {
+			nr_descs = 1;
 			xsk_frames++;
 		}
 
-		if (++ntc >= tx_ring->count)
-			ntc = 0;
+		ntc += nr_descs;
+		if (ntc >= tx_ring->count)
+			ntc -= tx_ring->count;
 	}
 
 skip:
@@ -763,22 +780,18 @@ void i40e_xsk_clean_tx_ring(struct i40e_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	struct i40e_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf)
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			ntc += i40e_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
+			ntc++;
 			xsk_frames++;
+		}
 
-		tx_bi->xdpf = NULL;
-
-		ntc++;
 		if (ntc >= tx_ring->count)
-			ntc = 0;
+			ntc -= tx_ring->count;
 	}
 
 	if (xsk_frames)
-- 
2.47.3

