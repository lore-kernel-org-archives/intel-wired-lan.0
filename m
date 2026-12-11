Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98D7606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UswfIszw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nGIsTz4j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 714AD60687;
	Fri, 11 Dec 2026 08:26:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7WSkQZsptm0; Fri, 11 Dec 2026 08:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F03F960651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977563;
	b=a6gof4I/Yd5cyapTlZP0bmv+kBWbB2i5C3zxWWdYSINFUq4EIUpHmDcy4CSPPvPb8SqJ
	 DGlgYEmlMf9Vw+R457aSJk+AMgOc0r66A27CT5b+X54FVCvrnouAKlspxbN4haTkMuaT6
	 t41wrhok1HfBh1T3LVjO3gRO2ROrqgBV2nDhbRBuiFFCfRn3ONiGS1+fQiW/jJLPodaWV
	 MgmE1mxJtHBFlFDPOX6ym1dm4d5UAZEztoOIfgqRBSGTsM3J6l60i34jzjrzx+frl45K1
	 0pu4Btb2Dgu6hqr5cj69AiemVxv1y+5RrR3JW3vS+0cL5Np/JsbUjx92/wO2cA/8brQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
	b=mgpDAIa+0h5XzUAn7b/wGQpIeIT1QJK1ezJckQpoWVXtAGlg27mOPtsYHEIiAlQJJ4eS
	 KLMjdDUey25jU2LVFfHjZJ7xE9wgDp4Xdf8vVLdvDUBlvh8gkujuFlZ/bf+nZPRWoCwFj
	 8G4cXdIBdfQ7aMCisxa6+j4bCI0RlDkwsY+hWDd7j+S2Oyt7hd8ZB2c9+pElhl2MKknDB
	 LUZXPDqFDOo7s7VQ7nEVCGJUrs657dgofIgGWf4cnSOgKkScy9KFQVMVDBoUhYrqfFEG0
	 5H7RTvCsnWZo1wcCF5bywl7Qi79L23eQfF5DOTQQKl86Qu+l2GqZh6WSvi9W78kvkOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977563;
	bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UswfIszw454SR3zh2AkbyHmtBPEmMTu0MPWZgDLiLAzzkHiyzbjClq+cpWB6Vy7uQ
	 kHqdsZnkg0pCU3c2CiHKAH/j1PMbPqIpzzA2X3q0c+VICMUS480wZ3bCsQjmblbJKp
	 OJ6/vDyORGWdc1STNBrsNEuJdXmiLiaPQ3/tjxBJnCD8hnA7aeAbqvgezA72DtEHc7
	 3CAMVPDnYsk34PlO0zwMpeHv8g908t72YfLaQxGfymVnjhkrv1Gtckbdhyxj+VHgvC
	 U1FEWp/vbeNzQwy4l5a7JpHhVXYtp5V6RapieJAHwPryhOlxs1ibr/DgSLeZLc9qbS
	 Yx7Nl6REzRRug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F03F960651;
	Fri, 11 Dec 2026 08:26:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 93030D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:26:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7815240626
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:26:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id th-Z6ThAUOEU for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D5B1405DE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::533"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com;
 envelope-from=magnus.karlsson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nGIsTz4j
Received: from mail-pg1-x533.google.com (mail-pg1-x533.google.com
 [IPv6:2607:f8b0:4864:20::533])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D5B1405DE
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:25:59 +0000 (UTC)
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cdd9d0c9bbdso517591a12.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 00:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796977559; x=1797582359; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
 b=nGIsTz4jQOoWLUIe0gKOivs8gpASU6wceHLf9zVDRsIa8PPKjYCPLKxXeB0xXNXxzi
 dhWZhcHjjteNoDxwxpDSLlFowac0EYYt3WQwvRJ5I/Y1HmErPoeNsgWuFj8ztbHGN25g
 W6B258arL/PdfFTQJU+USjT2TrjpHnYF/DqPPWXjQ4yTGHau1nQTrVzONs991b2om5Ka
 MAD98NQSE3MrYEbzkWQBVB9zghSTU5j0+JXpS8YYwCwXOiNFCAO0vat0D6dQXA2qKks2
 o/ywwd7S1psypzKNBMpu8D1Cek1sx9OI0EL2eaSAj2biYU/7zOsaeSBZmROrdP6j+KdG
 2qKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796977559; x=1797582359;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XxYhpXCJGRhFJihsfbkejgbX1adlWh/CtBbuCvPbb6s=;
 b=P0f5UDC15BpmJubDb0XmSvNDmmD80w+jp/IW4bBZ63T7qaZJ26QhONsWTsM59HX6bZ
 HKwQr9Lnqo/ZLMRivZCd+VNeUHoeO8AcXGtzoL1d/rlKZYumZxgoJoB8ucB8si5eg4e8
 YHm734+3o12Ffgeftu3AY6/OXPErQzZvj7SHizRFiHU8Cw4ZKmJoJby+UIcwt0rbblV4
 mbIYWVoYOnTl6Q2GcmPtJPAuPJhP4blag2fuDrbKlEWrnttVlKoRc2OOJZVNnyPeAk+v
 arrSYTVvwwntZqK3Y3npUtGP7SD8/4b5p0rOS6zrbDP6fCEGpMBi960s/Vb0kTmNr/wJ
 4/gw==
