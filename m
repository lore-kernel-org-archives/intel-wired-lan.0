Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE57606A322
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FlkUoea9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyWMg9uX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9334607D8;
	Fri,  4 Dec 2026 14:20:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aXYARJBhgGZn; Fri,  4 Dec 2026 14:20:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C2C3C61B32
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394049;
	b=gtqJBUZqKSA4qn3fIl0xpY5QSfs8j3Jq+bOQm8rRqcCR4FjZnZAmb2LV8VsSoT8snyue
	 O5g9vuvOcDc/74B3kNYYmFvjHz9q2YclHS67X1E0H9gYBBQS0Qa03v1yfIT0wlMyiy0sP
	 xZYGylGlqNzItZ7Cpp5HjEDvoIQ3R4VS/loXQGB3BCmoHwbuOFA4LK78mbVb3iglcdxte
	 /ASjf7kxt8g6p6IyGNcnEjDzhEck4PSFIQ3Tz1Z39adh7sgb1gLW5P7L+2EzApt1QvKOv
	 qPs6xUcN4jH+wy13tDpj2G4ur/7XDJvaUdQm7IfVTAvrk17+sZbhfF4Duqg9Ax1tjwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TkWbHiQGmULa41vijPyVnPZkiPR1odfzT0jFKEEkTz4=;
	b=ZEUUmmaNPPdQQcF2rDA46CTnGO3XS5U0fIyqEZ8eSF63B+YGEOTQrIqEUDnV4hQiTw2Q
	 wgK5gmoTqHm4nubi9SEMEgAuGpeCfvEVn6VEnRVqHqhOVgyJ7tDVab9kzL3mx39di3ZMl
	 JA3vcqFktifneGCi5hDmcqOVaQYQlz3W5iw2tYfsG/l7l/qfodwFwePiG7v9WiFc8c4jZ
	 rLtYXQdTb8W4+2BLfagsZ0GCreEdLFJ83UEUqzQZcUBcM1WV+yzvHuqRlkXHdSuS5KGgQ
	 eN0VE6coa9NRRnca3x6PU62i/5oelTKq7edRm/2UI/SusIhG5v7iCZFYIELIGf1rfHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyWMg9uX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796394049;
	bh=TkWbHiQGmULa41vijPyVnPZkiPR1odfzT0jFKEEkTz4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FlkUoea9uNhVsQjqyYjr+T12XFWrxypjWwgT/vBLuVSUtGmppUiKhUwIpqM9Et6ra
	 RcdneDBTS33gpjLnRezceO4SdovAC0Znvnrjm8Z/tPjLZmGpkUPnU5LkbXs1SI4Mzc
	 mzZoQ71j99pedBxstXRmfwbfMeyhpDr+2wWm27whuTZhWhUFn/F7gTvlZb+vmSSFNV
	 CWci9ph4f58wnCvoxJbVdL1rARPS0PzLLYIK8L/+bzhB1zKK0iX8/blH87aaYcgEbd
	 LkIe+9PMWrEJBw0Aber9jL9U1NIiuaFin6lyK7L9ZiCx+JO0tovRh62l4ciabobrFK
	 t2pjLG0asJuiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C2C3C61B32;
	Fri,  4 Dec 2026 14:20:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6AA6D9BA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:20:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5CA0461B32
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cwR3xCdytUDP for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:20:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4CCC9607D8
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=AyWMg9uX
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4CCC9607D8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:20:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E365A62143;
 Fri,  4 Dec 2026 14:20:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305241F000C2;
 Fri,  4 Dec 2026 14:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796394044;
 bh=TkWbHiQGmULa41vijPyVnPZkiPR1odfzT0jFKEEkTz4=;
 h=From:To:Cc:Subject:Date;
 b=AyWMg9uXAMyZFa7t27rFsrTtjALUvSOx2CXhamAJi6uIHRuDzLG5psgBCQ9qDAQKZ
 7W8dN0KSlyr3EDF05RJ+HSUJw/m2e0ouOjj/NNoeN89S3ZEB9y9sq+CzvH8Bk912IF
 JwWQyCr1YM+CBLDynvs7unqfM0zI/y0qQhDQD6Bk9SEfzKsvox9CXhz3aj1LCOanto
 t534aaeS2I6x6bIeba9TYW5TaO4Rh4UJYyK6IEq48oGIi7Edi3xuHk7XG3U2T0x9QY
 cD+6V9Ff8tKCdY+J984FvIn7Es/J4qVCTxaKc3aoIWw55lZGRKV/mNnZkC8ecSb9F0
 /JIGmkO9hMeyA==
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
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org,
 =?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Michal Kubiak <michal.kubiak@intel.com>
