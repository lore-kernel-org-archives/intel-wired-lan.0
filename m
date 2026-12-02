Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D7C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 16:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dnIuTv4P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoERje+y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 88BF880963;
	Wed,  2 Dec 2026 16:19:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1HL1TsOYI4Zz; Wed,  2 Dec 2026 16:19:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF783809EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796228372;
	b=lQww7twYMsKXmVYZe7+U1ERzmnGmjuXHylazgUIQoUmsUK0XKAe9TKVfHpCiZ8aDccOD
	 gyZnx+AoPpYoMorOVZkAHqSH5Mm43kt2sqoTYVfg5RQdVSU/IJ3FEY4XC6b5vymhyQPND
	 zLWLDD5IPL6PU1hJlx/3GRTWIDTTVgknI/e26xGDyQ2Q7UFcXBXic6mkQivTXaBfvzf/j
	 TcRB1l0Iu0ZHBjsmmCx4bYFG7nL2mPRvT35onUNzW+muMBlk3HAbFI51F+G5A1sy1Oy5e
	 QFHMIGKus/yavPIF3MM/GEEwQZN0QmHZg0Cv3ceEeXdAfb8VPKp170H77GwVqqXDGhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796228372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LhNJFpWwAdXm/errFeDgg9cOrjom3dxTrp+F4Gj82Jg=;
	b=kjfkhV2xyoBw/mH+o1u6NDTF9DVxFZTW18S+mi5ogEWTuOneKeekK7uur28anc4Jx89p
	 W5TATx+4Vtn1qo/1RCMjEP4DYX1WGwXocw4QR2kERVxyuPQTujh2K4FAwPHauQzZOPzdb
	 hYb3LSrGPf0dHfWvmUu5W1obuXZJTnezhE2zwc/YVjxzUPfc7/zvdx376xt2D8RbYHdDD
	 jnTuuTrgo88DGUaBwrmmZlPLd4ogUXnMbKgdKql2o029J3D1rMwxyah2fth5S8p9IBthv
	 4mAV/QsO3HqBbFoPlBG4RlEQINeBi013Hj1XSoS95kcMGUgZCVvh/Xg8hGmBHWu4mzg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796228372;
	bh=LhNJFpWwAdXm/errFeDgg9cOrjom3dxTrp+F4Gj82Jg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dnIuTv4P+bkt1rRJLSM46Jf5jH8xWo1y/5UnphOF8a8ssC2K+LSQ21eK1Z6Zvh/wn
	 sDT6xvbKCw78/Eb5Pf2XP3C2FhK7cXRNAd524rZ67W2eaA6Gq2AKpLZAajsAqOx72z
	 EBDgTkNAsMrUr+EvL+9e+2cgU2c3imlZfdb84jJMu5XozaEo7mJ7vs5dJSZ/ahIlYl
	 jWVyAPajrfoAbnNNtgcObrTZPvl0XS7ZXUUVpXsEqtgYwAHY2mzNCUaUow6xkY5fzf
	 P4PPyZnS5S4WyuVRluKoOhLP2Fga3JN7PfTqMBNjXqbIw/rUYJ22EG5l33JfsybshB
	 2t7IDYuw6iYRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF783809EE;
	Wed,  2 Dec 2026 16:19:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DF372427
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 09:36:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D14F040881
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 09:36:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qlUAIkpBMnmK for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 09:36:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0394D4054F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=JoERje+y
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0394D4054F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 09:36:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 46D7B402FD;
 Wed,  2 Dec 2026 09:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883151F0089C;
 Wed,  2 Dec 2026 09:36:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796204196;
 bh=LhNJFpWwAdXm/errFeDgg9cOrjom3dxTrp+F4Gj82Jg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=JoERje+yJEVAP7daT6AJUw3y4IFcWZwYpvm5V6ajCYbgnMfNqsr9SdaWMCoF2cJTC
 6aQsu0V22p9q8gwJOGXDSOFCEWzzBiZHrdd/l5eI0+hDML4WcHmuCZeCKedXaUzy8K
 RQA625Gujj1PSTEo0ypZHy04T1z4RCIFIu70W5IhDSRW3AHtlDSbbjYPoVCQUtz6OS
 pNwj77C0179xHrPKve6asVHkivqpPK/l+hHirM0j6/Q2VD+LuT1Cgq43ml7flBbJLd
 kbQgESzoabUIR7GVPg/9RXLY43NleZe+JkyzfSe8Dejkdv4DBFd+Vvf8DWi8VcZz/I
 6d/rJhburgGMw==
Date: Wed, 2 Dec 2026 09:36:19 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Muchun Song <muchun.song@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
 Richard Cochran <richardcochran@gmail.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 Russell King <linux@armlinux.org.uk>, 
 Samuel Holland <samuel.holland@sifive.com>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Gary Yang <gary.yang@cixtech.com>, 
 Fugang Duan <fugang.duan@cixtech.com>, 
 CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
 Kiryl Shutsemau <kas@kernel.org>, 
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>,
 Guo Ren <guoren@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, 
 intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org,
 linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, rust-for-linux@vger.kernel.org,
 sophgo@lists.linux.dev, 
 x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org, 
 bpf@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-csky@vger.kernel.org, 
 llvm@lists.linux.dev, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
Message-ID: <aw_jWZ_swp33wzh7@gremlin>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
X-Mailman-Approved-At: Wed, 02 Dec 2026 16:19:26 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Obviously NAK to this, and everything you're doing. Stop.

On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
> The patches here convert RDMA drivers. They apply on top of the core series
> [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent

The 'core series' is you taking somebody's previously submitted work, feeding it
into an LLM and putting your name on it.

> of each other. Patches authored by Ryan Roberts come from his v1 [2],
> updated for v7.4-rc5. The full tree is at:
>   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
>
> Testing: allmodconfig with the option enabled builds cleanly on arm64
> with all of these applied, and the defconfig kernel boots to userspace
> with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> this series is not otherwise exercised on hardware.
>
> Tool use: these conversions were prepared with an LLM coding assistant
> (opencode with Claude Sonnet), driven by build errors and followed by an

Sonnet... *shakes head*.

> automated review pass. I have not hand-audited every patch, so please
> review with that in mind and tell me where you would prefer a different
> approach for your subsystem.

"Please donate your actual human time to stuff I got an LLM to do and do not
understand."

>
>  .clang-format                                 |    807 +

<... 12 MiB of text ...>

Sigh.

Please stop with this, you clearly haven't a clue what you're doing and we're
not interested in your faulty AI slop, thanks.

--
Cheers, Lorenzo
