Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8093606A680
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cI/i1Sbl;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=UCFymYUL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACD7D6100F;
	Fri, 18 Dec 2026 20:30:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jSgUe6CUBHWp; Fri, 18 Dec 2026 20:30:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ADC5E61003
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625803;
	b=faeuIbKSBclYwhy8TC6j7ZbDdOTbMnwx6hQ2KG7B2Nrfoup6daVIlmamC9M4QWYpI9DM
	 liGuovqVyg1YDhXHusl5HpMr2u4Oh58SwhtbSsYKqmZtplWhNPz+DbWqozpGeLH/5A9Wq
	 b8gcnt+Pxzlv5jYpnHjcefQ1euOQdGnNwSrFHGBMZRnK4I7gZWkpi3SI5wgrLoSy18Mn4
	 ZkEBH32KbIAHRa8o1PYYw/CcgWpHLDwPjU1BRYdQI0srYHvt2WVNvWx0hWqN5wt8OlqzY
	 UCXpugdjJr6A35QFIVRSrjLel4aVAaB9xGffo4oC1gaeKFa0fwTCI17X1Y64jTQVUAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
	b=lRfcvpHBVMS4Qzx3ZpeBWW1iSDtughCYfr3XhzJggjBA5Yu1leCahTH3ffw0lvB0jGAW
	 6RaZDmPQbHqdMYuZXdbDCY0Rkv5n99DPthGd7wYUbVL/zzPT+w53geuIEwi7tumHO8G76
	 tD7fdg0ObtUZ25GYGgSkhDZGinmy1JuwM8cgpxp7u/Ic73tIiffxq0M+TGhj65+fAIYLa
	 oqmTj877a2rIBmT9nCarlFMA7By4JbxdbWe0EUsb3g7JCY/XYcpGQShth2PHs7bIGmFoV
	 5H9rBXAv/xB2r/Klb1hoLVG2imD8gNZA+mSEAaha4iiYbuAHzer1jnnjF5jhaeBVNMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625803;
	bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cI/i1SbltGNN760ouRT3M0vRWvZWTmJHoI7XCOGQn3Y6AMB9v+UDRHxB8GF3eBD15
	 gym7OYYI6PFH9j6/1OpW+O2xhtgY66BlHYMnPhPnO6Q86v8589oJtkXMKHcJgpb1gd
	 bMOGcecjLVuNwOtl4o1CZsblqnFT3MLPmIgS3FjDnODIWQwmchndF8qxBsKIiWRggN
	 UDYEdPviJVtLA/l8q5MHad1zw9N4HPTCHxwja7ZCS3QKVc9AhvA1ytodnVGuE+ye8X
	 8U8VGX9bIysfL4YOUjah5RCKUz6oXHOxh/CBjWdgvL6kixJBu8MueOwWrD9aTjHoJ7
	 b0B1sUwNgla7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADC5E61003;
	Fri, 18 Dec 2026 20:30:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 63B2EA58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5504C40712
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B41Eyf-TWEFm for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4A0A840070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=UCFymYUL
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com
 [IPv6:2607:f8b0:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4A0A840070
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:00 +0000 (UTC)
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f0213202fdso12389595ad.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625800; x=1798230600; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
 b=UCFymYULIDMBPHtU32xiWhyf8RAqWA/w4jOwIQpAGWk6pNPTFOaj2mVCWiMIPdUkk6
 u/LpJUJGoRbHLhHUD+5O0dlOdOSwkjyAjgPivCWgGoW1auoOX2ec3Akcb+iPsL6z9Tq9
 ZyEbTXN2CVTngiMfOwcCkj2IJXLihTFK2cAnl7fcTWgqKt/ncB56zLpb7jidrdUlBrCw
 Wshf+S51w97rkQCjm7hfM2rZjyqxtPqGBhRbTGONXjQh69sl/YZ7pmVQ5OHdVx07J4yD
 QywPQkgSDD+kjfc9873Q79UvK9l5q31ExiFWUT7ZNY2vJAZ+zIYV32mz9MVYwYX1mrE5
 M2Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625800; x=1798230600;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
 b=HXpLs4f/lP2r4sTgcGEmGhYkiGRJOwil7kciLhO56yNZYkR2s+3gceDBzVyzhDkrzr
 w5rG6mxOTXUwPnA0gpIWZxXLyKDK1bz2rQVLOTAMmYbfkiLnlXd5ZOxsjZBdPaLZWhoc
 ZE90E9GqIvoIubm/QDSv22CEZUQ0BKZO2lHzURbo4Vq4aRfU2Zm9CD4YLMYofaKcgjcM
 uLGXwH1sf+nwtjyPqnBb39zdgYm2T0YhKUqVNJ06jf1+q2RMX6ROmG6POTB6jmSPb3WU
 ot0OvqtR5J77gwerE0uLVfefls9KliR5zzrR4Af9QvQIv6j3Z0nlOM9FAvfnk+UDTHsh
 W1Uw==
X-Forwarded-Encrypted: i=1;
 AL+hErGN9PcCdQKSSxGk4CqyZPojw8yzEvgrPdvIy6L6u5iI37LDa3Ps/EaHq8c+T6/UJBiPdimHCOp7gknWsiv66hc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uF73LXGWQ+ePLVfYAKGSbbbCBpchN45aGHYD6DNETC27aTm5bcw
 Uu+Tq4/pmvBn2TGXQS5WnzqFbNRACH2n3C1A7Iyf+TinSWaFA9Ioul2RjF8f8NZsdpc=
X-Gm-Gg: AZFdTZd82SwVyCgVk+ng13Pw8yGgW/u7+oClUsrBFcxWTyUgtxNl7QOzYJv6+kMPvlz
 L1xZ5XHkvBF1Bh8gJxvUlmGa0HV/iVHsztF0URkn3H4aE0Ruedf5F4xNHB4eV1VoWh23lpbBnrG
 H5Pfyyg/fKHPV4nDcV9uZPmkpiAMBSfCSeC+t7C+zwAQO7+R3i6yM4F6zQY3h78aQhgVN0YV4E/
 vKT/gquBB5iGcXnHzXzULYtsHa89Clwh/aXQ9pkyrJQzv2X8krQYCe0vlWVPFn8Pf0+7SiNsdNG
 dWkP6JAPm2RP4GuzA2QsoQWUKl61SmNnHQQ+w77DLk1ZT464dzhmCI0zu7LhHZGpYPwyFAUXHXB
 kf0ZKlUuoXNtZPR+lUcUapWxhG2/B+0k/zcPfzXqjIS4wxreZzDUBUFie+HT2gj+GviKCAaz320
 s1ePBu9nkhjLoGnJIXazNM9EQgfxPN4kZs/+1nJ/tjaEkpnflmbNx/t2eY7xwKEm/1zjZl8yz2N
 SWt44ScL/SLyXGO6aCgE+suz1hUdvYX2fcsT8QcRADhAzncnsHfjLeDUpjz2bXJmOlyTZy1e/qi
 xD8/k/lLUv42a7Oe86+93DAStwP0Wh0wg7F9Nq6t7SPOQair7Q/K/dDDIqNTga6+Mn0pM1/TBgw
 2bQqQNjc1gFncRg==
X-Received: by 2002:a17:903:41c8:b0:2e4:adb3:c776 with SMTP id
 d9443c01a7336-2f548a2ed5fmr66789155ad.24.1797625800334; 
 Fri, 18 Dec 2026 12:30:00 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.29.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:29:59 -0800 (PST)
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
 Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Fri, 18 Dec 2026 13:29:54 -0700
Message-ID: <20261218202953.3275-11-gsmecher@t0.technology>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On XDP_TX, xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into
new pages. Several drivers leak the copy if it can't be queued (patches 2
and 4-8). Patch 1 fixes a related double free in i40e. Patches 3 and 9
fix the cleanup of XDP frames on Tx rings with an AF_XDP socket.

