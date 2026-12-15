Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8E4606A331
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 00:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=esfAEK45;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6utX8Uy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B39BF60656;
	Tue, 15 Dec 2026 00:37:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xSoRbMx9R9Nn; Tue, 15 Dec 2026 00:37:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A559C608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295022;
	b=LgLcejMwr+cOxCZEEOtbEChLfTdHJh4xXuBZMJptoOMu2xlLlBGoAAYh4xZC4LFyY9LY
	 MMFOvCeKKITaskPOkEyrf+49c2yfqWKIZqhUjQDKe42M5wn2i1a/kT7u6IER9BCw4+6yE
	 HXSOXS1SgAhP9ihCZDKz/m9zSKK6ru55SZsVykySyAKcNnpjnFLaCiIGZlOCIq6TYQwoC
	 0MSC4hRl0TWOJauRjsvuN4nzFJCKDRnrVkszSPbK9QO31fUj94i4bwSusFCwwX68D0eru
	 fM/1lVQqVBjt812Pewx427VrbfPojnH48sKQ5vdU+jiPHtU6okOSu4/G4xAokGWKNvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295022;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=NuFg0xrwQ0ELgAk4sjrYflIDBE/s++4wMOd+iF756as=;
	b=Q2B5DdcPgiL/Jxi/l8nIJtUS/QQI3xpG/iAkV4PIAs50L1B8DG/xB0E3nbxkc0byS8Dc
	 tXPxd+17Tm+AFaN/1dE+abgQ+BuS28h6Moku1OFKjt4HbH7TCy3I5tBDO88Lg7CNg0fwb
	 exFGccTKN9UAmbUAPzKtDSXt26aIBbFhzKDEytjCc7USUgM3kW5yHm/GNl2IMXs1Y7VIh
	 /0TpegFMek4w2sQyPFhVUtKZNtgwiOxZ/JlDuy+BzwYiUOzLGkFc6Mxzv2UjSgKq+Kv9s
	 EC6UsMAcNysP40XBiXSQWh0hg83PYESfjPYBvsLWgzkP3YS7R0cV8qRkBfEAJmujopw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797295022;
	bh=NuFg0xrwQ0ELgAk4sjrYflIDBE/s++4wMOd+iF756as=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=esfAEK45YC1ZL3XJDyFcjVe8E/8LYt9RjPfsY8h9tx8BQVxeCD24uTMwwHK0ceGqm
	 ZIGFhBV6C6JY0XA6UlstGdiq2rC7fbFoVx2BVIpWm/vWmde0LhbM0sLLraWT3HDQn/
	 Wv+8v4hYJK/YqYV2HQHYBv/4Q+LG0p6XAHI5msehtlY1DKunnvXsf1esmexghiuiio
	 CDRRaSDgHxzadRvh34SmRMj7qOQvqdOeqK8gqUNLH9SyMHaXxodn2ZWXn6AU71NZAo
	 QkEVfndNxPZ91RtADUCkRmQM0Z3hZp33SxL1nSlaVBGbbOkWVyq0j9EE/U7hti0kBi
	 kuWM1eOBDcI3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A559C608E0;
	Tue, 15 Dec 2026 00:37:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B65D51A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:37:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C97340621
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:37:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O1zne-b7AEeC for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 00:36:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 612FC405A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=a6utX8Uy
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 612FC405A1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:36:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4D00960CF6;
 Tue, 15 Dec 2026 00:36:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E285B1F01564;
 Tue, 15 Dec 2026 00:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295017;
 bh=NuFg0xrwQ0ELgAk4sjrYflIDBE/s++4wMOd+iF756as=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=a6utX8UyWVFcuUzoAZlDzlY82rNldsMROdn+Tz4hblno2bIeRGK+JkcRCh2Z382Es
 02+UtofHHlXpquLCGyo+6K4zE8Ul63CY1ytTCllzz9PYjip+ARuN720VZU3QwztJNv
 EkMeWYCkHvkWUzs+80TL0awvuxyerRyeXfe1AdvfBIZVQGw+wFVGB/RNAksKBsqn2S
 6oPv0D5OIo+RtXssoKhs8O+eyTVRwewSlwdejU9rcyoAeOeUvxGz2YTeReOAJzUaee
 E5KZeleHEW5XA5mvAX21sTxlpGqQ8lR6WIkw+hy0JoTIhJO20y5xsPMK7eWk1GFP81
 JX65A2r0MrJ4w==