X-Forwarded-Encrypted: i=1;
 AL+hErFjv41YQRNgGFS3Onj0pAJNZ1sko94vA45HiujvmcanoEurRfSH9CV4FYXPqQgkV/PdqlCTOp3+eH1HycAXKg4=@lists.osuosl.org
X-Gm-Message-State: APuU4Z8Vek2fsVF0w7jhE3zwi3aMqCCGvaljEO3GXd7AhtoBYzSLkw7R
 Xq755EvP5YImWQEUnQhJJjoCJgP76guT4MYZLwzu2nDMs2zzm5zvJDNcgmF3BF9LqeA3U5B17r2
 HdpJDmUEMbY6Di5hw2rzfJG/brjH2kV0=
X-Gm-Gg: AZFdTZfu7sbgJiIV5IVM8AQRCX8w8fR9+W0Cm9dzK1ZrXiVUPZcgIKhnPL8Yes96N+0
 u7kHOP5Qg2lSEhjAwK0584BWj0Sn/eOwv5YRQHslGL/feLoPATS82iDSDwx0fyEB54otqK6fEgw
 PatVixRHh6DVJDDWj4ZTMrkY0HW0rphWQTefJgQhb3JiRPm79U1xuXxtIIBTacNPtpXnQ9bsfNW
 FcNoRn29WdMi6ZwLPzyb27aK62JRvkPrhQrEGJ7P4OdEAri/mkls164v6uQWqmNOOM8vN5Muo1O
 j9dGrkVUD6SCvKqN1jAsAwTbfZdR636BRHo4DadydSaYNIdB52TgmOemuuwfCflKQvOf11xz/In
 0COU1W/dzJa0A2XaO213NnIyYdAkSXb65CFs35xtDTpePcTWyhmfIauoDJzal
X-Received: by 2002:a05:6a20:10d1:b0:40a:50b3:f8a9 with SMTP id
 adf61e73a8af0-41f3197d198mr2056688637.14.1796977559086; Fri, 11 Dec 2026
 00:25:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
 <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Fri, 11 Dec 2026 09:25:46 +0100
X-Gm-Features: Aa3M54o_XsXTEhlvJ1StFqRQUk9ko5QlplsW_WmGuG06q57rmxRXGykGhZiRnNM
Message-ID: <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy
 drivers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org, 
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
 kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 jacob.e.keller@intel.com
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 at 17:20, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrot=
e:
>
> Magnus Karlsson <magnus.karlsson@intel.com> writes:
>
> > Let zero-copy drivers offer the UDP Segmentation Offload (USO) that the
> > previous patch added for copy mode. Drivers advertise support with
> > tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
> > user space as the new tx-uso-zc netdev XSK feature. A pool bound in
> > zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
> > without tmo_supports_uso keep handling a USO request as invalid
> > metadata, so xsk_tx_metadata_request() ignores the packet's metadata, a=
s
> > before.
> >
> > The core exports xsk_tx_uso_validate() from the previous patch and thre=
e
> > new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadata o=
f
> > a packet, copies its header into kernel-owned memory supplied by the
> > driver and validates it with the validator from the previous patch, so
> > that user space cannot change the header after it has been validated. A=
s
> > in copy mode, requests that produce more than one datagram also need
> > NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
> > gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request is
> > dropped. Launch time is not supported
> > in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
> > header for hardware segmentation, by clearing the IP length and checksu=
m
> > fields and removing the aggregate length from the UDP checksum seed.
> > xsk_tx_invalid_descs() lets a driver count dropped requests in
> > tx_invalid_descs. With a shared UMEM the owning socket is unknown, so
> > they are then only counted when a single socket transmits on the pool.
>
> Sorry for the slow turnaround, Magnus! This patch had me thinking about
> userland discoverability/feature support, and default behavior. More
> later...

No worries and thanks for the review.

> [...]
>
> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentati=
on/networking/xsk-tx-metadata.rst
> > index 5a002ddbb1af..984618fe8b42 100644
> > --- a/Documentation/networking/xsk-tx-metadata.rst
> > +++ b/Documentation/networking/xsk-tx-metadata.rst
>
> > @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
> >  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
> >  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
> >  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_TIM=
E``
> > +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-copy m=
ode
> > +
> > +``tx-uso-zc`` reports driver capability. In both modes, segmentation i=
s
> > +also switched by the device's ``tx-udp-segmentation`` feature, subject=
 to
