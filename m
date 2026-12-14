Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034D2606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 10:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8P2nsF+b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keYA6Dxw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D6ADE80E0C;
	Mon, 14 Dec 2026 10:36:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JKEDM9KTKAah; Mon, 14 Dec 2026 10:36:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 91D7580DF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797244565;
	b=IGWL4HLr6OiDFj1bEpSQQx8SMNPcAwpKWn10u+0yb/lmi26r50v6RcaXTGt8e4uT9BxE
	 Ti3A59FhJSPpcmBm9KJ40cEaexqScDNo3deFfJ9pN/VBOTvdJyCKXQ042Q/91KW7EWWX2
	 ajpCSteUTSBvQ4bQ6fCdDfLKsW8jGBdRISirSJuV5AJpi1sj3jiN3DlZbGzSBaNTycwmb
	 5wjsgk2xjcZ/noRk9WQa+7GXwBV1TS0fo4HRHY7UdF4fKMs1SvFLzQLy0RF5+5/BecrUJ
	 b/JVDsAUKIF3ldRok3/hfSahqvhFpvf1s2xNJRxsq+FC5FdiRamgt4MLeqTIQgo8TvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797244565;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FmNpxjEulPXZX/tkIINok1b7YoXRaKF/S2naeQFHdKI=;
	b=YHyDZ4hGsrGxwQO80iKA3BekHyxMD8ltIMQNIrAEbT62fHMyriEJZOnv6DuipT1+6zlQ
	 JEqOw1JII8IIcqCIMe3dzLydFLZUKod6bx/LhfPuVg/mj5L5AAYcZGzuOkdv/UfHePq7d
	 1Yc6r3tTN4O1gZyRHalAI6elBKsm7IfmFB5p01IJLgyofNyQqihPvOfkb2LpTKycDJsiF
	 Ae3LQzP/DCbqP5KVYzJhh34WRzWHvVCwi9Kfv1bLg4o0WjKKJ/zUdiDK6NkOM2YOS249T
	 mYWyy67yxkWkEvwUwpv+ikOSa1FaigqxvLda8JwNlWBEHkLCLOmLv7Nt9BOTAozz7XA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797244565;
	bh=FmNpxjEulPXZX/tkIINok1b7YoXRaKF/S2naeQFHdKI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8P2nsF+bFjrcjObyBRtiDKfrFQYU+IvTPzyGrXtgxESZ/1J81sU6fVSH5TNp0cazD
	 fshIQ8SxW+HBusnzmINfVKpDrxB5pa/o7uSt+pUwnWnBmrYXYzTJPwn5Y3RlHKVN1F
	 O/YwNbbfmMVOdBgKQsH6b5Vc/0ZdJyB11dizUTqJQ+PQDDH8Kcm3WtqcQB0y18Et4F
	 1of/OIb/jDbZH6Gp4goOAFRke2mQxks2rO1MzhKGNr98LXt57LFy+JRO4zFKwcfY1P
	 d8Qw0hKAT8GuIWu67t5dDYLkG8bb7SrhEK1G/lgImPzPtSpU9wRbHQfL6YSzs2YAaV
	 UVByQnDAgxwWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91D7580DF9;
	Mon, 14 Dec 2026 10:36:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 110814AB
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 10:36:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EBE41606A5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 10:36:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LAwGiyqqvfec for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 10:36:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7BD2D60612
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com;
 envelope-from=magnus.karlsson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=keYA6Dxw
