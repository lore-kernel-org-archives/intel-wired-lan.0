Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0493606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 16:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KN6rSMo4;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=df1GbjZD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2C1D40649;
	Wed,  2 Dec 2026 16:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hRXCsmIClrP4; Wed,  2 Dec 2026 16:19:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 893104064A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796228373;
	b=rsHVI/dIiITFL2gPcr/AgxumSAa7Erj0vhD57ZrdiSW2TClm1W1Sn9/NZEse7g+MG6EV
	 kTxiTj1BqPj6gg9XINTgVH4B90oIboPquPoBj7NfT3Ho1KaO4JEtGr5HX7xk2OprIMAeq
	 1XnQgPJlDe8WEE3teWCbMSh2HfKcOSv/12ceg7rXKWGQqyPD2C8VtQnsVyP7PUT725b1K
	 X++4pXsyneLHRjxcEkmyKdLzp4P30mwx7E9H0d6EOSzOiZk+60BGzGXRE9Wk1aGDPw84i
	 izZRZoGeVxc10qgl2x4/TzlQ33O7mZ8lWbJGqcNmmZSO0MvdJLQQJkhKa/UuJthOcIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796228373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	b=fPX9uwW0/p3fPkNM31O9N1YoniN+2RNsIRC8F1lmAj1Sx7zD7GHghM42YNkO/jY9hNv4
	 Xqu9BNw69HFfjWn+M5YDPp/PZtoaA46jG1fZyEgbuoAo3YQVnlf0C2RkDL2Dg1RJNhQ//
	 5tXOm+0oKSz4+e0op9Ywn34Uh3DtzeFo7dKZTVdenUlCk7rvenmH8FyUFGs+ySdsx0wDm
	 OGDrlFqnLApDht9nxHu/mWebHjwWM2OF7Fea7xHogNc7/4OgH9xIvS7jH3y0zyIpNh0On
	 LGZEXdtQG8/WOg7QVRGen8ZpSY27HLATa7XxTA6xfKgoEvopum/12uGjVdnC8fRdYGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796228373;
	bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KN6rSMo4UOg7dHn84TLMu7wtbnpVwqaVEEItlIefy8mpi/WYAAH+tdhybthH6uVXI
	 zvuIiz/bZzjBQJrTZHqJxiWMJbUCfp+g3twcwKC3v2Gb8Lc9dnVl/wKOxokGxqEU1y
	 lkkWJn+Kcg6yNSU1PWubh9SmEajZI3ReuAP8z5nYqrIFnfgucbmiYKYrSsVew7yFUU
	 OFos+NYIzsi34gtUwYF2jV6N6j3AdZd5wrdMP1b8wFg60aNHV7lPQAR09hzOz0sKSw
	 ZPXPUvvmmc5ddb+155zEJ2fg56mSVBUNxXlrdrNeHXESilH1VVxYSv7AzO+qYlT4EB
	 QOFKVwJHoONtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 893104064A;
	Wed,  2 Dec 2026 16:19:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A46CF2BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:44:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8AA8960719
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:44:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pjsTh9zz1UOZ for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 13:44:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F97F606E1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::730"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::730; helo=mail-qk1-x730.google.com;
 envelope-from=eric.curtin@docker.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=docker.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256
 header.s=google header.b=df1GbjZD
Received: from mail-qk1-x730.google.com (mail-qk1-x730.google.com
 [IPv6:2607:f8b0:4864:20::730])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2F97F606E1
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:44:21 +0000 (UTC)
Received: by mail-qk1-x730.google.com with SMTP id
 af79cd13be357-9496577d4c4so1463569785a.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 05:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=docker.com; s=google; t=1796219060; x=1796823860; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
 b=df1GbjZDK7MnnyU3Occ+OPWGoVHg4LdRtr2Tyx2a+JMeFVuQTb/Lt9hMl/2L5SS017
 64J2fvMH4sBkzdg/vGHw4DKl65Oh3hXeJCQKuScGLeSiSR4fymQft73zPVmk8i6l/67C
 7FN3LlfZVPd/9s4wmOawPt+nLxdpHTbYo+QB/G2FMpoZyEJVVpzM510XdeyVuWExBGlt
 9FA0pPCb7aVUuEu7gc8RzjK+ivP4/7W867GvVDV8hrpm0wUT9Pq5wXEd56KF+//lPNzB
 H8jVck0+NH+6KT9fQICiRpd1OefrA61SB4SQBUyI/ZgvsRfHBzFNV9BIyu/5O4pCX//k
 x9Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219060; x=1796823860;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jnSrDgCRV3lYubmrhYN3FV6KS98GfF/SCo3oBE7GHLI=;
 b=xBCFVteq9aYD2WT6rEz7X3IHCoSOHwdCrSDBfmaBz4uXrWo13H0Qmx/qxBKzGrftuO
 BeZT9QvjO9xWTFvaIB2EUR5InFzChrElsIMwZRkg6gcpwLP7XmSXtq+7YIQoMnqyVvKM
 ViiHdwF2mz3fQdvMOg9E8NnCBrqvBXkcuo7I9h9Ue7u6j6Nv7u8mrUPN756p0NsN1s51
 jZPP/jH+NE1Rbvr1FUouet+D6URpJyBEDtcafnIc8csKrcN4TJ+ZqHBv/3pDgaXvACJx
 C1o8mdefyRZ5ReypyOu2UXII1bJsu3+Yob5ar9kHwL5t1UAteW1IG3FIlARELMhVyqWG
 fywg==