> > +the limits described in the UDP Segmentation section. A driver may als=
o be
> > +unable to offer USO in some configurations and then ignores USO reques=
ts,
> > +as drivers without ``tx-uso-zc`` do.
>
> With timestamps we can lose the timestamp but still send a valid packet.
> With launch time, it can go out at the wrong time. And with checksums,
> we can send a packet with a bad checksum if the driver doesn't do the
> offload. So our TX metadata already has some loose semantics.
>
> For the sake of discussion: I wonder if we really want another footgun?
> With USO, ignoring the request changes the packet layout itself. I mean,
> we can end up with unsegmented packet w/o checksum?

Yes, and you are right we do not want this. We want the same semantics
as in copy-mode: a request is either segmented by the device or
dropped and counted. So strict semantics it is.

> Could the feature bit reflect the actual configuration instead? Or would
> that need a per-queue configuration, which maybe hints for a need of a
> query/validate interface on the socket layer?

I do not think a feature bit would be reliable as conditions can
change after binding. A per-queue bit could be stale by the time an
application reads it due to device changes.

> Also, could we drop and count requests that can't be fulfilled? For me,
> if a user requests an offload, and gets something else. That's...
> run-time debugging no one wants. I'd rather have a fail, and the app can
> do the splitting itself if bind fails.

Agreed. How about something like this for a v3:

* USO becomes opt-in with a new bind flag, e.g., XDP_USE_USO or just
XDP_USO. Reserving Tx metadata space no longer implies USO, which
should answer your question for patch 4.

* A zero copy bind fails if the driver cannot offer USO on that queue.
The application then finds this out by bind time and can segment the
packet itself.

* After bind, a USO request that cannot be segmented is dropped and
counted, never sent as is.

With this, I think your table below should have no "silently ignored"
rows left and zero-copy behaves like copy mode.

> Now we have something like:
>
> Failure reason                                               Behavior
> -------------------------------------------------------------------------=
----------------
> Too few XDP TX rings                                         USO request =
silently ignored
> TX ring configured too small for USO                         USO request =
silently ignored
> USO header storage unavailable                               USO request =
silently ignored
>
> USO disabled through ethtool, and segmentation               Packet dropp=
ed
>   is required
> Invalid USO headers or metadata                              Packet dropp=
ed
> Hardware segmentation limits exceeded                        Packet dropp=
ed
>
> Maybe we should think about error in completion, or a more elaborate
> error stat?
>
> As a start I think we should be strict when a user expect offloads,
> rather than best effort.
>
> [...]
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 31658ab9d024..0dd32b3ca22e 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
> > @@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
> >  }
> >  EXPORT_SYMBOL(xsk_tx_release);
> >
> > +/**
> > + * xsk_tx_invalid_descs - account Tx descriptors rejected by the drive=
r
> > + * @pool: buffer pool the descriptors were consumed from
> > + * @nb_descs: number of rejected descriptors
> > + *
> > + * Report descriptors that were consumed from the Tx ring but rejected=
 by the
> > + * driver in the tx_invalid_descs statistic. The driver must still com=
plete
> > + * them. With a shared umem the owning socket is unknown, so the descr=
iptors
> > + * are only accounted when a single socket transmits on @pool. The soc=
ket is
> > + * looked up when the drop is reported, so if a socket is closed or bo=
und on
> > + * @pool after the descriptors were peeked, they can be accounted to a=
nother
> > + * socket or not at all.
>
> Hmm, so the core knows which TX ring each descriptor came from, but the
> batch passed to the driver doesn't keep that information. If A and B
> share a pool and the driver rejects A's request, the helper counts
> nothing while both are bound. If A has been removed by then, it can
> charge B instead.
>
> ...now maybe this is more of an extension but, would it help counting
> driver rejections against the pool rather than guessing the socket? A
> descriptor can be valid even if the driver can't perform the requested
> offload. Keep that count separate from tx_invalid_descs? It tells the
> app that the pool had a drop, not which request failed. The completion
> still just returns the buffer.

How about introducing a new error counter on the socket, for example
tx_offload_dropped (so it could be used by other tx offloads in the
future, if needed)? Or should we go with something more specific like
tx_uso_dropped? The drawback with the latter is that we might end up
with a heap of error counters as the number of tx offloads grow,
though it is more specific.

>
> I think my TL;DR is -- I would like a stricter mode. If I want to use
> USO, I need to to behave correctly always. I also need reliable knobs to
> know what didn't go out, and why.

Agreed. Will spin a v3 next week.

>
> Bj=C3=B6rn
