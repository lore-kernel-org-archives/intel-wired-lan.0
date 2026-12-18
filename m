Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AC9606A339
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 23:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=I4+gjsFm;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gF3G41VR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6585A41179;
	Fri, 18 Dec 2026 23:41:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qBdIYenHKIuC; Fri, 18 Dec 2026 23:41:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A41C741182
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637298;
	b=ga75MtoB9bS/l5ecN+4FGdxIjq0/sMY52JAnAH8V2/gcm8mCentsYSYzRmwD7mh7e8RX
	 sU0lK9vhUQIaqQSYa+Ux2XQin76Em6oy5UWGz3uKHc8sOTTjvH1fFkshtjjPryiGXjxb9
	 VXMljosJZOBu2brbGcq7BWDEwDEj2xzGyNs3WQceYu3gt4BjproHUAV2raI2VoST+lFf3
	 LuY4TO7unnudNT5RNh7OMIu3iW5l77wkLJdF7l6OYPVaqnUbGmQEAM6yUjYfsmSlG6nGw
	 M8NAmj7Dbk/q3j5I02rNJJBJnP9z04Klkd/xFiAxtBpL+HXVIPm1d2ZV7I0uzyLm/Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637298;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
	b=CVZrX2cRSpzZh8IlCWo0vTtWfgC5YVmF2ftGmp752OpnIwGhtzD9mZMRI3VUxUVis/53
	 sBaesm3cPEerrPcLaADiuyC+CMBg3k7ZtOOc6V93dfD9p1VMeRl1I6RtodZlo20dNodOJ
	 KRAkSjqb3tfMV1WgAlzRvGst2oGFuj4oi0Wz36pNOgwu/Cot3dj4ykksQG+eRR4m22Qce
	 wCV/73CP/0DUXC5d/G1IB94xBb+ozcYO+MXB+4S1/qXzIShbRksw18zid1vTFx58+4UtY
	 6QOgGbfSEdMe65xKwWJUmb4EpZpgAZZ2aN+IvN4fTH4FVV/ss6JLMroJUJQaw0zPLMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797637298;
	bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I4+gjsFmqfOsp/HZml0bWF8WpD7OIR8rIkerjZJ1SrEm4NGsO51QsXCm94upO0J6j
	 E1aDfxOvvOh/tzkzL7eMs00zg5liQLZvfSbLRfGN8tsU6bjSP8BAC0Z/cCdnQuMmKT
	 dNpCihgcb6go+NiXz/T+j6I85oQzI2aMWaA9CqwSMj99q2yRKPKSvZGs+IBeOXRLwC
	 OAdmz/P6agwfJDDnokQUTeVGkr74dp4/1hVFUiFbFi6eE9NTokKeAiTz8PF8OOsnV8
	 HyJD+4bsZKU5XUAeNZhinP6XR/3SfXlv90Jb2FjvncJCi49bNiMDY4VH3CmNka33AE
	 yXiCVhh7EUYDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A41C741182;
	Fri, 18 Dec 2026 23:41:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7879630A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 22:38:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5CD81823F4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 22:38:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PH5Vf4NH84J1 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 22:38:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 512A4823EB
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=joshwash@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=gF3G41VR
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 512A4823EB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 22:38:22 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so347273666b.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797633501; x=1798238301; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
 b=gF3G41VRRxr2zM8RE5pKserHsFzb1QP1OSJ78nhyo7nlc/x23Icaqg61u51shBAiIK
 OP0b15Av4wfo/AFBAskTdgjcs6tnYuQ+pjnusrooORoq9wRgCOgBlkYNL1kFBZwgkVMW
 Wknr7nYP5E6OC0aKC7MZ5L4y0RC7ppjpAP7k3n5V8vPJxP1CkfQ+2qgvr1uuv44GCEKr
 EF5iTc65zZIx5GGDtmF4Jrf/mDQJsEaL5bT+Qp8VMZbw6Q/X9UbYiXa0cZ5mzBOB0OfE
 lfy2HOtGlWV65UNfmfQ/ldr4cln8ypGWBz92KhOvTjWSzbcSN3xMI6cQwRDg/6RjOTfO
 lDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797633501; x=1798238301;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7TkCL2Fp/TbYHA73/aPIR9cIr8rstoZLLkto75tSJMk=;
 b=G/KHOGOh0WHrVIN6tHoYwLFzcDxinHBEQqTRMbXj2MtHSeEzv9EQTjpnyk4y/l8/Sh
 ORxMtWIDFrAJYSpFduMd81xhVx3StmLU1ukFdUykMlgYCljIlA0ycn2ZOGzwg6Gzajzt
 Y+kmwAz6pzr8VO2tJWpwokrURshQlAbde4y/a7lXduvSL9fJrYvsPnB1gRPkq2RXOCKO
 59AASpCr3vqguZx6TAVxwey5ybQx1rAaWnD58TeVIOTta7AaK3BdJbF2VKCTYkNPcIvd
 cy89ekx37z2Q32O68l0At2YWJjvix0u/uPSWfVAbb82utwPTAJFuRc0VcBvhTOZbYfdM
 eCug==