X-Forwarded-Encrypted: i=1;
 AL+hErFWbPsovge8pUPS3EmGCxDmXSSsKNUDjkDU69VJg/myoZgfNXCjJrJ1o+Q6zhwgnkoAGPopXGzOw8019qUeZuQ=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/rntbkodxxcBdF43v99cKjjdqNE7tcHQwli/Aq5cG8XLBLsvFA
 +oI4Xiqgvxs3s9kw2SpC17kICz6G31SFCdByTWnwcPSlFBcC0RwjZXHspUrSF0sIBpUHA1SIhiZ
 gEtzYP8s52NxAUa34ol0t18Mn4QSJvxH5u/U+cNIAwg==
X-Gm-Gg: AZFdTZeOJ2P3BC001h0DOyn/uzz8DeXtL3IXkSD4++cM2mCcLFMtcypKSTlZFQ4DU66
 7BEycfwE2fPQZqtQBNyeiKFlBjUWqQd7efHHsbqv8sAbgir50hzTbMo4WzW9OBdzzpWeQXAOiFJ
 dj20cuVwn3d5JuierD0FGVMTzMW9OfhBabt1NwFy4m80GLfZR7ilnmuPSh1IO6FG3SsxLw8Md1c
 K3tK1deSYJjns7KoZN4k6jsyp1BQHk6vuONtKzSeScZs08cEZJUKKuWcxQ9H5Xosa8ma+K9V554
 O6y3IQO67wjtYwDqVumiJpfiyl+0r5KcjtgRQD8fvDj2+KJOYdE5pczyatlIqmIJVehsBp3OMro
 TlzHo3CsoSPwjOkBUJgJw6PAFaYJG6t7blwDlraJYNp/ylQa8G5XuT3I+d++dbzwWgNjjvQ==
X-Received: by 2002:a05:620a:1a09:b0:93f:22af:ccdc with SMTP id
 af79cd13be357-949b340223bmr7157805485a.4.1796219060398; Wed, 02 Dec 2026
 05:44:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
In-Reply-To: <aw_jWZ_swp33wzh7@gremlin>
From: Eric Curtin <eric.curtin@docker.com>
Date: Wed, 2 Dec 2026 13:44:09 +0000
X-Gm-Features: Aa3M54oSStCtf0fr_ZCIJRFm-L9c-4-7fpSwYr_5KTl-ubkqjftmQXy5q7qEtfU
Message-ID: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
 Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org, 
 =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Muchun Song <muchun.song@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
 Richard Cochran <richardcochran@gmail.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Russell King <linux@armlinux.org.uk>,
 Samuel Holland <samuel.holland@sifive.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Gary Yang <gary.yang@cixtech.com>, Fugang Duan <fugang.duan@cixtech.com>, 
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
 Magnus Damm <magnus.damm@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, Guo Ren <guoren@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, linux-security-module@vger.kernel.org, 
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 rust-for-linux@vger.kernel.org, sophgo@lists.linux.dev, x86@kernel.org, 
 linux-coco@lists.linux.dev, kvm@vger.kernel.org, bpf@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-csky@vger.kernel.org, 
 llvm@lists.linux.dev, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 9:36=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> Obviously NAK to this, and everything you're doing. Stop.
>
> On Wed, Dec 02, 2026 at 03:17:36AM +0000, Eric Curtin wrote:
> > From: Eric Curtin <eric.curtin@docker.com>
> > The patches here convert RDMA drivers. They apply on top of the core se=
ries
> > [1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independen=
t
>
> The 'core series' is you taking somebody's previously submitted work, fee=
ding it
> into an LLM and putting your name on it.

Could we avoid telling fibs please? The previous work is attributed
for, one of the
places is literally one line under where you left this comment? The
previous work, is
also 2 years old. At some point it should be ok for someone to pick up
and continue
working on a feature. We can safely assume I think, the intent for the
original work
was to iterate on it and get it into a mergeable state.

I'm hoping to first iterate on the original patchset from yesterday,
pausing this one.

>
> > of each other. Patches authored by Ryan Roberts come from his v1 [2],
> > updated for v7.4-rc5. The full tree is at:
> >   https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2
> >
> > Testing: allmodconfig with the option enabled builds cleanly on arm64
> > with all of these applied, and the defconfig kernel boots to userspace
> > with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
> > this series is not otherwise exercised on hardware.
> >
> > Tool use: these conversions were prepared with an LLM coding assistant
> > (opencode with Claude Sonnet), driven by build errors and followed by a=
n
>
> Sonnet... *shakes head*.
>
> > automated review pass. I have not hand-audited every patch, so please
> > review with that in mind and tell me where you would prefer a different
> > approach for your subsystem.
>
> "Please donate your actual human time to stuff I got an LLM to do and do =
not
> understand."
>
> >
> >  .clang-format                                 |    807 +
>
> <... 12 MiB of text ...>
>
> Sigh.
>
> Please stop with this, you clearly haven't a clue what you're doing and w=
e're
> not interested in your faulty AI slop, thanks.
>
> --
> Cheers, Lorenzo
