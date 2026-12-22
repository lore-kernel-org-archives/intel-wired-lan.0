Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63090606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tuU7U74F;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=FJ+zv92f
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3BAFF408A5;
	Tue, 22 Dec 2026 21:05:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z5QTUwmUfkkP; Tue, 22 Dec 2026 21:05:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8867D407F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797973540;
	b=dVdZx1y3qhXCx8zQ7o6IMFKdPTJyTf2k+gvvBJn7Pet1gazoszc5I72kiys/SYBvob/l
	 gUe9pfwe1oBaMRcwjjrN6MQHkKl8+NWaonh5/jIFfao6bAKzwBVEh04r4O54q5SgBzYsN
	 l3H+0h3kkHq5LmVZKQjJPgLgzuCSymzdmKKerdoZwcPNggt3nJWixzA5uLyFjw5KoiMUm
	 6T5z1/CrJtZTlQBH0i/J5wIexCybp5TUXFOjYhBb9u4J+DjJBgTCQVUGHEKBabaY+RtDr
	 KPWRtYJgUh32ZcYGev7UWjO9B7XSoDPp+P4VYccuEY86Xqog8cWnObHPW7LpAnGJ1UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
	b=QhyuFNm5RHT6/4xuhDeKHO8pcJpSELt8InP8vT0+tFPkc78JiVIXwro87lxHiC2aYCw4
	 iUNE8anLHc2t0HDFisowpuj2suuq0HdQ/bFGZRtLgq7dsPnvt59efCAGQPLCbeB71G4YZ
	 Z8OyUU6z5momOXxKFIwDN3yn2LouQwpoVkUUNZNl5DNGgPHbqS2Q2I35U4jhGZs++zgHg
	 Kal47IhCMz0iEW02X1pUepziDsypBwOWv37COgWGGKQTY3sZdcqOP1Sn+UEhKF6QK1riD
	 RPR1jJAhWz4/qf4rBzVp5/1oODt9Yu9GVxGbH1FoGziMJgZV6RK0EzrcnC6+wQi/myg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797973540;
	bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tuU7U74FmhvrBxy5IBTzaNNkUWhyF0JruCHf5cVq5as3bhAvMGJZ2Tghgnl5rM7B6
	 PSG+UZqYMaTZBdRI7qPOf7uUAvnzrLKRIBF8txepMb/hO3JFi62zHwk7qk30IqCMuR
	 roIhrOMdd/fSAFoDRh1Hg/Ar9ZNO6HTe5eHJzUmQO59Q5D0hqu7LBEKTy5kO8bhht3
	 KtQmR/sw3g8jmwBNcQdKEc/1hzzGdi6mkHetRgdW1uhnfpyt++lI62961hv+1tq42h
	 BIG592/9rvAG41WgEysj8p01gj3B/wT8fFyKdjZxbTElZPzEG9c5QiEcAZdW3ty7i6
	 l9uaVyZf1TI0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8867D407F8;
	Tue, 22 Dec 2026 21:05:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BE22A75
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:05:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A3A6C40098
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:05:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kk8snXvuixv5 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:05:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AFDA640060
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=FJ+zv92f
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com
 [IPv6:2607:f8b0:4864:20::102f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AFDA640060
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:05:36 +0000 (UTC)
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b83df6b9baso556598a91.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797973536; x=1798578336; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
 b=FJ+zv92fCPcHrq0S9k9z9DsPe3sRSTzsVGVrwKMrip5TF6Yi8pggAkzZXeE6xq7+32
 /dWf7rWbFvm9k0m+G2IAwMjl+cCB41hJruk7SE0/JeXwxHcQZ5IN6yN/Yglmqn3Wcmq6
 RBRVyZlUlb3BAL6FgcxZHLQcdnPFH1aiZg89nzjI9KcIsbRcFgBiW29Z4G193U81Ldhg
 SCDwMyL4zitcjnz0C3FaJ5fmD82exLnQxwwUidGQ1+czViGjblCzJLgRhELHPgJt6E3A
 QfhQK+0zefRvfFInn6DwIwntYbOzUAZbyhhiX0+ZIHjln2cdAwHeRiwNYgJziew/95IC
 TQ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797973536; x=1798578336;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=awVPfrSKZ2dO/y8m6uuj6bSS0uw+WQmnS0KYOQLLolo=;
 b=BOoONueJJw0J6/wAHZrDXI1V68z/ktJxrM8V20A+mLQ8P8NnFqHuxnfxw/Szu2Hmms
 phWXAgOP2bb+L5J/4p3BGAAf6pbEnBlHPQjQWZcdo5CYCdcv+GklIDYZpok29pzsQDlz
 Gp/uMBcmcTG39dXqWg0x6lJUka7za8K5kX/iQMY7PpO1b1751occ/FlOKIcPZY7xBZq0
 gbp1BgEGzFe88UvA2ibnetJnUBa3bxZ+RNgA8Go/bdvky7bB1cyGfHBqfNRPYwJAaVj0
 6ogZu7b5Y58BmrVUr9hF7D2EEV+hRqKX4okeoBJTyneVGAuLUSRxTHgtdG4Cgsgq6GKo
 SweQ==
X-Gm-Message-State: AB4q+uEm2fUYEKh2M/J51qnkZ6xBhqMEhcizJk9ZvcWEP1ilCW3wJUte
 2SJ8MKnEeB+ijeYxIZB3XEgQ1vxo7pUOn2ljEW8dhZvPDcNiGioB1X0cYYSVlNF9rMM=
X-Gm-Gg: AZFdTZe7dyr1yWh8p9f1i6HRHBurPJBSGz0BuwdCq7I+xG9SDzCtlVsA/dFlTiT+atB
 YOX40DZnhM5UeQ+Gb/vz/D55lljqOwvVXodTqFA2RL36qroLci5wY/8rBX4SRiquSfSc3WrNYne
 OlYpud1EWaMn0eWTaj9H2PJT4+SCmIpgJw3G+iTRf6Ari9I0GqDlDtrLZT0/8tFT4m61dC5OaDS
 3uk98motw0bhbCKOGNK6zdGvVqCgyMYQLZ0WFKTIuqESS5plGXv+4GNHHl7IoAWhlOsjf0GQDDx
 kHEOOzY5p1EUuMxpPqyEkWakOOrHVbjbQ5bwMxnoTvaUJDjui/tHe9s1iapZiLG99hqKhV1Gifg
 evHBTwu8+Zjx9zjXzFXq2fSD/XgRs/BqDeqKwOzWzYWabXVUnXqI1qbd6m1wWpANfIs5JpWu+M1
 bwsq/P6CwZwO0Fgg2hm4MrbVNHRh8P8L2s3tR2F3U1kkH61LlCGR8R/lUsKLqxu7gLZziUa3Mqf
 wZ+1qwIWP+85+x00FHvMY1Kt0zaK5Ivhxcl8PEOG3NQd9QF1n4vGAkv5gh58KIUCtlOz/u6kPfM
 HxAohjjhFI0Nzj5JqwMFXHWDPljdomASJWgQtA+kG/gQgwgwPMRQ0L+Jpm8TqmGTUhuuYjtezQR
 sbYt66M0R9QDLCQ==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:a3ae:9d1f with SMTP id
 98e67ed59e1d1-3bbbb451699mr3003520a91.12.1797973536315; 
 Tue, 22 Dec 2026 13:05:36 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6f38fab0sm14131033a91.1.2026.12.22.13.05.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:05:35 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org,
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
Subject: [PATCH net v3] ice: set the Rx buffer length of AF_XDP rings
Date: Tue, 22 Dec 2026 14:05:22 -0700
Message-ID: <20261222210521.55541-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
and the NIC uses the value left by the page pool: 3712 bytes. That can
be more than the room the XSK pool leaves in a chunk (with 2K chunks, or
with UMEM headroom), and the NIC then writes past it, into the next
chunk.

With 64K pages, chunks can be larger than what the NIC supports. Limit the
length, as for the page pool.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Closes: https://lore.kernel.org/all/DNMKBXYV7Q0N.IK5P4QDLQ5DZ@gmail.com/
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

v3:
- Target net (Tony).
- Reword the message so it doesn't depend on where the shared info lives (Maciej).
- Link Alexei's report.

v2:
- Limit the length to what the NIC supports, for 64K pages.
- Don't cite 4c75f44bd87d, which isn't in net.
- Kept Aleksandr's Reviewed-by; the only code change is the limit.

v2: https://lore.kernel.org/r/20261218190250.53230-2-gsmecher@t0.technology
v1: https://lore.kernel.org/r/20261217184937.29985-2-gsmecher@t0.technology

 drivers/net/ethernet/intel/ice/ice_base.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf96..9a359dcadf7be 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -673,6 +673,10 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
+
+			ring->rx_buf_len =
+				min(xsk_pool_get_rx_frame_size(ring->xsk_pool),
+				    LIBIE_MAX_RX_BUF_LEN);
 			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
 						 ring->q_index,
 						 ring->q_vector->napi.napi_id,

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.47.3

