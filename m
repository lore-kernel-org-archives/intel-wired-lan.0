Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79E2606A320
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 23:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LgbJlMA/;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=INSfEUtp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD27560884;
	Wed, 16 Dec 2026 23:18:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v2jtbNeoZv7J; Wed, 16 Dec 2026 23:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29DF260B4A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797463113;
	b=IRr4Z2zUsvOd2lDV1HZyNugAFgGyy4ypND4dyKhtApGqqzDugsKK89JVcM1qy2IXx77A
	 eRfGXy9G7YxfthYgp/ipNqh50Xfx8Sk8aei1qu20mUQWb+t4KTNvZViWszlW3GwweT7il
	 2aqgmj2MgAsh+uWB9ceXnUp1mHuNF/ApL+354sFQsN4cYJ/JFoS2yfPobD+KnbVpF6TmC
	 G5ArS73FX1jwJGNN6vvmZo5e48i4j+r/RWTOqSuwJm6ExhJwDNJjozv8tGcki9wgG/aH8
	 /nrxLS5HQlZG3Nc4euf2eLyVYEIeYwW1P3cZCswaXwp0u3vNml0v3ndgzCkwtysEn3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797463113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
	b=ojZalqPB8lPyZaLUqeg2HfRxuoZ/9YH5u5IBALpIPGipd5PS/sUXRzwmW7aMYZcMmgHC
	 HJ5jyIiV26/FTE+VTh5/uUt7P0yIqoQh5fVYMDPVCE7TSY3WbCFCbcQfq8aBHuMNsTLFV
	 r3+2thdtx4D3XnHghp+Yo4AbYl55hvvrfsnpVCagfF3RdkkFT1SVmPx4Cg2HMTxUlImpZ
	 1+e2QKzdbF8fJ2bOuISbg08r9qkVt63M0JXr+58h6lbmkFTQDKxTesUFgQH0rwSLshapZ
	 mKBKu/9X0/8wxyTmhG2eZ3hq8RGQxaTjNEMYEM0J2n1Ns9JNQbb1gnW+yIj5yXl+DQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797463113;
	bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LgbJlMA/NgNvRUBO9082NjrlAmlllyl6GKIObbHPIXvP6hKHV5sczzJW77m7epW7o
	 Zejp0m7hjS7dh5eNauc73AZ70kE2iVRTsJsBIF4cxees7inJOUtktGz+aDDYOrOneo
	 DHRfUIXs2oKbwY2VGRbG21oesmPUto4dqfXAuPNQ8sRJYHyA5It2cENothPNf8tO5R
	 CLc5UoxIfozRX3Cw7MN1fXG3AZm+jaJjf2N8BYgAXtCgamZcM0SuWDV3YZQgShaSHt
	 bRLsElDiUMolJS39p5CFmi2pcxe/CiZt1P5zZcaXajxcuhWTY/34AP5hsvJ682ZecG
	 9TgmirzO73aYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29DF260B4A;
	Wed, 16 Dec 2026 23:18:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 293311836
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:17:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1A83681EAF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:17:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_R7d3-EjjOW for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 23:17:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5125581E7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=INSfEUtp
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5125581E7B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:17:48 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so39146a91.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797463068; x=1798067868; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
 b=INSfEUtpPf1ubzJ8VQMxKaewZU/hsxCk4EPasQW01mvL4suqqQ+6uI3y9B93ezJ9LT
 Q4+wTxjhuSXATKDTFVdMnssuHOJiVTbCSWvhyhJheHSMr04nrUo+YRO1X8Fjvhb5RaN4
 V+qfiNOUzrWU8sfbYJYUKo4lOJY4955hdJyyozNiXUAOSVZzn+CmZiv3MLG6uQll77cK
 XjhHY6bOeocHryA7T7o62kDXzRnJbmMa0UxTU/cf74Lq6bsNG26wHQuqkIWlDrdLwT8F
 ZUSxAgkhcfebL/K5KjRGw94TDYby6/rQSGDyxV3qyWXKw/OW2MXACfbnqKI3DuzyHNRb
 2JLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463068; x=1798067868;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
 b=thKkQRcpdkv2iiyLXTc6U/rrz3shMoZgXXImPV6649UPNmNzsJkxYqU4H0b8W4zItC
 SSTX27bwYXYDvZc6F3hYkqYcz/tpjEQ+PUU10Lcq/C2VaPkD+yZ8m7auhUnY01qDnFW2
 Kvg8sNX6T89jjmm2ajnE7WLNTA0Dwfr5wyGWMNZe4I6EhH5nTvFMD2PtHQe/kFxS74WT
 uRmBkDI1kgBaIqhG9PRI6S63yBgOmfAAJZTdNB7bLPOPoECzNyV//ltJKnX7RPi1P62U
 kQiOf25+hWa1xMa5vPNU5kwhWr7N8V4vj0EMdQxiBjGzCwQAGCDCczBrIRiu3YZZZg5w
 IlOw==
