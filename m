Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E3D60839FA
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=udIWvtMg;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=OrZ2jm+P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC7BF403B5;
	Mon, 21 Dec 2026 18:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SxWXVAjQEdGM; Mon, 21 Dec 2026 18:39:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C6184048D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878397;
	b=q1oC62svlsF1PKioGrpDUU1sAx1R3cEr8ib00eM9fV6G6N8IPVMHIlbveKthPSgy9Qvd
	 +vsH+DHznpat4FdiUNfX6kl+wcrQ7X/GEJP0W+te2lWQOckqYu+7kiVVJEJ9TmC8mblcg
	 Suncwt5ctFEIR/DniM2J9hVywq/7lqovJUiwMva6Bvxvkxx/0q+11EeWC2rPstdbwfGYo
	 Ao/MacyOzLu5/06e2aeQgfwwMN2KFB831+wOBA0EgBplxm61QvPwe6o00gMSxyIyQ6ykU
	 /vHuwkHM8+tKBYY/oqJ48qBQK3FrAIEOaNJde6RaPPlAMeZcmpBszLZUhK0ZGjvej7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
	b=NoT8JsKLJruqI37v1iwgll3bGqiEjypNYB84UfR40T00C8MSjS9pmFctJvnr9i+ZhSsE
	 /R42sxd2BALsgcmh3TLSfWWxXvAF3mHBQFu5zB40cVHUMTfrwNrHGAIesgNnx5W64Kj9T
	 HAzUMxoLsNRwxMF8QPH4QjhdYjHhT+nJkMmHxTNG4lO4l6HB2UD/mlEDfvURHV6mgvZF2
	 uDqWWxiUUyQkOruqWZphFibaSs1q0H9X6gHpAe3yUPeR2iCdcK2SkKmPq+yyfGMGRRz8G
	 YJe/foANX7JEkg3iL9DH4by8+d/t8KvFvIa/WvYQDjVRVXeUK9ApeBWvfwfndKUPztA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878397;
	bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=udIWvtMgyipfcy5JHruSpffKpZVdnP6hhvUpmBxC+yXbmjnAbrriy0OtFPETIq08e
	 uqzbCXW7uXIw3QuTqstyEzSmNiWOqufytUEduE2F9yPO5f+5yXc63aqqbgSJrMH/WK
	 Q6g1UFnd9+kJMWVQqIaLPJJQU3+326sxCZHmnF8wMwPyhnQfRpJkH574wkCGRsrlpE
	 H25ZZH2WCSyWf2JV9cvYuTVL5b/UTWlhmSE4DPDGMqnTKYUJkTjDI6d+S9DC85RVOs
	 cDuiF/X9bgnBLNwcSjGLE5B+klYLLbYjq4rHsn/3NfpKrFN39EpzzlUPJa6uulHxtq
	 kOTiwoi2BN9Mg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C6184048D;
	Mon, 21 Dec 2026 18:39:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D01226C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B688A80C8F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7OnDbDj_T1v5 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 19C7B80C67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=OrZ2jm+P
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 19C7B80C67
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:53 +0000 (UTC)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8eeedbd7ae3so12041b3a.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878393; x=1798483193; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
 b=OrZ2jm+PKcaeAAjy+A/mEngWXtHRKUEbSCnqQAk9DxsLI/en3OI5isZu9MSwuYxR8v
 uEx9cOYfMKJ9+i2sFFOumxW0CQHNMxCZARJC6iD9UFcH2zaV/Ys9u6yVpB+QLvxJrSp6
 rs8pcT7vxJzsX3SjgeAZvjnsVlmjG1GGl4yz/9reC/cBNXqHLEU7IIIyfJvyBrKFDi90
 mp6oIxucrpMgJ18c6xVdoZKRNpX5swKD9U3TkxpKo2paFf8+0Vt5MGQOActAai09Pgc6
 iyKqdKobcJoE2JqMLNLOkvrRIoeoKs+rZ6bz3ZW70Cl9ryXTVTrE1iPhIhuRlrYJp9DB
 xN7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878393; x=1798483193;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Edk+itVqy674Q9WV0Zi4Rw5buzTJd573Yp/cQNDiBS8=;
 b=0sOadPNVKwnmzllDmXb20f03dbvkNaVuBL8+ovJYPqoApasS6jkrVzDz04wJfSdpwT
 M6FAqlVldmJYLwkf5dVjC/Q0lD5cythidMRhct4ukghz5i1lFTQU92uiBI7pThFP4+Vs
 3dBd8LrVFtm7Wh5DtWVTNdAD8UyMBz3s76WyReq0TU/WtCXWfgSTjM0OrDbePuGT5HdG
 bGFOXqTPZuB5s+G6FymtMV/tIokfz8pZGVIjJ5l5YD8tMi6WpH6WIgeqMJegcjCspDr9
 KDroSe0so2Ob5VoMmuEMNHec5jx2i3bwTHwQbx/PXExJpkH9aGuuVj1ZeqxWoNxbm5Ys
 Iyeg==
