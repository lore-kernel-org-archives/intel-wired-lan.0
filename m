Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C88606A6AB
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VnJ7Aq2O;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=haWb8RBd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87F1461029;
	Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LQqR3oBNB8IY; Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCA9161022
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625809;
	b=ZJ0VSAgiPdHoS5AHpQMgsn4Ot9+VjsNrGXaFIM0ELJZwqaB2tBLXf4j1LQKQuzawXbLH
	 A3ppuUYNQzQGbF1Is3DVZHLF/OjvcYh9lssR20uauHf/W1p/4DA/J4INdFYz8pGAp23BO
	 y7snN3NQwZjDn0RdxAfdnYfRciy6uRRnuPldhBrxp65uOmgxNki2aUQ7OzdUsAwn9kYnm
	 i8KxkWRUwRnZmw/bVvo9o6SabS1P+MTgSAm4PEDkOnbbP01dTYVRREYy4EiSxC2fL4c5A
	 4K/M4wWOdTkZMG+sKq8UB3QOaQzFEkbEzImc+4nKI3lNi82Z2jWK85ldPFuNTICpd7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625809;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	b=UM5b2csUv18SsJysZG5j73S8VZo6Fh/Lc/r9rtL45zN5mSiNrz+xOdi7VNIDKvSUMetO
	 cr5VaZtsuYGbdLk8TcNahRkzLc5K/F1iFARYR6cpEX28XPG9NzgfCvX5+sWs00SCmuSwE
	 Z1U5BMfIeDgPTHEXscxANfLmRn7QPAQ8JXt2glfK9CzLZSa7zSXGZBx6oFEMWhLwkZaiL
	 9sz3z7aSuot4x/766iWDNuTzfh4sBv4LHlK+RTbdFxlTqCxUi0zIV5my49+69ZaMrhS5h
	 WrBXTWn1A3PyNycWclDvD8tKSjA12wRUyR4+DsZp/MKY1eX7lW9SmRfZyVOb56EA7mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625809;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VnJ7Aq2OoH6i2R+VOBb3DInLo4EVtK5n044tI7WL4ifFCtsQXBMN470QcVEKFEIe5
	 jl92u2vq1uRi/WAZxYuKv7nCgmaPZsvISG5jVm4xPcUPZB5BfwwAYT89afV8ihb0TR
	 ipS5Ku1r40gQVG0t/ginLC4xfizOFApwlAYXy0kobjuVtvOEqB8D4mEgOn5l1f3nW6
	 au45jj9IlXj9vGPQhMzjngauG8JkNMyL/YYn8K0aZsjtLkYMYBnMw5xkUOiAafpwZI
	 jG7RwFP7LY/VhwzubmkqgOhXYEoKlEDVYLqlAsiBjCJqIr0I1IgiIndEpAkD/ZsdzR
	 P1PRQtAJGvnCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCA9161022;
	Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F24FA58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 45C0E40D04
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7rquMbk6Qc9K for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9B39C40CF5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=haWb8RBd
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9B39C40CF5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04f61282dso11677945ad.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625807; x=1798230607; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
 b=haWb8RBdCDIaJEl2hksH8lveThzzim4QCuTCi+1HDECmeCHaCKehp6g6ontGcX9pkT
 N9lLAVNPpFz6eloxWf4Vb9dX/gk9Nhgjs8zPxK45huwo8C8VaRCyuk+HxnQwAq8hyC+I
 L6cdCj3Si8CI/fzi052pZXS4wVbScoso5W0eHOyNf6zSbIIWIkMzumNbWA0ngrEaUIxN
 RXTiPG1viS/NbusFp+C+HpQ6vDWEJwMKEJ1UJuIzw9TEh1uujOHjFyu+VOgo+OaKtNzB
 xXk6fIDTQnIq638sIBDNxxIZqKnoRVGVLHs2Cuqs+GMqg3TmccSxl0teKpKTen9EI4Nc
 83gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625807; x=1798230607;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
 b=MkJFnAbiiu9tU0k/HuQPZNqC1atZ5GEgY/SN6aP9+CkTG54p5TAVo5iat9gEgecnqT
 1lkT3Dz4f7rvBqi1mKDr9DTrRQ2XYwac7bIDKr2q7NRs1KRzJHqgrCZcSFEvJH2rubgw
 IqaohZcmLJtbCwV2mvb9CR2GT7jTCSjUmGpHsWdrEooHmtPpPGWGOkF9UX7nvtRl10aU
 MZ8jQsJVgDTHYbvAWwm/xx/xB7Z9oSUdG9RTlj0jc/VweJqPzGYOF2owV6WQvJ23TulF
 pJ7eXnNK+NQ23LXXC0tjNxUoYJKS5GuCx+b077dAVTr/ClyHhnKX0KEMUYwxdp6GjDjX
 HIzg==
X-Forwarded-Encrypted: i=1;
 AL+hErHUFB00p2cZgFs/rD0snhXS1cVJKGAhfyfTA59a3edsr3/A8L+b8xaEf8srNjj53t35jaA+BIMYLTUmw6NwcaI=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE8p//wMIgx2o3mTRTPjmX5Z+ZffAuOh+H4qg0RYBMoBCIRInck
 7jy1FHr2YvIqu6YBDB/25cV1tW3fyG5jdyeYQy68+GPOYJyG6kqnwrIkvYW7QqWo7Ag=
X-Gm-Gg: AZFdTZd/1xWcOK6PKs8xt8GZbE7MBIkHS68XA3cyQ/lsD6zcclgBuRDZfMxj8xjb51j
 bZTL24bolrgUh+P3OlJQhj04na9bLYEqD6WMOsh7AG8n82WyLbELN6I2bnvD0Dx138z/PE8bv7v
 gQyDOHsnHeXOdzf5+0RqcdFhuZYuSwRUuhn9K4H36ETuw4FGlJlq759P2eCa1b7v5SXMtD4PLJo
 1nKGND8I4uDS3PE57sj1p67YL6m4shaF+6Q/PcBnHsYUI0Wn5MJtk09wjFgfcnhpgeBqre/pVvo
 LlmYOMskvWoxyrCw5rtRtk61NWX8ayYCwG9M2vFzFKt2lcE0R9g1k6H1SlFFPE/TpNhGM6md7CX
 QPT6KWVVUZd6Px60nk5yCXiOba5cQ4yjqYSjc5xjMvRyh4aNqwXBC8LGK8LGzfPUvB7oh+QzMZm
 EV0ZwNPmtU7Xo9QzosE4CPJDBhmrBH/2KXFBvg3xLFev3gmiGx5PGEF7/+yYTFZcnUiSKBywrY8
 gCxn0mfTekcz/GUY75EMmDGBiIcbOwFMVRdTtU/XI8GVofHXZd7xPPne5WJ8lJD7NTEMbQjAChU
 CLtZGCPm3ql18/c9XowfGpzPxPSPQmeOPQF9QL1KdgzEkG5etCH9DqkK1XcOOUAbY4ScV9j/HHK
 lEPYgKDaQAykbUg==
X-Received: by 2002:a17:903:38c3:b0:2ef:a639:8b2e with SMTP id
 d9443c01a7336-2f54901dd6fmr55171795ad.33.1797625806600; 
 Fri, 18 Dec 2026 12:30:06 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:06 -0800 (PST)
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
Subject: [PATCH net v3 5/9] igb: free the frame copy when XSK zero-copy XDP_TX
 fails
Date: Fri, 18 Dec 2026 13:29:59 -0700
Message-ID: <20261218202953.3275-16-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba14..b6ccb8b9d88da 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3