X-Gm-Message-State: AB4q+uE9k6aGcP+KyCmKZAtfiE1HhxaeitrybFu8ZbQxayIJBOXA1rZV
 2qBIa8+wGk9kXt075+TWsk6ohSlprQFq0wSsed3PP4SUXlVoBzwLgrbd2E2l4MDa8Ms0UcaKdDr
 3FUJk78VRTw==
X-Gm-Gg: AZFdTZeCbLsJVRvZZFwxae8CsNZtyteWdgfHugHws5ex0WsA9N444SJkpAbKG9FoxEq
 zHXaEKB7WVde0l4bl0ry2+4m3PEA6fnJw8VhRVYwj4jZNy5U6XYNvt4CKbs4n1dEXVPJ/OGL4GE
 XXCxI5DDTpi5Ro4jiBfcuXfUuNi8SMWCTj/75OwUNJE1ikrUGNO9w/AKzj2c0xjD/gTDSLrHCSA
 pD7YUKXQ9eE7HFKPaiZaR/ZL28FyKUwmNyQUw5M7LubyNgNu/OMqDVvDodqT3NgQLUK+tMLf6EQ
 GSfdxkiw8iYcBfIZTdFXsudDV7gxExKlfU48icRudLgDoPQHk7LaHSv1T/ollpqHpX+9eVvXE2k
 TsuycT9sVHqQbhz6TV9CvujuMmeID//I+rTLPlkyKbZtHFS+Me4UbHycPqhUXECs4dflbZ8rW2g
 xxFiklSfdHOvyO/1TadHw+2Ppm0fUzw8powXG/SXBSHlAQ3Be+F+LK36c+KBcu7bfUv8sL+9Jvy
 VZf8kAUZ0JDgQnflxk0I4XReigpVrjjbhs+HPIt0fP+pM645clCVUUbcjz/fV7Z0YYP9X/Vg+MH
 aCNqQcoa6HrafmXxJDqyZYn4uTD+oryVz78vGgrmcCAbAOW6uQj3aWfWaE+m+XBXWi1Ug/GmiBi
 RMTwKwXUv1GbTPQ==
X-Received: by 2002:a17:90b:3844:b0:3b8:a697:fc69 with SMTP id
 98e67ed59e1d1-3b95e426ffamr789429a91.42.1797463068188; 
 Wed, 16 Dec 2026 15:17:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b95ed7sm13057760a91.6.2026.12.16.15.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:17:47 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
Date: Wed, 16 Dec 2026 16:17:12 -0700
Message-ID: <20261216231711.8020-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 23:18:31 +0000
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

ice_vsi_cfg_rxq() allocates xdp_buf without freeing the old array. It is
leaked when an AF_XDP socket is bound, as ice_xsk_pool_setup() has just
allocated one, and each time the interface is reconfigured while the socket
is open. kmemleak reports:

  unreferenced object 0xffff88812113c000 (size 16384):
    __kmalloc_noprof+0x625/0x890
    ice_realloc_rx_xdp_bufs+0x4c/0xe0 [ice]
    ice_xsk_pool_setup+0x184/0x710 [ice]
    ice_xdp+0x13f/0xd50 [ice]
    xp_assign_dev+0x8fa/0xde0
    xsk_bind+0x5ca/0x19e0

Free the old array once the new one is allocated. If that fails, the ring
keeps the old one, as it did before the commit below.

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of the AF_XDP zero-copy series, can be applied in any order.

 drivers/net/ethernet/intel/ice/ice_xsk.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 0c1ce3e86a45..22d466edf61f 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -173,16 +173,17 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 int
 ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
 {
+	struct xdp_buff **xdp_buf = NULL;
+
 	if (pool_present) {
-		rx_ring->xdp_buf = kzalloc_objs(*rx_ring->xdp_buf,
-						rx_ring->count);
-		if (!rx_ring->xdp_buf)
+		xdp_buf = kzalloc_objs(*xdp_buf, rx_ring->count);
+		if (!xdp_buf)
 			return -ENOMEM;
-	} else {
-		kfree(rx_ring->xdp_buf);
-		rx_ring->xdp_buf = NULL;
 	}
 
+	kfree(rx_ring->xdp_buf);
+	rx_ring->xdp_buf = xdp_buf;
+
 	return 0;
 }
 

base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
-- 
2.47.3

