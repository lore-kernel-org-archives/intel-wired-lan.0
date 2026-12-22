Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A6B606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fVXxoRHV;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ND9+ygoY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F99660669;
	Tue, 22 Dec 2026 01:24:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DUbkpm02RVLF; Tue, 22 Dec 2026 01:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F20060633
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797902641;
	b=pILR5zC9geV48p/SfRa7jEJkbC05QotaaoJ7IFmV40BI0h1q6a2M8JtW60xxhQI/e2T2
	 Qdt0960v8LIDtwQaqNK9rBNI0tG9wFMP0C43T9xHCSiKgxRzCwWaSpLGC2rOC+jYXYMpk
	 xLDL9alBGP3in/+wa1jxWhbh9iwMuzOVb0lV8cgie/JPtCvaSyjoERF1oSUeyIRR+vdnp
	 mD6ifeNGePxyLw69q935JlNrpOocj8wqIbvajUwopfKS0beUIPsJZcgfhzT3Z/PY8SXVC
	 UlHwUbg8A4plT2C32YNwtxCkpgeefr7r2UuM9JWJpE+I/Mc/MAuw7s9Iey60EVXQ7Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797902641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
	b=BsB1jqpS5S7oH/7w22iwi890pxoJ+LeU+fhH/4ugyWehfVkUrk23kZzx03LyaReet4cL
	 Ufp04NQj+E2mxMPPwlB4mwsyQDf454H6Cd13ieBu0+KM9G+NCsggeYx8vOvPGlJ5ctehb
	 AWmcQX+IpF8xGEW3HjqqxX9PSw2o3T5QwkR2i4EjPaUivOvbFMtQI1MN57uBMrRRzBgUT
	 rSXDSc0nKDVzTGqM9B1AlBbqzqzgy8WEdQ27pPy5RxEjMe8T7mKUa7gps4KwStLUXMAWC
	 B0tuBgZO4B7uqgLx8uNRhkQNZkOpmqz0HENVmtuv51dhp5n9yPTbyJC/a1WzCduMQyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797902641;
	bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fVXxoRHVYjiADKrNnfLKquKe0miVTM47zj95ipKn1kF8dBMc5fgfdEPyGlZaNY6tQ
	 JWthYOpkD76qYxXqob8VqJ/mYgdrtg6xbGcSZHifYCf/BfGK0neO39ESDZBzZpCVuv
	 On9kIgTGkKfWzaw9DPyw/yE/9hZfVOQaA8TbhOOfq6+TPh7qUwlG0f4jwZ8YhwMWER
	 4fUgJmMyUDqpFMAeh9zOLXz9WyrWsp4gmA40XUmTl2GGTta64hXWOmcBzYHjfFaorB
	 EzmygdnYxZBE1FhIlPjq/eZq34sHsbi/R2kTJA2v7gO64t2CosRyGZgseXoIob0+bG
	 FAl5OOuuHpFSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F20060633;
	Tue, 22 Dec 2026 01:24:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 922F02F5
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 01:23:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 83E38404F9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 01:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 76MK-e8bKAQI for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 01:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7506F404C1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=joshwash@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=ND9+ygoY
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7506F404C1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 01:23:57 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so76098266b.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 17:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797902636; x=1798507436; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
 b=ND9+ygoYoFet8u55dRRXLwOzQ5PFG66w12FHL0dfSBuyMhtcNnzULXba+ovxbMJ0Gu
 jt0ujEglnw+uGM/p0AlNmjU5bR+9CH7bzlsAnQUfKfOW/IT3v4aNedLEUoQXkZ/tVPOV
 uKUeG91EsL19aRrdD/6Bkc2KibFm5/mX9p76Am8J76NZQNfdHk76NUVBl3AzOy0/a5Tw
 N2KrtUnQ3ymr+FCTpBRQDDnbEPILqP/Ct9OsMs4hbp+/Th+Rj6TeEWnZPy5S/XC5t7fK
 QwaAyetd+ZcBtjNZumTjUysU/S1XlwA5xaSs44cEqbLz/DPQ4Iy6HN4AHtJbtl870HSA
 n6qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902636; x=1798507436;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zVGyiHDEB+Bt5arUnLu+6N3VB3ikFHxOGtXWdzjDib4=;
 b=B4lGR7PNfJNThLVbPkdLfpHniSD34vB+0BN/RdaPjMjAW9TngJVsf59cULKz1/uU0Y
 yAogN0qx6fbXH1EHL3VoNiiTntcF9V/RxDrLePBgkPtNQADmQWUqXeWYA/ACnsPU0GJk
 YRP2+8HUWTv2iI2fa7AfUNCJ/D/6vtBRtmSxK/RBcZ0RDGnWS4386GtgpFb4eDChY63l
 iQk1T13/WWt+SVC3H2N5gf+UriuIFTTFAzCqrYFNW9yTT/EC/VH4wKMv43wNGxP61iPB
 0NsV7wbHwnEjd7gj/cDcDea7c8RoYXkUoJcwikcxgJbCRTYFcQneg+WwxAJiNK6lP24q
 w61g==
