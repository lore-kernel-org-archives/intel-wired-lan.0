Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72156606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 13:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FITgeJ0f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlwFiGhg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47630405B0;
	Sat,  2 Jan 2027 13:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CoojnQMAjMi3; Sat,  2 Jan 2027 13:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2CF4E40624
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798896311;
	b=oZkbPQ2ndiJZ8r/SaTEmXt363mmH3XFSeh+7iKTqVtR1TZDGuLMbI5n7WTSdSjHG8SRe
	 GwHW9qd5y4ic2sEmtSqR2oFA9KCz3dLqq8iW1WbJtdP+nXhovMmGO1SMFyNN1BpFkgWN/
	 4YFsqt+1kiJ6NvpcQoiCF6MDG6jxLwcLghClezUPEHOf2+12XAdIDR7R8Nb0Voawcbc/F
	 gacGWc5ul00aOmIeQMmIFsaLRseqrb0hqONkL/tWrvkIaF3pGM0jFvzHMo7w8bFzipYi3
	 S/EFOI3G5xxvx6Ul3BULSHL6Vq/05aRZSQlR9eP26gh5T+6VMiFz+6Xa5BCVyT+Qc+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798896311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
	b=VsLHfYMnTiMjPzSo0+pXi0sMd17DsGnsXrmQGtL0rN3pbvEOPW8kh7zn3hxULDm6GwOK
	 tV8glU9qPXMAYnBGPsDeJo5dBOtne7BWCYMHcv4sYXAkG6t6AuvunISsVtCU5SsoRgzTr
	 S4FcpKlT3Dop3CeYzV2py8/rOlt/Pe4BZiAgcA9YkA75Pp9WdFtVWfPHozTHWiTCC7NpJ
	 Cu711Q/tKphWgcAju/WdPHu+2NSG25ThbLyrQAUfm777F69KXclEC4PsPU+/fBO9ooqeO
	 0j1t2bZsY3miuhfhEQHipMiNvQN1u7myrjHUw500lp6SnBr+TJeMULV5MAXUexrmdnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798896311;
	bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FITgeJ0f6+BwrlUyLOjLtX9buiZ+Zu6bx2Rdu17tIumukFPloCuZr0ts6pFjHjewj
	 +D8j05s57urWycABgS56dfSjUxnPKoFrYcfO8dQg1YWrI8hY5G5qKDHtOjx1poxr0k
	 bT6sOBd6xZ1HYpcrqkPjrkfJ33AzgH9EylQFar1uEPB20/QKWEgZXOlnZ4Hum++flN
	 +OWpkcI4gJtM3FKAzzj5LcOtRSTypKI+bclOSGlv/YIJxxIxoiwBpUtxjcrJfXyiZF
	 S98+vjhgzofF1GE8WTbEfx8PyFCj0Nk6wnwxl92XzqRyujr4+VlCtd3aSht+CTKA9X
	 vldE1IZIuIloQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CF4E40624;
	Sat,  2 Jan 2027 13:25:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E2ADA3D9
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 13:25:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 28262400E4
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 13:25:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qV1SOV3EopLO for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 13:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2EB4A40073
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZlwFiGhg
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2EB4A40073
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 13:25:07 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-722d0f567c5so4771983eaf.3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 02 Jan 2027 05:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896307; x=1799501107; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
 b=ZlwFiGhg9c76FZ3xiFenF7lYW0FCJL7kDZ4/0vSgkTtzoQcrNyZpEwSRgk7rKNlgWT
 MCv9BIwUT/KokcKORjPIC3O1y9oD6xM1LHN+w6ijtjYgBeoYeyhIdLOs1IThVs6WdiqF
 f1VlYsUPwvYyrQtPo2anQfZkzJyuXJFNpldt+ahl/3wCYqV/GzJuwIJhvlyouBS47gvN
 Qtc5q29FOYdYGysIm4iA3uPsW4QlE1397krGJ/GXCVsu+7iq3KPtjWQviBvaxT+qKJYU
 rQzTDvSRPFf6/S/b8ZxZmWk24OM7rneh/y9heVhKldh8WdM3zXGoJal+jXip9JdKDZlz
 lcXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896307; x=1799501107;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wtlJsUu6dadMuXe3V4DYJ/WXwEKD9irqOsTGRLvcRmc=;
 b=0x8KMd85jP5y30/ETJ9VX0VlrMfi0zSSsAgT8Y7V6vyjgglNvUKjEjS+gZr+LtyLqR
 a2p9R0KClq4DqnxC0KOUokgTHguUffzgpDMbCSJzRviEpcBhSuf66sQQIsY0vm4Mozqo
 sYX70Wvzmpghg1rRKZM2ZeASe0mG5z262fYyfxNmf0wvRGKj6p/kF5CMhamGyvTr6qOh
 w5a/PxRdIAb/MpDdIGFvDkYW5d6QFjA97QLWYQ66x/QAgqEzxfR+C3vJSki1hAAY4E2x
 pBWpKJhHDZF6Pxp9piRs1D4LGj4TbuoBTDstKAEVHKrUZCy9cqI8yWIwW0ZJReU0//DA
 0Gqw==
