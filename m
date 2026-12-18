Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94252606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 23:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=c3eVuz1/;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FB4gOde7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69DCF607D4;
	Fri, 18 Dec 2026 23:41:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DQWAjU8T_kEa; Fri, 18 Dec 2026 23:41:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0D8D60AC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637297;
	b=DiSckgV5eftu5zR6zjo9EuvPiDTZDNyXGkG4DrcAeQ+AipZZNrH6XwKpHkd5gF27SK3u
	 Wce9KaiUIdnWC/smuPGrAuemmxOIvb8IAzlSvjdTiK2FIWHqu2qs5HC9l0uTZMp8Pe4fA
	 eIvx+Q+BCO//HJkFwObLK3MNUcwzS/s7kYzk30+Fi4rX7qI3nkDBANvzxI+tUg+qi1cJK
	 QOaFluwv0C4uRf0+ogxoJhiFIiV08dh8xJfFFSSb2edPZvmOXONchCMZkRAXmKP9Piemr
	 DRBAInmTLdIuKIb5lkMpvvif68ErrQtiozuEamWJ+gGempl9/s0UE4HTlM2BVWuj9Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637297;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
	b=WdHbNeMVx+EpoAeUfHkcLTIPDgGxMZoX6v554SdRAdaNqxC36Vki1aiybUB4yv08/f+z
	 KNgwM0lvruvDaMZJCfPaZ4bt4Z2Hvv3TLJiWFrU1BK8SMGSyppVZOqkientRw7ZTXkP8R
	 VnJ+1PAKfCceEWtPSdAlJjir1L/fsiRx3oFzM6FqFBoiJHKNN09vOclrWpo9hUzmYtNgs
	 XA+ANz07l00FvpNv69MMnax1E7enBAli6mEdiW+etrlWIzeghq0PbT96RbmC1vuX9oKBN
	 ofsQKsSKyRScbFKbnkKhGteZKZlNBOGeQmSLgsl5RtZ3UjyVOA4y4QxF/wvyIp8osqg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797637297;
	bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c3eVuz1/oRS/gJfMx83rrZHuNBJnuJq8h53FXzZPIBLRZMf7fVvh47gb6VQTQJvRk
	 KO/RlSLFJP5Cg31eqqWOp5KOnYMAq6uiDPsFtEzu4zqsYkADiVWXBwWw56Zed/dQTG
	 LwdqGCTq2Mj1YrPR0NOIEhpOYilm3ZizUKxpYGB5ukekR56qrQ8CIdaZbwoARPYQ68
	 bViNZNMmIiN6A5ZM2VNEqScV67XE6nRJExIHkQO8GqEhjtNjYYiaIpmlcyQHelA+na
	 fuHW87guh0KFamTcTRUcQ6SshnlkCRf//teHyU8vyhXvLyoQdFqNpBa6WjWAh3/Bor
	 DZ77OUDUWfvKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0D8D60AC8;
	Fri, 18 Dec 2026 23:41:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D5E4DA58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:41:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C6F714008F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:41:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NIL1412MuUa5 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:41:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D648840070
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=joshwash@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=FB4gOde7
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D648840070
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:41:01 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so351150266b.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797626459; x=1798231259; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
 b=FB4gOde7pKm2OmjQZ/df97oDHX3YwBpCDHodtaRYI94RY+3CMAnnveU7YLxXbMxjvz
 hQ71XCxtAAMlX3P/HInas9SMbDT/b2W4mpZR8GBzmxGUGU1JqlFI2WQOFVBHRG2yzhFw
 2ir/daG8pUCW0/v1aDHSC/qre/pihxNjixj5nZC7mJ0/Qxf8dUgxXkWAQi/2s8JLt7s7
 rqtA2MBVytTttMatS/+JV7B7GOAxWqfFkKSjlhY4whjuXLYLMCOGNSOCYrN/hjnUtB5m
 BEnQ4J+7thPrdMd0cj7LUYdYfYzo5MVYs50QjNT5Vq4GY5zGFsf9zfBI1Kh7dqwqA5Hn
 DsxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797626459; x=1798231259;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ukPOtjuiyx9/7r4g5BevMN0+otakqwr0srhLeLX1uF4=;
 b=zaFVfS2K2boCN3gtMZfZoYHZ2c3CIYzYs2oHGJ1oMMdHjFVffFyIaIe9MXOEP5pc4N
 3K4Qe+Ntcn7sLV7aU9HNuTpcnhDNlocd0FvjFjTBZCoGATzHaj3dXrIFg0JZNbnMwXaa
 CvdYz/uknYxXaswpBOZ76U87kxHUSJzG7B+JLYtwXd4WhCfn5uYpblF+n5KLk/OJQM2E
 vt04m8jk2zzIHstOvHIL8SEiguBgVP/Een/O11JqSeSA53fgy5KFDITou00iFohMwOUY
 qFgNhAI0R86N45HTpcK8/EHeCJ4jZkMg69+ABpGqs8+Z/34O0bLosS3oDmX0awZbJXyo
 8OaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFOHRcd/C3fIVnlUXyKfkYd8JEGdG/+opE2LjdEnD87+IxMPNbPnYfLkOt2H7elgjYe5m7n17l91NNfPxzntNE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGMblkdsZU9C89GxXsnV/C3zdy292b2GVx059R/veDpNNOrtotF
 Bfux8Cjg+qfgdhjAB+RN6zJ5rAUB/pFmt5qvf8FsxM74ppT3FJFM4Q0AzI3eg9bxTzWXno9IAM7
 5AD52bys+c+PWPRg9UYwYvOfHYDhdX8OpKzDLeUls