Message-ID: <sashiko-outbox-269714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 4/5] ice: store cached PHC time in ice_adapter
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261214-jk-e825-e830-timecounter-v5-4-04afed17f504@intel.com>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-4-04afed17f504@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 00:36:56 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ice: stale adapter->phc across owner release, init error, and
  reinit
- [Medium] ice: struct ice_phc false-shares cacheline with
  adapter->ptp_lock
- [Medium] ice: per-packet ktime_get_coarse() and division in
  ice_ptp_extend_32b_ts()
- [Low] ice: ice_ptp_periodic_work() keeps 500ms wakeups on non-owner
  PFs
--

commit 24d793455c59c67f38d812bef92903bf1fccf69a
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: store cached PHC time in ice_adapter

This commit moves the cached PTP Hardware Clock time from per-PF ice_ptp
and Rx ring structures into a shared struct ice_phc embedded in
ice_adapter, protected by a latched sequence counter and updated only by
the clock-owning PF.

> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/e=
thernet/intel/ice/ice_adapter.h
> index 2b0ecd2f772fc..9bddf30e9430d 100644
> --- a/drivers/net/ethernet/intel/ice/ice_adapter.h
> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.h

[ ... ]

> @@ -62,6 +95,7 @@ struct ice_adapter {
> =20
>  	/* Protects access to the PTP Hardware Clock */
>  	struct mutex ptp_lock;
> +	struct ice_phc phc;
>  	struct ice_pf *ctrl_pf;
>  	struct ice_port_list ports;
>  };

[Severity: Medium]
Can embedding phc directly after ptp_lock cause cacheline false sharing on
the Rx hot path?

ice_ptp_adjfine() -> ice_ptp_write_incval_locked() acquires and releases
adapter->ptp_lock during PTP frequency discipline without modifying
adapter->phc.  Because struct ice_adapter is backed by devlink_shd::priv,
which is only aligned to NETDEV_ALIGN (32 bytes), ptp_lock and phc can
share a 64-byte cacheline and phc can also straddle two cachelines.

Every adjfine call then invalidates the cacheline read locklessly on all
timestamped Rx NAPI and XDP CPUs across every PF sharing the adapter.
Separating phc onto its own cacheline from ptp_lock would avoid the false
sharing.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index f7f953f897349..db29adc750770 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c

[ ... ]

> @@ -284,13 +285,34 @@ u64 ice_ptp_read_src_clk_reg(struct ice_pf *pf,
>   * This is prevented by (a) periodically updating the cached PHC time on=
ce
>   * a second, and (b) discarding any Tx timestamp packet if it has waited=
 for
>   * a timestamp for more than one second.
> + *
> + * Return: the extended timestamp value, or 0 if phc->update_time is sta=
le.
>   */
> -static u64 ice_ptp_extend_32b_ts(u64 cached_phc_time, u32 in_tstamp)
> +static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
> +				 u32 in_tstamp, bool trace_rx)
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
> +
> +	/* Discard the timestamp if update_time isn't initialized */
> +	if (!update_time)
> +		return 0;
> +
> +	/* Discard the hardware timestamp if update_time is stale */
> +	if (ktime_ms_delta(ktime_get_coarse(), update_time) > 2000)
> +		return 0;

[Severity: Medium]
Is calling ktime_get_coarse() and ktime_ms_delta() on every Rx packet
unnecessarily expensive here?

