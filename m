Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113E6606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 11:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6pFx2dUo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQGgsNoB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9F8660687;
	Fri, 11 Dec 2026 11:00:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gCrYxweyv18k; Fri, 11 Dec 2026 11:00:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6BAD360681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796986855;
	b=edPA4U+OhGiOemrNC8GDEQtpR8pjZlXjHXv45DuGXrHeXsZF41rKFACn2hdkbqNnfw8G
	 JRoAeExY9YLA3Fd/yz5Hq49uJwirKGUK/yLwlSvCg6XNLWZ+RxjBpxZ6dm7Ihrv8L8DhH
	 4nmIdMbsF+wXDc9VS9ZrcF4OQ+qc6yFofMDJ8esmXuYhIAinENCuFuJTLTl7SgDj9z52n
	 OWLMyu+wrWX/25dA1zrn5N9VQSuD405WXXektURHPUN0D3Z2aPBXHuvszU/WRnj78ivPT
	 GdWEkwA1cJCLWt6y0jcjxO7l1MDDTn6rOd+fsZNJmQ/AFQ9aByjWE8yHYCqavgsseww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796986855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=X0kBz3lDJVxzVyi/YpQNsBMpTV+1cZ0UqM+kHLrOPBg=;
	b=AqTtv/GcJRdOc80gU6yyKZmoMr4hlXLkt6XUag6JhLf1D29tcV/39AVr8dOL7Z5ckSbS
	 K0Y+9bmCBcI/m0ap9gTXg76cNwfmfIykePxJc1OyYSyagCshI3mkOWhBFMdYDW7mDEPVS
	 Ck1zw4pVVrdXv65SPO+8Q7A3JB3q9rJKaMY8SCVatIgog879eERNbzRHlYgQvKmn4tZ+k
	 PvwhQQhEZsAWJRWHsh7MyUDcdTvJJvNACYAgrvKu0lKvnwgB6Ry8YMDti4jakBMFim/02
	 QIGFkrviGfKccx8U+cQ2t1GaMxAgbiyy2Qm8RDYbG4OKUE3JFtz6MYx/ZJUSZLo+CXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796986855;
	bh=X0kBz3lDJVxzVyi/YpQNsBMpTV+1cZ0UqM+kHLrOPBg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6pFx2dUoRPAAXmozRmX+E3zyvQFfTR0LUGphua107ZoivgnfQDDSILYiG22CmjI/l
	 NqbQWtg02Sqqm1NF3671ZDh8HakXpFKVhoUlC9j1HEulDElcEeqRcbr0PZmXioahfS
	 /3N+iroMnDUfvmqtbk+KyWmsk7iGzt2gxPLFwBSf/IAsqkXlnHOm6YbRtZBi/QYxxz
	 pNGoLn9FyqB5WAn24QTkWdeCi2kSQhGwhw3rQmEvrgrIbHIFqj7fxFv1fGLo7yKlJI
	 4jtwWjViXLszSo7xuyjNHwKiKrYfQ72xafThLlcdgRxFYUOsGN1fb6WwmiP6HNR5Um
	 +jN7aRbnGVjxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6BAD360681;
	Fri, 11 Dec 2026 11:00:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 00ECA372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:00:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E744F40150
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HwXXFd0QhNNQ for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 11:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C7A2C400BD
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FQGgsNoB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C7A2C400BD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:00:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D0AED62955;
 Fri, 11 Dec 2026 11:00:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DA501F0092B;
 Fri, 11 Dec 2026 11:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796986850;
 bh=X0kBz3lDJVxzVyi/YpQNsBMpTV+1cZ0UqM+kHLrOPBg=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=FQGgsNoBdSHvXGXgUTf4o0VuoRbnw9vjq3bnGOLAoueyf0l6YbqC/TYyMWYj9kxEt
 Kv6Wtrr3G7vg4zmb0aI+JFGvPK04xQpH1a4JEA09Asg0gVFzOhRCdykKxXC8sD0q33
 Z+6HkkkxuBJl0v9i3rk6N1ENmc7H7GlWhXWyz0GGmzY5sgpjqk5f+nmxmPuX+aCEJc
 GMQDGVEq170YDNPz3Os7CkdvN5U0KZu1D9Il1vFTlSgzYQCzFhZuuh2Tv6eSsYeP4h
 YwkceeR8OorT+XYC6TNZ+UPcpzoWTeqt0erUWdhXjkoWoZ7MXJMBVlj9LFp57T8W3r
 yvf+pjCUNWNyw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy
 drivers
