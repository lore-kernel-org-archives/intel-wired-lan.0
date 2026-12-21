Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983616081BB2
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yzqSwoWJ;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=WByKTc7U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70634605FF;
	Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bEdAjOM55hzC; Mon, 21 Dec 2026 18:39:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74C4460603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878388;
	b=ATJw1MzLvt4HPpXo6DolXGj/0TIDeaHrdXtLZzP4dMoEgv746AxtbKJi2pazLSdro7YD
	 BKj7iiiPci6djnVqV7rVE4tI1z6FrgN+g7FFYO/OXGuUffMZrFYdbjYzzfV07TMi9bu7b
	 KHD0g9HWB8LGuUT4/J3UYPSvwLD1jY/1RcD9kx4zL1z/QOJoG6/9VnjmFz2UCB1Hoe1fA
	 psiZHAkgVFacZMUBBfm2fWxGIrdAenxkrvesSjDhvJL9KnVeNh4tEITthJGhUjibY5G1z
	 f+uSU9HFXLnChmYGK4XRyH7jLUvDRWKGjKl81BDVwcPPqF1h4TuMxtwc9YaR/fcVE3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
	b=IQW820tDVuYNGrmggBuMqJvihNfRN2HQZiJw7oOIGFk/xEwLYV1Jl2VH/0l14KCRp1dM
	 4vtHRx8UNRQcJUHNLNLiuH0HKDpo1heblTxafeoI3u6rasHPEmnrrS+vhN69kPRRD+yms
	 ZG/NmYzEQk8ueg95DtMcDep9CZWgU7tgFFVkyysKevQBNh0QYCvREpOhOkd+si8cpijhh
	 kmvbgBrPysbcDOSrffxeGCXkomOotK0YopVhfuRPjq5/RUhTt+TQlu+lcF3s4qQmqo66q
	 9HZqoH2sx0bra2/Fk4jI3oNtZ8SNV/AMTlixxlfig57ZwBR0arbTrXvVucUcy4gU+Sw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878388;
	bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yzqSwoWJ5PcUX4a1PFL4/VRHtftgix5qyePrXkAuyjKuH7uSefGZuUmjWcy/39kAG
	 83oTKjz+35JOQkMqFYO7KM9kG3Sizbcjt9P3K02mv7FShdHmvpRygg6fYXCrbXnxBX
	 fr/VRtnHfY0dSSnroRRLp35VWof2IZ8PuGrJ1pwUaS5/qTtVEdf0R8cSY6QWHmwZjp
	 P/yz6x3k3/LVsNL7HTfpcfAbOzC03VdhT5zkj7pfilAe368WohnPDkEq7VjrJ6dT8E
	 PLPERSALoyJMyoGr9SjlAOAlMYufoRW9l5XjnOJJmuGjQiOwrG9bFjdfMWq5GJtsgm
	 6AVrPq02fkLPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74C4460603;
	Mon, 21 Dec 2026 18:39:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C6A902F5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B8963403B5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LkAmw1ZvPwga for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7EE3402BC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=WByKTc7U
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A7EE3402BC
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:45 +0000 (UTC)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so7534b3a.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878384; x=1798483184; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
 b=WByKTc7U9zxTHOTYCOZSM2a47EITxvOuYXo1pXE08TqAUPHtLlU1u1TgVwmmrvcOQx
 ieNG1wKIxD1a9X4QFfb32nbP+35/EBb1X+jDJukjgxbs0GpKfjWBmQ20guCCT5zCo5WO
 7q/B0OJHnq5deDkHkF1y11j4FZCl3YdKyYKd38B9f8LbM+5BDymUlf3fbzoB2WTQb8/U
 c2amMsxue5UOZfs1mP02JQUmn7ekCSgpMZlp7g+5+gs0huhCRiEAY5I7geVPL56D8UI9
 T8pn8MWZkPAnxmQjNGItjK+DOlJ7BG0rN0JTHTHEZJjYdQanSzd42d4Vt8gvi0Xjy0n0
 IU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878384; x=1798483184;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
 b=2Of3+sIdQEwmceHCDQxrrRlvU8ruIRV6oITAC9shXcIIl0PapRwaezOtlJLxuZWBRB
 G2wn5kS3T7iKhkJCciIkIcv31d7TCdL1d2nfXxV1aHg4b9JXCiq1yo5QseMr33GiDu5p
 PF6QU/Rhkd02tfOy5hyfGKeu6PQYlCojO+eKnCNyYxURPpl2SiReA2LvrFy4u669vFMp
 IhzVPoLoQNyQz8CBNFqyi02dTomoGR47iDHzLIaZadl8PW97o9ML0QTJBNjgJTS9mYTN
 z4/9ZxF82cx2HVU4NaVkNN1vMlFCVs+bywalkIt9VHq5qVJcMAaLGY9pYzF6wAjn7QIA
 ssYA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGdluXDlxfKOFoOTsBV6E9871jRSL1EbIo8YzgGZksfjq4Bj9hlZ+n6DMSTKQpd+SbOSIOQpnXxrExIcAMD2w=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFFNwuUF/kokJP5I3mJaKuURb5NszlvMVD/1rWIYu3285faQjqj
 XrMU6DDSlUSWvyUfVhHAqinA1iAHjzP1LQKA9tuiEgradeklxB5VOv0x1rYPJOgf9kA=