X-Gm-Gg: AZFdTZeHf7vZuFbbr/sytI/UMAaSbCbCQm0dY23/R+L6/TCo24CGmuVxSpaWYi/heBn
 qeHciq8DPr5rrEyyzYg6Efj5YYbQpkAFhFhuRw+OfX8PH/f+rhpFYHeFLyzFxzIbnLJ9zjtHOyq
 aOgEYMO3S9RrNJnc6zz1PulxsWA/UYmFGC2PKT4Pr6JeMIL4X8MIXh20kFNHQpNCs48aXwB3yhj
 /gSTTbn1TptevO7rNVaMeykWFE0Njm6Y5dvx6KzFR4FSR6d21lRKxbnw5Ovk4VwtjCUUxVKXCZk
 UbKeIyoHuUhBwu2BQluoqcadpMWvhzH5gTqrSxxz5xOPZ+V6Kwai7/VS4I+gjHi0yDMWsC6rZca
 Mco2bzqfX/8TpptcmmP+Y4OOqvDdm+qpafy64cTAqHejgA5fexZFcewr/K8E=
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c56a3525c4cmr482539466b.12.1797626458753; Fri, 18 Dec 2026
 12:40:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology>
In-Reply-To: <20261218202953.3275-17-gsmecher@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Fri, 18 Dec 2026 12:40:45 -0800
X-Gm-Features: Aa3M54qdIF7fx0d8V-H2zA_N0CmSf-9iZ_qL1kn4ylGu54wzOKchSLAkl21lUu4
Message-ID: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 12:30=E2=80=AFPM Graeme Smecher <gsmecher@t0.techno=
logy> wrote:
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> copy is leaked. Free it.
>
> Compile-tested only.
>
> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for=
 AF_XDP zero-copy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..d40aa660325ea 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
> +       /* With zero-copy, xdpf is a copy: free it */
> +       if (unlikely(err) && xdpf->mem_type =3D=3D MEM_TYPE_PAGE_ORDER0)

I think using the mem type here is a bit fragile. It is mostly
coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
its own problems, as pointed out by Sashiko in v1. I have some fixes
prepared for those synchronization issues, but for the time being,
perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
cleaner?

> +               xdp_return_frame(xdpf);
> +
>         return err;
>  }
>
> --
> 2.47.3
>


--=20

Joshua Washington | Software Engineer | joshwash@google.com | (414) 366-442=
3
