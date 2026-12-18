Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD54606A337
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=r/19wVAJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXQPsQTO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51A4740D46;
	Fri, 18 Dec 2026 16:18:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LUgZVsrkk51q; Fri, 18 Dec 2026 16:18:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5558340EC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610714;
	b=c2W+IVBMPXKcjJ3O4IAFXq9OzGDLPZU5sxUF3V6cvRrqN0fuI6YeHOusTtI7QHqZt0uQ
	 LRT/ykgKabn5XJESQTq0GvYo297NjAXePjJovw9RD2PZM8+Dz6MljZCpqkag064ydFJ7r
	 bZd/9TRyp8NW/LUSgoRJl6qLOqnoLcXvgmX6GAB4P5dBhHyPizthHSJGgVDM3ZrunwT87
	 wnFYLFw059ljV/l2IVcwTAJmCrpXWtONjAWXG0B9VetvSpXGwWKxYeFNItHPVdNuREWs0
	 ZMdKzH1RO1DVoBfGlOgwBrYpxwT/FktiuA0oKTtapUr9I9s+nR96sg/fBS6vs0QmUNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797610714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
	b=MetS4izt8aup4s2eKtaRmlGxfcIWhSuX1htI745SOps8/WjNO/UCBXGdIZal5UIqPN3f
	 s7bH1hKt2nuLZ6F1Puln1NO14uFYhlbDSRVPH5tM9IJmghH1VNnDvvRswViSKo0jpIBYP
	 +myoPK9rNybeqsu9tU3jo2gG3aUkjeIVkorefdmZziVhshj0im/0nwgWXoWP3vrqaCL5I
	 GeYIFaq1ctWo4VrNl5InUCxehQk1tv7/mkB/lpCbiUZ5GARK3RDftJv+8Ee0MVols46vG
	 dTRNNDlvTjCirB/yA2J+RIKPDWEEoRe+Wi0H/5VtI3ikv+UIph/RXUoAyctRH+jzjSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797610714;
	bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=r/19wVAJTPZl2f40RKw8ykVKo5dFTUWufzIEZ1vI3YJiSdycNMXvKm1c4Spj/Ry4i
	 CDWBf9zgFVx8yqttilwgdc/Qf5Ar5WIeWqPPmjpL+K9qz7GQ6JWhyc+uPCgrkuXBdM
	 lbPP6dhN/yacKirFwizWHwQrzw2X8nmXnRQW/9vENq5sN97kLPJz6YKj6B65M0pKR1
	 H6HBoaPrhvbIr8NjC/UUnzm4XGhvequ6dMrrWSsUNt0mltZtjCRnLkQ2EssJpvw9xq
	 riCRr3pbnyKwxE0+3+oFco8yLhEYGK9WOJOSxNES8fyza1jPf2D/2tDUIq9Nfia7h2
	 97kwyu21FJxyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5558340EC7;
	Fri, 18 Dec 2026 16:18:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 09F9DF3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 10:29:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E3D0C40286
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 10:29:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JV0PstWSmsoq for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 10:29:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F205540128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=fourier.thomas@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=BXQPsQTO
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F205540128
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 10:29:23 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4e4b1b79cbcso106478f8f.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 02:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797589762; x=1798194562; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
 b=BXQPsQTOc8SUmgVZUwq3A7Ie3ge+VuxbHq3aVnKXg5VV3nTzUwWjdTD7qOpsVw7pdb
 mUogAMe8PYKKIlSJ80cD64qRkMw87Yo6R/VdyLO8Bjg4B1Huh46RzKwFQnTX9zScLgL2
 7hCPYIEtuzHVOQZxyaKtc3LzCdrLjFkKhUiPhoioj+IDufaNpdy4Ont+2yjzS211NW4E
 6xhCH1yA/zOLBAGoIPtRMJaHa/nSQ+qmqkvj8rQ7mPjWVcPNzFo4QL0AEE5BL0vXHAeB
 SR17+FR9zijFQiTZToblj+EZWNHWdnEe9s6nkjY7RagyZpNOiwTswA950g2/xIR4KY/A
 /mlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797589762; x=1798194562;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
 b=neLcE1mtW/+UirY/HzJbRcXTR932glCOZI4yNC0VW9yYGYbqyRjrIHQmEkVXLVroTn
 jrmMY5Lq944yYqjBZYfatQ3HaqgpkWB2cIKaSwgI6pDQBH7Ywd8bdA2PnBC3es2GTqCA
 PuQ29WnfHu20dqjt0incCEBE0pcg+db18KFuH8YxTVtXAdj+mTHOkTdhe8YvGKSuiiGH
 D4q0dNlONdXlghMuty/rshxgVIq38IrEwymH9HUciCzRAKU6BGcdkrfCt/zL64eVHzWF
 HdFdzyeCKDzQDgIFyPLzgG8hHRPacbrcu9zs6H3slYfr/JLo83JsUlODwcrYIEdE2k0o
 a3GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGwkV47TJDkFORgYGe9rn89rZRof9ZmrCU/JOMnsALRbxNFvA8Xc3Yt3YTHpJB+0FE9L3Jq4lQuwM64P5q49KE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGJlJKE2UttMB+kSd60sqEsWe4qGpaBWlqTiiY4/b/Lbfaz+DY4
 HwSdRrU5MST38T+AnqJaNC+MEJ3yDG0FwP18Lm3CFmIHMEoF7uVOczJl
