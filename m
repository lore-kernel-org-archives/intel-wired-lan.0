Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B65460839E0
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OdiB5fX3;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dZJzt9+u
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E1D4606BE;
	Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2fAQbvrdYKKW; Mon, 21 Dec 2026 18:39:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F130260698
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878392;
	b=VA4B/KjIP3nLe6h7y3EBiQAc4uFpHy56ncyLyOgg9+KRBLueDTeCwvknhPxgaJIs1ySl
	 ui/b36VrX/kJMz5iO5+wtgZBVtne/jM0xsazFAWTxj2fReS6Qoqs2phVPcOuicIAf6Wok
	 0QOkamT1MMKdQsBgGgt8dxljj7JIoVgrcdHLhME4PHoaD7GiVDtoHTUHWwlDggEH7rCSe
	 g5WKf0z+bjBrXVqMh0MBGRIfa2o3NtEe9sc4+gF2EOwtsWkGwCHNe3ER5S34AIPn0hbri
	 Phuy3+tCIUMUE9vWiFXOh5B4WDJmnVzh+D8G4Z3fM1Nl2QON3JeSL1vFqChRJ291qLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878392;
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
	b=qiUQwgnTsGMfQecgPDU8BIq9cszSX1OVPSjWEmvxfNcfjUErmO93TW1Uqerudz/MuhCs
	 +oU7VUwhds9/bjiLvEyeDhaIqoCiBSJbMMxz9PJ2kf1lfkrzgMrhKgSrE0msmjvUoDCND
	 QbbByYv+c5Ju5ooWLMrFNM5+HfMnL15dOULH7FrbdYQNqPsp/j0S98rtlx19LsUieLuDK
	 FP8LxcAUaH4rDEND3KM6dzo/yEd2TLfhQFc5eXF9j3RILocqJ9x9a2MYaha5ZGGNPdl+b
	 T05WcQrgW2FEsyIRJGl6/LNG822eDb0oimZQ/sM/5uJLq03A9Y9afmzph/NtdjRsy8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878392;
	bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OdiB5fX3Ja/oiGipozZwQPx4Lm8rSyAK+LHzTU28VGmlTIcViHK4OpVJDieNWVBcZ
	 c+W6WbQTOvEQPyazAvgckADFY+1l2+DpwprRRzEZ6Hpxt4SbfjX7rFTCWObFeU4+L+
	 cX/b3Uo8byrLegk/eB3TumHEevFK/0maGfSLDMsvJj+DLEPvkdHO2O5M6D4OZciCAb
	 4nw8cfD3Gc9ZSgOAAxq7CFBMXdwGxhOgop+hYAReqvETkG7keSfdAYjhp7Q8kGsVpT
	 z700T2bswOWqwf1U3w6d3JE1eKplx91z2Pchm/g+pWy0bHbHvrcZOJLHlozACqyOPu
	 oMOF5DGCetTNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F130260698;
	Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 526806C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 445F080C8F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hEyjVE1m1h7j for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8A65580C67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1035"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=dZJzt9+u
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com
 [IPv6:2607:f8b0:4864:20::1035])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8A65580C67
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3bba3afdf60so377164a91.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878388; x=1798483188; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
 b=dZJzt9+uv3tUxcGDZ4ueQjwaqndSjUonJ1Uiny1Fk+Zo3l/uE0xBOKELf+MI9EEPAy
 u5SMHDEBZ6wWAHYLkIiL68GpWnvp+EBI+ZmYLZCrJhZ+yQvUZQ6P13yQv69P0pWQlJNc
 XsjbiWjt1o+7zeGTcB1VyNUFlXerm3EYg/U/rq7w3eVnWNQktt90hKQKJp7ftMvOO5/S
 /rPAj0wosByBDnI0Ku3ILAUtjkYbbgQkVtnAUP4efz+rxRopGPjjf7rL3GMJkh9K6yie
 EfrgvPz+TCbM+FCz3vuAy4uXIMHiOk2CcoIj29iqtSHYiSvztrwmDndlpySCpknlnM/c
 ImAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878388; x=1798483188;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
 b=bbsZZ+FLgprVGbRLvBClRt5ZVwf98MtK9a4pRwHRyqz2L8KpNKpIi1WyVeWHaogHFQ
 N1a/2quB5JRSHpmOFIfFaGpWin/Jlu2N2JN45oYdxoTIrZgnFmCKkzQPJtKsLn9i6bM+
 SjCtJdAcoyoSsjBjPAhLmgvEHGDy3pRxTu5OLW1x13qD1ejuFmoJKpIu61TVRLZMx9Q7
 Pq0QaEdyk4n9sg/QBWcoYSF2clCSaUkjGKKZWNR04YO1WGBzWa3m1Bxck+lYpCSWcgQx
 WvjJBtlST2cqf0/pePhQbq/gJ5+e1m2AYyTj1sbPJjmx3XWYRzIQROlQ8ivH5p2BpaLq
 W9dg==