Received: from mail-pg1-x529.google.com (mail-pg1-x529.google.com
 [IPv6:2607:f8b0:4864:20::529])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7BD2D60612
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 10:36:01 +0000 (UTC)
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-ce13249fff8so1191727a12.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 02:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797244560; x=1797849360; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmNpxjEulPXZX/tkIINok1b7YoXRaKF/S2naeQFHdKI=;
 b=keYA6DxwE3uF8DVfaj0H+77GCNH2tJcjYI8N8jwG90YcTI5cPckYahuaukijSRSWvO
 CDaZOzBhUcvaY9nQuGTV7JTT1hbLMHE5vRpNcP9cmVoSIEIkYs3ccPahMQdoKkf97exY
 DTW/do6jwmuQBxZt4nPto97+zOJwAm+rmOH7/mLTVxH8shRxtoK8W1i+NRB1+4oHHBeD
 NZ7dcp0Dp311uZh2IaPz21jzxrv2QHGvkdF7kEBuNIDeKIJGB4ZHihAgLENKrzw93zML
 3+uxTQUJqQrsyERpgaJfi92O5SL7OQtsnQfq+4/QEgVOCom+M7pt7VUsJURgC2cKWu9P
 ecUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797244560; x=1797849360;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmNpxjEulPXZX/tkIINok1b7YoXRaKF/S2naeQFHdKI=;
 b=sdYwTknIG+fVPlRtTHovx06NMw3b+x5lxRJIWIZyAgWKbWvTMaCpycFpsxklgszTge
 Ooeuj2YY+GVOT1LAx+RFhePmEF18Itn2tkX0YuF0WJX15WTJUYZ6h0Lq2B1NtOFiS+aV
 7F4/0jKo49tFkDrXFyWZ0BLOJywhnesuUBh2DSOOqYFH0runwG3z6FGVIjG7G4SDgcsi
 YcUHxEuVrjIyWTrzPlcJ4cfVptEqonFz98baZ1uEoshekVgBBYokURIC263NtZ8CbsKy
 sT/cYsnIDuWJkq/5EuzVhSPk+2N5zQ/r5dHLDyYiDQb22PYvzlnBtGpxJ5/fdsOGTlDZ
 91qQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEz6mOpk0QRSXHEwEnmaWYEtjMpNnt6fmn++nHsLQHKj0K8WJcHCuziNoW0EtQvCJMwWbVP3xFhjMFkgMTsxPA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGxdQzCRuSOV6B5FJun4Rdw2gqkqScOkKgPIZT075wNpUA2VSrP
 gAzRKrF6MX8zEFxukTZ6Ppa8d06eQy8v6IVYGGfE1s259h23x2yTB0Ku0Wf7s0uhYQ1zS6KXsd0
 T2BUu2TFfMwugEkv1tybW67FtmVWCwEo=
X-Gm-Gg: AZFdTZfWGU9BxKyslwbEAvZQIR2fKv9LeupsS/mCSHRNypNuhDK6IEJvkvpIy9JByzb
 VLRGiCNx9BSC34AjTK1cAABdHmrPwnxXEswdeRoXvNKwXukEwUDY3rrQiVsvChnI69NTiDwWC6g
 CIoXTgzaYWek9cLoC2T8u20cTwqVO5rCOaM/C/hZY2N5QzhW7o8VfJVjWqoZmDXcZuFMGz7CEeF
 y56hOdleoMSIq4OLXRL7cl92hV6VSE2zXe31ZH/kfdkqEtiKjLpTAq+I1R3wK78wwLfF0SQiqxo
 /jiWhysWXxCIp4tmtnlT73PUwjFzckOm1fIbfV1teLma9vqKKwXcdrcnUyMbzDTlwZPqpBvTlnq
 8gKl3sj+CQ8cp1u+i08Dp0o9V1RRF/Q6aZBQX2MZuz3vnfvJeCfPX1c1zvfX2YOqVnloEJly2On
 JHxXqECg==
X-Received: by 2002:a05:6a20:4305:b0:3e1:4fbc:5ce9 with SMTP id
 adf61e73a8af0-422b638032dmr4564160637.20.1797244560140; Mon, 14 Dec 2026
 02:36:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208120959.1194255-5-magnus.karlsson@intel.com>
 <179708829472.3148.4207928813479479278@kernel.org>
