Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AA7606A68B
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WejDDw4Q;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=EMDOOIYp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB89281EA0;
	Fri, 18 Dec 2026 20:30:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vrulZQfmKb7R; Fri, 18 Dec 2026 20:30:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 246A7824E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625815;
	b=nBrmjKnc0UB00lipmqIhlvaOzfJozWv0dnDRm2thXRSHKAOEbLtP84BaWzY2ONdNWgmh
	 Ofy+YvdGNdCe3ZsmVEL+uhg8LgtA3W+DbfmtPfDmOykMAtS7BwdBbDfXaWBLti8IDdocb
	 OhtwQADb0rRnQ2EPLLiq37bz9sxvV/vdESL/p5NYf3FcbtvDijZdMqSCxfdUybZKJAblj
	 lzKOED3OwYShem+xQwwRggomMZ5nJEB4KO5Jz9wp8D1OkXpNi2ufp5XifFecu4gs+J45k
	 E8oh/EONTH9TxscmSyMSayWtvlIgHBgPj+pldemgnUyAgwAUgGsA7SoJmUZ4ngPZWvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ooZKkKuEwcVGL9+To/VJizzZhc8rx3+QxcATenKIJgQ=;
	b=LoTNMdXSGj3QnNslkHX5XczbTk3hr2hogwwuBmn5q555CBgLvcVO0Guxrb1FRio4LFBX
	 fvfk4sBFS+9sCt7uEUymX8GmVknRm7dD7sgMz0D4tHYVqR+hF6+R63M/dT9jia2M4q2/z
	 ccTAL04DHPtmXMQVbtBFwh5eu2zK3TZ7y3WHMC6Igs40Y/nzF7qEsK9+LqqZ7JgtjMkR1
	 EhVRhod/FSLdZGiEmxFwPP2uNEk/tnT5wVfWj42dZN+BC1FdHI0mqSENOg7u1LIC37DGh
	 Szgl8U2055FlZ8FozX4NmsfE6GKmnawn+dx/z7yLcyoPrMRnjYXtPHzN1YpRQWQ/0qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625815;
	bh=ooZKkKuEwcVGL9+To/VJizzZhc8rx3+QxcATenKIJgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WejDDw4Q9DosJ0I+0nI2p7f+O3ztsZRzci1A2hTq/v9nHjXjvJQQmTaqV2rhVEnAa
	 yUsCxLc+dCtpIVuiYMLZku1cTjp4DLKDqARhBWmXGewuJ+th1JyNtvz4RlOnbh2DMJ
	 Qa37pn8Wix4Rq9RFPrglvA09tDfaqe87ira6Xp28/mM9TmJcD9kQmYIliM3MyYeK4G
	 HUe9oR90s3Kk1YN+plZQixfDTQV1ka9c26DET7cJletDheI3wNEdbDSCmUQANky08f
	 TAC6aezn5lZ+8YPTj7XzwXCGYHVppdpSeXJqR35GAbwmNyCh+TR+I6Yz/oUdXqffqD
	 TCg0mKtZziLOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 246A7824E2;
	Fri, 18 Dec 2026 20:30:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F1F4A58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 310C94008F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id veu_Uvy6qw2O for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8038E40297
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=EMDOOIYp
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com
 [IPv6:2607:f8b0:4864:20::636])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8038E40297
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f47a86637fso13223175ad.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625811; x=1798230611; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ooZKkKuEwcVGL9+To/VJizzZhc8rx3+QxcATenKIJgQ=;
 b=EMDOOIYpX1qlLqwttC1JQVb8q6LsYQ/OooZkYpGPy99N+OAXVHDTkqXaAce6l4HwHT
 hjsl+htMelxVzYQgdMKy7F70fW8QvIBEIcdXX9z3yKcY9khVmYDWr2GAOZTtNRh3sxea
 FEhqU6uNgMc8PZTbDkrYcr4JvwTshWuvBFQQW8dvnx5LrFT442FB+vFopIj1krr08lzu
 xGyI0z9MJ3oZHFOnCr0ZwUhUUBzvHS9RFJkJK30RqeWmKoutxF2AtMlr6oKt+bDbNcM5
 fhSDVOOW7HEcYarKqn4dR0RDdImH85DXg5RiB4udJ+6JDuOIs2BWcqAiALJ2V3uh59Jw
 gitw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625811; x=1798230611;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ooZKkKuEwcVGL9+To/VJizzZhc8rx3+QxcATenKIJgQ=;
 b=tbjsd9RhRbUwZ7gfn2gusjwbWQXOyXXHiz81aB9Voemh2I1O0DKkAQBkjbYkf6zPGw
 veSS/sjQVbsFErl0dG9OU+eRcoEOlDL4MQmLv8Zx/TxWi0Ij8QjbQ8wwUtak+xsbPZbd
 9saFvYPMPjtrozmo2OmXi+9HkecbDBcOJGffPd/1H9y6CMwll3Eg8Yzwn+e5rinFFPs9
 bJMzsNNu5KV4YKmSrco7ITt8Q9pzbcIkItxGb4huDGICcEx/Gy0sfin1MiLVpImD4hce
 hy4mYoYQkRuod+o4qKjgm6PVN3d/ANXCmQEEXaSm3wG68ELnva7hRyNq8N0DF7b24cIa
 HyAw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJnb0hF/pKJQjxUAwjRPdpcfJQ3u81etc8UPurWXqIvx6MRdh6k7as5wnuGSBgHib/mLR7Gq8vPN46/PlrNLQ=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEaqNh58X2kNhemDtAXvqqSaQ18QdavZv2js4a3mk1PrbtoYofj
 v5QiX98PANXKG+wj7egIJgso2seyTBOW75fS/sRZ+lmx/X+gvuEf20tjIgXb2T8n21k=
