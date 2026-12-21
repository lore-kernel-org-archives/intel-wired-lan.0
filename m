Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8DE60730EC
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=QItxd2mu;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=XELiQUdl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60099403B5;
	Mon, 21 Dec 2026 18:40:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MIdEWtMpGcOa; Mon, 21 Dec 2026 18:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88A5240434
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878403;
	b=aCLop4VdS7Zefus6wXhy/CSUx6VJEnbs83bkaeMB53qxsHiPrNlFRKLenVMQ9eVYydKi
	 Q9u09R8hkZ9qY6LUyjdBEPDaRNSIcwK40Fpo73UrACl3WtocNo3vTXlacZryWlhFFUWmP
	 Rn/9v/22I41/9efx0xnNAOoPNroTcLkKqz6+2IKqMeWpv/5zXU7uAkqwpl5VNcXKrt8TQ
	 /jL0NWOYfyiPi9BV2X8n1X+wxPOy7AhwvFnqchirzLwk5H4n5SrYgkzsLwArBbmP+VECq
	 6fEPFpFoFiQ7jSZkFIfNier0p7KevaEgw0YlvPsAyXweASCuFGHmXOTQwvCgg6p3J2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8RzT9O3bRS1UejGOHhg2Hw12jo0EWj5+Qs9cnS/v0dY=;
	b=rC3fIjtEL6YTlWs4K3zslAYPbWS3jdrLLVqkblHgofD0QEJyMFFblVKhxI5+25Gz7F+R
	 BjZSwurFbPvODMpYEiYTy4O7+YwCw4kTT1JmoKWr6yXSIYf8PwO0oZdMTCLvYtz6pMcoo
	 R8I5nwd6c/aLQoyKmHvzp8PJMBZ88IJWNDFB6HwpPYn/CU8FbN8fHoDqXpKHmvYroOXKm
	 atYurzHWNg+Av8jhqpPYL009Y+2EWzdas3PQibP1dncl1qxRZIjF5tkGjcsFlxo7vkiIJ
	 WE7cniFuiePv0gLhMBXm+rWgeqAP9RnPAziviYL0z4Hkdw7Z6FZtyS5FaJ+sUxeXOUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878403;
	bh=8RzT9O3bRS1UejGOHhg2Hw12jo0EWj5+Qs9cnS/v0dY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QItxd2muosOADUjo3vM5z6ot0NIXq+iMle+/ToFDQB6YBGGTd2qzQesoU5TW+h+qL
	 3d9VaJtCOarhgAWKQRlUv5pGWBMzC83f2OqAPRLDl7WIPZ4i+BpLhpyQ5SdhiEp1ij
	 GqqsaxU/emJIpLzyJXhn1MN0CXczAzy3TGy0+r3Aw/aY3eMTASZEJtkcqt4tubFt6k
	 h7VFtTtXT6NU1E+AbcecUe/jJFl4Pa8605PL3fdUp1BmQoIkSkTvvs0J+z7qvMAhkn
	 MqJH1T/FRZHl15St1YnEYw9WrxJ17c5UD2H1Y3lPvG416b8OMGEI3fNeyg0igtbmdi
	 A8oapIsmJC0xA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88A5240434;
	Mon, 21 Dec 2026 18:40:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D0AB6C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:40:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0EE0E40150
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:40:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QMqf_z1WgK6X for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:40:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5034E4008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=XELiQUdl
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com
 [IPv6:2607:f8b0:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5034E4008E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so11765b3a.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878398; x=1798483198; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8RzT9O3bRS1UejGOHhg2Hw12jo0EWj5+Qs9cnS/v0dY=;
 b=XELiQUdlTfRIazfUnfSWS7vQREjZDeKcNn142p34EqNsQ//snltB4nM494bZl/Zl/v
 Uou59lTFmHBEgzaWTMUY7lIDvfnaNCtMfjhwl4wdFP24uZAegPWrUiI2jc18jqwb9+hZ
 HRvMq5xwUko3x+Ales08V9J6D/yLY3WvtT3oaLKwTr1JVqZfM8IgFfHrBqdGWAQWKtIG
 Sr8ctuHmLltOVGXufeE+UhP0iH2GnaGmPOVLwvZBOxpXqPyhlLZ5HK00XkoXQsXARLXm
 jvzbxW8UqgJeerZpoLcCukYLuIsXj26wbPIfD6rwxytvw1mBSRJmL1C6MHjJDi+xeHjn
 z0sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878398; x=1798483198;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8RzT9O3bRS1UejGOHhg2Hw12jo0EWj5+Qs9cnS/v0dY=;
 b=KZfSeT2IsOdowB6Xg/FvED8AUaL7hhVSHbJyF+wgJqTkt593Y3zQiZh7TcU+Y1h1C4
 cQiKBlPj0rGSRXjh3ndfw2xoT6bw3vYlzfyCmmQKXIzCHAzFjH62/hJF8xf8TvPb4LWi
 hWvp3yNdr6p7QLw/KnJv1DKXnR7o/HXcjQCnQOHdxNU7Kt5MRNm6MHwlyVa1C0rbddRi
 WiNP6kbvftXsDHH2Ynq4hRNv2AGFg6qBzBYC7yBxXOakJjWd7ylk//fBeA5HFBx2aTRH
 FBg1HxDSWZUEiHtZ1VtH5DtvMMBPe1PBgBUXKfd5OuExhxPRFl/ZNd6TYxY+JLbXOoJ2
 5o8w==
X-Forwarded-Encrypted: i=1;
 AL+hErEb3TSwLz+MGsGm5/F67x1xYKUFr4zZSIsRaoxrQZIYAnukiwd29wxH7ykM38Z06987dCOupby72H5YImgbR5E=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEDOjw55CwGinzlXAoBY/1iPxrsmVq021kw/w3t7+Qhdr4jzOEH
 eXClXU00qy/vvfLa0HeMjiI0drGkNwVmVsmh/vA7YwCRrgcjifebkQB+Qeyqb2ca50A=
X-Gm-Gg: AZFdTZelKqhkbj/UECXH5XiwN6S5pQi98Lgmt3A/70ld093SFfJyfxPw1upfpW2W+ZA
 bsl3WiaVpGraO9eFyectl2dTBy76ba/AtwsGPhiHuCmvrJz5Lzten1TTbIvVYk/nDqqY2ueeVxC
 esGemKjbNewxsOyj8ebkqXxq3l+QBbXlzkW7pHUQIau0gjQrnj1S6MHgmPvzpx0FuuxzReumJDF
 Vro/C2ZBUZTlG6nVmR+3FgMKBE2HK4189ZabY7VVetJy6QnGlYbXOOXPX2I+pcdEdqnHAOwr9qz
 3QLRy1P9gxyWRghOmvISgzAvNzOGnlNUEWpW7ty6W5BhkWVDVGfBTaLnm0WDR6cFT42+AbTtT5Q
 HfSkezOs3n8vy7FT70Cjq0jUCSnvTgI2iWA7Fg6UIR/gaEIDCgLxBGQXNtjdUHFKPl+96NQ0Ouo
 aczpLm2m0d4i/J1yPc3jyIaDUdLTswCAXs31/X2SPKFiDRw38vL0cvLbX4lw6zgOMsuq75C0S5b
 cvl0glCutF9yKeotbMArVPe1fQQ8QN9FOZyyz0E9RqmExWJH9jJKt2De/zd6F9TbJB5ZElRTPT/
 1HBDmnZxNwYUM57hO7d2qUuiaZahmK6Q1p9NZBmJyeniYsM1/5uf0G/VeiTnQBcMmFdBqzfa3Le
 6J2alw0ODc7xRKQ==
X-Received: by 2002:a05:6a00:a243:b0:8e1:b5e7:a95a with SMTP id
 d2e1a72fcca58-8f246112210mr5997568b3a.35.1797878398342; 
 Mon, 21 Dec 2026 10:39:58 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:57 -0800 (PST)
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
Subject: [PATCH net v4 9/9] ixgbe: fix cleanup of multi-buffer XDP frames on
 AF_XDP Tx rings
Date: Mon, 21 Dec 2026 11:39:37 -0700
Message-ID: <20261221183927.15351-20-gsmecher@t0.technology>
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

An XDP frame with frags uses one descriptor per buffer, and only the last
one has the RS bit. The cleanup for rings with an AF_XDP socket frees the
frame when the first one is done, and treats the others as AF_XDP
descriptors: it reports bogus completions to userspace, and never unmaps
the frags.

Wait for the last descriptor of a frame, and clean all of them together.
ndo_xdp_xmit can run on another CPU and reuse the frame's slots as soon as
next_to_clean moves, so publish both ring indexes with release semantics.
This does not make a ring shared with ixgbe_xmit_zc() safe; that needs a
lock and is an older bug.

Tested on X520 by redirecting 1000 and 3014 byte frames to a ring with an
AF_XDP socket.

Fixes: 470bcfd6039b ("ixgbe: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 92 +++++++++++--------
 3 files changed, 65 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe.h b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
index 9b8217523fd26..62a8a2d3c1f49 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
@@ -561,12 +561,18 @@ static inline __le32 ixgbe_test_staterr(union ixgbe_adv_rx_desc *rx_desc,
 	return rx_desc->wb.upper.status_error & cpu_to_le32(stat_err_bits);
 }
 
+static inline u16 __ixgbe_desc_unused(const struct ixgbe_ring *ring, u16 ntc,
+				      u16 ntu)
+{
+	return ((ntc > ntu) ? 0 : ring->count) + ntc - ntu - 1;
+}
+
 static inline u16 ixgbe_desc_unused(struct ixgbe_ring *ring)
 {
 	u16 ntc = ring->next_to_clean;
 	u16 ntu = ring->next_to_use;
 
-	return ((ntc > ntu) ? 0 : ring->count) + ntc - ntu - 1;
+	return __ixgbe_desc_unused(ring, ntc, ntu);
 }
 
 #define IXGBE_RX_DESC(R, i)	    \
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee131..cc99d537d725b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -9321,8 +9321,11 @@ int ixgbe_xmit_xdp_ring(struct ixgbe_ring *ring,
 	union ixgbe_adv_tx_desc *tx_desc = IXGBE_TX_DESC(ring, index);
 	u32 cmd_type, len = xdpf->len;
 	void *data = xdpf->data;
+	u16 ntc;
 
-	if (unlikely(ixgbe_desc_unused(ring) < 1 + nr_frags))
+	/* Pairs with ixgbe_clean_xdp_tx_irq() */
+	ntc = smp_load_acquire(&ring->next_to_clean);
+	if (unlikely(__ixgbe_desc_unused(ring, ntc, index) < 1 + nr_frags))
 		return IXGBE_XDP_CONSUMED;
 
 	tx_head->bytecount = xdp_get_frame_len(xdpf);
@@ -9369,7 +9372,8 @@ int ixgbe_xmit_xdp_ring(struct ixgbe_ring *ring,
 	smp_wmb();
 
 	tx_head->next_to_watch = tx_desc;
-	ring->next_to_use = index;
+	/* Pairs with ixgbe_clean_xdp_tx_irq() */
+	smp_store_release(&ring->next_to_use, index);
 
 	return IXGBE_XDP_TX;
 
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 37ca74862331d..6bfe5c113d377 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -446,57 +446,75 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ring, unsigned int budget)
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
 
-	tx_ring->next_to_clean = ntc;
+	/* Pairs with ixgbe_xmit_xdp_ring(): the slots are clean before reuse */
+	smp_store_release(&tx_ring->next_to_clean, ntc);
 	ixgbe_update_tx_ring_stats(tx_ring, q_vector, total_packets,
 				   total_bytes);
 
@@ -544,22 +562,16 @@ void ixgbe_xsk_clean_tx_ring(struct ixgbe_ring *tx_ring)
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