Subject: [PATCH net v4 0/5] xsk: Keep the shared info of zero-copy buffers in
 kernel memory
Date: Fri,  4 Dec 2026 15:20:20 +0100
Message-ID: <20261204142030.626820-1-bjorn@kernel.org>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A packet that AF_XDP receives in zero-copy mode over several buffers
keeps its shared info, the fragment list and its count, in the UMEM,
which userspace can write while the kernel uses it. A rewritten list
or count makes the kernel read and write out of bounds.

Patch 5 moves the shared info into the buffer pool and lets the device
write up to the end of each chunk. Patch 2 makes libeth count XSk
XDP_TX buffers one by one, as it read the shared info at a later bulk
flush. Patch 1 makes libeth count completed XDP_TX buffers up, as idpf
subtracts them. Without it the count of patch 2 still goes the wrong
way. Patches 3 and 4 fix skb builders that relied on the old tailroom.
The generic one sized the skb head from the frame size, and i40e, igb,
igc and ixgbe read past the data.

Sashiko found the issues [1], Clément the one of patch 3 earlier [2].
Patch 4 was reproduced on igb in QEMU.

v4 was tested on igb and veth in QEMU, v2 also on virtio-net and on
mlx5 hardware. None covers multi-buffer zero copy, XDP_TX on idpf or
the generic skb builder, so i40e, ice, idpf and gve are only
build-tested, patch 1 included. Intel folks, could you run your
multi-buffer zero-copy and XDP_TX tests on them?

Changes in v4:
- New patch 1: count completed XDP_TX buffers up in libeth. v2 left
  it for a separate fix, but patch 2 depends on it (Sashiko)
- Patch 2: count up after patch 1, and describe a frame cut short by
  a full XDPSQ (Sashiko)
- Patch 3: give the worst case, the whole shared info (Sashiko)
- Patch 5: state what a forged shared info allows, and the privilege
  it needs (Sashiko)
- Add Maciej's reviews, rebase on net

Changes in v3:
- Patch 2: describe the 2K chunk case and its impact (Sashiko)
- Patch 4: give the shared info of the pool its own cache lines after
  the data path members (Maciej)
- Patch 4: say that backports need patches 1 to 3 (Sashiko)
- Add Olek's acks, rebase on net

Changes in v2:
- New patches 2 and 3 (Sashiko, Clément)
- Patches 1 and 4: kernel-doc, buffer flag and ordering fixes
  (Sashiko)
- Drop the selftest patch, it goes to net-next (Maciej)

v3: https://lore.kernel.org/netdev/20261203095647.3448925-1-bjorn@kernel.org/
v2: https://lore.kernel.org/netdev/20261130123737.125432-1-bjorn@kernel.org/
v1: https://lore.kernel.org/netdev/20261127142131.3527737-1-bjorn@kernel.org/

[1] https://lore.kernel.org/netdev/179561567996.3135.9952128421877275714@kernel.org/
[2] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/

Björn Töpel (5):
  libeth: xdp: Count completed XDP_TX buffers up
  libeth: xsk: Count each XDP_TX buffer on its own
  xdp: Size zero-copy skbs from the data, not the frame size
  intel: Copy the exact length of XSk packets to skbs
  xsk: Keep the shared info of zero-copy buffers in kernel memory

 drivers/net/ethernet/intel/i40e/i40e_xsk.c   |  3 +-
 drivers/net/ethernet/intel/igb/igb_xsk.c     |  3 +-
 drivers/net/ethernet/intel/igc/igc_main.c    |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  3 +-
 include/net/libeth/tx.h                      | 10 +++--
 include/net/libeth/xdp.h                     | 11 +++++-
 include/net/libeth/xsk.h                     |  6 ++-
 include/net/xdp.h                            | 32 +++++++++++++---
 include/net/xdp_sock_drv.h                   | 26 +++----------
 include/net/xsk_buff_pool.h                  |  2 +
 net/core/filter.c                            |  2 +-
 net/core/xdp.c                               | 40 ++++++++++++++------
 net/xdp/xdp_umem.c                           |  3 +-
 net/xdp/xsk_buff_pool.c                      | 20 ++++++----
 14 files changed, 99 insertions(+), 65 deletions(-)


base-commit: 19727ac1afdaa3dac66e0f75daca7c3d156e1ca9
-- 
2.53.1