X-Gm-Gg: AZFdTZcx8apqigX7Z/8LJ0sSwXEQp8My/y/m6wdMyJiHJFOY4ex6RzX92Bw+tK+OXKW
 1h5DKPyWw8JefGD9kR7gHLSp/L1p9lXHb6kBlQGoBNTpHntGOt0sR2Lk3+/dhEIcB9wxwmI/6EX
 cprt9uxQxzK1syMiVyctE48lkb0ZI3QyD8RiFyXY36jYGisbdHA5ntRFHGVvxwzXdU2EhwOQ8/3
 tdmB6L2CaFGq/nkT0uNFL/4EhFae1ApUIPIO+MPdh7c1tM/2fqKB2a1FJQODQM1W+nMHls34Pmr
 6Q40a9yGb/2yN1/3fp9vNM4sU8UhB3RC1d5JPezoRDE5oc8dEgsNlG3YOuyxtT/TEnYX9+mbeH3
 CCgQpB+BhZ2lxc5BzjVMr3y8Qc6sGpSDoHjQrA/C4yu/y2EPZxayYqby9ILPxAHK71Zful/IMNt
 3PGa9A9I4pqByViWPC3dOzAO7ndelH6bAZ2/Gc0FDAGtNAvKggqz+uikoRMpZF+vXw2twmrh11z
 FZAR1SC88pZCrKehltHX11BU0WKU1AWMW4dLdlOpgYLRuNAkzurUTMSktQ19+HV0QWNhNmn8HRb
 d+ldEJKIYwvWpV8zKFzjmyy08HLjVkbV854NUH5qRw5m+uqAFjl13mcKgZt4WdB+ikV4FY7k35O
 l+Y8IKNXTqgZ4FQ==
X-Received: by 2002:a17:902:e551:b0:2ef:e59b:f562 with SMTP id
 d9443c01a7336-2f548cab329mr58646985ad.58.1797625811538; 
 Fri, 18 Dec 2026 12:30:11 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:11 -0800 (PST)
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
 linux-arm-kernel@lists.infradead.org,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames on
 AF_XDP Tx rings
Date: Fri, 18 Dec 2026 13:30:03 -0700
Message-ID: <20261218202953.3275-20-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 89 +++++++++++--------
 2 files changed, 52 insertions(+), 40 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee131..6afabdc6c1a19 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -9369,7 +9369,8 @@ int ixgbe_xmit_xdp_ring(struct ixgbe_ring *ring,
 	smp_wmb();
 
 	tx_head->next_to_watch = tx_desc;
-	ring->next_to_use = index;
+	/* Pairs with ixgbe_clean_xdp_tx_irq() */
+	smp_store_release(&ring->next_to_use, index);
 
 	return IXGBE_XDP_TX;
 
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 37ca74862331d..d9fc5e71475fe 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -446,54 +446,71 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ring, unsigned int budget)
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
+	tx_bi->next_to_watch = NULL;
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
 			    struct ixgbe_ring *tx_ring, int napi_budget)
 {
-	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
+	/* Pairs with ixgbe_xmit_xdp_ring(), which may run on another CPU */
+	u16 ntu = smp_load_acquire(&tx_ring->next_to_use);
 	unsigned int total_packets = 0, total_bytes = 0;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	union ixgbe_adv_tx_desc *tx_desc;
+	u16 ntc = tx_ring->next_to_clean;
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
@@ -544,22 +561,16 @@ void ixgbe_xsk_clean_tx_ring(struct ixgbe_ring *tx_ring)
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

