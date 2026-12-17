Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370CF606A6A9
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VNq2FY9e;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=hXeG83zQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 14A55608B9;
	Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Li9KYi96r5db; Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 43CCC6071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533025;
	b=VFaW+Q3tOX+G19Vb6xU+PMNL1/ZyKt9z/g9Ze01VO5pVC39QCVIXEMCh9zYoFSZD970x
	 Lbpoys1lzTbhVmKvWSMIxzvxJW0E/0Q8j2Ouiyk4K5Aiv5OrQKvfdWYmHFVAeRn8acEJm
	 itEiVVNisnJymNaYF6OQ/WW0dmmlz1Ew/dDN7lwZ6PLpVGLLXoIvCN7tfCMwWZrtAGzT+
	 lwD8ZKINe36+NcTMcINtob2/ZniqCl7DSOwzsvgrRnsaMlq6PE5TjY1eXPbeVsDbbB7E2
	 BVraJUnlHlnbEWfJwqKnMxvaPqXM87kkHvN7QtrkvoQhfZyD3jHY2yFQRYELZPzx06g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533025;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
	b=qdSbxrVb+eQjlOEvnqGtwvQonWXC6z+5D2Ap9+8dqN9wZTTxahiZhxTyWdFOb/FqRMyJ
	 +o66QalYz6QfWJJ5Rvot/ldTH+eFHz1HaOTpPu1nXRArx2RvvwGAQ/YLTTM8JODNssno6
	 8j5xZjUSBiR39MklIL5Sldg8ERG01kKsB9g1MwEXVFT7zC6yI0vHh5emtbTiJ/4wm3qQ+
	 EIJl4EzKd3MkjLXQrycHLQQKop3crY+xl5P0JnRooPgHrJ5ixc2MShjNVvOjgN+sM4O5r
	 4Kx1OrU0eDBu32Jj70quyToaOrxQ7i4fZnD4qe5wIkth/Rg+DJe5Mrt/XMAfgH+4SVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=hXeG83zQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533025;
	bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VNq2FY9eoewjsLJAkpvhSkfx9M63HD6THrxeI0lOfVAMr4DCt1//AkCIqr/yQKT9F
	 mrw0/RvbujQTJYcIDj8peW5i2JseqygjMbJ3u23PCBgmXf4qBuINi7hxWqDy4UQptJ
	 rnGntbOc/6PmH2KAsQlUGRQLUKJTC6KZ7NpVtBzz4uuMPCnWFgc+8UnaSW9RV3jyG8
	 ZMCTwx1eOg/SU/MKD7B9xqF43n0OoX4h67xSnKSQCjGUgzOW0hQZZlN1tXGYZT9s+y
	 S9H2Kboscx4X+3/yrB7U6krn/L64UDdXYFzLh0JWMZhbi+gFXrSYkxbVJGHpHLV9sb
	 sBrBrcsvThVvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 43CCC6071C;
	Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A8BA41BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8F58B608B9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AP-a6t26bSzt for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DB1ED606FF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=hXeG83zQ
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com
 [IPv6:2607:f8b0:4864:20::102d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DB1ED606FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:41 +0000 (UTC)
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so734327a91.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533021; x=1798137821; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
 b=hXeG83zQybLnfa3O431QLi7+lWmWZf1MmyrXqNlmlXkC/5WjjCzp/O3HqWrJU3s5kS
 B8CUQ3a5m+V7lk87vQe4v7LBuZIBfqcuRVFGpqLQhQ+EzYP9cQ9g6Qhb57wZRPIMzxTy
 iveiketoYF9wK0E+I8YFWQb9CjKEg5nkbJbaCs5bqomqa7zQZZCVUnnvRSrcsPHQ4qZx
 Gas0VKgRrW80UrBFqZdh6bSw/Gr8bpKrIbjI/U4ocGlZR16zI8j2i0gLb0ngJFIsI0TS
 RrOlpKNKj7nec4+gRHr4+9ymuSHKWUuzUdK/zl94XKaTtFikAyTo1fnHy1P9YvBeNA6k
 Wu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533021; x=1798137821;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sFOjUDLOudymWK6gq5eALp1LTDu4nNG0BmfxhQTuYhA=;
 b=tP5/mfTFwitFr8VcsLmdDEU/v9VAqN+grCdCUcvudT58vr4LJ9aw+PB7i0Kib3RPFe
 uq0KZfpL4aYp3A37/zjiMVc9QUlArRVu2xCZQzfpYHf1qkANSwqh1BBJoraRe99kRC+w
 j7S+dp8YHEBXLFKJR+36wpTMAd5l07bZv7kKegucXXQLSBW+D2iJoMnBB5SRbv7p8E6N
 ZsXzBYOf5SboZ5lza4oOqMJHkUYv3sr8M74v5Pwpo+6hCuaZf7kVNThBW6EmMb3vw6iP
 QDjq5m4cwTGm6LGIS5orbB9dpwILKnky9s1S8sTkSmyX2bIX8EsbVyJSZkOLFjs+hGbH
 ogow==
X-Forwarded-Encrypted: i=1;
 AL+hErEnp5YhNee3V3Uq/sGI1goYYcps8IJmpOj9F9B+42BmhPUb4dMAA2trA1jdLhjGIj6wZIVTI5Flqnf23LMCUOs=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHfDLvIPc04cvM2WoY+9+Gug7+8qiN9JrjxPnGf64sXoDvK1Wc7
 mn1sJbumNhGsAf7CvKmVmTD20PU/hMrW0KhQbR12XeOGQEdOXw8/GlghPJjz3KXM7us=
X-Gm-Gg: AZFdTZesa+GI7gHTye9jS8y4hG5h1/WdYnHC0SUp/ZOzN6QRn73zotmaTw8nFWJ+Sb+
 6zhYAN3b3VADDSDwv9bgxaklcELMt8w+ZlWqGOOxi+WmUP/PyGOQvIiTD7lsg9Jn7JS/ncNuXpd
 NATs8rmDWax3myMjYS38Zt9yHA5lTJVP4m0RaBXE5CVQrJt4EiC6jzc7+F3sTJ/+ZYsySjIJiPU
 zi00V0PiG3xn2whzRcXX4z+O8P9azMvdvvkJafTJ2jGp44Lvvy2GQ/Cv28Z5dd3ajkt+hi7HzNR
 OIh6RR1Vj0UgbVEUHK7hhHy/RXqOac/AtGVXfb3jALzhXU3bDfKdKxmldKhlV5pXWYhoVr4oYuV
 xSFCz5ligdrftNw2GXmryUgNkHDZjpkEjccrMwP7VlwNCkyJdEfGB4h4A99KmafDy8C8ci2Vodq
 0kefhn5IYXw251UosW17n5m9Si50NroPlMCFcsaiK2/LGaWOvcbN7NI14AFLmpNfklg3oUOYknf
 QloW8GbSlg/Vqp/s6cd/3frIGGmGPsAJEBVoWKWN+lVdhgSrnzj5ZCwwd87Ft28mDPlL6RyRyKQ
 qpgY9R1avtOUsROAzP3sMTkcCEWjZeO8lA08cJ9HSXUGM36jIyqPBYNhm3MSaQhB7esag4OVMe5
 X2+XQc3ufbHeI
X-Received: by 2002:a17:90b:540c:b0:3b9:7cd0:2ec4 with SMTP id
 98e67ed59e1d1-3b97cd03645mr1379499a91.23.1797533020897; 
 Thu, 17 Dec 2026 10:43:40 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:40 -0800 (PST)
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
Subject: [PATCH net v2 1/9] i40e: fix double free when mapping an XDP frame
 fails
Date: Thu, 17 Dec 2026 11:43:18 -0700
Message-ID: <20261217184316.28888-12-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..ce56fb32bcb9 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

