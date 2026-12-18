Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DC6606A685
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JAXT9+TX;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=blSH9MSm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7511C6101A;
	Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cBZS44EkAG21; Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7E8C61015
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625807;
	b=ZUcM+QGYnsDcibiBoMoWom2L9XIDutyn7QoI0F2nS0L+eGqPvzodsEmptSMKd92Y+n5p
	 eMLSL9qIvDOua42KJT1zBj3+Djui79E3eo/3xC/8Kah7E2+GhU6EL6aWGAiCTy2bEE3Tr
	 qAA/9CcnFHYAQa4H2DMCVc52CgKk1+7YgmmF5vPWgw1G8POZTjhQT9KnAWxF2ZNBWG0sA
	 IFxO9IpHr6y+guzIfiNiXvRA2Wcyj7xZYDjZ9bc97Ulrvvg1UVeN6w07NJbWjfuIFPBvj
	 BTUOngy15VVZRq2BgKyvcJLW+rjX562dsRU/kpI0gMdVtV3PXg3UcGMG5gnRfjTIXYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
	b=fhCSGC7+syGdCYl+Og+NZCdbfz9SsFk10tHTwd08VeWFr724iLAPx/JwLgq9L/Aj18EV
	 5H+rpkaThXVbqlCY8KX8jEi6/AeQ1nPRJx9GODLqkwm2osmEZ+Dy6utNP+3exD1CLnp3e
	 hD/V9wLEYFPj3GJ7mefoL3p2gVaybeYMUQRrtkXUO+Xl5vLvXGf8sxUN1pFgy1Dgse8+m
	 IpDaNp+1GYBqmdITu1NvtcI8I5Fu7hF7vRywEak5T0gTSRwnAWGEamQ1PnifjGH3SK8v8
	 4v5uLmLAEg32KxIPTds8IDo/QkToykLg37HYvLnkNK9VhSFazY/ojsK9LaOlj823SQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625807;
	bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JAXT9+TXjVc6WgeHjIHXCZFtnNA//bpxivhLZ4wbNWmYjlCHdQlTTG2b45W8G/Hw0
	 HbXiQiqKuDJTtIYqcd91SkrIOQP3LKXMRLqw006FvHa4cGMbhbZr1kfzqImWpTnMdF
	 iz3OPxjpAf7prl4TN45riFsLNJRU3if41Ndd80OvW4oJkQai4QEy7/5KZGAdrwFCGO
	 JaOxI4CzrxgXs61dGdoNpRIx8QRpLG1gzLDGNQpIYPPDuz2QmtL8d0WguyvA5cDsCx
	 wX2gwpuE8pvp1TMRA3BD6IBzSs3Kr5REe9Xb838BwM9JXSYalGmICyS5ODXkqFg/mm
	 u1+XGz93QOo5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A7E8C61015;
	Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 44FCEA58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2A9E940070
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B_RbbitY1v_U for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E2E240286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=blSH9MSm
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E2E240286
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:04 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f53ee71e36so14426015ad.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625804; x=1798230604; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
 b=blSH9MSmivi9FhnVrEkz4ACFS+0sxWuRMDjGucwP5h3fLLsdEuAPtC18X1qNbvYX4y
 2fmWURQK7Bg0cT9cvfoFHhjSWGQ22hvsXnY+OQSWAXQ+SeCHiLyZguIohJBO7x34X4Cf
 s0tgHbu1B5y8OKP3xiO4X89WJNSF5SFF5YtvdahoLK6F82tMJDjWRa0N3JUDSaiKAHV/
 7BJyS9vsV82SjPTzQzQYkKBGIEZQPGflBgUVXNcRbnKlWL71vdFwhe4CsaE48f4gOqVh
 vknfFvWn7yUPab1i6ECS1QPtVYHa0SOfOx5OZzGE0OrDD/UMBvFI23g3gPNtgMxx4buw
 w1UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625804; x=1798230604;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
 b=R65Ou/5moaiRpCmFwVAj/PNv/3ByDj58T6LE61JfdDZp4Ox1meoHoSelrvE2zdK8mq
 EuCxEGEqaG519ARgL447daxyQtfZp1cbzI8/s8EQ1S8VO/1WfPpCsj+pPUThi52KFf+L
 9CLYr/CVx7URcy95iB41cnRaRwcIg21d1pZ32/mZ5s1Mg1G4D/tAnHaeXMtpK/ONLp4U
 p5IhfcBJWZK2+eGAw/l5RqdnSBTQH3hqW2cQgNFkFF0jGvodckqF74CKTXzTT81ti14l
 iwVA8tA3DlhXfVyO1HPv3d1Eg2/Tr0zKOT7a+XL9xHPAYJENGv01y9Tlo9+FvwFexbbU
 Bkng==
X-Forwarded-Encrypted: i=1;
 AL+hErGMyoqJb9kmRwq9FpTshxJCEh4rD7R6XQ86bXCuu3hC37ckCRClSnGX5koJSunq7aeHDSMBWePMt8qiJHxL9uY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHVsdwwQ3AsjWUFIjyrfE73azQRDj2WtcVeKWFYvt8FSpeXoVte
 0xOsSUolyjc51OZ5XsbHLmnDCvkikMGgWX6aZg0T5n1IEEREBMqicThqtmcDwbZ9dEc=
X-Gm-Gg: AZFdTZebBqMcNuBuIUZDD3o4CJvuObFd4hYR6AJlaarg9dFutZe/5MEZV/rxELo/oYl
 otRBEYQKtrr6YowuyzIin2LMKXMFlcnusPkyYWHoZNMMAlgqKZTLP6bTNZlQrlloODZ2m9b7YKE
 SGs51hD9nOwmgN9zK5nIuwe4Gk4fbN0+IqP0OobUKxhEawjAX46GuuJz9iXIsWBv1uJkz2N/B5a
 dRTQQ8591Zy/oA39/S56WLYf/xK4yyEg55Ayz+M0DlwypG+GkqxNiisrP2ZHtE9JCnnFw+YxROQ
 rYnD0rgWTSaLsIqXVR/l4jwbUYuXmNO1696Mm5DMsyk4CsEmUohFGGhFecdyHFdhlTO8zqK0Saj
 lYKM7tEK4i2Yem3n2JoB/Glt/tNRdWTurmTmlyRmAjN9dstrBVBQcU4Dr4P2z/rwXvK3V9kxm8J
 urVT7cOJ4O7mWYzGvS+BAT/TsKPCifNgIlP4SN6JCD8Hy+7uBKhhhMM4uX6B/e4dUAlG6p0xIWI
 SqSj4WQK2u+jD4f5+reaHInnY5TfZ/qFO+MnOSH9Lg16smAHxwe1EGLrx35HkTbVmRLaZxJDVWw
 wm2txSORBZMP3C8MMJ300DKxp/ahhPLQLCMCufco4pWa0z4HfSd/8+fdtVaqrgsOkk81zuxr+6k
 +GC0TEvF/WMXjdQ==
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id
 d9443c01a7336-2f548eb9209mr58686575ad.20.1797625804197; 
 Fri, 18 Dec 2026 12:30:04 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:03 -0800 (PST)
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
Subject: [PATCH net v3 3/9] i40e: fix cleanup of multi-buffer XDP frames on
 AF_XDP Tx rings
Date: Fri, 18 Dec 2026 13:29:57 -0700
Message-ID: <20261218202953.3275-14-gsmecher@t0.technology>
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
index 03dd949a16b5c..ed7976150c17b 100644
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
+ * Return: the number of descriptors used by the frame.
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

