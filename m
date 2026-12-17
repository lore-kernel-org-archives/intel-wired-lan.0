Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C47360A2606
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3X8Letgk;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=ZSrHvAhX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DB5D60F92;
	Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DFkPy37Hzc_C; Thu, 17 Dec 2026 18:43:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7DFA76071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533030;
	b=axLVMQ2YAAmr6cZF4+gGQzhAcCe4q8eISiumftA0KjxcKh2imhEEyidT8/MTzEl0ms83
	 Xu87iqV6xcyydwn/50LOpU6TV5fyXg6nBLsgm8L/WS4q9gTNjZcRjBN/MbXAx+LIOO8Sb
	 uAz3DNuwLmvbl0M7YVVodPG+wWy+rfLLrS/w7YfcGQG5ZO4XK2aTpExUQ+VyluBf8DzVC
	 WQ5XuMbNL0l6L1mgJ2AvODY3MKC3zwk4wzbz/mIwVX40yGjEpQykVgQCgUCOm7GuK4w/Y
	 dL17hUAEYSjLKxtBu7ZPQFCTLur7i+6iIMaYvbYVDD9PAq78CNeteezqo7EnKVlyjCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
	b=iWz0kxR6E9aqz3BSDR3itYMu2XLqgDHFe1pwAOQ30JGGuS7uhPSRFfswIv7G11KvH5MO
	 S4rYS5B3yCaZe0XYgUEvXC5v6cl+L9pDtCLW5pkoq7VvD32IVltedIoiNFQupKCgdiVpr
	 mnJnf0bTWVqoWXoIo8/ovh+xieM6xIyLCj7l1NNSAOQcWsowj+mYyKiWc/3tdtQ+JTkXI
	 4kh+B3mr1doGUW/y29rL3OpGRVY2+YFc1283rpbPJjkVHyX4d+FlwCqIlefkXJ4Ioa7Jf
	 I4jpPswT4w/+cqhRRP7AO/XM4Y3BGU1jmNq6OQaa73zK27SjLBgfnvJgvrkBY1Z81KQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533030;
	bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3X8Letgkw7kE2fAMtrXGRxVFF9eNwx2izRNyycE1/y77A6O77It4TdSR6LxJbHSWp
	 ah/8wecNW72chAx//g/h2++jaO2AbB/7pyLiN+8MBgOV7ncL0J/dpMAiM9q9K9+/k9
	 W0mVm1hbZgx4/A4QeNjvZP1Ri46psbwRiwmdFNGGX01koPzP4uA8u5LyLKmm5zyrDn
	 cYs0+xaqajpB/2czAaNeAIC02MuLFkIzsbZvl1RIzcCW2Hhv1Iw4MfZlCCb4ocFrWB
	 HttVzvtxCTPW1sYNx/Xi1WI2cdRfM/lL7qHmHVGCwX/SIH1yr6Bi4RvE4e8ltpElCJ
	 p68rfvIL0bRbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DFA76071C;
	Thu, 17 Dec 2026 18:43:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 75DCDF3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 739124008F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oTWz0hYcqSiD for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BFEB940060
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=ZSrHvAhX
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BFEB940060
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b9619b0d0bso574829a91.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533026; x=1798137826; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
 b=ZSrHvAhXXbgTQR/5Lxzjke1+Wb2qYkiTIgTaWFzARavcTa8QgYc8OACWFlQa+alaLD
 c7JpHZO1K/Ts4F3Czvf66SWgX3GiI2377VxpdD93aiU7gAYsGGUcW+iZd3T0SWYxIfRt
 gpB6TVGfyT1iBChS75WaBiC6ymNMF7QaZkgWqDQfE32aur7F30KbSVK8aXFPsiAiVAmM
 AVfIUSmub1OJAuMhGlHeqIQfGWNXmnUg46vSCy7/bUQtfRGHMkbNQ47G9DxlGkQFLfV4
 +ZAxR57dBARdHjjjyvox9zsGv2rFjS6Juhq+eYxiQ6YFDVQuSbzZ/yQTIb1f2BTpqhVQ
 dq3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533026; x=1798137826;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
 b=CB4TxJ8mg8HTlg9PcFs1n5Co865uUPwodo8MeiStAr7Y8VTq4qQhYAYKdPVsBIfgau
 3V55gEHBI+8NpEaKus40Qm+eeCRiLZB0MjyC4fYjGk77bAZWLx6oS2d7udPmAXcv0dCB
 ItYKr4cixfkSBjFAZ2DBzuCk9zyWIrBjV2QxLZJ/cesz2siEs6c/M1SOCeEWvv7nDHSz
 3AZOiyNM6PyPOztc3iQEDwtoJBTUi39jMqwyLKKqGEVkdZNSudzMRRPRZOfWFo2lY4C+
 2ugAfMKwePT0/zhoprZ47pBZg1ZB+UONsE8Jl+7MUEo8V5yETFGWZ1OEq3STXe5S9xbd
 v6pQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHuk4DeHyGkMmHz3yOzWUYjOg9er9qRZkV9hwPHNXrYyTUUWkgffYERsi4sV7WIV2faZyru6rmstZXfNaxDPv4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEfdMEyU9pOHgwFSw7p2g4LQpcpphKflNJ6l4SF7FK3bGZpa1/K
 +/LVs65C/Gy/8Apk/J1RxZDVsGn6gYMWXe8bO4gpFDQMOfRUwPTNQ7NlvNgkgai2Pj4=
