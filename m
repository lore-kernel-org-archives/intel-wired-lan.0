Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBD6606A6A3
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 14:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=D0sTrUEg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKAsBtal
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8728C80E7D;
	Mon, 14 Dec 2026 14:39:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RM3_gPgkZG92; Mon, 14 Dec 2026 14:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A43CF80E6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797259198;
	b=lb2S7zgV2pWcQCoTJTN86IM/LfRv+m6TqfqJaElTLeKo1umggTF6g3lTlu8u2Ma5H6O4
	 VyM8rv+3+gGJcu08WICGM+XO66wF9kKYHihBHDp/5gB2otA8vbp2qASqlIpI3pRue9QXM
	 OR2cEaH1D/z+RvO83RSInRdhhReoeWwoLqFmsL3c1oPAVWoRtg8smj2fWRSpoD8nIMCwJ
	 +KTMwLAe045UUrGiHPQ4vAwIuB3eQmhS4cMPLYyWE1QatRfBlU2KPJeNp/OJ8nE+RegRA
	 kZJ3cNIwmCTKVjHy2SshmfKk+zUk92qM3ehLYpAji26aFG7NnBW0MW1ojAGarpQkssQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797259198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vzeXMx6K8itA2hnA78Btnf20QaUxJv8TrgsGmnVsLPA=;
	b=gcHD3oO6PWJSXovU9RJJEMoH5uoE7uvlRbVmyhozK74BSSM/0PNOIJoa8v+F6N1eSex6
	 oI4IEpQ5X2hBb1ee7meGG3gVDknU5XADT5G7B7iH9yi85NxIVogPFbotU9d24MRNVcaqO
	 OStO7hD+IDExyKycRjoczw0k/IUkgzsExQfhNsmVRtj3jhQUVkLoPt2YXbjUao/j9/7d/
	 Q82hBryBUoIorQPdsoTUtZhmD5em40ymAV2hL8hnDOfiwihs2O79C9CMOoVgXwYLSLUuC
	 I3ufntL02KgGv4rae/GEal621gZ1htwEYRenqw65zGN10S46a2oZKFSRkxlA1E9uSKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797259198;
	bh=vzeXMx6K8itA2hnA78Btnf20QaUxJv8TrgsGmnVsLPA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D0sTrUEg5Dp/scaHEDxswWqcBcJ9j1Nu/wY7dbtrgysTgL7IJAkCGImDN052G8CbG
	 uRU3c7QJ63oIY55tDTWFTu9H6Ig+QU4epzFSBdBHV9HX0ua89/ifozySMS/HR4Tbiy
	 yxTAWeiOl/dYRdhDxUE2JcdNqbvv+R4KeqvNampaSp9G30xHVeAn5dr7DKqoUShQh9
	 c698apIei4vk+sqprBkJ8lecVWjMZQ6rJw6qK9tZv7xiBzLPpYFLl7K4KpLMWoKd/l
	 k7oLKENoKVzT4F0x6pmLJXjl4mfkM1xz4eg379KxElorKOgsDyuTVubGes/LB9GK/g
	 weO8qcSa0pLiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A43CF80E6F;
	Mon, 14 Dec 2026 14:39:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D216A111
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:39:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C445D40689
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Do2sS2ruZj8b for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 14:39:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE7B3405A2
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CKAsBtal
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE7B3405A2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:39:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B6D141ACD;
 Mon, 14 Dec 2026 14:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056401F01564;
 Mon, 14 Dec 2026 14:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259194;
 bh=vzeXMx6K8itA2hnA78Btnf20QaUxJv8TrgsGmnVsLPA=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=CKAsBtal8Z92n3BW8WNhHRfT4ar1id290rOOgwMaE8jCmP4TizXrcQQMr+/jYRmQn
 yYTvbtMlfB8Y6cMX2M3BNZuE6Wjbo+QNghgPlqKSpbW91ipMt4XxPGWdHxZCFHBFBc
 frzZgrFzuhk1Ta/9c5bHoty02tKHLE3NS6MjzS8xmBoRSzxI8V2vb7cnBBJtcYszp1
 Qp9sztjPuzNpAdl74dbgRV0QxrMIIaHqFtr0nrfcg+LZbUCHr2/7pHwJJCmz/b4UBt
 Cs8N6Vc2EfKYrDejmldd+sx/fyWAMX0qrDkryUs7OFE46QKy2QvdlyW39kgFFIn4bn
 Wo/OLINSAYU9Q==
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
In-Reply-To: <CAJ8uoz1-5g_32162dADFYSJyYyPfJXXXmjFRErMdSPT+Hvi8gg@mail.gmail.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
 <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
 <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com>
 <878q1wt734.fsf@all.your.base.are.belong.to.us>
 <CAJ8uoz1-5g_32162dADFYSJyYyPfJXXXmjFRErMdSPT+Hvi8gg@mail.gmail.com>
Date: Mon, 14 Dec 2026 15:39:51 +0100
Message-ID: <87o6aorknc.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Magnus Karlsson <magnus.karlsson@gmail.com> writes:

> On Fri, 11 Dec 2026 at 12:00, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wr=
ote:
>>
>> Magnus Karlsson <magnus.karlsson@gmail.com> writes:
>>
>> > On Thu, 10 Dec 2026 at 17:20, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>=
 wrote:
>> >>
>> >> Magnus Karlsson <magnus.karlsson@intel.com> writes:
>> >>
>> >> > Let zero-copy drivers offer the UDP Segmentation Offload (USO) that=
 the
