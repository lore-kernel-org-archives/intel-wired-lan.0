Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B16606A334
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 12:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Uu697+Js;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO8uiKWN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 471C9616CA;
	Thu,  3 Dec 2026 12:51:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3QLSr_f463Jt; Thu,  3 Dec 2026 12:51:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58BAC616CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796302264;
	b=LETh9+8aGCKcedjQRvwZeU2PDqnF/yPtbGUdhAEK6v71WkSe3D8jlveWttMXGH1sHLlO
	 Zcj1q2qYlhNFXT8T/zELJouIO8Y306Cd7KU3nNK51UgiyezpHCuvS5+W1iKlUwFZQN+k5
	 hpOfHw7253GJ2jmve5zR69jVykfvNkNjg3f4boZjEKkeLnXzxw15cNaVFRG48DvGURmHv
	 SmGsB5ZDwe4gFFP65Nnmgbqc+PQmwkzUGd+2Q6D1kTS8xXXnd5fiDqRVBEBIHDCH+0NSk
	 EtBG3pxXpAYOfAj9vztg27Y5H7jyzLaGlvgf+Hqh+Vhjs/wd/e+tjx5YffI65PwFOkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796302264;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hwylzoMhorBfryCl1vhJiSGKfIwPP02z4A6pGui1rx4=;
	b=DWhBy7CjcvYs+g26CEeZiRSfm1m+viZVLyz4EmK3slh8iiPAGHblYq5chlQQ/eow5unv
	 SfOnMwSzE9CrUUcKTvkOVYOEHq8mKcUGkWDRTL5K3CUW0knK9mMJYLpkfWzkjbuWeR/ha
	 CVBf+CRk5Zf+qVin9iBhwXo9BV20/T6eFjR4k9dTmQ5aWoB7KeMkS8axobFlPQJ+Lxoy/
	 lbzkJyEvQVzIAKVwshwDYl09tBTk95vvfe7zRauDAr8jSCN8uhFo+c4jBbvbIZE3l8a3K
	 Dk2iPkWrSWottcJtRFeiLVT+w/6KrvBv0IGPBaNP3kULQ/gk1DyS7WdQWE1YOLGHzSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796302264;
	bh=hwylzoMhorBfryCl1vhJiSGKfIwPP02z4A6pGui1rx4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uu697+Js/vAfg1goAI7OJYnGblnHhbFREx2SsSgPjU6SbMcvSqsjdButiXlkFIaqE
	 VzrOj0id6F94cq5LKl6Ljp+4ca00eF1Iv43QeVT1lvpHOTat8IPauatwB7faupg4Lx
	 xnWOoKIKAvWnssSJGR0Wv5Smeu7xZCKUH0gxt133YOcOb/ib6ENJEQgwXTzPNQaGhP
	 URxaJbS7xVKq2iauPWsyPZz/cMdrYv9ZBuNQ8FI1+rYU0Tq2vdbssbYb4NseYfsb/+
	 pDDx0wG/rNYzszFmpHub0bjfK1+v/hxahq/wCAkBfcDgNnSnivk97eI5iVAgtpcWkI
	 EtK8ZIkMulq2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58BAC616CF;
	Thu,  3 Dec 2026 12:51:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 28550109
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 12:51:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0EE7B409E0
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 12:51:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CzE_I2oCc5-J for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 12:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 998AF400C7
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=hawk@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QO8uiKWN
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 998AF400C7
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 12:51:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CA8F160F0F;
 Thu,  3 Dec 2026 12:50:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0FC11F00893;
 Thu,  3 Dec 2026 12:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796302259;
 bh=hwylzoMhorBfryCl1vhJiSGKfIwPP02z4A6pGui1rx4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=QO8uiKWNrcaAt0H9pDlJ/+yvEhy2w07wkfUHg/Y2FUnFAj4QTHpjpYpOOBDzA5hGf
 NVVsQMH2CR7+FEwCF4cCOf4gmfIKGdQBrshUDlG2GndxQYhKzu24s/Gi7MZvySWcVW
 mO7QnJYkWfC+WgwKNCqeUX6I6CuUJEm1DcUc230xhHpTD9YGuoT5V7Eg933gqRpcu4
 uOpRzMpOzRr7PTdQKffCHzTWBdlWQyjCe9daG+k5tdPmhjMbh1mZGj+kQw3aAEUsuU
 xLWj9cds5efWxJDX0mi5zIJeVCRIbFdFGZtQxvhb1wdE3y9v2I6LFbQrqqnSN0/2UZ
 CsDjZnY1dQEcw==
