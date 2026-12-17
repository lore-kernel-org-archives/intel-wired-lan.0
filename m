Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520A5606A6A0
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OuqEo91L;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=U8tOEx2i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DB72606FF;
	Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LnL830VNTUwA; Thu, 17 Dec 2026 18:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A11F6071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533024;
	b=Bvgz9yv+Q2+1p0fCXCnWsf46qFbt4MqUhXec9UIVlGk5oPxLRdC+tFz0oo+Iu4K/saEU
	 Pq50T9XmfyEmD/3mtpb+MxJv0QnK9DwzxP9F0AUkJybsqE58Zery6q1QwPbUH6vteZt1P
	 o0gzw4pVuLtgQ3VoAU97Hx5g6C+1yOozeYpuzGgW5oG1VFBntMVNDnBgKOjxjcC4lR5sK
	 KmMRKEzYSvQ7FW47sYJ++hSayJ00dodNj/cU8+V03XU0cBQx5ZpSFLbmD0cjy9OuxOwdx
	 tTUsmwV6YKRo/GmL0F+LuJK7r0/w42n0OPOuMegEJoLRotH8+x8wXw0+/18BfgkMP9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533024;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
	b=WlVO9CTMNoEgpHxGfa3hohYiUBZ75A/+bbD8wzBZK4mvDloKitpeVDdTaMAMi1Xvf9NA
	 yPy5hv/SUyin70+7Q3LTeIVoZH3rlOxdvgYveswVbdADJeimwQWU64DtxDpIx2uomxXdf
	 v8VZkm0QnQmJdHukYK9YTMC2p5tjxqpmbMbtHCsBaEIkcLuV0H6T+BSqFIkyJDTGtNpKF
	 kHqaGDnC83e3m6aHe+r9sH/rUq5d7+Sv1dKeyiu/ZQ/bZqeNHwrcYP+q5ZHZEO8kPqWlt
	 OWpYyLHFcGELL6LqxXwTGJkqRx+uCt4PyqMGGSy446Kj8uAcBlMhbD36TLpMjrVGFOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533024;
	bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OuqEo91L8MUadLFWZjaT+f6WVKs+21GduLT8VM8Dr+9G5q9+7/bHxPUAj+9uPcFLq
	 /a7QUREuNcezIJmF0ABTrCP8/2CDPOi8g7lSOvGRmqAbe1LT3IuZkXAZMxzxRRb3FH
	 IU/+rTgtwV60nFCAY0Qp4lwkpNZELR3Tc7tcyR0l2oQFtKFURSzfowpMYXYG9jxixS
	 WdQ6kElvqYdTJp/r5eMk/5bKXUfy16GRdrsS/p8AH8+z3PzYZb8miupi1EV/MReW/K
	 ywtj/elXmha5DlANCBEW9pbjY/+jKneiZ8AS2lnbySC2d4DJtUCePArUNbVnKd62/9
	 wF6L1rCsXrHxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A11F6071C;
	Thu, 17 Dec 2026 18:43:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2147F1BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 12C118216B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E0wYahfcu_XC for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB6418222B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=U8tOEx2i
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com
 [IPv6:2607:f8b0:4864:20::530])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CB6418222B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:40 +0000 (UTC)
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so823027a12.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533020; x=1798137820; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
 b=U8tOEx2iSCOaq3zTeIigmg0Ey75Hr+X83xAPy8ZTW810R/yovb7WEBHbrcaQN8urow
 lIE4dV3nM3DpkGvSeYR6ooR2hp97Asvzm/MwoJ7paT/ChVxG7HvWkaBN64n0/FaCUq8X
 VfCkqpJ96C+b/vcQjYM4mSDZhRiPUtY27LT7ixXbgspBVRfl+UvhzWCNnwKwTzQl17+O
 /3Yhx7H1hGQkqLJI/07ewnYZrf0jSvZSl8cxkdFRIqBpduW5ROQD0P3GfSkf2+9nN8hS
 QVJywbMP8TeDh5rUJrleOnXF103NSS1Th7au9LlMviIC+FwoaXLypLeEmrvT1O6SH3Cw
 lihg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533020; x=1798137820;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
 b=yP1H+KBA1FF8WN02aGjWCO6V6LjSrJJC0TLVD+bgu5P4cSjcHASF7D6fZ4QEuc7rlC
 d91NMYICwahPVIOMta+rRWPireWw4T2jbvr8hORewO4IS1m7G54m5XyMWE6WlrX/xFjV
 dMl2PXnNF3wY5MdP+F6rpG6NanwbNlNJuAIePq8x8pCaNpun4/Ny4Mam5mxQRbd0APvE
 p3scjG6kRUhAwHvY5yNR0qsEaeUhwRKl6nb2xLX9yVCuTrA+hMUsEjFo4n3/hkuFAPfw
 dNQl9lsXdKX43E0DBfBXGzDaYr/4y1ZzLCP15gLYWMoCA2i+EGK1HWVzC5x8GXEQGRDe
 FZrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF/XVXUebobFPlVsBHUQgZ8I1vHf5ERnGeesOgWkVjKR6fvlG30JdPO27RY+QiS9vlxIeZHK7Q6MyTUpMn0438=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFOZ+pAArko4zo/eIFnVQLso2qkmiN7HyyDfNso7YgRNWRc0UbK
 HG04dTU3npwHaNUs9q3eLZX6K29/2tfGyLOnJ/UMKj6CDkzZKmJhbS1lKGHYwH4hb6w=