X-Forwarded-Encrypted: i=1;
 AL+hErGmQaWZPkGbpC9dNvVcqgeSmNZwzohERCgKaMILA4Dh8D1z/r92KW6iSJuU61UJ2ZI1PK9pBJhe2ZSaQ5qT6Wk=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFdg4Me32WVswLdKulYGveqIVuGEOyUrxHRRvGtqgZSp7ivys1s
 uulkkBp0dbHl4GCDdXy5SDbxxY9ernRrp4KAolG7UA8txFQpejOaLajlJniIb/M3ZwE=
X-Gm-Gg: AZFdTZf+ilPSIdJKnUB0I4DszUBTZeN2ljxc5zjycgq+z0qnuWkY5XLzvBV9XDBzQZJ
 AscoKzLvPYKVvb7RAlE/FVYRYQ3am8Vz7kdM9tE8n3AYUEksa402rWn/7ay8ldxp4gQmqb7kRKT
 EzVANcZFR6PcV88bPbsj86gDRZ0UyN9BwUpHWJhPEXLcuf7PNOf1NxFOujfbgiAs7n/tFbGqlw0
 UgpFlRwjSH+sBqmdVUNJVg6tzH518bkGcfW2f4obNs6idDNp3IpTkdK0PJpGADEw5OYJ/bo7Xd9
 jI/S2XVWhRZGWi6IA8mihtV5pck4RX0rt+bfgqVXjmY6/KZqPaN0IexwWGeeGYcedbOUCb/Sut9
 jer6L2QNdmuVAATjSPSHMZR8iJsGwrjXPKbvpjkdn/jHy6ZI/CE9vNw14JUWCR2Ybs81P7RdqmX
 WPVAdiklPCPqKYb61euvGXxpAyjMekV9lagi0XUG+MvMLZhsgqD9fErfLbRBOJNa49CTmWq76lw
 LZ86Rj0k49U2MaGEqtIxznnQGLaQBUUlGy6KflgN4/imXcF2FvgXbZHd9AbLlYX0QHive4bqq8J
 pckUAHWq7Jss1GVpNjg174s+XcvQ4fGpdKHDJP7mW2Wgom/KRlQunej7TNdGFTQQ6p96iSBVqH7
 Qo12W9X6Mj5OADYoJg5chedfkIWh5nHiiJXE=
X-Received: by 2002:a05:6a00:984:b0:8e9:301c:89cb with SMTP id
 d2e1a72fcca58-8f2460ecf9fmr5841002b3a.38.1797878393155; 
 Mon, 21 Dec 2026 10:39:53 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:52 -0800 (PST)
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
Subject: [PATCH net v4 6/9] gve: free the frame copy when XSK zero-copy XDP_TX
 fails
Date: Mon, 21 Dec 2026 11:39:34 -0700
Message-ID: <20261221183927.15351-17-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

gve_xdp_tx_dqo() serves both the zero-copy and the copy-mode path, so
let the callers say which. Use that for the buff freed after a failed
conversion too, instead of rx->xsk_pool, which is set before NAPI is
stopped when a pool is enabled.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b0..67d1a8a2d5776 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -649,7 +649,7 @@ static int gve_rx_append_frags(struct napi_struct *napi,
 }
 
 static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
-			  struct xdp_buff *xdp)
+			  struct xdp_buff *xdp, bool is_zc)
 {
 	struct gve_tx_ring *tx;
 	struct xdp_frame *xdpf;
@@ -658,7 +658,7 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 
 	xdpf = xdp_convert_buff_to_frame(xdp);
 	if (unlikely(!xdpf)) {
-		if (rx->xsk_pool)
+		if (is_zc)
 			xsk_buff_free(xdp);
 		return -ENOSPC;
 	}
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && is_zc)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
@@ -683,7 +687,7 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 		xsk_buff_free(xdp);
 		break;
 	case XDP_TX:
-		if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp)))
+		if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp, true)))
 			goto err;
 		break;
 	case XDP_REDIRECT:
@@ -720,7 +724,7 @@ static void gve_xdp_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 		gve_free_buffer(rx, buf_state);
 		break;
 	case XDP_TX:
-		err = gve_xdp_tx_dqo(priv, rx, xdp);
+		err = gve_xdp_tx_dqo(priv, rx, xdp, false);
 		if (unlikely(err))
 			goto err;
 		gve_reuse_buffer(rx, buf_state);
-- 
2.47.3