In-Reply-To: <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
 <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
 <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com>
Date: Fri, 11 Dec 2026 12:00:47 +0100
Message-ID: <878q1wt734.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Magnus Karlsson <magnus.karlsson@gmail.com> writes:

> On Thu, 10 Dec 2026 at 17:20, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wr=
ote:
>>
>> Magnus Karlsson <magnus.karlsson@intel.com> writes:
>>
>> > Let zero-copy drivers offer the UDP Segmentation Offload (USO) that the
>> > previous patch added for copy mode. Drivers advertise support with
>> > tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
>> > user space as the new tx-uso-zc netdev XSK feature. A pool bound in
>> > zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
>> > without tmo_supports_uso keep handling a USO request as invalid
>> > metadata, so xsk_tx_metadata_request() ignores the packet's metadata, =
as
>> > before.
>> >
>> > The core exports xsk_tx_uso_validate() from the previous patch and thr=
ee
>> > new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadata =
of
>> > a packet, copies its header into kernel-owned memory supplied by the
>> > driver and validates it with the validator from the previous patch, so
>> > that user space cannot change the header after it has been validated. =
As
>> > in copy mode, requests that produce more than one datagram also need
>> > NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
>> > gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request is
>> > dropped. Launch time is not supported
>> > in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
>> > header for hardware segmentation, by clearing the IP length and checks=
um
>> > fields and removing the aggregate length from the UDP checksum seed.
>> > xsk_tx_invalid_descs() lets a driver count dropped requests in
>> > tx_invalid_descs. With a shared UMEM the owning socket is unknown, so
>> > they are then only counted when a single socket transmits on the pool.
>>
>> Sorry for the slow turnaround, Magnus! This patch had me thinking about
>> userland discoverability/feature support, and default behavior. More
>> later...
>
> No worries and thanks for the review.
>
>> [...]
>>
>> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentat=
ion/networking/xsk-tx-metadata.rst
>> > index 5a002ddbb1af..984618fe8b42 100644
>> > --- a/Documentation/networking/xsk-tx-metadata.rst
>> > +++ b/Documentation/networking/xsk-tx-metadata.rst
>>
>> > @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
>> >  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
>> >  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
>> >  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_TI=
ME``
>> > +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-copy =
mode
>> > +
>> > +``tx-uso-zc`` reports driver capability. In both modes, segmentation =
is
>> > +also switched by the device's ``tx-udp-segmentation`` feature, subjec=
t to
>> > +the limits described in the UDP Segmentation section. A driver may al=
so be
>> > +unable to offer USO in some configurations and then ignores USO reque=
sts,
>> > +as drivers without ``tx-uso-zc`` do.
>>
>> With timestamps we can lose the timestamp but still send a valid packet.
>> With launch time, it can go out at the wrong time. And with checksums,
>> we can send a packet with a bad checksum if the driver doesn't do the
>> offload. So our TX metadata already has some loose semantics.
>>
>> For the sake of discussion: I wonder if we really want another footgun?
>> With USO, ignoring the request changes the packet layout itself. I mean,
>> we can end up with unsegmented packet w/o checksum?
>
> Yes, and you are right we do not want this. We want the same semantics
> as in copy-mode: a request is either segmented by the device or
> dropped and counted. So strict semantics it is.
>
>> Could the feature bit reflect the actual configuration instead? Or would
>> that need a per-queue configuration, which maybe hints for a need of a
>> query/validate interface on the socket layer?
>
> I do not think a feature bit would be reliable as conditions can
> change after binding. A per-queue bit could be stale by the time an
> application reads it due to device changes.

Right... maybe just keep it for discovery, and let bind check whether
the queue can actually do what the app needs.

