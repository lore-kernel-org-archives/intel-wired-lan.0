Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F17E606A33C
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 12:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rHn2uMf2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgszBe1s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 48BF24050A;
	Wed,  9 Dec 2026 12:48:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PNM9jJ-ScILM; Wed,  9 Dec 2026 12:48:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B54840517
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796820530;
	b=PpOo4XqBWE8wmWqNAQe8+mNV6+lXyEUVP5g/tN2DBjdOCzO4ZLlg15GBzWZO0koFCG1I
	 J5N5LtYGrlNQ2hCHB4s3V999MYx0v0yqmIGOzAeaA5gjGq7Py1XyvuoPeTjtyHD/Jg25H
	 k5ChjjvIOq2AKeVOSt4LBS0KTWcegunpPzwlZohOfxF0Q9SJ4s49PkwrbcHI0a+zr0eYX
	 eN8pbF2ockUBhs3FVVY9Z6Imp8Q4r+IGy5O9D5jBpYX+SmUuwhp5T2aQez4WtRQCaRv1i
	 QMZFJ2zQZnRhDatRED4qwmO8b1N1KgwCOr4NdR2+7Kei4rcu8qwQZUSAjV91MDhtJeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
	b=Ymhyq4+qpXQ/82DEwkvIhF8hseOPjW9VbjqWOWsOLRVQi985S8lirw+3j6Q87Z/ssy+U
	 Fq3zCP0agh6YNc2YxvX+zbyRgGrXstUQU0fpa+Jstf/lvW1rJ7ILNkOF2ppVhxphbJ/Oc
	 H8pV24Bc8qNaUuiCpCrw4vV9ByNCJvithTvWgNDtqpTlyEVxlaE7UIfP7Ea6aGoeFh+ih
	 FiierC5P0/fXTQNGHmNNf2JNS21+Dn7EmC3Ga6NtdlVm7LkVnqSuxOTjBX3+l/vJIPLvC
	 jfh0vkj+mn1o13Epib6x7XdXQwwmghEoRpolverdpUZwXYsB3tqBASJ7/diwXQOG2VQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796820530;
	bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rHn2uMf2dLoCoohKNI/U2cC4k4Tcp3loyY/3RtKik8IxjUIHNjjuQaTx+g3ODEjIl
	 BUsgspyxFPUpSnt5xWnupQJtXhSdLgdDPjq+Y71haibWn6MD3jfWUB2xgKd5Xy7Pr8
	 6vPX4ylAYmgo8AiRLucbQjHvHi1Vjava2uExXBbp+Yo64Hky6LQ6QMDBHSctBGqVLE
	 2AuYix4D0bRAv+P8gA2BCROhI08k7pcFlrYqYLRrZOwtGDu+QhfsCEun5LyxPfSPcj
	 tnMxwWgvN58vlUTz5A1mWxiQcF8vfG5I1Y6GvvHt5ZL6F64kxb2pcJAgoXdGt6dFgV
	 wCicmOATKITzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B54840517;
	Wed,  9 Dec 2026 12:48:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F364372
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:48:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0128280EF4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tjMai43uFwSz for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 12:48:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6FE5480D84
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22a; helo=mail-lj1-x22a.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=wgszBe1s
Received: from mail-lj1-x22a.google.com (mail-lj1-x22a.google.com
 [IPv6:2a00:1450:4864:20::22a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6FE5480D84
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:48:47 +0000 (UTC)
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3b03082c3d9so7530541fa.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 04:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796820525; x=1797425325; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
 b=wgszBe1sa9+SjKHCqGaiI20yREUF0g+12k+A62qC+FVDc1At60eOS3pOCJaohDXCdk
 5agOpgNtLb1OZDuEzS0xupEIpPSpu7Z1a/1Fjg+xsL0vImqLvLughcK3eRANAm448Y44
 YF6dWu6lLVM48Pjsj2tDMOUChZNrXWlNC0R7afmFh0o/RwY8fwOOlPC9SKe+DX/PtvFQ
 DfzYoCQiqsm+qggzaS7cn9h+/lVxtSbFCuNmrvLkfLuXCMiMFPbq9+c58cdu/BM+biGa
 wtae9DGPXYdvDTIBrHVbkgHx7nok2AdySqBF17tKN/rHlogzhwoRwG7UDqDxWuuKyzIQ
 CpNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796820525; x=1797425325;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
 b=qgYzZFUuP2364jwB9Y72ix04p/J6ZNpckGhq8w0Sf2e+OU0V3R74EOwrUBgB5teu60
 2OUlhkYu912y0dhbpmlYUHYyhfPpa21fmLB/Qn3e4Z1TCaAU9owy0KXa9R8pl5Wr/imv
 JIjJTzZBEVMH2wBxF3O45EdCvWC2JnBrcCbMi4SZerSlTJdKkEwRIy7+rpA5/wYGtbbn
 7ez9whLbZu+WH9G5uSPZNhEgJSaxrtxKcjdL1tJ8ysM1TOq3XMdP27UuUG/HsIl1vx7J
 QUKr40b7Q1APqPnse9aTHjFcp3L72JO1/adQFSWzWrgbO5ENHdYWIYc3WiAB0R6P4gQD
 BNcA==
X-Forwarded-Encrypted: i=1;
 AL+hErHx9Ukm+L30gRs7a2/kb1/JUobZQ9UfWImUYZ9qrk2NZrxGsXgeIu/QsaHquBa+Hln58kHjkQgliFIjlX3kVnE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGd0MgVgHiL5661bsgS5pgDhBBELk/GTxmHUcZgi0hC1ueq7wi4
 dTonfsuG3efTUP9Knd4Ha3pBUEq75icqqRhDFiAFOgli9CeysfrWQyK6rwt79zX6phb1a2i/WLC
 9XG3zz5W34o1kOsf/vgEdKrUyIOnOxok=
X-Gm-Gg: AZFdTZcX0Vk0FjeWkBxxIEP+pbWJvQYLEZbJFUl7WI1AO7/IBJLxcLyV6PcIpds8S48
 RnMXYL5D7sCmDgZk+OP9I6G12eViMnGVDxvViqJFUlgP7e4m6RSItFEwdAe+qZxxz32i1gsVJkY
 aYzHLG85AjIdWK0fbdXJtbFQlcJVRI3F/n6iVbOmy08eRATTGuXh0J43/cCVXIdMSG9m7Cy0Hg7
 Gd4OnS3zERUerlCZMlis13O7i9YVDg1S2nDati+eMHfgPtRiFr3XmO2nuucvXE72soexw5hmeur
 akO7AEDereyLBbcn11q2Ir6p6fiAzLb5VYGamrWm2b3l+4E+iKaCYwTNsYDELYstok0xVipg9DR
 X2cMRhenPs/Uc7YaOqQdKroKLYihlbl180yNYw8m8WwUBT39Bsid0GCCs2ug4PHsc95gug2PSOv
 Xwv50GwLASMfJ2pKBd3879VWslzS3OSh+yiDjEoZa6hpLgCmnMv3Y=
X-Received: by 2002:ac2:5691:0:b0:5c3:9bfd:780e with SMTP id
 2adb3069b0e04-5c3b4b7d114mr684229e87.56.1796820524819; Wed, 09 Dec 2026
 04:48:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209065904.1420738-1-bjorn@kernel.org>
In-Reply-To: <20261209065904.1420738-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 9 Dec 2026 20:48:06 +0800
X-Gm-Features: Aa3M54pkIY0BZv5lsavl-2IuickKJ5xO9_9lXFesTZvxEolUYIB4VFhTTKbQN5g
Message-ID: <CAL+tcoCBXwrgXrpm_ZWoxH8JAHuspcgmzs=bHq3KX+pRzATK1Q@mail.gmail.com>
Subject: Re: [PATCH net v6 0/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 netdev@vger.kernel.org, bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>,
 Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 intel-wired-lan@lists.osuosl.org,
 =?UTF-8?Q?Cl=C3=A9ment_Lecigne?= <clecigne@google.com>, 
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, 
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>, 
 Michal Kubiak <michal.kubiak@intel.com>, Dragos Tatulea <dtatulea@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 2:59=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> A packet that AF_XDP receives in zero-copy mode over several buffers
> keeps its shared info, the fragment list and its count, in the UMEM,
> which userspace can write while the kernel uses it. A rewritten list
> or count makes the kernel read and write out of bounds.
>
> Patch 4 moves the shared info into the buffer pool. Patch 1 makes
> libeth count XSk XDP_TX buffers one by one, as it read the shared info
> at a later bulk flush. Patches 2 and 3 fix skb builders that relied on
> a tailroom that single-buffer pools do not reserve. The generic one
> sized the skb head from the frame size, and i40e, igb, igc and ixgbe
> read past the data.
>
> Sashiko found the issues [1], Cl=C3=A9ment the one of patch 2 earlier [2]=
.
> Patch 3 was reproduced on igb in QEMU.
>
> v6 was tested on igb and veth in QEMU with KASAN and kmemleak. The
> AF_XDP selftests give the same results as on net/main, and the patch 3
> reproducer faults without that patch and passes with it. v2 was also
> tested on virtio-net and on mlx5 hardware. None covers multi-buffer
> zero copy, XDP_TX on idpf or the generic skb builder, so i40e, ice,
> idpf and gve are only build-tested, patch 1 included. Intel folks,
> could you run your multi-buffer zero-copy and XDP_TX tests on them?
>
> Also found and not touched here: libeth may send only the first
> buffers of a multi-buffer XDP_TX or .ndo_xdp_xmit frame when the XDPSQ
> fills up, and drops the rest. The head stays on the ring without its
> last descriptor. Patch 1 fixes the count of such a frame for XSk
> XDP_TX, but for the other two the head still counts the whole frame.
>
> Changes in v6:
> - Patch 4: keep the tailroom of multi-buffer pools and the UMEM
>   headroom limit, and say that a backport needs only patch 1. Handing
>   the whole chunk to the device moves to net-next (Dragos)
> - Patches 2 and 3: drop the sentence about the last patch
> - Patch 3: give a reproducer without tail growth, as v6 no longer
>   lets the tail grow to the end of a chunk
> - Add Dragos's acks, rebase on net
>
> Changes in v5:
> - Same code as v3, with the messages and tags of v4
> - Drop v4 patch 1, which made libeth count completed XDP_TX buffers
>   up. With an exact count, a partly sent non-XSk XDP_TX frame can
>   bring the in-flight count of idpf to 0 too early, and idpf then
>   completes XDP_TX buffers as XSk xmit frames. An idpf XDPSQ shared
>   with XSk xmit needs a wider idpf and libeth fix (Sashiko)
> - Patch 1: keep the old sign, as acked on v3
> - Rebase on net
>
> Changes in v4:
> - New patch 1: count completed XDP_TX buffers up in libeth. v2 left
>   it for a separate fix, but patch 2 depends on it (Sashiko)
> - Patch 2: count up after patch 1, and describe a frame cut short by
>   a full XDPSQ (Sashiko)
> - Patch 3: give the worst case, the whole shared info (Sashiko)
> - Patch 5: state what a forged shared info allows, and the privilege
>   it needs (Sashiko)
> - Add Maciej's reviews, rebase on net
>
> Changes in v3:
> - Patch 2: describe the 2K chunk case and its impact (Sashiko)
> - Patch 4: give the shared info of the pool its own cache lines after
>   the data path members (Maciej)
> - Patch 4: say that backports need patches 1 to 3 (Sashiko)
> - Add Olek's acks, rebase on net
>
> Changes in v2:
> - New patches 2 and 3 (Sashiko, Cl=C3=A9ment)
> - Patches 1 and 4: kernel-doc, buffer flag and ordering fixes
>   (Sashiko)
> - Drop the selftest patch, it goes to net-next (Maciej)
>
> v5: https://lore.kernel.org/netdev/20261207103558.3530745-1-bjorn@kernel.=
org/
> v4: https://lore.kernel.org/netdev/20261204142030.626820-1-bjorn@kernel.o=
rg/
> v3: https://lore.kernel.org/netdev/20261203095647.3448925-1-bjorn@kernel.=
org/
> v2: https://lore.kernel.org/netdev/20261130123737.125432-1-bjorn@kernel.o=
rg/
> v1: https://lore.kernel.org/netdev/20261127142131.3527737-1-bjorn@kernel.=
org/
>
> [1] https://lore.kernel.org/netdev/179561567996.3135.9952128421877275714@=
kernel.org/
> [2] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.=
com/
>
> Bj=C3=B6rn T=C3=B6pel (4):
>   libeth: xsk: Count each XDP_TX buffer on its own
>   xdp: Size zero-copy skbs from the data, not the frame size
>   intel: Copy the exact length of XSk packets to skbs
>   xsk: Keep the shared info of zero-copy buffers in kernel memory
>
>  drivers/net/ethernet/intel/i40e/i40e_xsk.c   |  3 +-
>  drivers/net/ethernet/intel/igb/igb_xsk.c     |  3 +-
>  drivers/net/ethernet/intel/igc/igc_main.c    |  3 +-
>  drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  3 +-
>  include/net/libeth/tx.h                      |  8 ++--
>  include/net/libeth/xdp.h                     |  9 ++++-
>  include/net/libeth/xsk.h                     |  6 ++-
>  include/net/xdp.h                            | 13 +++++++
>  include/net/xdp_sock_drv.h                   |  7 +++-
>  include/net/xsk_buff_pool.h                  |  2 +
>  net/core/xdp.c                               | 40 ++++++++++++++------
>  net/xdp/xsk_buff_pool.c                      | 13 ++++++-
>  12 files changed, 80 insertions(+), 30 deletions(-)

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>

Thanks for the fixes!