>> >> > previous patch added for copy mode. Drivers advertise support with
>> >> > tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
>> >> > user space as the new tx-uso-zc netdev XSK feature. A pool bound in
>> >> > zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
>> >> > without tmo_supports_uso keep handling a USO request as invalid
>> >> > metadata, so xsk_tx_metadata_request() ignores the packet's metadat=
a, as
>> >> > before.
>> >> >
>> >> > The core exports xsk_tx_uso_validate() from the previous patch and =
three
>> >> > new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metada=
ta of
>> >> > a packet, copies its header into kernel-owned memory supplied by the
>> >> > driver and validates it with the validator from the previous patch,=
 so
>> >> > that user space cannot change the header after it has been validate=
d. As
>> >> > in copy mode, requests that produce more than one datagram also need
>> >> > NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
>> >> > gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request =
is
>> >> > dropped. Launch time is not supported
>> >> > in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
>> >> > header for hardware segmentation, by clearing the IP length and che=
cksum
>> >> > fields and removing the aggregate length from the UDP checksum seed.
>> >> > xsk_tx_invalid_descs() lets a driver count dropped requests in
>> >> > tx_invalid_descs. With a shared UMEM the owning socket is unknown, =
so
>> >> > they are then only counted when a single socket transmits on the po=
ol.
>> >>
>> >> Sorry for the slow turnaround, Magnus! This patch had me thinking abo=
ut
>> >> userland discoverability/feature support, and default behavior. More
>> >> later...
>> >
>> > No worries and thanks for the review.
>> >
>> >> [...]
>> >>
>> >> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documen=
tation/networking/xsk-tx-metadata.rst
>> >> > index 5a002ddbb1af..984618fe8b42 100644
>> >> > --- a/Documentation/networking/xsk-tx-metadata.rst
>> >> > +++ b/Documentation/networking/xsk-tx-metadata.rst
>> >>
>> >> > @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
>> >> >  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
>> >> >  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
>> >> >  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH=
_TIME``
>> >> > +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-co=
py mode
>> >> > +
>> >> > +``tx-uso-zc`` reports driver capability. In both modes, segmentati=
on is
>> >> > +also switched by the device's ``tx-udp-segmentation`` feature, sub=
ject to
>> >> > +the limits described in the UDP Segmentation section. A driver may=
 also be
>> >> > +unable to offer USO in some configurations and then ignores USO re=
quests,
>> >> > +as drivers without ``tx-uso-zc`` do.
>> >>
>> >> With timestamps we can lose the timestamp but still send a valid pack=
et.
>> >> With launch time, it can go out at the wrong time. And with checksums,
>> >> we can send a packet with a bad checksum if the driver doesn't do the
>> >> offload. So our TX metadata already has some loose semantics.
>> >>
>> >> For the sake of discussion: I wonder if we really want another footgu=
n?
>> >> With USO, ignoring the request changes the packet layout itself. I me=
an,
>> >> we can end up with unsegmented packet w/o checksum?
>> >
>> > Yes, and you are right we do not want this. We want the same semantics
>> > as in copy-mode: a request is either segmented by the device or
>> > dropped and counted. So strict semantics it is.
>> >
>> >> Could the feature bit reflect the actual configuration instead? Or wo=
uld
>> >> that need a per-queue configuration, which maybe hints for a need of a
>> >> query/validate interface on the socket layer?
>> >
>> > I do not think a feature bit would be reliable as conditions can
>> > change after binding. A per-queue bit could be stale by the time an
>> > application reads it due to device changes.
>>
>> Right... maybe just keep it for discovery, and let bind check whether
>> the queue can actually do what the app needs.
>>
>> >> Also, could we drop and count requests that can't be fulfilled? For m=
e,
>> >> if a user requests an offload, and gets something else. That's...
>> >> run-time debugging no one wants. I'd rather have a fail, and the app =
can
>> >> do the splitting itself if bind fails.
>> >
>> > Agreed. How about something like this for a v3:
>> >
>> > * USO becomes opt-in with a new bind flag, e.g., XDP_USE_USO or just
>> > XDP_USO. Reserving Tx metadata space no longer implies USO, which
>> > should answer your question for patch 4.
>> >
>> > * A zero copy bind fails if the driver cannot offer USO on that queue.
>> > The application then finds this out by bind time and can segment the
>> > packet itself.
>> >
>> > * After bind, a USO request that cannot be segmented is dropped and
>> > counted, never sent as is.
>> >
>> > With this, I think your table below should have no "silently ignored"
>> > rows left and zero-copy behaves like copy mode.
>>
>> Instead of XDP_USE_USO, maybe have one pre-bind socket option with a
>> mask of required TX offloads? USO can be the only bit we support for
>> now. Then, reserving metadata space wouldn't opt in. The mask says what
>> the bind must support; the TX metadata still says what to do for each
>> packet.
>
> Sounds better. How about reusing the XDP_TXMD_* flags for this
> setsockopt? Only USO will have an effect at the moment, but others
> might want to have this "strict" feature in the future.

Exactly -- that was what I was thinking.

>> If the queue can't provide USO, fail the bind so the app can split the
>> packets itself. If support goes away after bind, drop the request and
>> return its buffers. Don't send it unsplit...
>>
>> Makes sense?
>
> Another question is the tx_offload_dropped counter. Should it count
> dropped descriptors or packets? The first is always well defined even
> when packets are messed up and the other counters on the Tx side are
> also per descriptor. Counting packets though makes more sense from an
> application point of view. Both units are already used for counters,
> for example rx_invalid_descs (descriptors) and rx_dropped (packets).
> What do you think?

Hmm... I'd count failed offload requests, i.e. packets before
segmentation. If I change my UMEM chunk size, I'd rather not see a
different number of offload failures for the same workload.

For messed up descriptor chains we already have tx_invalid_descs. Once
we've identified an offload request and can't fulfill it, I'd bump
tx_offload_dropped by one. Wdyt?

Still think pool-level accounting makes sense here!


Bj=C3=B6rn
