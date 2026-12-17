Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640DA606A329
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BT4D9nIc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAIlyLVa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 473CF82233;
	Thu, 17 Dec 2026 21:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lxX5cFtljOjy; Thu, 17 Dec 2026 21:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4DFC482234
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797543225;
	b=T3JYANpfqaGNDpBZGsPzMpbjexkLWU8pi3ywOhJG439imy+4Up5UDn/e5BbPXJ7aYuzq
	 i78DosbA4t5iZFCvlL0kf5Apm8BkabsNDHQ3Q3tGZAArS4h9NIBecy5im34LadV0tPgDo
	 QAxWQgfwkkqCrc92Tcv/XajMAXoSdHsSXdRIhfUnY7ptqw0kkB6MS7/tYwd+DZdTsvUHZ
	 yV5HWoVKK7bMCBma8pq0jrjiuOzgbKQuR5Mt2IWtWYXojPAHKCNL8X4K5zZV5V3mAJAGP
	 WkZs8Wjxf+eJNmHI2Bh0PAJSO0rLS8qnYMcxrxCKeIUoVOoVpm4nNZ2b7gfKQ8INqhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797543225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ohvJcZnZ+yqcJOW9e/0A1qDA6cbdC9UMERotz+Oykxc=;
	b=mjLjFOakGr6bh9GStiBeyXxOvC+JwR++CKXKU7FCixj87e5fmnhXB+7+RNr+0jz0rDZ9
	 2Vxa495fKupCLpiSg4CfqCEVlRwqzdTDXK4lS37HSDk+RUpRIKExqFEkYb3nBrRptVH7c
	 z/nUNuOpPK6aCeS65LW1ZfD8v3X1Ds8CodaSR0ofqDZyfNV2bCRXU/aTET2/kbZl2/i2G
	 z/86YQaUNmYxvIxBWN4Y/oho2PCip+01W3myGu0VqBTc/EVh54uD+lNP4CWkBn7e+7dHS
	 tb07orlBxS27txuzkYpSXTAnsGdvTa50jgpqrsldXaJpVzj1HzYnTfFgy0BAR1+osuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797543225;
	bh=ohvJcZnZ+yqcJOW9e/0A1qDA6cbdC9UMERotz+Oykxc=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BT4D9nIc/XEAI6FhBsWs4OrB8bOue/2dmeVH2QSGOGi9N3unsSYVEfyK5+KbvC37c
	 JYjZyJbjIx/6NHQP93cmIK1Yez2HLFD9fcFJ7G4Epio3ydA9n31vOruN1Sf5RLUgcu
	 CvnKkW1fhITZMpRjN+FWTfTXstEqXABRpdWpWDg5u4NBCrtq73DokZppgU3NtElzmm
	 l7bxNtmBLHVW3WBqx3z9gFj7lNufV3OPz59lgjH6boFYiuN5sU1rJednKt2YGNkZwA
	 UsoDKgtJBmi4isvVl28ZvXV5Njtt0/Yt0RaYwGqCjdpXZ1XNbQ6N13jknNBWGBBe+y
	 MhDyncUkYVTCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DFC482234;
	Thu, 17 Dec 2026 21:33:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F9CA1BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:33:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 413F2608B9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:33:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gHOks28XuAEF for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:33:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1A80C6071A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=OAIlyLVa
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1A80C6071A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:33:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 622E86022E;
 Thu, 17 Dec 2026 21:33:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4DA1F000DA;
 Thu, 17 Dec 2026 21:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543219;
 bh=ohvJcZnZ+yqcJOW9e/0A1qDA6cbdC9UMERotz+Oykxc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OAIlyLVa+cB8q+9/nki701GY44jAqqZZ7u5Z8COf4GINHN2vMfUT+iT+XqSO1RUVZ
 DhavpQYYKN13Ptc7SWUbLkJleiuxrEn2n9DAX8WJaVBuhPwJ4EoLoA7dNrh//JnA9m
 Edh+XNpXYVrHkHNXrqMb3Uf6ef/ht4+hZUdgR2XuSiGxwT7NYxyKSogETCesLFNG4y
 FZuO/RioBg3pYXrD/tzsfgi97pUQF7glCM6Z5wGWjf0PpemZ7LOFOLYFxlcxTxUePj
 QDz8LDNwDcJABfOpfzU4gnJRLCwf04SIr/+VTVFcLn3fgnKm83B821eESn0PBh8RJb
 yH/XRbyPUB52A==
Message-ID: <sashiko-outbox-276256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 4/8] ice: store cached PHC time in ice_adapter
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261217-jk-e825-e830-timecounter-v7-4-b2071436060a@intel.com>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-4-b2071436060a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:33:38 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ice: repeated per-packet seqcount_latch reads in
  ice_ptp_extend_32b_ts()
- [Medium] ice: unconditional PTP validity check at NAPI poll entry in
  Rx clean paths
- [Medium] ice: per-packet staleness check and duplicate latch read in
  ice_xdp_rx_hw_ts()
