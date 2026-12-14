Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA0F606A327
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 08:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DDLzNMDm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVS2c5SX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BC89406B8;
	Mon, 14 Dec 2026 08:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i1gaKKXVRotj; Mon, 14 Dec 2026 08:55:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A19E406A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797238558;
	b=JYHcxUk0N+Azoi1DYSMBeSbIEiiCNJIkWH1aoeRuDTuOCE9q+YrPj932YeWVnOTui2+5
	 C2nuiy9RL0HFj2335P/l8eGZXB1hismxbtkbaDqOgklXMbsVZj2owINJo89fOFe4PpWhB
	 BAvcELgPFrYeglh+6iEAvYFcZMY6ksH/vw5mz41pmNrrpDOv9AMFZkVVk768cRpaGhx0L
	 KVMTuxg9eZw3xqjiMDwpdWwBFJcayfpo2jLH4qPSBrn6Kbo/Rl6qzX6fiC1nBsWRFV2Bb
	 jjioXZK91Rtt2myAvcAWBTp+hR0TTquug9wRkWh4ZXFlCQcu4Dwov201W2uSOJJWJAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797238558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
	b=KXvJS4/Mn7vLahaXTtvSCwA1zwx+xlm03BXCAMisGHin9D/0I+zZj29jQBkKLBb4cw/h
	 bbNGiduriaJDKfWGw+rnls8VZ5hfO+BF1WNi3MyklZ3USEnQep7J8x9TEh9xhuralosWl
	 Y93jrKGb5WuYuLI444UNjN5bpMP+Cal8qP3/mu4CHVZIuJBuytQ0PWq+ixBSJ6ouATP8C
	 /Moxm4W/UrQNm1223Wgfxg5WarJPbmUhqlsmt7MjqNAVfXAS8Kc8gFrZn6besollckpo2
	 4p3LnWM1UeVHm9S08zNdaeXI1I6qLV7oCpsWUXPRiLovNddBJ0+TJWYT6cuCnL8Vktg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797238558;
	bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DDLzNMDm2cCVY0yrZ0Y/Mdr77xaOYd/SWdm3XpEbFA34kyZLk6xwDj+vDCcTO0WNQ
	 E4KrXMwUdD/PzAvNRuuzEp7sl6nzX3goNHWmSyuUQFEpcfLxwG38XuggpzEsvlFp9S
	 O/Ae1O1IfP4yFytLVSRryKZVWB0PBxBpb6k9D3OmGlMQ/lLsx2cZZgHx3rZDPJZJ7w
	 0/HWgmQHJD39BpPOXp9dd6cPZpJUgyV2bOLQVjbYFOdc4/pPZV3VLktcHmjLG3JVFe
	 3EAmaBjussCOQtSfNaxBS95ZUp02IfE1Z7eflgHmZLy1SlxcAhBM8s+zFVPpxYywWq
	 TDmRwov0qZDxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A19E406A8;
	Mon, 14 Dec 2026 08:55:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E5914AB
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:55:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7F68740121
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:55:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mMDwRIFR1aLc for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 08:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7F2ED4009C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::102e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com;
 envelope-from=magnus.karlsson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pVS2c5SX
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F2ED4009C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:55:55 +0000 (UTC)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso1772816a91.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 00:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797238555; x=1797843355; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
 b=pVS2c5SXHBDoKNxGHsxptRjxwsqs9Hdgux2fETM9bsIOAjFVUncHfFqRtRBZBciP2e
 +HcC9KjfOi9Q9WFQzKSpBeCobKhANHvGPBUIjs5DyJsGCnyvFdZJmRkdRZmrZ74Ri4gn
 vm0EH0M7dQ3GhRnEbYqA+//rgaAHXii50I4DA3RA9+lZqRxWpaKDjftrAAg9Kbopb1Ty
 PqrtX4o4VUfSxOTmRXy/43JjomIm0yw/1qsU3ytxon5XTsSTn223tLWiNcolofF/WJlI
 CM+Ndss2Qj3wGstyzs9KkJc2ZuphTRCcHEOutXhnA573u8xIbbbLYbby1bGi5mVkxOgq
 ldEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797238555; x=1797843355;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hYwcWO84q+XzL8oQgBKVQJpooKs0kvRLKiwnvwNwKpc=;
 b=mtQLAUOQR+/wBde1EBwN0IF9NpMu8Ll2P3QczZ3IiLCJJSIcxILyA1OwZUlIw6OJNh
 5/9eho0xCI57xg7F5IasZ/4YkBLTAHNN7X543CqSKKaUAynA+Za92LmZLke90imQf3lM
 8U59Qdok3XE69D158lToPv+wG2WIsapeM3c90Q42MpoLdrA7chepfbMbT7ynhmhWxKYJ
 DB2Sp/VsCs6A9SMOgZ6FuvUpM+JTaqcbR/neov1P9qbwu7ZKZSkDEJkoFbOkuy94TySU
 KTNOnXglqOzmDsH76dk9GofaFe4HCSyHadbrGNX5+ypH4ESWOhFeNgukv0y+tP5uqKGu
 25pQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH0PxFU5ycDQp5VhX2UkMpboR3H4y3IfCMoR0DiBbxzkaivAt7PYcpNpyCZ3hrvvN3DEErks3+FBaI3w934Cz8=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGqWmGg45w9GHoD0liqOA3IdoZocyjSQ4kpf3HJlc2ebykqkDhV
 nUxUyQi6StymG/eZGh2QvAFO35U3FKBs2g6ahZdr+5KPCHllZV6BIl4gmM9h9bVKo4MlkUG5vtB
 ZaLH5/5DPLOavUKl/Z1kJtjsHJ+igbz0=