X-Forwarded-Encrypted: i=1;
 AL+hErGa0jpFy5FR6Ab4Uo4vuOLVZ2+nc86dqYrgKaS0WzAfmhKcGeyZWcjea60JJ4iAPpTsOzVtSouphyum4Njzgm4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHvjSVANNIJaBrWNxxnXr8e0utijC50dEeCr1e4001ibLSM9Sze
 mUuIv8AtQdvZU7WqN4LO/EGK03+xGngyHJ66bxCmbxh4XfLwwgn1qP/PqMyW+Qk+6DXlsvwn+CB
 rw2De2hTqF3yI6aIGzAMy4G2xaDlQCGYYwoitYkLc
X-Gm-Gg: AZFdTZfXkqpbu8XPrOvkAONWqWZzYPLGiVzStW0ZtqGQepKxyE59x+7zNIYAteHc7Nr
 3ZbqovO6+KCe/LkvXHaEjNadgFmo1jFTP7TZMLW4CblxQkv6ld1upb1VTdJzUtlV/6Vs/Dj8H3p
 U+zbQn0K54vK4bhB9lzSFqtUnNCoizmmX9a+/Z2NPthWceaxuqUGAi8e6soXkKCy059nrLNX4de
 OnonlRQ1+aLJnbtqK9GyDTZf+SBfbFcFx+IQM3fMao/av55g/4RaDYpRLF87xrBCxcaYu6u0kYa
 nXT3h7X77be5jFC43zOLdql8RXUdwROiqwH5nUU/27LovSwqtkgcs+DTTqzaAFvg4RCsMKIx+g7
 EEzAbeMSqfKjnLRY9wvXrEabOu7BG+sQ3TsJiX+x2IbsUSD8D+kr2Z2oefEYioURG7ae2KeMAHc
 U96pn7SL+Z8Q==
X-Received: by 2002:a17:907:2d92:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c59ea4957d8mr18378766b.0.1797902635690; Mon, 21 Dec 2026
 17:23:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221183927.15351-11-gsmecher@t0.technology>
 <20261221183927.15351-17-gsmecher@t0.technology>
In-Reply-To: <20261221183927.15351-17-gsmecher@t0.technology>
From: Joshua Washington <joshwash@google.com>
Date: Mon, 21 Dec 2026 17:23:42 -0800
X-Gm-Features: Aa3M54pirvPWRH7HID_bEBq-maXVwpZgVadtepwIkM2CAqY1EFFfSw08_jOaTtM
Message-ID: <CALuQH+XU7o=bt6c1x8q9FmkVRtJaEhmYr-k4wdXkx7RmpbHksQ@mail.gmail.com>
Subject: Re: [PATCH net v4 6/9] gve: free the frame copy when XSK zero-copy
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
 Philippe Schenker <philippe.schenker@impulsing.ch>, 
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:39=E2=80=AFAM Graeme Smecher <gsmecher@t0.techno=
logy> wrote:
>
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
> copy is leaked. Free it.
>
> gve_xdp_tx_dqo() serves both the zero-copy and the copy-mode path, so
> let the callers say which. Use that for the buff freed after a failed
> conversion too, instead of rx->xsk_pool, which is set before NAPI is
> stopped when a pool is enabled.
>
> Compile-tested only.
>
> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for=
 AF_XDP zero-copy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
Reviewed-by: Joshua Washington <joshwash@google.com>

> ---
>  drivers/net/ethernet/google/gve/gve_rx_dqo.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/e=
thernet/google/gve/gve_rx_dqo.c
> index b4dbfb1ba39b0..67d1a8a2d5776 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -649,7 +649,7 @@ static int gve_rx_append_frags(struct napi_struct *na=
pi,
>  }
>
>  static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
> -                         struct xdp_buff *xdp)
> +                         struct xdp_buff *xdp, bool is_zc)
>  {
>         struct gve_tx_ring *tx;
>         struct xdp_frame *xdpf;
> @@ -658,7 +658,7 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, stru=
ct gve_rx_ring *rx,
>
>         xdpf =3D xdp_convert_buff_to_frame(xdp);
>         if (unlikely(!xdpf)) {
> -               if (rx->xsk_pool)
> +               if (is_zc)
>                         xsk_buff_free(xdp);
>                 return -ENOSPC;
>         }
> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, str=
uct gve_rx_ring *rx,
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
> +       /* With zero-copy, xdpf is a copy: free it */
> +       if (unlikely(err) && is_zc)
> +               xdp_return_frame(xdpf);
> +
>         return err;
>  }
>
> @@ -683,7 +687,7 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, s=
truct gve_rx_ring *rx,
>                 xsk_buff_free(xdp);
>                 break;
>         case XDP_TX:
> -               if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp)))
> +               if (unlikely(gve_xdp_tx_dqo(priv, rx, xdp, true)))
>                         goto err;
>                 break;
>         case XDP_REDIRECT:
> @@ -720,7 +724,7 @@ static void gve_xdp_done_dqo(struct gve_priv *priv, s=
truct gve_rx_ring *rx,
>                 gve_free_buffer(rx, buf_state);
>                 break;
>         case XDP_TX:
> -               err =3D gve_xdp_tx_dqo(priv, rx, xdp);
> +               err =3D gve_xdp_tx_dqo(priv, rx, xdp, false);
>                 if (unlikely(err))
>                         goto err;
>                 gve_reuse_buffer(rx, buf_state);
> --
> 2.47.3
>

Thanks!
