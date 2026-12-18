Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9E2606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 19:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4iJvun6V;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AYpcQY42
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 958706064C;
	Fri, 18 Dec 2026 19:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x1cU1ql2DvP8; Fri, 18 Dec 2026 19:03:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B5F4560652
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797620590;
	b=L8pvPfRqoS8pYWee51sWTYHIavSHXD41DuIDfructst2AS9oa+YibGjT1Kx4hLMYXCdl
	 /T6bnI0L5xDY514Gcfud6Jsr8kXeV/Milv8FKOLxe5TeDe6YXPjenlAEJ76dk4Io9HsBq
	 9tO+0PI4rfgsLKdcAVY1npuOzhtg9zga8g2cpLau3Jb2kFF2rzOnVZEVDKLyL8DvJKoIj
	 6pWKhcr/EAXe+Zl0kcFeUcKH7SnQmTZ3RzjwW/ZeLfEj0SIyFdZs8UevOIIPAQLUVxCDF
	 yzqTmx98Is1LJQEUJLzPrGz8EM37GycnjW8/DbFZwEEFfeEOMh2rBCAKekmqHZIx7nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797620590;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
	b=Wzp+UkI/VUOdl36QZcLFgakqPGzTZr+I+tqFKcaI8APcrf1eGvIGfA5E5Bgz+laJ5ywg
	 BUpFx2vGXqFiYiGYYhiNOSS82ft9Wvoew5FKsNoKdaHnlFXrKM3KnGmqN5VyAFzWKAPky
	 PMPsjTBLgmSJD7+7YBuTgwc9Lp9FSVJ3PpfIULP5fxg2GM8yRksWUaIwWoIxjSTw2L6KI
	 c/ZnzCh5vdw1Tq6uyGfMLRVFmvUzO8xqCFBIS6tN/vmSCu+nW0GhzUXRS8MvEaZ/rhRLh
	 O/uS1dHtYudTtrSaSo4yAgZ7soUCOwrwkMpQWnytXBms2p+VRa/Ry8pSOJULbFk4sEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=AYpcQY42;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797620590;
	bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=4iJvun6VqUrkTuSdg0lUNNYZXfzaZDTtxY9c8C9GD2cP4p/gfSGjvpVsmJ4Kwy86T
	 g1e5DWaQMrsHGZoOXdAhIGxeN5RALtL9lSk/W5mG7rrUbBBpeFlZvvtSwRsplIf2QV
	 gkYfj7XnoICTA49phZ1pneGUTQ2HmH2H1gtUP/yzkVt37pnEIEYgk4mAjLtxlmCNn/
	 R6SwEQ8PT4HZaPWe8vDr2sky2yg1oifiV4ya+pNlN1O0v58RRPG/BjI5n21SyQeDGA
	 4R03iKnj45bZYHmdKFxZAjYmmBSuAReB2+Vy8bLbTnRzgilSAmzgun5exG9Ckbhfxl
	 wrNconK988b1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5F4560652;
	Fri, 18 Dec 2026 19:03:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 99CD4F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:03:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6C30C60652
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:03:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5rfDSkrf9yPZ for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 19:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 78A016064C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=AYpcQY42
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com
 [IPv6:2607:f8b0:4864:20::62d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 78A016064C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:03:07 +0000 (UTC)
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so12434585ad.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 11:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797620586; x=1798225386; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
 b=AYpcQY42bPinhL0vlHO5E7JqLNkCM53sb4ev+PclfWkWtAcasZdoytOpBQyJqvJwxx
 AGJ7G6tSeJeq+X2bb3HOvO+auoLU+kTaGYM3DT8CdDkPR1IQOghClVnIk8fpiDN4XEpI
 1fpmfiNTbkoS6f7lrdBzInCw7pqTM2rx7ZQAbNtd8p6p+uUi6t7zMZNC9DaEdyPkp4Wy
 mAdh1ZRNGjdb+Rs2tcfn1u9TV1wax2Js7I4v+crRdkUWHVMWLzm5bC8ChutdWZ9SXmvA
 Uy2iSHPaNr+J6cJAeHYRVaSdWYVB3oy5Gpw7BuqOMZY+Jrxzk/K/DG7exJ/xRwdhRxDY
 c0YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797620586; x=1798225386;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
 b=SN266HNlz4IyhFPZGTWYzEN0lzURP8vU2JLuhE+3xPrBaDiGIYp43Y+nF3FzXITsyI
 Hi4lQMNKQkCDiZSp7V/tMKmi6JiPNqnCKl1CGIHwTr7BVWWkLs0LLpEKRaUX4lt1s8VO
 oysDOQPMM8PbBZNsOVrDJ3EQMi5B9fQvEBt/vVDVUJjYmeyxQVO2pnrRc5MgfAo5sKF5
 iLW8rYvzbs7ytSxIVndzbOEMiqWg3JrQ/+lfg8e7eKB5HpU2hzhphmcXRO5GzJqI1uyt
 kB4TnVSZ0tWbJ53r00sa4GnwiC478I2eseFiAjxWkyYEcKLNHN2z5P3jYER5JJtyqrz5
 x9gw==
X-Gm-Message-State: AB4q+uGu+5PwwbXU/Oothm9wxev8+cMAOkJ5brdyF9VyuzqW2sekGlUk
 d8e8cUHRsAOThW9QB3yVYjWUgGyrkXHQ4vRJbxTRrKsoO8fzW5qIb4l1W/oslb7u3E0Ztfof4cr
 QiJWql0vyBg==
X-Gm-Gg: AZFdTZdByIUZmvrqWOtMF54CEKMJzARoAG0Pon/9bReyG6Ls8eC+mdTCybhW5IIgXVS
 upxW8xAn6YAX7t3b3Nn91ocZE1Q0cPAG+kSqd8nDTY8N1UJAu0TRuDyzUXSVeGEA7ivVDzRaK2U
 73AHsouR5+NM7/B1SpCKcDtyVdSMywZnA+JqTtIm3EBwLqGCh9aaVQwm0AH/xoeYFChlLRKl21L
 AC4V6gTFbZqsZ1NwZDTQTOEUy+EEZOxHl21kbgJqNrTIKQf6vRXbb0a/RGLWKithH/OYWsmWQdG
 wZfNHMjHv5uegJhCB6EuUKu6qcjG3ySeCJOLRsFTZwCyU1zvWrCeYPSY2RnpI3NcQ44hqCZ0G9C
 OieGGkKZbLHme02g8URcLZ81AND9OjlN+M+ir12tPZ33EpYntyMiJkLiTwopdqyJ5VIxLGoUzzS
 k530B5HfA79zuY/dw5JsdrFhyluXZpIiWg3n39FCDUxXUexVQ/pZrzN6xsSq6x1iqLC3GibRRJB
 LL8oUXl7iTDQGZp9aupt0rtL2HTFroeZ/NzZZfM7lNY/a0plweKGqOxBS7nhGJnUzEzK/BR0o8t
 YEhsF9KT615SiuD3RF0WPCFt/43tFIvJEtl7H/eCK7ds8wgDpU6YsYF8wMxPNxAxl2sa7ZC6qf0
 8D7/XUEj4ru/2PA==
X-Received: by 2002:a17:902:e5d0:b0:2ed:eb27:6c5f with SMTP id
 d9443c01a7336-2f548ed47a7mr68599055ad.45.1797620586416; 
 Fri, 18 Dec 2026 11:03:06 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a58521sm100723675ad.36.2026.12.18.11.03.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:03:06 -0800 (PST)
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
Subject: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
Date: Fri, 18 Dec 2026 12:02:51 -0700
Message-ID: <20261218190250.53230-2-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
and the NIC uses the value left by the page pool: 3712 bytes instead of
3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
for the shared info, where xsk_buff_add_frag() can overwrite packet data.

With smaller chunks or with UMEM headroom, the NIC can also write past the
end of the chunk.

With 64K pages, chunks can be larger than what the NIC supports. Limit the
length, as for the page pool.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

v2:
- Limit the length to what the NIC supports, for 64K pages.
- Don't cite 4c75f44bd87d, which isn't in net.
- Kept Aleksandr's Reviewed-by; the only code change is the limit.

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

base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