--

commit 41463c6b25fef8cebc9bc5538d4a859bdba0bfc0
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: store cached PHC time in ice_adapter

This commit moves the cached PHC timestamp and its update timestamp into a
shared struct ice_phc embedded in struct ice_adapter, protected by a
seqcount_latch_t and updated periodically only by the clock-owning PF. Rx
rings now store a pointer to adapter->phc instead of a ring-local cached
time, and Rx NAPI polling checks cache validity once per poll.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index 25ed95c212d0f..65a8846b9350f 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c

[ ... ]

> @@ -283,14 +332,39 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,

[ ... ]

> -static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
> +static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
> +				 u32 in_tstamp, bool rx)
>  {
> +	u64 ns, cached_phc_time;
>  	u32 delta, phc_time_lo;
> -	u64 ns;
> +	unsigned int seq, idx;
> +	ktime_t update_time;
> +
> +	/* Get a consistent copy of the update_time and PHC time */
> +	do {
> +		seq =3D read_seqcount_latch(&phc->seq);
> +		idx =3D seq & 0x1;
> +
> +		update_time =3D phc->update_time[idx];
> +		cached_phc_time =3D phc->cached_time[idx];
> +	} while (read_seqcount_latch_retry(&phc->seq, seq));

[Severity: Medium]
Does ice_ptp_extend_32b_ts() repeat the seqcount_latch read and smp_rmb()
barrier for every timestamped Rx packet in a NAPI poll?

ice_clean_rx_irq() and ice_clean_rx_irq_zc() already read adapter->phc under
read_seqcount_latch() via ice_is_ptp_cached_time_valid(), but keep only a
boolean. Because ice_ptp_set_timestamp_mode() promotes Rx timestamping to
HWTSTAMP_FILTER_ALL, every packet in the poll then runs this loop again on
the shared adapter->phc, adding up to 64 redundant read barriers per poll.

Retaining the latched cached_time snapshot from the once-per-poll check
would avoid repeating the seqcount_latch loop per packet.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethe=
rnet/intel/ice/ice_txrx.c
> index 3166055bc26af..fe9b604a8303e 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx.c
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
> @@ -954,6 +954,7 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ri=
ng, int budget)
>  	u32 cnt =3D rx_ring->count;
>  	u32 xdp_xmit =3D 0;
>  	bool failure;
> +	bool hwts;
> =20
>  	libeth_xdp_init_buff(xdp, &rx_ring->xdp, &rx_ring->xdp_rxq);
> =20
> @@ -963,6 +964,9 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ri=
ng, int budget)
>  		cached_ntu =3D xdp_ring->next_to_use;
>  	}
> =20
> +	hwts =3D rx_ring->ptp_rx &&
> +		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
> +

[Severity: Medium]
Can this validity check be deferred until a packet actually reaches
construct_skb?

ice_napi_poll() polls the Rx ring on every NAPI invocation, including
Tx-only completion interrupts and pure XDP/AF_XDP polls where no packet
constructs an skb. With Rx timestamping enabled, both ice_clean_rx_irq() and
ice_clean_rx_irq_zc() unconditionally pay for the out-of-line call, the
adapter->phc latch read, and ktime_get_coarse_boottime() even when hwts is
never used.

Evaluating hwts lazily on first entry to construct_skb would avoid this
overhead on empty, Tx-only, and XDP-consumed polls.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/=
ethernet/intel/ice/ice_txrx_lib.c
> index 19307086c238f..57441a03dc8a2 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c

[ ... ]

> @@ -512,6 +513,9 @@ static int ice_xdp_rx_hw_ts(const struct xdp_md *ctx,=
 u64 *ts_ns)
> =20
>  	rx_ring =3D libeth_xdp_buff_to_rq(xdp_ext, typeof(*rx_ring), xdp_rxq);
> =20
> +	if (!ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc))
> +		return -ENODATA;
> +
>  	*ts_ns =3D ice_ptp_get_rx_hwts(xdp_ext->desc,
>  				     &rx_ring->pkt_ctx);

[Severity: Medium]
Should ice_xdp_rx_hw_ts() avoid running ice_is_ptp_cached_time_valid() and a
second seqcount_latch read on every XDP packet?

When an XDP program queries bpf_xdp_metadata_rx_timestamp(), this path calls
ice_is_ptp_cached_time_valid() before checking ICE_PTP_TS_VALID, reading
both adapter->phc and global tk_core.seq via ktime_get_coarse_boottime() and
performing a 64-bit ktime_ms_delta() division per packet. Immediately
afterward, ice_ptp_get_rx_hwts() -> ice_ptp_extend_32b_ts() executes a
second read_seqcount_latch() loop and smp_rmb() on the same adapter->phc.

Reusing a once-per-poll validity check or latched snapshot from the NAPI
poll would avoid the per-packet timekeeper read and duplicate latch barrier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-jk-e825-e8=
30-timecounter-v7-0-b2071436060a@intel.com?part=3D4
