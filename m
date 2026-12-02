Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11A3606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 16:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BN3QbwF0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L749KHoS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87FAB4069F;
	Wed,  2 Dec 2026 16:19:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZJeH7cybslQI; Wed,  2 Dec 2026 16:19:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FA1B406A3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796228374;
	b=pRqOqI0ICk3iHjH/+3GzQ1XCj8xanxVUqQxh0KloSR5Xm5tjGRMMHUt3e6O5gMSC3V/B
	 y5RLq1q1Z4B8FbvlR61S2hgfdIY7F7dI4/Y94eViT8XZ3wHJjt+iQwkvXlpxwBBIaQl1V
	 lZGdfxTTej3/n7Zk3+SsU1KBYIcgGPBVNgkv9E72MMWDTegOZ0PkqxpiF+z4yeKUNu6cq
	 frbX53fSTK/DvNtRUGdK+hF6qLKIG+pyTv0kcZ6J7TdoeOHHX05xa882T+3ZaHp0ch1gR
	 8d88wLKjT/K8zOnbZ3d8AuLlEvCH6IW4g50AJtl9IoaIjdT7Vso8tz6oH6Fc9fB26wQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796228374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
	b=VqxqE0A4DEf0AuDS/+kRxImmr/v797+Y6D9ZbUmdHZxRdtF1sUOZKLvLoYv2GRLcDjOm
	 dz77YMXncKbFR0CsYBboA8INEAJKg9Mc84POvLOkN72EiMzEdWLXTBkgsyXT8ksywdf2m
	 o1s7bXIiqCOVEv6Ap57d8p4lDMBXn6VcCodlfipjtDwfTKZ+qU2SRsLk7aoQux3Spi3ut
	 K26QYbdpMwl96/MnhK2ireLxxZ9lAkENCZhAnDYAbSFpYZWy65rGIdweicHH53cPWkmTn
	 ycSUpeunF8RjmXyNuMyT5HJo+SkMF8FqvxdlJcbIjUU50aUZ4os7hKczwUu3R3KQs/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796228374;
	bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BN3QbwF0dED+9jPvATpHBgZiKG1mgjunQB9IeKUj8Is5TWFNljSdD+T3GevLE7q2B
	 pEfg+ip0T5aZMc/KwmJj3hCrwoeR78vQdPnZE5ByZTn82CU0eGHAg6SOpTbQmYelp0
	 udWj0KSozNKlJH6QuKIVvo/YiKoSqOdNHr6tXJT38GaD9t/Um/k48XVMG8ySiILjoO
	 oAIkn/8vxfZpnrz/NaKg24lCbTIDk+k8KG3+uPe2aDzt+sQa+U0KZbgUFgFQH+JALI
	 MxVzU9YCr/P9hQq4yTF/HJxGCALwU31M2yO/eKZkdOUVMjJPXplVmNKzZJZuYdzALA
	 CJ7oo/GOePuDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FA1B406A3;
	Wed,  2 Dec 2026 16:19:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D56032BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 14:20:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D2EE9401D2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 14:20:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tEmr2D4ckWe2 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 14:20:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 27A2D401CD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=L749KHoS
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 27A2D401CD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 14:20:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5662244118;
 Wed,  2 Dec 2026 14:20:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA821F0089F;
 Wed,  2 Dec 2026 14:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796221242;
 bh=K8gWjOHAJgKmos0r3nUQYaw7/zsEMthr5GdvdDiGaEg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=L749KHoSNefoHp3zNzAIRUxUkKQIHDYMfWz+BQREqNkyUuAIvLM+VAJX0zzpXAaOF
 pK8YoP+jHBmwcQeaXPAeI0sFSHefEYjgToS8BrHHPMJEoSwpX38CgPCBmsTaEJ4J0k
 qfW7XOrI7jV4mB5hlLnGNJ/K+P9A7txFD+HD6hX+34hSRi4FDRpgKXKSp+aTcOUHwA
 j6GT6T/7o5plAZ/6Vp0htBLKbHPsygrsn9wNwvdZw2/roMM6+oEABk+eRALlo/seFH
 sK0jCYDR3onXcAUEFl84g9FKCDhTki3KR0M2q0XpPQSWpIO/2CZTh770ppngji2wmM
 s4JuVcyM9TUnw==
Date: Wed, 2 Dec 2026 14:20:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <eric.curtin@docker.com>
Cc: Eric Curtin <ericcurtin17@gmail.com>, linux-kernel@vger.kernel.org, 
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
Message-ID: <axAo7QTXweUmrJry@gremlin>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <aw_jWZ_swp33wzh7@gremlin>
 <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPGL-ufCmU_qk=NQqU9irGg1oLvLbexCKcQt5ME1cXihxKCEhQ@mail.gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

--
Cheers, Lorenzo
