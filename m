Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC10606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8jjLdTQK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHRuJL/5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5CD2681FAC;
	Thu, 10 Dec 2026 16:21:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i5K_yfDqGHvz; Thu, 10 Dec 2026 16:21:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B0118207C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796919661;
	b=WnlrZD+YQqzyvkPSI1Nkt6GaxfZj3oL3rJgozLp/6rn9HdQHGsV4fOq1kAnabTkoTTbk
	 l6XnEA6Oq+/EllK814CRWz2grHvYikDppR8624uyrsA4SF1otChnBUiJ98A6Yn84LyJcs
	 g0w/bVcEoNcly9ZdMu7gacsQsIop0hZv80eADmL5annBKWoHNBV6kM7Noqejwm97kmU6s
	 0fDc2++a9Dir3JJhMq6n1g+Ue0g3jbIxB265uf+gEPr4p8y5lW96syIgKjfBO5ggRDCKm
	 UHkFOfYnxIITfTwbO26XpzAw1QVveml1gCKbqG+n8CLCBiWkpBakSZUe0UsXE0snUew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=k2Ihz+PmDhFT912AeTUYf4Oy8E6o1n5Ee/QdbvLCAdY=;
	b=Hzhj49rQnwFKpvaqg8JQ7FgrMMjYHXdmSdeAnjaSc1+fLzo4UHSBmDbc8XFWiFeqjzHa
	 tWqf4gA1jk/WDgvmPdvnq3NGUeFAZ0edM0rQnVLlbWekcZLu8HhCLmSgNSVxVYnz5+tJ9
	 Ic+dxysDs2k3dfwQlRqN8jaeTySrR+hzrEUn4T1uV5yCo3mdELrIQbfI93s2FydWdqeWr
	 lPTMfecef3Wp1u/Z4W5Pgm/IJMmBqFcNEh8175NbHhZI6qXzypl331c39JB7kkaVwjCPk
	 CsVMsJ3f+56MTnJFCwDg1vliBN++VM5afJNJFWqtIOlDnbd9QT0HjL4EB6pQxnJT/Vw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796919661;
	bh=k2Ihz+PmDhFT912AeTUYf4Oy8E6o1n5Ee/QdbvLCAdY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8jjLdTQKpdXMBErdUIdfdpVrSZmehCkmVsQnrEVY70SnG3qRaOQq799f+0YXCSHxz
	 f6RbTN4YD/FU6r+g1hQF6YlKm3B9d/cP1GB+IvFt0TbmBdiJQUkpQbMmzLS7BNHBez
	 kf8su9BHQaAEkjgsvpS4yAiHCZ8YsrnrQgu7T9R8qlgHoX5sxvgRqbHogP8ZzhnMT/
	 Ap4/ThnC+6s918tETN6Ze4c6nCU1f1C6bDosP3DG7TgQP5aH8XnRc8sc3B3os6F+n2
	 oc7r0+40S6YsETGbJsKMDVRpTFf+rKXw5f67rDEcHA47X39XOqZHntV6sPXRA5XNOU
	 5rWOXL40dea9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B0118207C;
	Thu, 10 Dec 2026 16:21:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F2B776E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:21:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 713AB60B2D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:21:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dW_qO8Smvb5d for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 16:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B98860B18
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=JHRuJL/5
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7B98860B18
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:20:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E794B62F93;
 Thu, 10 Dec 2026 16:20:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210791F0092B;
 Thu, 10 Dec 2026 16:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796919657;
 bh=k2Ihz+PmDhFT912AeTUYf4Oy8E6o1n5Ee/QdbvLCAdY=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=JHRuJL/5Qjto1NA0v43lLOjnih/Y96ZGCzgrMrKjTjl+zHTs+7fLDA7eX+EraCMIS
 0oCzzAXi1J/7V0Dx79f2wOdVyDPP6Aj7cJO5PFu4BTNxJ3WWF0LVSUFRSqvIsQw/Tl
 Pj8dij0CS5j999ezI486X7Owqtm2AsWQi9nanLI0hGWbjys+tFPorpGyOOvhAndhVr
 mOG57wkYHr+cVOmsMqDMChdmbda+5qMawwA0kYaN5AYgE8qsobAWHDPYFhkR2dcMg1
 6joxq6VkLvVHeJnoTdIsZd5JNjX0PSrOzl+Ry8BCVP7NPt4UnFRMKued3d/z1kycLb
 Rpr+mgcoikpug==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy
 drivers
In-Reply-To: <20261208120959.1194255-3-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
Date: Thu, 10 Dec 2026 17:20:53 +0100
Message-ID: <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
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

Magnus Karlsson <magnus.karlsson@intel.com> writes:

