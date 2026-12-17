Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2226C606A6A1
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mt6mJdTm;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=XhL2OKYv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 05DEA60F29;
	Thu, 17 Dec 2026 18:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4UtN_CasYYOz; Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5F11060F8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533031;
	b=hULivaPlB/BIYsC1pmP8CAzUqNuq0xDeiLU8FgmdbqmCxqJ+/E7IVqj911lWvfHpjWri
	 hLtr+VNibGO3ba6Su2ze7cnsRDW+GmO7zevp3anrbkzG0eHO79Rlq3s6x7sEIhTk6Pbvu
	 EU4t5I+M0lafdQiCYmdBmc1qPQOVnX3tg3CvvXnQ6WfqZZ6BmIwRAgT+Mb4acaKyFd4kb
	 XQhf9+6BpbVOia+admijTCgFdOpKN7tzqC11Kuuof4ilc63B6XgQZ5WMnesV9wvM/M7vp
	 F0FbDfygwpOKLq9Oa7XMR+gkSnOqrOg79nZSzEJp90tfAU2rmd1OQCvj5V7k3n6+j4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
	b=l+EOPGyTZh/yYRkGc4kMWFCpJVXJCvXxnHi4l3h9JGV7reFy+7DR8zH6Wfs/8kYT4rSU
	 EyPywpUZKPQ1uErRkr31OKXugOyEEGHzeQAU9R7EilbmqakVnF9QOqKVbIEDSUyDfFxbl
	 +L1O4uGwNBburL35gcDCjpvNmD7mlVHjJn/K1srTUIRZFbIqM8tP3SEf6tHtgtNu0nIzB
	 oShIpNznr9uW2ZqoLghzQuKv3zPB0KMJPFEGJfdPOM/W//z/KXwO/SsP37Ul1sNwX6NTA
	 9tkz2CB7KnZiDiuxdLFrDohBSTXdUTQ1ROmdgJABP9Skud90UwIX4/wWiBjMxd+3Cug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533031;
	bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mt6mJdTm03maLsTQ78wkDm3m92veqYE4H1nqLdDpwS2yC3SYMPBu5vT2TZ4OybHZY
	 eJl+DmZmfX0kvhxxhmzEBbpNoVONIZY1gZav59aDCX7Va53jXDUWvbUd0uzp6TfWG4
	 MtWt7xYB+uOyXGWUKizI+y5nE/sLfdeocNyKpMt+dSGqTv5AZ9NE3sDqfIkn3jK8kS
	 0bDnATnxvEeUv1VTRU7JDurQjOIi07VhqN5hcD+3BCYNisTg+ArxFmYBhmvORhPjL3
	 Bi9yqhFykF4m36oKQ1K3HD/0wmBSDkWOsgU2B1fKeRDZ3WnlW4+KmwtIb6JOnhZRh/
	 La5BNh5LB6UPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F11060F8C;
	Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E71F71BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD87F8222B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NlnXuQulBpqX for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D5498216B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1032"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=XhL2OKYv
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com
 [IPv6:2607:f8b0:4864:20::1032])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3D5498216B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b8b7bc139fso504219a91.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533027; x=1798137827; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
 b=XhL2OKYvIlzxJVUD6O1QKzRhkVi5WzIGn+LQ5mFV4nHpf5eDoumhDzaZgSH7TJfuem
 UQs15J3Uad/xtoprlMK9f+xzOlClgAd5R7bANJr5VqbOonALOYPWMpZZRLZ0WiQbeK0E
 spImWvHpLzdFqH8KbcPII3b6qjH87GTQ/wOvXyE3Y8tjn/mdJtHtvyrUPdWQLHWNBrep
 UmgxGzhArVgUVLUOS9a7/R7vwoTi4yzdxQ0k5UT/wOANBl4m86/nSn+vIGeM3DUNaOQo
 2dAAqJ7SLGrfCDdJrDp1k8gn2whmRLc3V8XJyUfEDVa4OKx2W9kFStNkjINWFF3W0Gd3
 0CvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533027; x=1798137827;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
 b=GR2hUVmE1DgMV2V6UbwxS/VnjWrflRUkgw7YG5iL1nf4nT8wf6M0VoUI7tlxNiPxpn
 M9bjB5/fnW5exej0Hp1BJW6I2QcsEQYI6WAAct/JULMgDrREsuIRjd8qaJpOANZwPqlh
 l42OwoTpVeNgnu0SYCWlMGjM4N5fur5c4ham16XiSZKXewS6GgR8eZN6wy6yJKTUl/k7
 tAqXuyMF4J2w8BT9RQuWAyZh240YV8Med1ChwJKc7G1/m7+TtVQYQRV2muFcHNx7A0HC
 4aafGNTJ1fAurigwv8yeicKrqvCR4pODqAQWkNfS4an0HwUSVlaCGGbWyo03NyNrIMsV
 viUg==
X-Forwarded-Encrypted: i=1;
 AL+hErEC5fv0MYRKUwD2sGX9YIhBgTDE2xDzX7vXhva3/NtPdNseEB+kEsUyFhnU2eF9J1A6bzL9sgoDwXedfrvZZTo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEvjYac0nnEDmh/RKKNB1h6k689gQbU7iPezempGKKSOLcu46CV
 Yw4bZIrDKa1k40x+iIT86BwnBT7HMmRSU/qH694XabF5RiGPzDACJX220FpMcRqeLL8=
X-Gm-Gg: AZFdTZeQIPMZ1jlAeS7X5t3pgd4Hz4yFNyNuBoClXaC2hq87U7oiz3rv3iqNYAOc78G
 HystFu4mJukRJLTUN8KYrPWmAktrAGC1mX3kouRkb0+Q5Uzff+4cKOrxtrUPLxz3cl7ZR/9KfCa
 pSrDKPFPGGKdC5+v7UrDSEqHBVGtaXRxivz2lYgO5iYYL1hqtSIDs1FnByhc6+qMwwMflnhSPrS
 Wqfy3mP5wxyMhAY6fBkiaJzIzkqCK432zIXK/56JUl9v5pzxPJbhmd+Ze6IVgtEfj2QK47bgbg9
 MWkAOzXp1G5K6un13/Mpmf10IXc3iX+H9AJa+1VjYcF2GkonzSM151kppAJj7LS/dIaLVdIsIfX
 TNPCAervhOSImdAOGiWdUbAuR54YaRhEFFJIRiwQ/qPMBHomqXHGWMrDidJSAXPrgEH3pa0RaHo
 Ejw4/j+r96weXY/e/9reAGzhjVkIgHldGsa7sSIWSKY2U3EuatMt+pobgchvumkd2fzV9a8XQ3x
 rW+YPSclPJM0L2f/M6D+tOqXcM0W6y1LJl9RTtmDkW31J80YRpfqmLEKq/S7dRHKMYKOZwqrAoI
 jw+04BHdUB349CD28oMylAzBpAT5DneQ62JWS/hApDW+57kYl/T4NdQjk1KV6C2DG+FC7f5EmDR
 MWuBvL52JgLo=
X-Received: by 2002:a17:90b:2552:b0:3b4:c9f8:abce with SMTP id
 98e67ed59e1d1-3b97025f495mr2102060a91.35.1797533027247; 
 Thu, 17 Dec 2026 10:43:47 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:46 -0800 (PST)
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
Subject: [PATCH net v2 6/9] gve: free the frame copy when XSK zero-copy XDP_TX
 fails
Date: Thu, 17 Dec 2026 11:43:23 -0700
Message-ID: <20261217184316.28888-17-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b..d40aa660325e 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