X-Gm-Gg: AZFdTZc3PxcgevFykvbsnuX+pX5dk+NQdK+qF0kcDMisFb2Jzy62lP2pJ2LwItGACjv
 NnEQlqlezJmoMFMZT/R8GqFG+1X4Losfsl3JM7pC+/AFONvPH9+pu8OiOUUogANfMjuPQURcnGT
 q8VUMMpzR8jMGSie0DCQ2ODHHlbsOGKlzp0CdFUCw26u4dpKZIBCukkbouoofb7h8b6CuqEH5Sq
 XUwZ77a+Wn0Ws4yOQ+S8H/QXjRxtEm5ZZn97AIS5GrDyAY6RMStZcb9wX8O6Rgrx53SdEtAyu2t
 CT1xW0l3mOXHMNgI40iHbc/MzTT3GnMmFdvErEnKjpbODcp8cMhWHWHypgTuLL5MOtk6AXLhGG7
 8fGUf9hBo9TJB2mWYir2XWnKT3klmFhYeZXN9P+qGC67N0aclnAUxoQyvXQBQ
X-Received: by 2002:a17:90a:dfcd:b0:3b8:ba8a:f10b with SMTP id
 98e67ed59e1d1-3b8e9d2f593mr4252084a91.1.1797238555100; Mon, 14 Dec 2026
 00:55:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
 <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
 <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com>
 <878q1wt734.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <878q1wt734.fsf@all.your.base.are.belong.to.us>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 09:55:42 +0100