> Let zero-copy drivers offer the UDP Segmentation Offload (USO) that the
> previous patch added for copy mode. Drivers advertise support with
> tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
> user space as the new tx-uso-zc netdev XSK feature. A pool bound in
> zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
> without tmo_supports_uso keep handling a USO request as invalid
> metadata, so xsk_tx_metadata_request() ignores the packet's metadata, as
> before.
>
> The core exports xsk_tx_uso_validate() from the previous patch and three
> new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadata of
> a packet, copies its header into kernel-owned memory supplied by the
> driver and validates it with the validator from the previous patch, so
> that user space cannot change the header after it has been validated. As
> in copy mode, requests that produce more than one datagram also need
> NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
> gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request is
> dropped. Launch time is not supported
> in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
> header for hardware segmentation, by clearing the IP length and checksum
> fields and removing the aggregate length from the UDP checksum seed.
> xsk_tx_invalid_descs() lets a driver count dropped requests in
> tx_invalid_descs. With a shared UMEM the owning socket is unknown, so
> they are then only counted when a single socket transmits on the pool.

Sorry for the slow turnaround, Magnus! This patch had me thinking about
userland discoverability/feature support, and default behavior. More
later...

[...]

> diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentation=
/networking/xsk-tx-metadata.rst
> index 5a002ddbb1af..984618fe8b42 100644
> --- a/Documentation/networking/xsk-tx-metadata.rst
> +++ b/Documentation/networking/xsk-tx-metadata.rst

> @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
>  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
>  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
>  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_TIME``
> +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-copy mode
> +
> +``tx-uso-zc`` reports driver capability. In both modes, segmentation is
> +also switched by the device's ``tx-udp-segmentation`` feature, subject to
> +the limits described in the UDP Segmentation section. A driver may also =
be
> +unable to offer USO in some configurations and then ignores USO requests,
> +as drivers without ``tx-uso-zc`` do.

With timestamps we can lose the timestamp but still send a valid packet.
With launch time, it can go out at the wrong time. And with checksums,
we can send a packet with a bad checksum if the driver doesn't do the
offload. So our TX metadata already has some loose semantics.

For the sake of discussion: I wonder if we really want another footgun?
With USO, ignoring the request changes the packet layout itself. I mean,
we can end up with unsegmented packet w/o checksum?

Could the feature bit reflect the actual configuration instead? Or would
that need a per-queue configuration, which maybe hints for a need of a
query/validate interface on the socket layer?

Also, could we drop and count requests that can't be fulfilled? For me,
if a user requests an offload, and gets something else. That's...
run-time debugging no one wants. I'd rather have a fail, and the app can
do the splitting itself if bind fails.

Now we have something like:

Failure reason                                               Behavior
---------------------------------------------------------------------------=
--------------
Too few XDP TX rings                                         USO request si=
lently ignored
TX ring configured too small for USO                         USO request si=
lently ignored
USO header storage unavailable                               USO request si=
lently ignored

USO disabled through ethtool, and segmentation               Packet dropped
  is required=20=20=20
Invalid USO headers or metadata                              Packet dropped
Hardware segmentation limits exceeded                        Packet dropped

Maybe we should think about error in completion, or a more elaborate
error stat?

As a start I think we should be strict when a user expect offloads,
rather than best effort.

[...]

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 31658ab9d024..0dd32b3ca22e 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
>  }
>  EXPORT_SYMBOL(xsk_tx_release);
>=20=20
> +/**
> + * xsk_tx_invalid_descs - account Tx descriptors rejected by the driver
> + * @pool: buffer pool the descriptors were consumed from
> + * @nb_descs: number of rejected descriptors
> + *
> + * Report descriptors that were consumed from the Tx ring but rejected b=
y the
> + * driver in the tx_invalid_descs statistic. The driver must still compl=
ete
> + * them. With a shared umem the owning socket is unknown, so the descrip=
tors
> + * are only accounted when a single socket transmits on @pool. The socke=
t is
> + * looked up when the drop is reported, so if a socket is closed or boun=
d on
> + * @pool after the descriptors were peeked, they can be accounted to ano=
ther
> + * socket or not at all.

Hmm, so the core knows which TX ring each descriptor came from, but the
batch passed to the driver doesn't keep that information. If A and B
share a pool and the driver rejects A's request, the helper counts
nothing while both are bound. If A has been removed by then, it can
charge B instead.

...now maybe this is more of an extension but, would it help counting
driver rejections against the pool rather than guessing the socket? A
descriptor can be valid even if the driver can't perform the requested
offload. Keep that count separate from tx_invalid_descs? It tells the
app that the pool had a drop, not which request failed. The completion
still just returns the buffer.


I think my TL;DR is -- I would like a stricter mode. If I want to use
USO, I need to to behave correctly always. I also need reliable knobs to
know what didn't go out, and why.


Bj=C3=B6rn