X-Forwarded-Encrypted: i=1;
 AL+hErGbo+n9PMJdjaH+xfDHkx64d+ufxjE51RNvCI+AbUNTOn/BV8kk74AxMMIVHV0bjKGivbMsJbNd0f7FNUrQ88U=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEdoEeh76s9vl4/Y2rDJ0NX5qtroyqGez/WzxM0mt8/0pB2w9S7
 9C0I9J9om7gdXusNb7ymO9bNyX3zrECiLbQODrz4rehV2Ptv+utC2Q2fJZeNpQqQHjc=
X-Gm-Gg: AZFdTZegacC6kBJbyXu4REtOIwDxyI9MA/iGggGHTeGYljlvyFXyAPWzVagodSLmuGy
 B+lN7kKRArywqHi/wdFY2wkZZDQccQhy2QAqKpT6IkJtfO+IyhK7ePhfDEPl3gGhRuq1KiUb9dy
 qC6mRK8lvLuxmSrOZBQT3wL0GCnP/9FN823KeIO4KaER0QIo3MEBlr6bL4mVsKzsZa7SjIiJCxI
 uWFlvit6nAJdGg4UpLn5A6daAq1OEfSuA40mbIED9jMM3Cv6NhAQK3hz7JA/UlBTzfn3linm4xb
 vk3h0F6NU+nkRYzdVrXM6+3Fs5WUXHBT5PI3iIlqlAxhy4+RsaJg1MFHfJIQvkLblIWj7scckum
 DyIzA9l2D+Dn8y7A9DmiOBGtnSF4L7zy+eH2tQLOsaQdNjoUoOXmyZEN/svHcHeu4r7w98Dmu6d
 n4rmZe2ZyEN9viaVHuejc9Ne3pZ1CID33iqGXKq+lYlHG71V8/6gyIsgy1J3OfYt+uloVW8VHbG
 xIBDGAzGLpT9TG7tyynPrSdsQdF0Q5uX8jo/Pco9Q7C1o++YMSVnYgXsOFJFV3HaQ+ZBGT1u/lt
 5BYeMDj51C5DEhJYjazV9lJetCubsCcib8aKAmDxiY4Kymd8BmA4ITp7msTp+dSazaQOeV7a70N
 wU91Ebaa6IEiT6r5OJTE5NxaheRaaRiDAtoM=
X-Received: by 2002:a17:90b:2804:b0:3b9:ba79:fcd0 with SMTP id
 98e67ed59e1d1-3b9ba7a017dmr4912896a91.15.1797878388511; 
 Mon, 21 Dec 2026 10:39:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:48 -0800 (PST)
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
 Philippe Schenker <philippe.schenker@impulsing.ch>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 3/9] i40e: fix cleanup of multi-buffer XDP frames on
 AF_XDP Tx rings
Date: Mon, 21 Dec 2026 11:39:31 -0700
Message-ID: <20261221183927.15351-14-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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