X-Gm-Message-State: AB4q+uF1tq8Rc28e5FTSkbt7s/Sy6JT3thkiJ+jUwedUWFazTEivmpR6
 YCQi8zUpn7lnra7GGsCiKS4X3mKa9UmcHmQw4a5OvMDvJfjWUu45qGu/P8KGEWdUkE7L+tLemSN
 wvTp5tmwGO3traUD/A2A5w8LQHIR4zCg=
X-Gm-Gg: AZFdTZeVqfJYXRDxbrqPxOmzRZgYDPpDtQG4MvGPBawfElt/JVquZ8ZMsK8bqjMpnZ/
 cuUcknQ5M8sNVVTxLE6cnwHcxdFG2Vnk3e29hww93aX5QdsgcVE7Or47AD3TqzE1AoGm7BQl0ag
 EUUvvBRa2JstwbGjZNr+s7yEz6szZas+qY4kbMbTNN5zwBoQPQtk3uptcUSv7UBSx5iOq8a4icO
 E4pfZ4ffupNqPaIOActxQUomvZ5vrCD3Bl9f42qU1yY2O5gMoghPwUUUiOgDgKfYzTXIJ8Y/CzV
 sIdf/1wP+zQvXLwCa92P9NZHugrxdTIcJ9bpKsdUDOs15PIpx8D142BSX/KSep7P3jC5VlHobu3
 sBxdNurSY0raYNfiZ8ppPslfHL0SgAlpXNgBm7kEoAMBJZCjI2vpuzGEOfu04co4p25NvY55Lpo
 d4RTTzpQ3Y7FGdFlYgbH95I+qL6rJ+a4VtLpKHoz8YxzMev1RC6IGhvLAhTqh012OGwYnRzK8=
X-Received: by 2002:a05:6820:a182:b0:71d:fe7a:623a with SMTP id
 006d021491bc7-73ac667b8f5mr23824359eaf.57.1798896306720; Sat, 02 Jan 2027
 05:25:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
 <20270101032431.31469-2-kerneljasonxing@gmail.com>
 <sashiko-outbox-295150@kernel.org>
In-Reply-To: <sashiko-outbox-295150@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 2 Jan 2027 21:24:29 +0800
X-Gm-Features: Aa3M54oNI4f7AAvPGNrP3MWR6HHf236wc-5v3mBC-BrGzOBPCRc-lsPdK2_EgXI
Message-ID: <CAL+tcoAz_fCTyi7Q6F85KVDGSc3jzY6N9kGxNaahOZdhBXnLgQ@mail.gmail.com>
Subject: Re: [PATCH net 1/4] net: store RX hardware cycle timestamps in
 skb_shared_info
To: sashiko-reviews@lists.linux.dev, Willem de Bruijn <willemb@google.com>, 
 David Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, "Nguyen,
 Anthony L" <anthony.l.nguyen@intel.com>, 
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, jacob.e.keller@intel.com,
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, dima.ruinskiy@intel.com, 
 Kuniyuki Iwashima <kuniyu@google.com>,
 Richard Cochran <richardcochran@gmail.com>, 
 Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev <netdev@vger.kernel.org>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+ maintainers && netdev ML