In-Reply-To: <179708829472.3148.4207928813479479278@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 11:35:46 +0100
X-Gm-Features: Aa3M54phR19NWW0UY8Im53L9xOh6ILnWQpInnzNsMnHhhGz1KNor6ATPYFAvc68
Message-ID: <CAJ8uoz0tW91g+=TH36fMjEuPOZY6e6jX_3T77zdLwZQNit+BrQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 04/11] ice: add USO support for AF_XDP
 zero-copy
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, netdev@vger.kernel.org, 
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 at 16:11, <netdev-bot+sashiko@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] This patch frees and reallocates the USO header slots on one XDP
>   Tx ring, but the queue-pair path stops and cleans a different ring.
> - [Medium] ice: USO slots allocated on shared XDP ring when num_q_vectors
>   < num_rxq
> - [Low] The kernel-doc for ICE_TX_BUF_XSK_DROP in enum ice_tx_buf_type
>   (drivers/net/ethernet/intel/ice/ice_txrx.h:87) does not match how=E2=80=
=A6
> - [Low] ice: misaligned odd USO header slots in ice_xsk_cfg_uso_slots()
>
> --
>
> ice: add USO support for AF_XDP zero-copy
>
> This adds UDP Segmentation Offload for AF_XDP zero-copy Tx in ice. Packet
> headers are copied into per-ring DMA-mapped header slots before they are
> handed to the NIC. Batches with Tx metadata go through a new per-packet
> path, which builds context, header and data descriptors and tracks their
> completions in tx_buf[].
>
> > diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/etherne=
t/intel/ice/ice.h
> > index 432da05c48c08..e19929b37e110 100644
> > --- a/drivers/net/ethernet/intel/ice/ice.h
> > +++ b/drivers/net/ethernet/intel/ice/ice.h
> > @@ -833,16 +833,24 @@ static inline void ice_rx_xsk_pool(struct ice_rx_=
ring *ring)
>
> [ ... ]
>
> > + * The ring must be stopped, as its USO header slots are matched to th=
e pool.
> > + * If they cannot be allocated, the ring keeps the pool without USO.
> >   */
> >  static inline void ice_tx_xsk_pool(struct ice_vsi *vsi, u16 qid)
> >  {
> > +     struct xsk_buff_pool *pool;
> >       struct ice_tx_ring *ring;
> >
> >       ring =3D vsi->rx_rings[qid]->xdp_ring;
> >       if (!ring)
> >               return;
> >
> > -     WRITE_ONCE(ring->xsk_pool, ice_get_xp_from_qid(vsi, qid));
> > +     pool =3D ice_get_xp_from_qid(vsi, qid);
> > +     if (ice_xsk_cfg_uso_slots(ring, pool))
>
> [Severity: High]
> The kernel-doc above says the ring must be stopped. On the queue-pair
> path, is that actually true for rx_rings[qid]->xdp_ring?
>
> ice_qp_dis() and ice_qp_clean_rings() stop and clean vsi->xdp_rings[q_idx=
]:
>
> ice_qp_clean_rings()
>     if (vsi->xdp_rings)
>         ice_clean_tx_ring(vsi->xdp_rings[q_idx]);
>
> ice_qp_ena()->ice_tx_xsk_pool(), however, works on
> vsi->rx_rings[q_idx]->xdp_ring, which comes from ice_xdp_ring_from_qid():
>
>     q_vector =3D vsi->rx_rings[qid]->q_vector;
>     ice_for_each_tx_ring(ring, q_vector->tx)
>         if (ice_ring_is_xdp(ring))
>             return ring;
>
> There can be more XDP rings than q_vectors. One case is num_xdp_txq =3D=
=3D
> num_possible_cpus() together with ethtool -L combined N where N is below
> the CPU count. Another is a system with more possible CPUs than online
> CPUs. In both cases ice_map_xdp_rings() puts several XDP rings on each
> vector.
>
> For example, with 16 possible CPUs and 4 channels, rx_rings[0]->xdp_ring
> is xdp_rings[3], but ice_qp_dis(0) handles xdp_rings[0].
>
> On unbind, once the pool has been DMA unmapped, the sequence would be:
>
> ice_qp_ena(0)
>   ice_tx_xsk_pool(vsi, 0)
>     pool =3D ice_get_xp_from_qid() -> NULL
>     ice_xsk_cfg_uso_slots(xdp_rings[3], NULL)
>       ice_xsk_free_uso_slots()
>         dma_free_noncoherent() on the header pages
>         xsk_uso_pages =3D NULL, xsk_uso_slots_per_page =3D 0
>
> Nothing stopped or cleaned xdp_rings[3]. Its tx_buf[] can still hold
> ICE_TX_BUF_XSK_USO, XSK_DESC and XSK_DROP entries, and its
> xsk_uso_active stays non-zero.
>
> Can the device still fetch descriptors that point into the freed header
> pages at this point?
>
> Suppose a pool without USO is bound later, for example one with
> tx_metadata_len below 16. No slots are allocated for it. The leftover
> xsk_uso_active then forces ice_xmit_zc()->ice_clean_xdp_irq_zc() into the
> per-buffer walk. When ice_clean_xsk_buf() reaches a stale XSK_USO entry,
> it calls:
>
> ice_xsk_uso_slot()
>     *offset =3D slot % ring->xsk_uso_slots_per_page *
>               ring->xsk_uso_slot_stride;
>     return &ring->xsk_uso_pages[slot / ring->xsk_uso_slots_per_page];
>
> Would this divide by zero and then index a NULL xsk_uso_pages from NAPI
> context?
>
> The mismatch between ice_qp_dis() and rx_rings[q]->xdp_ring was already
> there before this patch, but it only left completions stale. Freeing the
> header slots on a ring that was never cleaned is new here.

I have already submitted a fix for this one. It is on iwl-net [1] and
will reach net and net-next at some point in the future.

[1] https://lore.kernel.org/intel-wired-lan/20261118135952.1063685-1-magnus=
.karlsson@intel.com/


> > +             netdev_warn(vsi->netdev,
> > +                         "Failed to allocate USO header buffers, USO r=
equests on queue %u are ignored\n",
> > +                         qid);
> > +     WRITE_ONCE(ring->xsk_pool, pool);
> >  }
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.h b/drivers/net/et=
hernet/intel/ice/ice_txrx.h
> > index 5e517f2193798..1e604fbb2b565 100644
> > --- a/drivers/net/ethernet/intel/ice/ice_txrx.h
> > +++ b/drivers/net/ethernet/intel/ice/ice_txrx.h
> > @@ -76,13 +76,17 @@
> >
> >  /**
> >   * enum ice_tx_buf_type - type of &ice_tx_buf to act on Tx completion
>
> [ ... ]
>
> >   * @ICE_TX_BUF_XSK_TX: &xdp_buff on XSk queue, xsk_buff_free(), stats
> > + * @ICE_TX_BUF_XSK_USO: XSk USO context, sync header slot for the CPU
> > + * @ICE_TX_BUF_XSK_DROP: XSk frame whose completions differ from its d=
escriptor
> > + *                       count, from dropped frames or split buffers
>
> [Severity: Low]
> This isn't a bug, but this description of ICE_TX_BUF_XSK_DROP doesn't
> match how ice_xsk_xmit_descs() uses it. That function also marks the last
> descriptor of every non-USO packet on the metadata path:
>
>     if (unlikely(split) || !uso) {
>         ...
>         ring->tx_buf[last].type =3D ICE_TX_BUF_XSK_DROP;
>         ring->xsk_uso_active++;
>     }
>
> For a packet that is transmitted and not split, nothing is dropped, and
> its completion count equals its descriptor count.
>
> Could the kernel-doc also say that this type is used to force the cleanup
> walk to reset the XSK_DESC entries?
>
> > + * @ICE_TX_BUF_XSK_DESC: XSk metadata-path frame, @xsk_completions com=
pletions
> >   */
>
> [ ... ]
>
> > diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/eth=
ernet/intel/ice/ice_xsk.c
> > --- a/drivers/net/ethernet/intel/ice/ice_xsk.c
> > +++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
> > @@ -153,14 +173,130 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct =
xsk_buff_pool *pool, u16 qid)
> >           qid >=3D vsi->netdev->real_num_tx_queues)
> >               return -EINVAL;
> >
> > -     err =3D xsk_pool_dma_map(pool, ice_pf_to_dev(vsi->back),
> > -                            ICE_RX_DMA_ATTR);
> > -     if (err)
> > -             return err;
> > +     /* No header slots are allocated then, see ice_xsk_cfg_uso_slots(=
). The
> > +      * pool flag is left alone, as copy mode is a fallback if this fa=
ils.
> > +      */
> > +     if (pool->tx_uso_supported &&
> > +         !ice_xsk_uso_ring_fits(vsi, vsi->num_tx_desc, pool))
> > +             netdev_warn(vsi->netdev, "Tx ring too small for USO with =
%u byte chunks, USO requests on queue %u are ignored\n",
> > +                         pool->chunk_size, qid);
> > +
> > +     /* Allocate the header slots before the pool is DMA mapped and ca=
n be
> > +      * published to the rings, so that a failure leaves them without =
it.
> > +      * Without XDP rings, rx_ring->xdp_ring is stale, and the slots a=
re
> > +      * allocated when the XDP rings are set up. A program can be atta=
ched
> > +      * without them while a reset is pending, so check for the rings.
> > +      */
> > +     xdp_ring =3D vsi->xdp_rings ? vsi->rx_rings[qid]->xdp_ring : NULL=
;
> > +     if (xdp_ring) {
> > +             err =3D ice_xsk_cfg_uso_slots(xdp_ring, pool);
> > +             if (err)
> > +                     return err;
> > +     }
> > +
> > +     err =3D xsk_pool_dma_map(pool, ice_pf_to_dev(vsi->back), ICE_RX_D=
MA_ATTR);
> > +     if (err && xdp_ring)
> > +             ice_xsk_cfg_uso_slots(xdp_ring, NULL);
> > +     return err;
> > +}
> > +
> > +/**
> > + * ice_xsk_free_uso_slots - free the USO header slots of an XDP Tx rin=
g
> > + * @ring: XDP Tx ring without outstanding descriptors
> > + */
> > +void ice_xsk_free_uso_slots(struct ice_tx_ring *ring)
> > +{
> > +     u32 i;
> > +
> > +     if (!ring->xsk_uso_pages)
> > +             return;
> > +
> > +     for (i =3D 0; i < ring->xsk_uso_nr_pages; i++) {
> > +             struct ice_xsk_uso_page *page =3D &ring->xsk_uso_pages[i]=
;
> > +
> > +             if (page->addr)
> > +                     dma_free_noncoherent(ring->dev, PAGE_SIZE, page->=
addr,
> > +                                          page->dma, DMA_TO_DEVICE);
> > +     }
> > +     kfree(ring->xsk_uso_pages);
> > +     ring->xsk_uso_pages =3D NULL;
> > +     ring->xsk_uso_nr_pages =3D 0;
> > +     ring->xsk_uso_slots_per_page =3D 0;
> > +     ring->xsk_uso_slot_stride =3D 0;
> > +}
> > +
> > +/**
> > + * ice_xsk_cfg_uso_slots - match the USO header slots of a ring to its=
 pool
> > + * @ring: XDP Tx ring without outstanding descriptors
> > + * @pool: buffer pool bound to the ring, or NULL
> > + *
> > + * Header slots are only needed when USO requests can be submitted. Th=
ey
> > + * belong to the ring, one per two descriptors, and are freed with it.=
 They
> > + * are allocated in single pages to avoid a large contiguous allocatio=
n.
> > + *
> > + * Return: 0 on success, -ENOMEM on allocation failure.
> > + */
> > +int ice_xsk_cfg_uso_slots(struct ice_tx_ring *ring, struct xsk_buff_po=
ol *pool)
> > +{
> > +     u32 stride =3D ALIGN(NET_IP_ALIGN + XSK_TX_USO_MAX_HEADER,
>
> [Severity: Low]
> Some architectures keep NET_IP_ALIGN at 2 and do not define
> ARCH_DMA_MINALIGN. There dma_get_cache_alignment() returns 1, so this
> stride works out to 258 bytes.
>
> ice_xsk_uso_slot() places slot n of a page at n * 258, which is 2 mod
> 4 for every odd slot. After the NET_IP_ALIGN pad is added, the header
> copy on those slots starts 4-byte aligned. The IP header that follows
> a 14-byte Ethernet header then lands at 2 mod 4. That is the
> misalignment NET_IP_ALIGN is meant to avoid. Even slots are fine, so
> only every other USO packet is affected.
>
> xsk_tx_uso_parse() and xsk_tx_uso_prepare_headers() then access the
> copied headers through struct iphdr and struct ipv6hdr pointers at
> that address. UBSAN alignment checking will flag this. On
> strict-alignment CPUs it can also trap if the compiler merges adjacent
> field accesses into a wider load or store.
>
> Would rounding the stride up to at least 4 bytes, or to something like
> SMP_CACHE_BYTES, keep every slot at the same alignment as slot 0?
>
> > +                        dma_get_cache_alignment());
> > +     u32 per_page =3D PAGE_SIZE / stride;
> > +     u32 nr_pages =3D DIV_ROUND_UP(ring->count / 2, per_page);
> > +     u32 i;
> > +
> > +     /* With fewer XDP rings than CPUs, queues share XDP rings and so =
would
> > +      * share their slots. USO requests are then ignored, as by driver=
s
> > +      * without USO support. The same goes for a Tx ring too small for=
 a
> > +      * maximum-size USO packet.
> > +      */
> > +     if (!pool || !pool->tx_uso_supported ||
> > +         ring->vsi->num_xdp_txq < num_possible_cpus() ||
> > +         !ice_xsk_uso_ring_fits(ring->vsi, ring->count, pool)) {
> > +             ice_xsk_free_uso_slots(ring);
> > +             return 0;
> > +     }
> > +     if (ring->xsk_uso_pages && ring->xsk_uso_nr_pages =3D=3D nr_pages=
)
> > +             return 0;
> > +
> > +     ice_xsk_free_uso_slots(ring);
> > +     ring->xsk_uso_pages =3D kcalloc(nr_pages, sizeof(*ring->xsk_uso_p=
ages),
> > +                                   GFP_KERNEL);
> > +     if (!ring->xsk_uso_pages)
> > +             return -ENOMEM;
> > +     ring->xsk_uso_nr_pages =3D nr_pages;
> > +
> > +     for (i =3D 0; i < nr_pages; i++) {
> > +             struct ice_xsk_uso_page *page =3D &ring->xsk_uso_pages[i]=
;
> > +
> > +             page->addr =3D dma_alloc_noncoherent(ring->dev, PAGE_SIZE=
,
> > +                                                &page->dma, DMA_TO_DEV=
ICE,
> > +                                                GFP_KERNEL);
> > +             if (!page->addr) {
> > +                     ice_xsk_free_uso_slots(ring);
> > +                     return -ENOMEM;
> > +             }
> > +     }
> > +     ring->xsk_uso_slot_stride =3D stride;
> > +     ring->xsk_uso_slots_per_page =3D per_page;
> >
> >       return 0;
> >  }
> >
> > +/* Every USO packet takes a context and a header descriptor, so in-fli=
ght
> > + * context descriptors are never adjacent and, as the ring size is eve=
n, half
> > + * the context index is a unique header slot. Return the page and set =
the slot
> > + * offset within it.
> > + */
> > +static struct ice_xsk_uso_page *
> > +ice_xsk_uso_slot(const struct ice_tx_ring *ring, u16 ctx_idx, u32 *off=
set)
> > +{
> > +     u32 slot =3D ctx_idx >> 1;
> > +
> > +     *offset =3D slot % ring->xsk_uso_slots_per_page *
> > +               ring->xsk_uso_slot_stride;
> > +     return &ring->xsk_uso_pages[slot / ring->xsk_uso_slots_per_page];
> > +}
> > +
> >  /**
> >   * ice_realloc_rx_xdp_bufs - reallocate for either XSK or normal buffe=
r
> >   * @rx_ring: Rx ring
>
> [Severity: Medium]
> Does num_xdp_txq =3D=3D num_possible_cpus() actually guarantee that this
> XDP ring belongs to a single queue?
>
> ice_vsi_alloc_q_vectors() can return with fewer vectors than it was
> asked for. If an allocation fails partway, it sets vsi->num_q_vectors
> to the number it got and returns 0. ice_vsi_map_rings_to_vectors()
> then puts several Rx rings on the same q_vector. For each of them,
> ice_xdp_ring_from_qid() returns the first XDP ring on
> rx_rings[qid]->q_vector->tx.
>
> So two Rx queues on one vector get the same xdp_ring. Meanwhile
> num_xdp_txq still equals num_possible_cpus(), and this check passes.
>
> In that case one queue allocates the slots and its sibling can tear
> them down. Any of these on the other queue ends in
> ice_xsk_cfg_uso_slots() freeing xsk_uso_pages:
>
>   - binding a pool without USO
>   - a failed xsk_pool_dma_map() in ice_xsk_pool_enable()
>   - an unbind
>
> The first queue may still have USO context and header descriptors in
> flight on that ring when this happens. ice_qp_dis() for the sibling
> stops vsi->xdp_rings[q_idx], which need not be the shared ring, so
> nothing quiesces the ring before dma_free_noncoherent() runs.
>
> Two queues sharing one ring->xsk_pool was already broken before this
> patch. Freeing the header pages under in-flight descriptors is new
> here.
>
> Should this condition also cover vsi->num_q_vectors < vsi->num_rxq? Or
> should it check more directly that rx_rings[qid]->xdp_ring is not
> shared with another queue?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208120959.1194255-1-magnus.karlsson%40intel.com