Message-ID: <f4bc8388-e4b9-4451-bbd1-9f5d0a86256f@kernel.org>
Date: Thu, 3 Dec 2026 13:50:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 00/15] xdp: add SKB core extensions to keep RX
 metadata until skb creation
To: Jakub Kicinski <kuba@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>
Cc: Stanislav Fomichev <sdf.kernel@gmail.com>, bpf@vger.kernel.org,
 netdev@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Vladimir Vdovin <deliran@verdict.gg>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Donald Hunter
 <donald.hunter@gmail.com>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Tushar Vyavahare <tushar.vyavahare@intel.com>,
 Jason Xing <kerneljasonxing@gmail.com>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Madalin Bucur <madalin.bucur@nxp.com>, Ioana Ciornei
 <ioana.ciornei@nxp.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Chris J Arges <carges@cloudflare.com>, Jakub Sitnicki
 <jakub@cloudflare.com>, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 llvm@lists.linux.dev, kernel-team@cloudflare.com,
 Tianyi Gao <tianyi.gao@linux.dev>
References: <cover.1794281983.git.tianyi@cloudflare.com>
 <avOvI8xrHI0dwyHj@devvm16445.scu0.facebook.com>
 <CAG4wq-egD55NZDw+OKVKTKN2tQJ9oKEC504wFv=xoMXyJ-0z4g@mail.gmail.com>
 <20261115113902.4834dda6@kernel.org>
 <CAG4wq-dhd5a5zxQcSShaKifYd2z+pMpHaCYtZJRX1QCxEH4dfg@mail.gmail.com>
 <20261116142710.347e8571@kernel.org>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <20261116142710.347e8571@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/16/26 23:27, Jakub Kicinski wrote:
[...]
> 
> The question is _why_ you use it. Let's leave the cpumap case aside,
> you provided no legitimate reason why having an XDP prog in that case
> is a problem. With veth - you are right that attaching XDP causes
> problems for pure skb traffic. For veth cases, however, there's no
> strong reason to delay the skb allocation. Hence my question.
> Why not let the driver allocate the skb if we know that the
> redirect target will need to allocate one, anyway.
> 

The reason is the same for cpumap and veth: we do not just delay the
skb allocation, we move it to another CPU.

In our RX-pipeline setup, the RX NAPI CPUs are isolated, and we keep
their number small. They run the NIC XDP prog (DDoS drop, decap, load
balancing), and then XDP_REDIRECT the xdp_frame away. Another CPU
allocates the skb and runs the netstack: the cpumap kthread, or the veth
NAPI threads. We run veth in threaded NAPI mode in production, and we
pin the NAPI threads to CPUs outside the RX set. So an XDP_REDIRECT of
an xdp_frame into veth always moves the skb work off the RX CPU.

If the driver allocates the skb, the isolated RX CPU does the skb
alloc, the receive path, and also the free: TCP and UDP free the skb
with skb_attempt_defer_free(), which sends it back to skb->alloc_cpu.
Keeping memory allocator work off the RX CPUs is the purpose of
redirecting the xdp_frame:
  - During a DDoS attack, these CPUs must spend their cycles on XDP_DROP.
  - Page frees from the netstack (for example TCP ACKs that free TX skbs)
    take the MM zone->lock with IRQs disabled, and stall NAPI behind
    other CPUs that drain large batches. We see these stalls on RX CPUs
    in production.


> Since your patches are not a natural / clean extension of the existing
> infrastructure - we should step back and make sure the use case is
> practically justified.

We found this gap in production testing of our RX-pipeline setup.
After the cpumap redirect, the skb on the remote CPU has no RX hash,
so GRO cannot spread the flows over its buckets. veth in threaded NAPI
mode, which we already run in production, has the same gap. There the
lost csum status also makes the netstack verify every checksum in
software. In both cases the skb is built from the xdp_frame on a
remote CPU, and the RX hash and csum status are lost on the way.

On "natural extension": this adds infrastructure that XDP is missing.
An XDP prog can change the packet (decap, VLAN), but it cannot tell
the kernel which HW offload info it changed. You called the stale csum
after a decap "a known bug" [1]. The kernel lists the same gap: the
"currently missing" comment in __xdp_build_skb_from_frame(), and the
"In the future" note in xdp-rx-metadata.rst. The open question is the
API, which I answered in [2].

--Jesper

[1] https://lore.kernel.org/all/20260722113525.34092660@kernel.org/
[2] 
https://lore.kernel.org/all/b3e67ffc-5610-4598-9291-ee0264983a4a@kernel.org/