On Sat, Jan 2, 2027 at 11:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] net: sock_recv_timestamp() drops RX cycle timestamps when
>   hwtstamp is zero
> - [Low] net: napi_reuse_skb() leaves SKBTX_HW_TSTAMP_NETDEV and hwcycles
>   stale
> --
>
> commit 68a1ea553b53c354021a53bcfbaf048a2b39fb0a
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> net: store RX hardware cycle timestamps in skb_shared_info
>
> This commit stores RX free-running hardware cycle timestamps in
> skb_shared_info->hwcycles (unioned with tskey) and updates get_timestamp(=
)
> to read them via skb_hwtstamp_cycles() instead of netdev_get_tstamp().
>
> > diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> > index 4ad79de78f03b..93c3759afdb57 100644
> > --- a/include/linux/skbuff.h
> > +++ b/include/linux/skbuff.h
> [ ... ]
> > @@ -1819,6 +1822,15 @@ static inline struct skb_shared_hwtstamps *skb_h=
wtstamps(struct sk_buff *skb)
> >       return &skb_shinfo(skb)->hwtstamps;
> >  }
> >
> > +static inline void skb_hwtstamp_cycles_set(struct sk_buff *skb,
> > +                                        ktime_t hwcycles)
> > +{
> > +     struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> > +
> > +     shinfo->hwcycles =3D (u32)ktime_to_ns(hwcycles);
> > +     shinfo->tx_flags |=3D SKBTX_HW_TSTAMP_NETDEV;
> > +}
>
> [Severity: Low]
> Does napi_reuse_skb() leave SKBTX_HW_TSTAMP_NETDEV and shinfo->hwcycles
> stale on recycled GRO skbs?
>
> In net/core/gro.c, napi_reuse_skb() clears shinfo->hwtstamps.hwtstamp but
> leaves shinfo->tx_flags and shinfo->hwcycles untouched.  A recycled skb
> reused by a napi_gro_frags() driver for an untimestamped packet then stil=
l
> has SKBTX_HW_TSTAMP_NETDEV set, fabricating a stale cycle timestamp.

My take on this is that if we really need to touch this, this belongs
to the net-next material which should be working like [1], because:
1. it's the pre-existing behavior.
2. igc/tsnep drivers so far don't call napi_reuse_skb().

[1]:
commit d0d3e9c2867b32c9c70e39e74b9425871cf0042a
Author: Eric Dumazet <edumazet@kernel.org>
Date:   Wed Oct 15 06:32:21 2025 +0000

    net: gro: clear skb_shinfo(skb)->hwtstamps in napi_reuse_skb()

I will try it after net-next opens.

>
> [ ... ]
>
> > diff --git a/net/socket.c b/net/socket.c
> > index 2f2c89abd23df..7c4856c1b029d 100644
> > --- a/net/socket.c
> > +++ b/net/socket.c
> > @@ -888,6 +888,17 @@ static bool skb_is_swtx_tstamp(const struct sk_buf=
f *skb, int false_tstamp)
> >       return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
> >  }
> >
> > +static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cyc=
les)
> > +{
> > +     const struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> > +
> > +     /* ptp_vclock_cc masks cycles to 32 bits; BIT_ULL(32) keeps 0 val=
id. */
> > +     if (cycles && (shinfo->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
> > +             return ns_to_ktime(BIT_ULL(32) | shinfo->hwcycles);
> > +
> > +     return shinfo->hwtstamps.hwtstamp;
> > +}
>
> [Severity: Low]
> Can sock_recv_timestamp() drop valid RX cycle timestamps when
> hwtstamps->hwtstamp is 0?

I don't think we can see a valid hwtstamp that is actually zero.
Drivers only set it to zero during initialization or reset phases.

Thanks,
Jason

>
> Previously, netdev_data shared a union with hwtstamps->hwtstamp, so
> SKBTX_HW_TSTAMP_NETDEV implied a non-zero hwtstamps->hwtstamp.  Now that
> hwcycles is stored separately, sock_recv_timestamp() still gates
> __sock_recv_timestamp() on hwtstamps->hwtstamp alone:
>
> include/net/sock.h:sock_recv_timestamp() {
>         ...
>         if (sock_flag(sk, SOCK_RCVTSTAMP) ||
>             (tsflags & SOF_TIMESTAMPING_RX_SOFTWARE) ||
>             (kt && tsflags & SOF_TIMESTAMPING_SOFTWARE) ||
>             (hwtstamps->hwtstamp &&
>              (tsflags & SOF_TIMESTAMPING_RAW_HARDWARE)))
>                 __sock_recv_timestamp(msg, sk, skb);
>         ...
> }
>
> When a socket enables SOF_TIMESTAMPING_BIND_PHC with
> SOF_TIMESTAMPING_RAW_HARDWARE and no software timestamping, a packet whos=
e
> adjustable PHC timestamp is 0 skips __sock_recv_timestamp() and silently
> drops its vclock timestamp even though SKBTX_HW_TSTAMP_NETDEV is set.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.31=
469-1-kerneljasonxing@gmail.com?part=3D1