X-Gm-Gg: AZFdTZc4AnNKlw1mp4DZAfopZRYU4WpHmVzw/acrOF3lD3gUqN1ZmY3JcpUCua2HAfH
 bEHDFvIOtrcHlx+SPjFv2JDmaX1c0j/nGzUubzlDzQEfWuYoK6KEWmvDW2rWqrr7qzCxf8DNfR5
 eBo+mDvFWM5FkLRUe6IoxaTOTgWTdLxjU/hhOHqfwLT3aUnxDJQTD3uDlZKHw1p2J7Oz9RcEJjM
 uqn3+tdGQZA8iVOVZtKlSOuTln2t7A2+Kwot0nRUnwRF6h4+0bbTvmXarYBq9Tdwm8dB6RDmgTT
 /jGAT7N96n7M5wGuY3DlVArhSnGWYVfGY97gtOobF5xJqB+C5HxvlLet9qjtmiXv9t/m2N0EGEJ
 IRwLkDJJRuowrS9B/JKPsJDrLlcedPZcW52EUGJAHGKxLICVpfAZNQWBF/IjxB6BLE9ey7tZX6z
 bK+d77OuKB9JY4JFCSlqEPnMUHrjrAlmEeiaYos+eLp7+XXFhJG+T40rhNNnfogiMUCSx8C5ftr
 trDhlEHjv+5jl91loyCfX9f3Tn0ffKyS1eluTr7W0X9XxPFKxD90GPPsdTWR4iQ1Tjub+CtB2gK
 fTPwBdL0hZaONXCIQQmhEa8tgRYQB/FzdGMvztT4TajPo/CZbdOxbeQySsRqU7gHon8G4adbe+f
 oPfJstbP4m5M=
X-Received: by 2002:a17:90b:4fd2:b0:3ab:2d17:51c5 with SMTP id
 98e67ed59e1d1-3b96f59b011mr2803936a91.6.1797533025739; 
 Thu, 17 Dec 2026 10:43:45 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:45 -0800 (PST)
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
Subject: [PATCH net v2 5/9] igb: free the frame copy when XSK zero-copy XDP_TX
 fails
Date: Thu, 17 Dec 2026 11:43:22 -0700
Message-ID: <20261217184316.28888-16-gsmecher@t0.technology>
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
index 131df3e09ba1..b6ccb8b9d88d 100644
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