X-Forwarded-Encrypted: i=1;
 AL+hErHx9E5sxS6P3fqI5iYQPHQALWHTxo7BZ86AZPrpQWztZnUazG6y4Te7Bn2Jkd19wDpdL50AjcQLXZsMb9NOLc8=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHfNGyf+EGgyzZ6425iLeOmVknXkPqrkWNpe7cm13DAGokNU4lq
 p6vyHZ4NOhjv7nbFxaSy5XDncW48+/BFocED0PFGAtTWEKhuxsMHkPxuufpQkzwwNndnYdnPgws
 9Bl7dpdDMCOPY5Cxundt7B/lb8NyX1kW17D4oakSR
X-Gm-Gg: AZFdTZcgP1YCOmvA07VHJmcZFsUC5fx1za1FwYrqXAPvacmZQXhj/U2BOFwk85ZaEVP
 xcY1CMh6lZTfWfMgj+rvP7THqwRqiTO6YAZSzX89X1a+E8dtZTisaqXTawBcv7jVDSU4Q2zEsxo
 pNA/MB46jdV9t6qIH6sZjUoDoTpQpcdxpSbFCIyRgestFbdzmLL6ewReXC2x6wmM73cURlyXsHw
 gFmGNHn/OR70RENNz98GsOvICrMdw138tXbwvMzXxnaNMqaWZMX/Ke6qHs0rRZs86aCdrlo1IKI
 Ndy8iePHy93QxsYaaY7sJS7Q0CL1Qj5fyvsXXyxMh9cdmSuvlixR3yw0hifl+W6gNV146uX1kAO
 vkZyIRPjEihhNxI0YJOvLkZAuP5chKSzyh1ZFWlcQK3mrjRdbaGB7RBtq4sugcUpJ9gmt/l9diL
 BIcHTeBplKqbrG
X-Received: by 2002:a17:907:2d87:b0:c52:bd88:642d with SMTP id
 a640c23a62f3a-c56bfb6d85fmr291381666b.22.1797633500459; Fri, 18 Dec 2026
 14:38:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology>
 <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
 <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
In-Reply-To: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 14:38:08 -0800
X-Gm-Features: Aa3M54p6g9ZKUF1CdR8Q0ygWBUIW7eA_H8ATJyLv1tuP87dJonVE7QMAqatzpyE
Message-ID: <CALuQH+XfxgszxL6DtGekQtCace0cs=HamAEKLo4TixjxMQoETg@mail.gmail.com>
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, 
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, Jeroen de Borst <jeroendb@google.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>, 
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>,
 David Carlier <devnexen@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>, 
 Philippe Schenker <philippe.schenker@impulsing.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 18 Dec 2026 23:41:36 +0000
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
X-Spam-Status: No, score=-23.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 1:22=E2=80=AFPM Graeme Smecher <gsmecher@t0.technol=
ogy> wrote:
>
> Hi Joshua,
>
> On 2026-12-18 13:40, Joshua Washington wrote:
> > On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.te=
chnology> wrote:
> >>
> >> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new pa=
ge
> >> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> >> copy is leaked. Free it.
> >>
> >> Compile-tested only.
> >>
> >> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path =
for AF_XDP zero-copy")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> >> ---
> >>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
> >>   1 file changed, 4 insertions(+)
> >>
> >> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/ne=
t/ethernet/google/gve/gve_rx_dqo.c
> >> index b4dbfb1ba39b0..d40aa660325ea 100644
> >> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> >> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, =
struct gve_rx_ring *rx,
> >>          err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
> >>          spin_unlock(&tx->dqo_tx.xdp_lock);
> >>
> >> +       /* With zero-copy, xdpf is a copy: free it */
> >> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER=
0)
> >
> > I think using the mem type here is a bit fragile. It is mostly
> > coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> > when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> > its own problems, as pointed out by Sashiko in v1. I have some fixes
> > prepared for those synchronization issues, but for the time being,
> > perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> > cleaner?
>
> You're right. tsnep already does this, and both gve and icssg should do
> the same. I'll switch over in v4. Are your synchronization fixes coming
> soon (and should I wait for them?)

Yes, the synchronization fixes are coming soon (there are actually two
series of GVE XDP fixes in the works), but you shouldn't wait for
them. Since this is already out for review and is touching some of the
same code, I'm waiting for it to be merged before sending anything up.

-- Josh

>
> best,
> Graeme