X-Gm-Features: Aa3M54r_-VRz8r5cLTGjZyN5W3wie8Vv0o8-JJ32MyUWS2BGGj5QqD5IXJjZIyE
Message-ID: <CAJ8uoz1-5g_32162dADFYSJyYyPfJXXXmjFRErMdSPT+Hvi8gg@mail.gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 12:00, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrot=
e:
>
> Magnus Karlsson <magnus.karlsson@gmail.com> writes:
>
> > On Thu, 10 Dec 2026 at 17:20, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> =
wrote:
> >>
> >> Magnus Karlsson <magnus.karlsson@intel.com> writes:
> >>
> >> > Let zero-copy drivers offer the UDP Segmentation Offload (USO) that =
the
> >> > previous patch added for copy mode. Drivers advertise support with
> >> > tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
> >> > user space as the new tx-uso-zc netdev XSK feature. A pool bound in
> >> > zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
> >> > without tmo_supports_uso keep handling a USO request as invalid
> >> > metadata, so xsk_tx_metadata_request() ignores the packet's metadata=
, as
> >> > before.
> >> >
> >> > The core exports xsk_tx_uso_validate() from the previous patch and t=
hree
> >> > new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadat=
a of
> >> > a packet, copies its header into kernel-owned memory supplied by the
> >> > driver and validates it with the validator from the previous patch, =
so
> >> > that user space cannot change the header after it has been validated=
. As
> >> > in copy mode, requests that produce more than one datagram also need
> >> > NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
> >> > gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request i=
s
> >> > dropped. Launch time is not supported
> >> > in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
> >> > header for hardware segmentation, by clearing the IP length and chec=
ksum
> >> > fields and removing the aggregate length from the UDP checksum seed.
> >> > xsk_tx_invalid_descs() lets a driver count dropped requests in
> >> > tx_invalid_descs. With a shared UMEM the owning socket is unknown, s=
o
> >> > they are then only counted when a single socket transmits on the poo=
l.
> >>
> >> Sorry for the slow turnaround, Magnus! This patch had me thinking abou=
t
> >> userland discoverability/feature support, and default behavior. More
> >> later...
> >
> > No worries and thanks for the review.
> >
> >> [...]
> >>
> >> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Document=
ation/networking/xsk-tx-metadata.rst
> >> > index 5a002ddbb1af..984618fe8b42 100644
> >> > --- a/Documentation/networking/xsk-tx-metadata.rst
> >> > +++ b/Documentation/networking/xsk-tx-metadata.rst
> >>
> >> > @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
> >> >  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
> >> >  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
> >> >  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_=
TIME``
> >> > +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-cop=
y mode
> >> > +
> >> > +``tx-uso-zc`` reports driver capability. In both modes, segmentatio=
n is
> >> > +also switched by the device's ``tx-udp-segmentation`` feature, subj=
ect to
> >> > +the limits described in the UDP Segmentation section. A driver may =
also be
> >> > +unable to offer USO in some configurations and then ignores USO req=
uests,
> >> > +as drivers without ``tx-uso-zc`` do.
> >>
> >> With timestamps we can lose the timestamp but still send a valid packe=
t.
> >> With launch time, it can go out at the wrong time. And with checksums,
> >> we can send a packet with a bad checksum if the driver doesn't do the
> >> offload. So our TX metadata already has some loose semantics.
> >>
> >> For the sake of discussion: I wonder if we really want another footgun=
?
> >> With USO, ignoring the request changes the packet layout itself. I mea=
n,
> >> we can end up with unsegmented packet w/o checksum?
> >
> > Yes, and you are right we do not want this. We want the same semantics
> > as in copy-mode: a request is either segmented by the device or
> > dropped and counted. So strict semantics it is.
> >
> >> Could the feature bit reflect the actual configuration instead? Or wou=
ld
> >> that need a per-queue configuration, which maybe hints for a need of a
> >> query/validate interface on the socket layer?
> >
> > I do not think a feature bit would be reliable as conditions can
> > change after binding. A per-queue bit could be stale by the time an
> > application reads it due to device changes.
>
> Right... maybe just keep it for discovery, and let bind check whether
> the queue can actually do what the app needs.
>
> >> Also, could we drop and count requests that can't be fulfilled? For me=
,
> >> if a user requests an offload, and gets something else. That's...
> >> run-time debugging no one wants. I'd rather have a fail, and the app c=
an
> >> do the splitting itself if bind fails.
> >
> > Agreed. How about something like this for a v3:
> >
> > * USO becomes opt-in with a new bind flag, e.g., XDP_USE_USO or just
> > XDP_USO. Reserving Tx metadata space no longer implies USO, which
> > should answer your question for patch 4.
> >
> > * A zero copy bind fails if the driver cannot offer USO on that queue.
> > The application then finds this out by bind time and can segment the
> > packet itself.
> >
> > * After bind, a USO request that cannot be segmented is dropped and
> > counted, never sent as is.
> >
> > With this, I think your table below should have no "silently ignored"
> > rows left and zero-copy behaves like copy mode.
>
> Instead of XDP_USE_USO, maybe have one pre-bind socket option with a
> mask of required TX offloads? USO can be the only bit we support for
> now. Then, reserving metadata space wouldn't opt in. The mask says what
> the bind must support; the TX metadata still says what to do for each
> packet.