X-Gm-Gg: AZFdTZcP28goTq0bBgkQGa4nCTgwPfCdt7P8hUAjQes+Lcwa3yL33p55tdgsA9ohE9w
 bUzwqPV5U6XmbDs2GYtv8dHbQYYvbaMQ81Hdln5/NDSSqtKlef6FFV0gqb1jfWqJjB7AIObitva
 +9KSnlDlVC2tGiLE2m7ig3ECiSkaTzLApcUAq9vgCpl2SQZCBaD8F+IUgwiq9vBmUIEUXnF5ml8
 SoMxDh94p947TVVloJaFOhj7iBS4fJBYhHOcbHr4tIPHW30+xuz6t7pZifMosx7kpfE9wlXmCN9
 4f7xsRGz7kcNTxrZf49KUhln4HVuJtpEs/G3gVdqGzCU5eIS32WXphmZvXU3wF8k2JogablenQ7
 gR62Ri8nnWC3vD4z1SyVoicxMaU0HSb9Qzm4LhUkgfvhRbf+UipvgL8vwtAfSTsIld5q4itbPR3
 AW2GwUyzRowf7v3K6yM+s4qSsimqgpjiU5mkOhIVs7T0uv68PYFmBmnFFW5KnKAb3MS0Rr4vNXq
 z5Z/PxjYZK78zDwWgfC/JGL37srBoqlVrSjcbZo5wSwRhdIIoeavh6auFbyqBs1//qLnoQtwEuF
 bm+V4dnAvL3TCwKCxC70GoHHCsMRfF2FJqDZDjgmoD3kOMT+wGc+Ie9oPZtHrLR8Msv0OMCTVbf
 6DybBtwLnv7g7tQ==
X-Received: by 2002:a05:6a00:3c95:b0:8e2:5168:2b08 with SMTP id
 d2e1a72fcca58-8f246089d9cmr6484529b3a.12.1797878384378; 
 Mon, 21 Dec 2026 10:39:44 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:43 -0800 (PST)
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
Subject: [PATCH net v4 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Mon, 21 Dec 2026 11:39:28 -0700
Message-ID: <20261221183927.15351-11-gsmecher@t0.technology>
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
can use the same ring on different CPUs. I will send the ice fixes as a
separate series. ixgbe has the race too: a socket's Tx can stall when
another CPU redirects to its ring. i40e looks to have it as well.

The icssg leak (patch 8) is separate from the DMA address bug addressed by
David Carlier's pending patch. Both touch emac_run_xdp():
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

AI assisted (Opus 5.5).

v4:
 - Patches 6 and 8 (gve, icssg): pass a zero-copy flag to the XDP_TX
   helper instead of inferring it from the memory type (Joshua). gve
   also uses it instead of rx->xsk_pool when conversion fails.
 - Patch 9: publish next_to_clean with release semantics too, so a sender
   on another CPU can't reuse a slot before the cleanup is done with it
   (Sergey). The sender reads it with smp_load_acquire(), through a new
   __ixgbe_desc_unused() helper.
 - Patch 8: use the driver's usual "net: ti: icssg-prueth:" prefix.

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

v3: https://lore.kernel.org/all/20261218202953.3275-11-gsmecher@t0.technology/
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
  net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX
    fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c    |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c  | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c    | 71 ++++++++------
 drivers/net/ethernet/intel/igb/igb_main.c     | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 96 +++++++++++--------
 drivers/net/ethernet/ti/icssg/icssg_common.c  | 10 +-
 9 files changed, 150 insertions(+), 83 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

