Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E2060712EE
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=llMhAI1F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDco5Mxm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A124C80E09;
	Mon, 14 Dec 2026 14:49:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7xA2ATMF-Mz7; Mon, 14 Dec 2026 14:49:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BDFB980E20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797259769;
	b=Eguo+fJKk6PE8VXLcg4FtIB1Mx9TKrVF+bWNx8UylBtkzPDrD+PzIyLFlY0SASrx1Asd
	 5HFf0I1LnI6o6A+SJcLWzKFZlLywR0iUTEfMxMsE2Y7WE6nfnjfpnmsvD+wTRezisUbtw
	 tA7VZ8JcxCcxcmdnNA5SDdMBpLOUiTgWOTNStJknk0/4QUEinss2nxXSskXEPNwsO9J/n
	 Glg9sOrVK97MeO1pmeqb6ZepcDc0u0l6OLCTZLNrmvIKbqfXkEcQtJpac/U5Ok989FMyl
	 fvxOr80uhkBZ1w3RWWbwaj3bDU969Bg//VgcFl0rXcaWOoKNFVXO6F7jom8HFvgSAQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797259769;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
	b=ByYcJ6hovYx3Lvx1li0TlSQBMZkLZOljkXYrCXwKlCWBIbUqg8Mt/53+c4f7QRDWrSYO
	 CQB8BQf/LrVIGS8EgP6DWzDViRuCu1pJu9YvtxOTrPne/PiymaoekcEOSNV+43wsmuF/U
	 +hjCYivbqzNtOaVwkbJ9vc3ILlzqh5tLc6Qf4/Go99TCJ7GHVgE8ZAfMD0lj1CAlHVJDt
	 cZicTl26smfk73wHwV5FPq3qcsnDY0c4eJ8ewSmvLgBJ+B/EBs9OiN4jhtYPRsHoGlSdY
	 xg+3Dfh0AdqG9sd9+izsEDx1W82Zb1ATfBf74tudO3Img+N6enf6y6rRVcew4zDbK7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDco5Mxm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797259769;
	bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=llMhAI1FU1kVEG2oShlClB4VlYLw1C+lnN1s2zZS2j0a0R5OBryjmaHqkS4iQpNbV
	 Dr5PBmYj51EwWjMQfEYJqJODPUy5SxNLEF03yXhkxIHtn3BeIXqCXFFysvokxH9+Xm
	 veTKP+v/5iqx2RpEZAno3i9Jb/LjDquSBOmIbVNFD8mq5fpCZm52rAsMpR+z3gT02o
	 dPgECi53oYONN6j2sJLXTjAmMTGcENsR8DowKeq3qRg0OKJFXMFWP7xRwTRzwNKQqb
	 4NrVth99XflW+OZxqLBPUpQkbOtrUht1VicyQWY4BodBzzPxBrSdfXRFwrwmciwda+
	 fAyAMrdJQa5pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDFB980E20;
	Mon, 14 Dec 2026 14:49:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 764ABD3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:49:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 58F2B80E09
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:49:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Wa3MbEAM3x7 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 14:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 40E8D80E20
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::102b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com;
 envelope-from=magnus.karlsson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=fDco5Mxm
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com
 [IPv6:2607:f8b0:4864:20::102b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 40E8D80E20
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:49:25 +0000 (UTC)
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so1957670a91.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 06:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797259765; x=1797864565; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
 b=fDco5MxmD9VoB5/Dxb85AAjEfeTgV5rTkcRdPC4uQPpQ3spvTE7hI55Y15hS/yS/2i
 jFHGcggMU8d67Iige7Rb9Fu5Mt07iBD0cj4/QzBrkpSvCzI3aZZPepi0ctj4YIX1IM29
 p3B/ACSrPDLDQSGs1swyVriAkDGWnz2hghADfA3LOjgyvl2yr+TlLc52Wl1l0P3R+nKP
 ilKgZoSeCGh2igr7wAMnv1XBIJn9shTkS7pSF+g1EtuFqE6RMtB8CI3ZndGyEoeUFfYz
 6WGYUMERxaJsPeoSfxhe6833S4/yNAO9FiYuVPIYryUbbsfBr59U/fbSdKbv0DPe9J6I
 QX8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797259765; x=1797864565;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
 b=EFgsEuFj1Uhx71J5ZTeniC8VEOrJhrP2FAOPq75uMwvmXj862lauejAn2y01u2oo9U
 aX6wEclwHG0zo4wM9hK+OLrVhz45Bc/COxvL1w1edMawgKOP2dg7sigKVao9tiCHYhfC
 Akzs8kJ+TS3R+ZOJF5arSdvZsfSkMOPR/R6NzY3A1OwSh6vCzOQSaVp7jEelCslXHj76
 1KSKIfyvN9Bf3Hg+i5T8BkfKtFA2GXLjSRX2awJCiLgjmQFeQC63NvH46Yaq5MEKLpuR
 j0U7YIxWtn4N5JmUK84Bpp+XIRyWL67pMH1l9LCGB7vOaY29/LAI2NLZw+y4pT8sld/J
 dmfw==
X-Forwarded-Encrypted: i=1;
 AL+hErGwe7VQxT6Ly6Al5ftap8rUSV1JkGENaocAkAhlWgZueJ+PwOp8PRDkxh58dWdr3p29HyrBotjIZH1S+VpuDF4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGP08hm1qhMekcsstANLjx37GjUPzUi1HTl3FjBeb/4QREJmsif
 NLI53GQquOgH2SsbqE8+uRX/wUz6ntvt7gciYMaj/f0nqTGz2ko3B5edFco6NracY6Lwvm5V6WU
 GWDn//+bpcSt1sQNXCc3G/WYKVet4GvA=
X-Gm-Gg: AZFdTZcp7GI1L7p4iayGApHzx8Z04fzxPE4ORye05dYqPH8k6g8cnrF7BO1WIwYMB/+
 r7pEquE3OtdZvbtMuNn6T3GFqpgEVZyfhIhcrR72KLWBb9ToL6HPZChWJbXGYWR4gD055Q6RK6O
 L725sLccMtve/0mchmmZwsZdVyD1b2f2EVLGeVWYnvUrdI/P21HyKW0pY4NYVbrWRfbuT9M6HVM
 5uj/k1EtN6jBJH19o5nOfqONRDumaHdySRN8cmU0f/ga/epgVq7AoRcx0/kK5IOiCfVQR/pm6Ys
 rCXlx0wY1KmKokRCQlXlQ6k/0qMZ/HLYNDJ1I3SFEpjWLZ6Jw3WJrWdZiSB5E/hVNO76nkfa10L
 ZWThqzzLmzGx5QneDEKULVsXOc7ikAkq4egGzpfJA+0WSxdw6qGgHUD3OS2bK
X-Received: by 2002:a17:90b:5590:b0:3b4:ab19:ae01 with SMTP id
 98e67ed59e1d1-3b8e0648d9dmr5289057a91.21.1797259765059; Mon, 14 Dec 2026
 06:49:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210075229.2611142-1-bjorn@kernel.org>
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 15:49:11 +0100
X-Gm-Features: Aa3M54pOxYJ5Pxj5wVjhyTzRxbmIlow2iWsmJR50rJNRRTXtUhQ00YjMBNE6yUw
Message-ID: <CAJ8uoz2si5xpEmPhprhQwmTzCQATWGo=riHRyycduxQua7xtcw@mail.gmail.com>
Subject: Re: [PATCH net v7 0/4] xsk: Keep the shared info of zero-copy buffers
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
 Michal Kubiak <michal.kubiak@intel.com>, Dragos Tatulea <dtatulea@nvidia.com>, 
 Jason Xing <kerneljasonxing@gmail.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 at 08:56, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrot=
e:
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
> v7 was tested on igb and veth in QEMU with KASAN and kmemleak. The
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
> libeth can also leave the frags flag on the head of an XSk XDP_TX frame
> when a bulk flush fails partway, and free that head later with
> whatever fragment list the pool holds by then. That predates this
> series, and the libeth folks will fix it separately.

Thanks for this fix Bj=C3=B6rn!

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Changes in v7:
> - Patch 4: do not reset the fragment count on free. With the shared
>   info in the pool, a late free of a libeth XDP_TX head would write
>   the count of the packet the pool builds next. The first fragment of
>   a packet sets it (Sashiko)
> - Add Jason's reviews, rebase on net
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
> v6: https://lore.kernel.org/netdev/20261209065904.1420738-1-bjorn@kernel.=
org/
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
>  include/net/xdp_sock_drv.h                   |  8 ++--
>  include/net/xsk_buff_pool.h                  |  2 +
>  net/core/xdp.c                               | 40 ++++++++++++++------
>  net/xdp/xsk_buff_pool.c                      | 13 ++++++-
>  12 files changed, 80 insertions(+), 31 deletions(-)
>
>
> base-commit: f19082084d60cac532a1be84a9a1d95fadc5416f
> --
> 2.56.1
>
>