Sounds better. How about reusing the XDP_TXMD_* flags for this
setsockopt? Only USO will have an effect at the moment, but others
might want to have this "strict" feature in the future.

> If the queue can't provide USO, fail the bind so the app can split the
> packets itself. If support goes away after bind, drop the request and
> return its buffers. Don't send it unsplit...
>
> Makes sense?

Another question is the tx_offload_dropped counter. Should it count
dropped descriptors or packets? The first is always well defined even
when packets are messed up and the other counters on the Tx side are
also per descriptor. Counting packets though makes more sense from an
application point of view. Both units are already used for counters,
for example rx_invalid_descs (descriptors) and rx_dropped (packets).
What do you think?

> >> Now we have something like:
> >>
> >> Failure reason                                               Behavior
> >> ----------------------------------------------------------------------=
-------------------
> >> Too few XDP TX rings                                         USO reque=
st silently ignored
> >> TX ring configured too small for USO                         USO reque=
st silently ignored
> >> USO header storage unavailable                               USO reque=
st silently ignored
> >>
> >> USO disabled through ethtool, and segmentation               Packet dr=
opped
> >>   is required
> >> Invalid USO headers or metadata                              Packet dr=
opped
> >> Hardware segmentation limits exceeded                        Packet dr=
opped
> >>
> >> Maybe we should think about error in completion, or a more elaborate
> >> error stat?
> >>
> >> As a start I think we should be strict when a user expect offloads,
> >> rather than best effort.
> >>
> >> [...]
> >>
> >> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> >> > index 31658ab9d024..0dd32b3ca22e 100644
> >> > --- a/net/xdp/xsk.c
> >> > +++ b/net/xdp/xsk.c
> >> > @@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
> >> >  }
> >> >  EXPORT_SYMBOL(xsk_tx_release);
> >> >
> >> > +/**
> >> > + * xsk_tx_invalid_descs - account Tx descriptors rejected by the dr=
iver
> >> > + * @pool: buffer pool the descriptors were consumed from
> >> > + * @nb_descs: number of rejected descriptors
> >> > + *
> >> > + * Report descriptors that were consumed from the Tx ring but rejec=
ted by the
> >> > + * driver in the tx_invalid_descs statistic. The driver must still =
complete
> >> > + * them. With a shared umem the owning socket is unknown, so the de=
scriptors
> >> > + * are only accounted when a single socket transmits on @pool. The =
socket is
> >> > + * looked up when the drop is reported, so if a socket is closed or=
 bound on
> >> > + * @pool after the descriptors were peeked, they can be accounted t=
o another
> >> > + * socket or not at all.
> >>
> >> Hmm, so the core knows which TX ring each descriptor came from, but th=
e
> >> batch passed to the driver doesn't keep that information. If A and B
> >> share a pool and the driver rejects A's request, the helper counts
> >> nothing while both are bound. If A has been removed by then, it can
> >> charge B instead.
> >>
> >> ...now maybe this is more of an extension but, would it help counting
> >> driver rejections against the pool rather than guessing the socket? A
> >> descriptor can be valid even if the driver can't perform the requested
> >> offload. Keep that count separate from tx_invalid_descs? It tells the
> >> app that the pool had a drop, not which request failed. The completion
> >> still just returns the buffer.
> >
> > How about introducing a new error counter on the socket, for example
> > tx_offload_dropped (so it could be used by other tx offloads in the
> > future, if needed)? Or should we go with something more specific like
> > tx_uso_dropped? The drawback with the latter is that we might end up
> > with a heap of error counters as the number of tx offloads grow,
> > though it is more specific.
>
> tx_offload_dropped sounds better than a counter per offload. I'd make it
> a pool counter, though, unless we keep track of which socket submitted
> the request. Reading it via the socket is fine; sockets sharing a pool
> should see the same count.
>
> >> I think my TL;DR is -- I would like a stricter mode. If I want to use
> >> USO, I need to to behave correctly always. I also need reliable knobs =
to
> >> know what didn't go out, and why.
> >
> > Agreed. Will spin a v3 next week.
>
> Nice! Looking forward to!
>
>
> Have a nice w/e!
> Bj=C3=B6rn
