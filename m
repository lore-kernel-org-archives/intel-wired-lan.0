Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487E2606A336
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 06:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YWrDHAGm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFLPnjD9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 252B1403F8;
	Wed,  9 Dec 2026 06:59:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bL6_QngHVJTg; Wed,  9 Dec 2026 06:59:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D5AC403F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796799559;
	b=HsLOZAwuAGkqLIWsUiv2SqvpdSb/7FXjSRQrkX5Oy7ClTxdGCnJUqzX/bfUTo29CJQS5
	 glBVt6g9ttr50KdtUlmH843RKdzLpibh37DB9ueN3qB1435xQs7ZQCA0Pk2DqSb0JTjbb
	 /ZS62nhzikFSb7mcsK+UmOFVnwqQh5ht0tYl0hqg2TaTiYFtYrgDakYGEBc2UTMJyz8//
	 HZ1OpqiuTkJ369Gq8GK/tKqM1kGer/UPb77pDojIAU6ErgYwYDGTRDPeb6PaO/huA29jb
	 2eksuND3axSjsgDoofRM/YFmTtIH3NuplovhisnAs0/vhGN41MYyo9TDIvbUwDxxGtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796799559;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EMFWFKkDYipZZwaieNK7+Gaxfn87ecaECsOMQV/aQrE=;
	b=jliZh9sCEIVJ1xHSPB3ZOVmxd+O9v09XH2zTPoxvyfCSLQwhTYCN7SdfQHpTmk5Ppeit
	 wq2GOs8IMtHOj7ka4eXAV5YLAmLn7Cy5DjsX0A4GjZPh0abDLtT5IVRiSJaHlVf5YZJHj
	 N1UUeyyRvfAiV8ZEvB7tUzs/PKmD5RojOnQUCYyaJ08if5PX4flmAzxoxZs0VGywhi9Yh
	 VOV3OZmgiTdwr9Mk05H1t25/CkweF1AfbjvaDic227iLDQiRYxcx/WpAnUgULBLl2C3J2
	 OZs5hcFeyWdh+iHkol4PAYT6JfZ1tY1japcIAy1F+eXNaroYLoiqv6zSWpzWDqIbdeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796799559;
	bh=EMFWFKkDYipZZwaieNK7+Gaxfn87ecaECsOMQV/aQrE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YWrDHAGmSAOwSl19XSNkiLCR2ftnbWrpBLI5QZ2kwTVbLVKYOMSA8Y7fDpSIvpFl9
	 g1qv3nB+z9Ph3TGCBvbSJqa23+oKakHxJw2s6rkchasTkWPTOw76gLuF0t5jlFzWAA
	 wvsfu91vLUKNR9sxV8Mc1/uW6ckQlxk9O82QvqSlWJM8KRFt5Vlk3oNpdeIblqTDSK
	 C5Gggkon8WOuNc7s7svtYl4a2rJUyk6/0cr3uTgQjRt/kci7aPOWfx2o5EpIhZRm+J
	 W5B5V2FiMeZqwvmeLVmvR4T8F/G6v32VJF9CPtwFfOxVDhI3asSgZBQ7l5+7Jn5oRz
	 DKac8ZoANuxBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D5AC403F9;
	Wed,  9 Dec 2026 06:59:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F31C795F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E438C40079
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3PL7_Z1ZzAKu for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 06:59:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B784C40076
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=aFLPnjD9
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B784C40076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 771736021C;
 Wed,  9 Dec 2026 06:59:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6DA1F0092B;
 Wed,  9 Dec 2026 06:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796799554;
 bh=EMFWFKkDYipZZwaieNK7+Gaxfn87ecaECsOMQV/aQrE=;
 h=From:To:Cc:Subject:Date;
 b=aFLPnjD9n0TvMA/idbLoFMvBoLEkj1Sc3EEeumxzEWU0nxJW/hlPfrb63l4qsgB32
 M6esmgFrlkPmapPNkcfZrtet+a2nT1pTBNHxBEj/JZddx4TR8QlfgS2/7iYatdbwiY
 vNHWHGEWXlDQf5B/FW9pQZScbonLXhN8REzAVeounWivwHopGOysrt9N9zRuOneTDb
 Ni7YRYEll4JeeV08asy5piim24BW2IquV13HZX/6gaHHT9oeTZvSEIGGio3PQKS5sL
 KAbDOcZbswqTT2Jo8C5k3y1sQuW0NHB/A+3SSnmOsNptolnol6F8tShOUakdAbGgp2
 jPHs2ZNiUdgnA==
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
 Michal Kubiak <michal.kubiak@intel.com>,
 Dragos Tatulea <dtatulea@nvidia.com>
Subject: [PATCH net v6 0/4] xsk: Keep the shared info of zero-copy buffers in
 kernel memory
Date: Wed,  9 Dec 2026 07:58:58 +0100
Message-ID: <20261209065904.1420738-1-bjorn@kernel.org>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A packet that AF_XDP receives in zero-copy mode over several buffers
keeps its shared info, the fragment list and its count, in the UMEM,
which userspace can write while the kernel uses it. A rewritten list
or count makes the kernel read and write out of bounds.

Patch 4 moves the shared info into the buffer pool. Patch 1 makes
libeth count XSk XDP_TX buffers one by one, as it read the shared info
at a later bulk flush. Patches 2 and 3 fix skb builders that relied on
a tailroom that single-buffer pools do not reserve. The generic one
sized the skb head from the frame size, and i40e, igb, igc and ixgbe
read past the data.

Sashiko found the issues [1], Clément the one of patch 2 earlier [2].
Patch 3 was reproduced on igb in QEMU.

v6 was tested on igb and veth in QEMU with KASAN and kmemleak. The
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

Changes in v6:
- Patch 4: keep the tailroom of multi-buffer pools and the UMEM
  headroom limit, and say that a backport needs only patch 1. Handing
  the whole chunk to the device moves to net-next (Dragos)
- Patches 2 and 3: drop the sentence about the last patch
- Patch 3: give a reproducer without tail growth, as v6 no longer
  lets the tail grow to the end of a chunk
- Add Dragos's acks, rebase on net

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

v5: https://lore.kernel.org/netdev/20261207103558.3530745-1-bjorn@kernel.org/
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
 include/net/xdp.h                            | 13 +++++++
 include/net/xdp_sock_drv.h                   |  7 +++-
 include/net/xsk_buff_pool.h                  |  2 +
 net/core/xdp.c                               | 40 ++++++++++++++------
 net/xdp/xsk_buff_pool.c                      | 13 ++++++-
 12 files changed, 80 insertions(+), 30 deletions(-)


base-commit: 8a1263432522e04e3e56b2af6925cae8ab271566
-- 
2.56.1