With Rx timestamping enabled (especially HWTSTAMP_FILTER_ALL), every packet
reaching ice_process_skb_fields() -> ice_ptp_get_rx_hwts() now calls
out-of-line ktime_get_coarse_ts64(), which loops on global tk_core.seq and
normalizes a timespec64, followed by a division by NSEC_PER_MSEC inside
ktime_ms_delta().

Checking against a cached jiffies deadline, or comparing directly in
nanoseconds once per NAPI poll, would avoid the per-packet timekeeper
seqlock read and division.

[ ... ]

> @@ -3051,20 +3020,24 @@ static void ice_ptp_periodic_work(struct kthread_=
work *work)
>  {
>  	struct ice_ptp *ptp =3D container_of(work, struct ice_ptp, work.work);
>  	struct ice_pf *pf =3D container_of(ptp, struct ice_pf, ptp);
> -	int err;
> +	struct ice_hw *hw =3D &pf->hw;
> =20
>  	if (pf->ptp.state !=3D ICE_PTP_READY)
>  		return;
> =20
>  	ice_ptp_tspll_monitor(pf);
> =20
> -	err =3D ice_ptp_update_cached_phctime(pf);
> +	if (ice_pf_src_tmr_owned(pf)) {
> +		mutex_lock(ice_hw_to_ptp_lock(hw));
> +		ice_ptp_update_cached_phctime(pf);
> +		mutex_unlock(ice_hw_to_ptp_lock(hw));
> +	}
> =20
>  	ice_ptp_maybe_trigger_tx_interrupt(pf);
> =20
> -	/* Run twice a second or reschedule if phc update failed */
> +	/* Run twice a second */
>  	kthread_queue_delayed_work(ptp->kworker, &ptp->work,
> -				   msecs_to_jiffies(err ? 10 : 500));
> +				   msecs_to_jiffies(500));
>  }

[Severity: Low]
Should ice_ptp_periodic_work() stop re-arming ptp->work on non-owner PFs?

ice_ptp_tspll_monitor() and ice_ptp_maybe_trigger_tx_interrupt() both
return early when !ice_pf_src_tmr_owned(pf), so with
ice_ptp_update_cached_phctime() now gated the same way, this work item
does nothing on non-owner PFs yet still wakes every 500 ms indefinitely.

[ ... ]

> @@ -3397,6 +3370,8 @@ static int ice_ptp_init_owner(struct ice_pf *pf)
>  	if (err)
>  		goto err_unlock;
> =20
> +	ice_ptp_update_cached_phctime(pf);
> +
>  	/* Release the global hardware lock */
>  	mutex_unlock(ice_hw_to_ptp_lock(hw));

[Severity: Medium]
Can adapter->phc retain stale cached_time and update_time across owner PF
teardown, init failure, or reinit?

Moving cached PHC state into the shared ice_adapter means it now outlives
the clock owner's PTP lifecycle during devlink driver_reinit
(ice_devlink_reinit_down() -> ice_ptp_release() followed by
ice_devlink_reinit_up() -> ice_ptp_init_owner()) or PCI unbind/rebind
while a peer PF holds ice_adapter.  Neither ice_ptp_release() nor the
error paths after ice_ptp_init_owner() clears phc->update_time[0..1] or
phc->cached_time[0..1].

When ice_ptp_init_owner() runs again more than 2 seconds later,
ice_ptp_update_cached_phctime() compares against the stale update_time[0]
and logs a spurious late-update warning while incrementing
late_cached_phc_updates.  Peer PFs can also keep extending timestamps for
up to 2 seconds against stale values after owner teardown or failed init.

In addition, ice_ptp_init_owner() resets the PHC to ktime_get_real() and
calls ice_ptp_update_cached_phctime() rather than
ice_ptp_reset_cached_phctime(), so in-flight Tx timestamps on peer PFs
are not marked stale across the clock jump.  Clearing adapter->phc on
owner release and init failure, and resetting cached time via
ice_ptp_reset_cached_phctime() on owner init, would avoid these issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-jk-e825-e8=
30-timecounter-v5-0-04afed17f504@intel.com?part=3D4