The ixgbe leak was reproduced on an X520 with unmodified 7.3.4, and is
gone with its patch applied. Patch 9 was tested on an X520. The other
patches are compile-tested only.

ice needs a similar cleanup fix, but also a lock: ndo_xdp_xmit and the NAPI
can use the same ring on different CPUs. ixgbe has that race too, so I will
send those fixes as a separate series. i40e looks to have it as well, but I
don't have the hardware to test a fix.

The icssg leak (patch 8) is separate from the DMA address bug fixed by David
Carlier's patch. They can be applied in any order:
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

AI assisted (Opus 5.5).

v3:
 - Patch 3: fix the kernel-doc of the return value (netdev CI).
 - Patch 9: publish next_to_use with release semantics, so the cleanup
   sees next_to_watch of frames sent from another CPU, and clear
   next_to_watch when a frame is done (Sashiko).
 - Cc Lorenzo, Ankit, Jordan and Philippe, whom I missed in v2.
 - Add Aleksandr's Reviewed-by to patches 1, 2 and 7.

v2:
 - Target net, and Cc the maintainers, whom I missed in v1.
 - Drop the redirect leak fix, as Maciej already posted one (Alexei).
 - Drop the igc leak fix, as Paul Moses already posted one.
 - Split the frag copy out, to be sent after these land (Alexei).
 - Patch 1: new, split out of the i40e leak fix (Sashiko).
 - Patch 8: new, the same leak in icssg.
 - Patch 9: new, the same kind of cleanup bug in ixgbe (also reported by
   Alexei). His ice Rx buffer length bug will be fixed separately.
 - Patch 6 (gve): check the type of the frame, not rx->xsk_pool (Sashiko).

v2: https://lore.kernel.org/all/20261217184316.28888-11-gsmecher@t0.technology/
v1: https://lore.kernel.org/all/20261216185622.5655-1-gsmecher@t0.technology/

Graeme Smecher (9):
  i40e: fix double free when mapping an XDP frame fails
  i40e: free the frame copy when XSK zero-copy XDP_TX fails
  i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
  ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
  igb: free the frame copy when XSK zero-copy XDP_TX fails
  gve: free the frame copy when XSK zero-copy XDP_TX fails
  tsnep: free the frame copy when XSK zero-copy XDP_TX fails
  net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c    |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c  |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c    | 71 ++++++++------
 drivers/net/ethernet/intel/igb/igb_main.c     | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 93 +++++++++++--------
 drivers/net/ethernet/ti/icssg/icssg_common.c  |  3 +
 8 files changed, 129 insertions(+), 73 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

