Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940916085E11
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XSnWiFKT;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=ZGhP2Oud
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76EBE40412;
	Mon, 21 Dec 2026 18:39:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HmEd-RrzgZmQ; Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C07D94054B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878398;
	b=hjHrwsfTPk7Odv75Psi5E4ggYySA+FJDu8NF9B+haXifhWZG19hg6Bwc5I1uOSmLFgq+
	 SjGDiADAy3zNGzHVNaste2AAWsWzGNtBR7viumkRdBTRnAJ3uiBJbfqiciKN8GDZ0TJut
	 o7wePHsd3NZyGynPNNUrKvb3yBDuQScki5QxBxJW8LMUfTDH32Or79XqnLxQBs6l8+B8X
	 HYXdT43//zWuWLco8IZ2nsQEXaVxvbdO8B9X2cEfbFuE87EGuFdMFOjct3dJUoTKiKXIX
	 8tCxoAfuBj6IgWhFjx8m0FRojMGVPb/MuuoNCHfaVVikR4nOLNhMUoxAND5mhSA+jHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878398;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
	b=CDU3ysNjAwc2x3t+ye/V1ZwGXFSTTIqQr3aHxx+nGO9GpEW+1aSU6TjCnYRibDq2fYi7
	 ZFr0NUfsDRO/gI5pVzNsN4ZnIpxOUdlO/pUZCwbkNWX1BOLgyo7G5HzV9J52uDwA6K3jK
	 aNygkxb9iVIDtxDIJkDUEUejevkeK1HN/tw/uA8e4GWyFXh415/XEWYkXUmH73TEwmeW8
	 Zmm10t/FN+0nCTbHRBpa5rlVlsAuItn9KuuB5fNenU/WBrtr60LbsbBhkthKELRcyg8se
	 mxtBWdloxfakp1+jK2rOVojj+WwJUeLs3cSmJtZ/K0hYSgyscgLnDiNRMjs7Mu8V9pQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878398;
	bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XSnWiFKTcsWr7RxSPIrWv4aCnnr7xkWwavBc1YcXhdNnTIbU8GU0s6yuABq1BYDgV
	 sai/SFbAg3qtWsbIxX8mRvQctAMytJ+MJarXhjVT/nDxi7u850qbo1eDPUS0jDUmHB
	 LB2s7GrOtbp7g5OyGiYTvB7SBsu4hYFv92p6wIWp9JPj9BYNHD26tJNO7CAatbgloY
	 vLXYb41VUwBk9gm8nKbBa0fBd5Y4tIne03Pjt/uTt7FfEzKjnUYII9Lrm5q0a2famY
	 k9t6yPd1z+3leUd3/DObP+NJST7I6w2Flw6gDqaRRLsmCqvsELqkKKbcPbAaF0RJd6
	 z19zLS9VJoyNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C07D94054B;
	Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F0F136C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E20FE80C8F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F7w_pfetVek1 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 35F0680C67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=ZGhP2Oud
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com
 [IPv6:2607:f8b0:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 35F0680C67
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:56 +0000 (UTC)
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso12831b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878396; x=1798483196; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
 b=ZGhP2Oudd8zS/TcN11QtgIOkuz4ul0ZbU6LOa29KRPp36LpXVwngiHQF5pirxoUL33
 oIzAqHphaaKwkHNiyxASPuh9SmOboP0wfNxtVT2HZoufxL2CJUhvlBgTu4+wPv64j4jq
 b+NpL4H4AWZ6HXG2a1aTBkp9PSbjpitMLud760S9bH5tN9hZKOYQCTbTCZWWnIctclKV
 70eeSO3+TX7pN0ghlEOSXVSrcXmT909E1QUlwTgUr24i3ZVvpT2EbkP+2lEKWiMFzY90
 yJ92wUUYG61DR9Q6Ti1AjgHqfSKnpVOGzgqRk9hmioQoTxaqxTdOr8C65YL3eX6uZFVf
 mWpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878396; x=1798483196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JwillElMA//jIe+i5YCyD03LExm+mpwBqeIrHLgLUyI=;
 b=s5MOy4aOwaK6l8ZYKXWgwZB0Cov72SjLFgIv87NS8JRPKeARSQi4FH4+OMpFIYIJ0c
 FQdRv0v6Rfv1R9mtmXXwk4Z4klRSXCPc6nq8f171ljD3qT+nU2k9daX2+EgylCoHeWk5
 EHewCMRrJM1nMrkoKfq7OvOA+Op1wzjBoUpg870uL9QEOIBgrlFyCpfbQHLnAKanCy/c
 YhPgKyUPNkOlH7Ph1hiNprnNbNI8wnb1A/pT6f/+LstRjnn2nFrxxL8BVYkLDOV9q/dD
 ABTJVuY7JjvTJgkS5Ys6wdNV3GUvw9Zwx2igduBcTcWuJa8ZzbXQZ/FQ6UP6ZAkRqw8y
 n1GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGc4BKU/XhL9SExJSAzL7TaZX1UDIjaObzhALX8Lh79Rf2yKTGVTwdz2ywHR3+/0oPMkLjtOf+haisgoE9AG+A=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEIVdFT+8InytacN5dXw/jmWKJ2Cfn9kkZWTZmLujancNkZqG3p
 FumBb+uR61151p216/MwwRS+pKuAouPH4kA7UYjuZsPksEyiowJ4zQPgypJ0J5uOLLc=
X-Gm-Gg: AZFdTZcq440SCYoDD8bvnA9PCsuJFk0xS3OKBkYnWm/1/5JCIl7g5gmZMGMgUVaLy0o
 MFDQ/K0IRWBVF7NbV0ukM0ei0Ta7lpma6MTLsCc1velZnYB85V4/bvfi4rKobs66LRRDnx090D1
 RgHEM+EPKn6B9o2CLeTWIalEfwo/Lb8mjTiLgsp246EWcXMBHg15aiaU5FJmkx1vKzwbsxKZ+LS
 2E81TNEJLaPSTdv78OAEpdPe0/Gpk5gMkAj/FwEjL8sj0mqpXSnMsMMj8wDDdLbo8/tDRdAy2ix
 NC++kZKL5Sj7Bx1ByAN9Z+eLXOzGh1uCE1hcenvjpf+k2IJwwQaGUw+09YJDylDDiCdJ2/OS8NK
 vcXeJ+2MmUhkoMxTvXZkM8wppshhiCiOl9t7xBMGfU91MsKdHUQkGZCxP45cPg3oPjUj8x0go/b
 1ZLDB5Qfrl1v5lxEOIqYOM64pxAu7BdM8S4gbd5yMF/oF5s2yJ44nMjXWj7Ge4b/SomhMzdV6WG
 /xQ2K0pBSnasy84TNa7mPsgoI56ucWRmjyB7CvTG3jWWEVQjxu3tr4iRj0iBzhlx2KOVIuWanf/
 K3d4AbN4zcad+sryu//gu7k2RL/X+f3lPRTH0WxK8uA/RJXIbDkQuOtkjkTS4ArOskHeLwKBhSB
 IcYpotuwU6Y6D1A==
X-Received: by 2002:a05:6a00:a21d:b0:8f2:23d7:2cd3 with SMTP id
 d2e1a72fcca58-8f26fc4c9bamr505114b3a.41.1797878396178; 
 Mon, 21 Dec 2026 10:39:56 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:55 -0800 (PST)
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
Subject: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy when
 XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:36 -0700
Message-ID: <20261221183927.15351-19-gsmecher@t0.technology>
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

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b1..b1ecdcd5d8227 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -801,7 +801,8 @@ EXPORT_SYMBOL_GPL(emac_xmit_xdp_frame);
  *
  * Return: XDP state
  */
-static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len)
+static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len,
+			bool is_zc)
 {
 	struct net_device *ndev = emac->ndev;
 	struct netdev_queue *netif_txq;
@@ -833,6 +834,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (is_zc)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
@@ -993,7 +997,7 @@ static int emac_rx_packet_zc(struct prueth_emac *emac, u32 flow_id,
 		xsk_buff_dma_sync_for_cpu(xdp);
 
 		if (prueth_xdp_is_enabled(emac)) {
-			ret = emac_run_xdp(emac, xdp, &pkt_len);
+			ret = emac_run_xdp(emac, xdp, &pkt_len, true);
 			switch (ret) {
 			case ICSSG_XDP_PASS:
 				/* prepare skb and send to n/w stack */
@@ -1096,7 +1100,7 @@ static int emac_rx_packet(struct prueth_emac *emac, u32 flow_id, u32 *xdp_state)
 		xdp_init_buff(&xdp, PAGE_SIZE, &rx_chn->xdp_rxq);
 		xdp_prepare_buff(&xdp, pa, PRUETH_HEADROOM, pkt_len, false);
 
-		*xdp_state = emac_run_xdp(emac, &xdp, &pkt_len);
+		*xdp_state = emac_run_xdp(emac, &xdp, &pkt_len, false);
 		if (*xdp_state == ICSSG_XDP_CONSUMED) {
 			page_pool_recycle_direct(pool, page);
 			goto requeue;
-- 
2.47.3

