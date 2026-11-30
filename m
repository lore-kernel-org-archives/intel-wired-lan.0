Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E6F606A320
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 12:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=uf/+Kzls;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ju0fELF8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A169340674;
	Mon, 30 Nov 2026 12:37:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xv0EHp_j59W2; Mon, 30 Nov 2026 12:37:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E5CF40655
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796042268;
	b=TLr4/gh2JiFEwj7/J+K4yFzh4iburNY2qIhm/jMuNnUusn6Bm1RboEu7Dq31cicDOhwJ
	 Na8Yu7nG1F/ErZ7/add2TTMDjfS49gDLqFAqmMkA+0J1Ir1txfeN084+abD8/sFcdsDzl
	 PskbiBzIlPQQoVXZ9QYM/MpCsfrdpIiKhymliH5LBeVaweUuvK6QuJntOVcwHaNq8Uu62
	 5SytUKOtTy1rFWoJtk5QTucaVcvqWGW7KhU7XTTLyvoH8rGyl0bVV376QbozL0vK4WkNZ
	 SOGm6ru03ZyDlEap0kpJ3T/P6x9o6yLz7cBtS5kKVWWg4yjaoKqBwPMM/5V6TFVXptQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796042268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CsyZkGScgsCyjR1qttJlr6HlghTp3a3IoGwpVY/6tM8=;
	b=O89wK6B+q7ToJ0auzro86Vq9hWCvpUb9YvSGPf4MBKyyU+eC6g8FJEO3yEO8Zk0Fv2uL
	 1/9EAFHz2hPkT9U5BD+Hp0LA8L0MVUWDGtYduniSOnrkvII2Gj94eoe9KaH2RqaDqr42C
	 7oyMQ/SE4aoYE/PopTebVoApPJXCLVlMyjkoNqBRDDiXf5XVZdcZOLS1WkJE+qraFS8oy
	 hX6/LDM6ZgQWWN6JDpPpY+86grbA2DOD1StQjAlzlKtiAPQK6FDkAiXVQVu7x8SE9W/Y7
	 5OkV4baXhvo1L10BwCDdOruB31BGTZZsS/UuX40rju08CBYNd3hCfVTe2pjmpwCqWCg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796042268;
	bh=CsyZkGScgsCyjR1qttJlr6HlghTp3a3IoGwpVY/6tM8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uf/+KzlssqmfI5skwAkAFFjSpbVKTIj/v/ByKiFFIqqamRsilrDnHL9b2MztmXjor
	 l8Rap3cyAyhQvloqTb4ZAtaSaiNODUoV9XML3JzJ1mlE5T/s9pc2lLsIQ6St/N3bt2
	 sQUIfdE74NOkBpBEFZrPdJtT/5jiQ99WZkpS2qy38G9EhCPvmj1EBm9N2lzrLsspQP
	 Kjt3jmpxS/yZxBxdJnVvElZEdWWdl18LnsJ05ywhjvMDPs0kwY2pqKqYCjU1DZH8MW
	 ERzPfT0Ii9AXBe97t+mBXs6YHI7lLSRqxsLelJ+zL6r87sYv6qKzPwxxJ8j46JZ6cA
	 Sa7zG26W3z2Rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E5CF40655;
	Mon, 30 Nov 2026 12:37:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C8D2B49D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:37:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BAAAE80D8C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:37:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y3ovZh39W25G for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 12:37:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C518E80D88
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ju0fELF8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C518E80D88
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:37:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 17DA442A87;
 Mon, 30 Nov 2026 12:37:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53FE11F00897;
 Mon, 30 Nov 2026 12:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796042266;
 bh=CsyZkGScgsCyjR1qttJlr6HlghTp3a3IoGwpVY/6tM8=;
 h=From:To:Cc:Subject:Date;
 b=Ju0fELF8qI+9s6zHpN9lZDTOWcb8nKg7Ht3iP/UdmnOnTOQdi5wVlx19oqwC1761u
 HabDg13fGg1AA79Wr0iIR/Hr3KTmALR5Qd3GaHsCWpWMdIrXYNt8XuXLSNcLTrb6XB
 rjmdLBOOxGb40GyggOdxtOmb+Ga8FoXSUknuvnbYI0S181uq/vs40lxtx0OK7edJle
 iTMzNn5AU9BswbjB/znz1jmsUvdar6BddsUkd+fhHNNZa0r4Bdh2nLUSR7ES41l15Z
 dj05LqAIkEjQ4h/1rZ6pMv8TLP91RHCOjcN7SOV80ixzf54zaafSBh2QJNqDbKrZsu
 9k0vbVytErr3g==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org,
 =?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>
