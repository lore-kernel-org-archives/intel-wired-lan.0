Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0935E606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 10:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Sw+nWCkw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+08WyXq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D755180FD8;
	Mon,  7 Dec 2026 10:36:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ADwjFEHjQyWd; Mon,  7 Dec 2026 10:36:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CEAFA80F78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796639772;
	b=KroR19BOkhPGgzLCauf/wALlZpoV3NwtFoSL99UcMUn/vd1N2KyYOyKYXEtQLD+Zi26Y
	 oXOy9JoVD0NkEU0+Q1P62MMZ+41JTkz4eaRTJKZQojg5FrXiaeVgSt5WCaOMYwTRBDNg6
	 GwPZ8t6cqX38Fiy6EPZDbWoNuVQqy8EBleYGQPKIZBAtYdrpJsgFbNcmlwQ3kdROhOGZR
	 RbTemojFElBdhwFjOhuId2fBzPPll7k6ALCEzdfNJxjcTyxBw2vTH7AwwRFVIiUff51by
	 g7e/JB7bFdF4oQ989oYz9yLmjDYtnzp23LU2xye7ExntyTg0vt1aOWAGMhpNU2b2Efg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796639772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mry//e3sOz6Rph3LHKdRD1MMocTeIKsmRsGYV7dKPd8=;
	b=CSNUdfjMqIByNmhrERbzmA2XXD3awdp+V+GWLMACnI047fOb+muwirBQDd0IVJUsoJK/
	 EMfVMwXEksyt2eE95tHMBZL1s2HpXh8/ttP+j8JIp4xM12mO5hwBtcr/DXxfMJP+ii516
	 u91xTI0AWw6KXF1a8gcQrwwdCArJpeX/I7Yv9JZ60h2Z9810sVxRSnW2mGkkVj7Y76Gwn
	 8TnIaLjngJW452rjpbiFk9Ml0OGcPYDQ7QtPzc8Hfonz0hYh6r8FmMqsFf6VGHP6mxl4a
	 rMp5WGS6DpDWY2sBjQ/cbM6C60MhtiEvzzF5qNqXU46ZftbiHhKTCIwGiU7E1fXsQCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796639772;
	bh=mry//e3sOz6Rph3LHKdRD1MMocTeIKsmRsGYV7dKPd8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Sw+nWCkwLzaIViFWyslDx59Z3mkklBUmH/efIKslYwbaXiv/sy9KzFyXrLsRqIm4l
	 UHm4tMxKCLzD+NeTl8FjRHaSkZejq4FPLQmOd2XxM6vvozVQwgQgp866Q4bArIWgtA
	 f1wGlsxMDG+3Hat2xPF/lBaaDyNHdjQ+N07aToKMHruXlT7hBpoK7f6YqyeHCs5L5j
	 bUjYGpEyT3B6Fwa2ESgiR8hAv7UR79LF1tCabNq9CK5Eool33HXTIMZM41V4w+noXB
	 pAETb4h2V1OGHDo08OxlQ5nWbwYowiCwqpILRgcMpHK6kbaDBEakNEngdIvWKtRpHf
	 2VguhbJIsOYUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CEAFA80F78;
	Mon,  7 Dec 2026 10:36:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 464FB95F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:36:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 369A0606F2
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:36:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IqHW0Unsi7ol for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 10:36:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 16C68606E5
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=C+08WyXq
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 16C68606E5
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:36:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D10BB61F50;
 Mon,  7 Dec 2026 10:36:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8EE1F00A07;
 Mon,  7 Dec 2026 10:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796639767;
 bh=mry//e3sOz6Rph3LHKdRD1MMocTeIKsmRsGYV7dKPd8=;
 h=From:To:Cc:Subject:Date;
 b=C+08WyXqAPPU4RMEf/ICSQFBahJ3PTyCLGuC6b6D/1nEczdWiJXmaxWlj8qmft5a5
 CYVV1b5RbMBUgXmww9iE2wV1VfHHjmfatAmDC1YWxpHcBYX0acT9Ql+uT6hQ/0iYsS
 2TciJgbRLvkdP4AuHeHZyDr6riOBjjC+sNYYukHr59z/JRAs5ZnhpjjTrWyX0UTBz/
 1db9yZGZuUM+zv43UD/Oee1yLh7JnYMVUxhi7qcTgYl/mk+Y/PHrb4rVR7HI+s4Dcg
 siL9D5TTERtffsxwB9b/iuDXDhSHEHkmKgL0SNv+4JweUOPk7LOQcrO11chW1kgOG5
 7WqM1wOE0zrOQ==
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
Subject: [PATCH net v5 0/4] xsk: Keep the shared info of zero-copy buffers in
 kernel memory
Date: Mon,  7 Dec 2026 11:35:50 +0100
Message-ID: <20261207103558.3530745-1-bjorn@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
tailroom. The generic one sized the skb head from the frame size, and
i40e, igb, igc and ixgbe read past the data.

Sashiko found the issues [1], Clément the one of patch 2 earlier [2].
Patch 3 was reproduced on igb in QEMU.

v5 was tested on igb and veth in QEMU with KASAN and kmemleak. The
AF_XDP selftests give the same results as on net/main, and the patch 3
reproducer faults without that patch and passes with it. v2 was also
tested on virtio-net and on mlx5 hardware. None covers multi-buffer
zero copy, XDP_TX on idpf or the generic skb builder, so i40e, ice,
idpf and gve are only build-tested, patch 1 included. Intel folks,
could you run your multi-buffer zero-copy and XDP_TX tests on them?

Also found and not touched here: libeth may send only the first
buffers of a multi-buffer XDP_TX or .ndo_xdp_xmit frame when the XDPSQ
fills up, and drops the rest. The head stays on the ring without its
last descriptor. Patch 1 fixes the count of such a frame for XSk
XDP_TX, but for the other two the head still counts the whole frame.

Changes in v5:
- Same code as v3, with the messages and tags of v4
- Drop v4 patch 1, which made libeth count completed XDP_TX buffers
  up. With an exact count, a partly sent non-XSk XDP_TX frame can
  bring the in-flight count of idpf to 0 too early, and idpf then
  completes XDP_TX buffers as XSk xmit frames. An idpf XDPSQ shared
  with XSk xmit needs a wider idpf and libeth fix (Sashiko)
- Patch 1: keep the old sign, as acked on v3
- Rebase on net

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

v4: https://lore.kernel.org/netdev/20261204142030.626820-1-bjorn@kernel.org/
v3: https://lore.kernel.org/netdev/20261203095647.3448925-1-bjorn@kernel.org/
v2: https://lore.kernel.org/netdev/20261130123737.125432-1-bjorn@kernel.org/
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
 include/net/xsk_buff_pool.h                  |  2 +
 net/core/filter.c                            |  2 +-
 net/core/xdp.c                               | 40 ++++++++++++++------
 net/xdp/xdp_umem.c                           |  3 +-
 net/xdp/xsk_buff_pool.c                      | 20 ++++++----
 14 files changed, 97 insertions(+), 63 deletions(-)


base-commit: 229a3df3965f65d673a40b89433518812091eee5
-- 
2.53.1-Meta