X-Gm-Gg: AZFdTZegC3SYGjvMpnZ2gk6NS5RlUDdO+mRcI4rki+MtKERrOBNKgjUsF1ro9vm6WTV
 tugKUhZBj8NM2TQLe8hitMGw37aNHM0utSWc7v5NL7+dV6nNyQARat73l2L696OWR0lIRS0y3uE
 bgrzbwsDNoFziY0tEmm1AlwxNxdvP58/GH0P5Bt71OJLuGY3xErrn1CchcWg37lPL+EG99SeF8E
 fWmU3klmt7UxxWYV7fb8wbKqWhvaNE/OmFsi2I3siwtzdQ9Y3Y8GT+zdGce0DKWNhdg9muK80nb
 nQK+J6LDIN1CHI3Js3LS5Q8IdH0pxbhqIRk3ET71cR6RN+XeFWBUoyVGvq3rd4GTq0uDJsbrhhR
 8B9vMz6dm6DRBLEQPCDlG0fWC1Z254cqDdcyYNVZIKf6lyjv+OhRgjdQO608lo8E6pWGJReLOnD
 SQy+XHLIS/zo2NFwrP5Ns4RRQMaVsOTEV1LB1zQbGAMIMCYHbqbIULB85HJMXNIrIRTkqrnGlbO
 anqQ0ljaAu7tzCf5VFBeDzRmAL0uVLiMVb19qjSD/V2NJGf4EiRccYzRwhn3NKs9llbbFAetD/P
 gkDqd6YLWD7ew1hwzi03HXMZE62CwQc27AmTPpnGD3P7IFUsLxQAVDURlbWZcv6FrAttoFK/pN2
 Y3GYeIPFFOJ72ng7tTMp/IIfPaQ2YrmSopEXePcYshZCjO2oW747fM/r7gyQdUQ==
X-Received: by 2002:a05:6000:310a:b0:4d3:f708:1af9 with SMTP id
 ffacd0b85a97d-4ec184043bdmr8297108f8f.0.1797589761811; 
 Fri, 18 Dec 2026 02:29:21 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr
 (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c6a1sm18857925f8f.23.2026.12.18.02.29.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:29:21 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Michal Kubiak <michal.kubiak@intel.com>,
 intel-wired-lan@lists.osuosl.org (moderated list:INTEL ETHERNET ICE DRIVER),
 netdev@vger.kernel.org (open list:NETWORKING DRIVERS),
 bpf@vger.kernel.org (open list:XDP (eXpress Data
 Path):Keyword:(?:\b|_)xdp(?:\b|_))
Subject: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 11:29:16 +0100
Message-ID: <20261218102918.88855-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:18:28 +0000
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

The fragments of the frames sent by ice_xdp_xmit() are mapped with
dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
mapping leak in ice_clean_xdp_tx_buf().

Add the ICE_TX_BUF_FRAG case when unmapping.

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/net/ethernet/intel/ice/ice_txrx_lib.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
index e695a664e53d..9f8fe10399e6 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
@@ -280,6 +280,10 @@ ice_clean_xdp_tx_buf(struct device *dev, struct ice_tx_buf *tx_buf,
 				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
 		xdp_return_frame_bulk(tx_buf->xdpf, bq);
 		break;
+	case ICE_TX_BUF_FRAG:
+		dma_unmap_single(dev, dma_unmap_addr(tx_buf, dma),
+				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
+		break;
 	}
 
 	dma_unmap_len_set(tx_buf, len, 0);
-- 
2.53.0