>> Also, could we drop and count requests that can't be fulfilled? For me,
>> if a user requests an offload, and gets something else. That's...
>> run-time debugging no one wants. I'd rather have a fail, and the app can
>> do the splitting itself if bind fails.
>
> Agreed. How about something like this for a v3:
>
> * USO becomes opt-in with a new bind flag, e.g., XDP_USE_USO or just
> XDP_USO. Reserving Tx metadata space no longer implies USO, which
> should answer your question for patch 4.
>
> * A zero copy bind fails if the driver cannot offer USO on that queue.
> The application then finds this out by bind time and can segment the
> packet itself.
>
> * After bind, a USO request that cannot be segmented is dropped and
> counted, never sent as is.
>
> With this, I think your table below should have no "silently ignored"
> rows left and zero-copy behaves like copy mode.

Instead of XDP_USE_USO, maybe have one pre-bind socket option with a
mask of required TX offloads? USO can be the only bit we support for
now. Then, reserving metadata space wouldn't opt in. The mask says what
the bind must support; the TX metadata still says what to do for each
packet.

If the queue can't provide USO, fail the bind so the app can split the
packets itself. If support goes away after bind, drop the request and
return its buffers. Don't send it unsplit...

Makes sense?

>> Now we have something like:
>>
>> Failure reason                                               Behavior
>> ------------------------------------------------------------------------=
-----------------
>> Too few XDP TX rings                                         USO request=
 silently ignored
>> TX ring configured too small for USO                         USO request=
 silently ignored
>> USO header storage unavailable                               USO request=
 silently ignored
>>
>> USO disabled through ethtool, and segmentation               Packet drop=
ped
>>   is required
>> Invalid USO headers or metadata                              Packet drop=
ped
>> Hardware segmentation limits exceeded                        Packet drop=
ped
>>
>> Maybe we should think about error in completion, or a more elaborate
>> error stat?
>>
>> As a start I think we should be strict when a user expect offloads,
>> rather than best effort.
>>
>> [...]
>>
>> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
>> > index 31658ab9d024..0dd32b3ca22e 100644
>> > --- a/net/xdp/xsk.c
>> > +++ b/net/xdp/xsk.c
>> > @@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
>> >  }
>> >  EXPORT_SYMBOL(xsk_tx_release);
>> >
>> > +/**
>> > + * xsk_tx_invalid_descs - account Tx descriptors rejected by the driv=
er
>> > + * @pool: buffer pool the descriptors were consumed from
>> > + * @nb_descs: number of rejected descriptors
>> > + *
>> > + * Report descriptors that were consumed from the Tx ring but rejecte=
d by the
>> > + * driver in the tx_invalid_descs statistic. The driver must still co=
mplete
>> > + * them. With a shared umem the owning socket is unknown, so the desc=
riptors
>> > + * are only accounted when a single socket transmits on @pool. The so=
cket is
>> > + * looked up when the drop is reported, so if a socket is closed or b=
ound on
>> > + * @pool after the descriptors were peeked, they can be accounted to =
another
>> > + * socket or not at all.
>>
>> Hmm, so the core knows which TX ring each descriptor came from, but the
>> batch passed to the driver doesn't keep that information. If A and B
>> share a pool and the driver rejects A's request, the helper counts
>> nothing while both are bound. If A has been removed by then, it can
>> charge B instead.
>>
>> ...now maybe this is more of an extension but, would it help counting
>> driver rejections against the pool rather than guessing the socket? A
>> descriptor can be valid even if the driver can't perform the requested
>> offload. Keep that count separate from tx_invalid_descs? It tells the
>> app that the pool had a drop, not which request failed. The completion
>> still just returns the buffer.
>
> How about introducing a new error counter on the socket, for example
> tx_offload_dropped (so it could be used by other tx offloads in the
> future, if needed)? Or should we go with something more specific like
> tx_uso_dropped? The drawback with the latter is that we might end up
> with a heap of error counters as the number of tx offloads grow,
> though it is more specific.

tx_offload_dropped sounds better than a counter per offload. I'd make it
a pool counter, though, unless we keep track of which socket submitted
the request. Reading it via the socket is fine; sockets sharing a pool
should see the same count.

>> I think my TL;DR is -- I would like a stricter mode. If I want to use
>> USO, I need to to behave correctly always. I also need reliable knobs to
>> know what didn't go out, and why.
>
> Agreed. Will spin a v3 next week.

Nice! Looking forward to!


Have a nice w/e!
Bj=C3=B6rn