X-Gm-Gg: AZFdTZea6bsjndLTbaFz4pQCm9Bwu1RRF05t9PLTLP+WvslK1t6RwteGnoa2bk2tcTf
 mrjkiEvLppgMKxpUs+1AlxLTFosIl3oeJ68p3xZeZs08qy74xtXbWrBY1fNMMIuWMX+ha86pjiT
 frm6Loh/cdvZW4HCthzOR1X0EJsb/9H/N99djLRyACMjhpptDAyJLrep1YfhaqQUJwohho5LVvw
 7n5bO2HFzbirRV6AlVhSWqQ5AfMC27HqUDNovS6LSCPLqRfZ6f79chInreIDcp8c4y8IWxAcKMZ
 +uyF+7dGvWS8+5FFW7FNdPyuI8s8hbGIjrah4xiaLQqV/EBtb6dCl2lg3CWqP5/nZOQer2nU/u/
 RrCkQTqL9+CHQBciyhis4RcCyVBtv4atmrUCOm0IlTVRcKwrk1D1SVewy796hLIA2aNQ/efyob+
 UXaWfPyT9agE1RMOlmD1rWuISV4/3f0Sqo0qMhJFL4HoDVHOSmXCqKksmJU4VnIHJOAion6T68o
 mfAd6BeWbI6zmpht6jlOD9FPj9zgP5qEDtHhgZfJVZ+9EvdkE/LQ/Lu0Vj9XlD78Y21tIF/ziYA
 T4BV1TQKk2PE3UhlL0GAe1pSqIhW7dtL1JOYUM3bgx9NvQxqwC0hX7kAFyEb/HLnOs6TQ9AwNHO
 +nqPrat9eOLo=
X-Received: by 2002:a17:90b:1847:b0:3b9:5565:982 with SMTP id
 98e67ed59e1d1-3b96fe6826fmr2227714a91.11.1797533019739; 
 Thu, 17 Dec 2026 10:43:39 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:39 -0800 (PST)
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
Subject: [PATCH net v2 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Thu, 17 Dec 2026 11:43:17 -0700
Message-ID: <20261217184316.28888-11-gsmecher@t0.technology>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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

 drivers/net/ethernet/engleder/tsnep_main.c   |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c  | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 71 +++++++++-------
 drivers/net/ethernet/intel/igb/igb_main.c    | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 88 +++++++++++---------
 drivers/net/ethernet/ti/icssg/icssg_common.c |  3 +
 7 files changed, 123 insertions(+), 71 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