Subject: [PATCH net v2 0/4] xsk: Keep the shared info of zero-copy buffers in
 kernel memory
Date: Mon, 30 Nov 2026 13:37:31 +0100
Message-ID: <20261130123737.125432-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A packet that AF_XDP receives in zero-copy mode over several buffers
keeps its shared info, the fragment list and its count, in the UMEM,
which userspace can write while the kernel uses it. A rewritten list
or count makes the kernel read and write out of bounds.

Patch 4 moves the shared info into the buffer pool and lets the device
write up to the end of each chunk. Patch 1 makes libeth count XSk
XDP_TX buffers one by one, as it read the shared info at a later bulk
flush. Patches 2 and 3 fix skb builders that relied on the old
tailroom: the generic one sized the skb head from the frame size, and
i40e, igb, igc and ixgbe read past the data.

Sashiko found the shared info issue in its review of the AF_XDP device
buffer layout series [1], and the issues fixed by patches 2 and 3 in
its review of v1. Clément reported the issue of patch 2 earlier [2].
Patch 3 was reproduced on igb in QEMU; the others were not triggered
at runtime.

I tested this on mlx5 hardware, and on igb, virtio-net and veth in
QEMU. None of them receives multi-buffer packets in zero copy or uses
the generic skb builder, so i40e, ice, idpf and gve are only
build-tested. Intel folks, could you run your multi-buffer zero-copy
tests on them?

Also for Intel, found while auditing the drivers and not touched here:
ice no longer sizes its zero-copy RX buffers from the XSK pool. Commit
3a4f419f7509 ("ice: drop page splitting and recycling") programmed a
fixed 3072 bytes, and 93f53db9f9dc ("ice: switch to Page Pool")
changed ice_setup_rx_ctx() to use ring->rx_buf_len, which only the
page pool path sets. An XSK ring gets the length of its last page pool
setup, 3456 bytes on 4K pages, or 0 if it never had one. With 2K
chunks the device can write past the chunk into the next one. I found
this by reading the code and did not test it.

Changes in v2:
- Patch 1: fix the kernel-doc of struct libeth_sqe (Sashiko)
- New patch 2: size zero-copy skbs from the data, and copy the exact
  length (Sashiko, Clément)
- New patch 3: copy the exact length in i40e, igb, igc and ixgbe
  (Sashiko)
- Patch 4: set the flag on every buffer when the pool is created, and
  again in xp_alloc() and xsk_buff_set_size(), as virtio_net clears
  the flags of some buffers (Sashiko)
- Patch 4: publish the shared info before the buffers point to the
  queue (Sashiko)
- Patch 4: update the comment in bpf_xdp_adjust_tail() (Sashiko)
- Drop the selftest patch, it goes to net-next once net is merged
  (Maciej)
- The libeth XDP_TX completion count that Sashiko found going the
  wrong way is older and unrelated to the shared info; Separate fix

v1: https://lore.kernel.org/netdev/20261127142131.3527737-1-bjorn@kernel.org/

[1] https://lore.kernel.org/netdev/179561567996.3135.9952128421877275714@kernel.org/
[2] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/

Björn Töpel (4):
  libeth: xsk: Count each XDP_TX buffer on its own
  xdp: Size zero-copy skbs from the data, not the frame size
  intel: Copy the exact length of XSk packets to skbs
  xsk: Keep the shared info of zero-copy buffers in kernel memory

 drivers/net/ethernet/intel/i40e/i40e_xsk.c   |  3 +-
 drivers/net/ethernet/intel/igb/igb_xsk.c     |  3 +-
 drivers/net/ethernet/intel/igc/igc_main.c    |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  3 +-
 include/net/libeth/tx.h                      |  8 ++--
 include/net/libeth/xdp.h                     |  9 ++++-
 include/net/libeth/xsk.h                     |  6 ++-
 include/net/xdp.h                            | 32 +++++++++++++---
 include/net/xdp_sock_drv.h                   | 26 +++----------
 include/net/xsk_buff_pool.h                  |  1 +
 net/core/filter.c                            |  2 +-
 net/core/xdp.c                               | 40 ++++++++++++++------
 net/xdp/xdp_umem.c                           |  3 +-
 net/xdp/xsk_buff_pool.c                      | 20 ++++++----
 14 files changed, 96 insertions(+), 63 deletions(-)


base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
-- 
2.56.1

