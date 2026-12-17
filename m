Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD8B606A320
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JFf8CGzJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow/UomTO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C7B4820CC;
	Thu, 17 Dec 2026 01:29:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oFqmh_TIUgpb; Thu, 17 Dec 2026 01:29:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 64211820CD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797470956;
	b=mxGj2/fY/C2kI79qNNcTSxuXNDo2XzEP891IBpPzwQKHmihPcZRyg2LEmRd5NxvGTxpb
	 v/hCDAG+Gl2DGGNybOMTiFUjzYY4FEQXl+QD1N73hiNfXK712BkI8LUAP77Y3iHmbjjG1
	 pOLod/0Qs20XVFX3tKjZCMcrAzSgv/8AGaGke0cHGKKhZBITHTsZBeAHoWDwUw+azSRXH
	 dVVwRuXxSJRUF6Ys6snlPdHfVWA/n4Q0lDAiq2S3G/Dg9UnD65PSOhQp+FQmABKsUKUMC
	 WbBi77yY8LWuMJl5glRcAlJ7NhhYzdD1APhaiNHK4VF61BoARWX4zF+udO7hRILvjfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797470956;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=7lNNwe9SBHow0m8YRCk5SWeTlZDnRMTlDj3QT2x9H7s=;
	b=p+1aMCeE9bpdYT1B0FgQ8do1MRbuQNW3GoqmHqSsu65d+/eWfzcVRj4EEBjQKhUDl2ur
	 g2DWTf5KWT2QWlfWhuEoKf01xpfoOXYMJYm8txEHzFU2YoWQzNGQeNsau7gXKbIvUpqlw
	 ixuFaSPtJDc6MgaIX4XuowYmoCqG1rYXRyfEkmRciltzQ8ZgjquORTJlDnmlc5SCdN7+H
	 jHdr2Q5WAkZe5wHiG5BDQ/UJ1vwEVsxnI6isaRsGZHYIfj8RyBAge19e8ssZfGFB/pMAb
	 lANEHtCFLTfw7LlanTKsBLLHGJoNNITydCsy5gsVskKSpUeWIDuqr8olQDpoYF/NZ7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ow/UomTO";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797470956;
	bh=7lNNwe9SBHow0m8YRCk5SWeTlZDnRMTlDj3QT2x9H7s=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=JFf8CGzJaK7h/D+qaum+6lHXAGh92gu88RBz0tqgnXXnY3tKrDghKiM9T2vPVdJJD
	 rCeztUpoxJqT1516ry8STuee/bStL8d1VOBqHZ1ASUEaM9FK5Smg/oOpsGHoTvlOQ+
	 IImK+4nTKCCI71pkhwa4NEWAaxoQU9GnUpc6R8ev+wUV30svHm2J/no6ZU7WZPzYhj
	 N6e5Mx2ChzkeTY7fkdnV95hiRbpPUZAnLempdek1TKcVphn9zhNKaUtOFDFHHp/CCC
	 cRK1+cKmxpIhfJ/c591SzwKt/bTMn1WuZ+XztVnk/9w/z8VXSy66jyZqxduvgy+XrI
	 42xvdyNZswtQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64211820CD;
	Thu, 17 Dec 2026 01:29:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B64911BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:29:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9A027820CD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:29:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VWIvvI3uJiie for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:29:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78288820CC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ow/UomTO
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 78288820CC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:29:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E8A941142;
 Thu, 17 Dec 2026 01:29:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2581F01564;
 Thu, 17 Dec 2026 01:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797470952;
 bh=7lNNwe9SBHow0m8YRCk5SWeTlZDnRMTlDj3QT2x9H7s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ow/UomTO5hmlEEfxAyKE7Dvp90R0DFDNXcGzRe2hyROyjltXWKVbV+aic/qeVpYv5
 E1P3JNErKfSkrRrpuuAJ3F4wkSj58GRP9YwjgRCAMQkMNP9bKX/EVf/qvhyBU8KJJ5
 EcjQFNPEjndDVf/SY56b3We4F67UGee77qVOkwBNUCKmOjkyQcptWUGBJhtiMoDa6t
 obZPiVaFFjhMMRmVdagrasmhaGm7+snLoFPkJk6iIS2U5atQuJ7JEpzsI2StTZdHha
 vRTI8MHO4ILCvgzazmSDf0mUmxAoH18HociREXICjf1wKtF+RebB7T699/BxPPf69p
 i7kMAYMS2mEjA==
Message-ID: <sashiko-outbox-274315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 5/6] ice: store cached PHC time in ice_adapter
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261216-jk-e825-e830-timecounter-v6-5-0ec1a718cb8a@intel.com>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
 <20261216-jk-e825-e830-timecounter-v6-5-0ec1a718cb8a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:29:11 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ice: ice_ptp_resume() runs before control queues and PHC are
  reinitialized
- [High] ice: uncancelled ice_ptp_periodic_work() runs in D3hot and
  corrupts PHC
- [Medium] ice: ice_ptp_suspend() and ice_ptp_resume() lack PTP state
  and flag gating
- [Medium] ice: ice_ptp_resume() resets cached PHC time even when
  init_time fails
- [Medium] ice: per-packet staleness check and duplicate latch read in
  ice_xdp_rx_hw_ts()
- [Medium] ice: unconditional PTP validity check at NAPI poll entry in
  Rx clean paths
- [Low] ice: ice_ptp_resume() triggers spurious late_cached_phc_updates
  warning
--

commit cc2d1c3f3ad5a1fcc68f1da3c7157078d40d5afe
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: store cached PHC time in ice_adapter

This commit moves the cached PHC time and its update timestamp into a shared
struct ice_phc embedded in struct ice_adapter, protected by a
seqcount_latch_t, so only the clock owner PF updates it.  It also adds
ice_ptp_suspend() and ice_ptp_resume() and hoists the Rx cached-time validi=
ty
check to the start of NAPI polling.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 6def9f277774b..a170022660590 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5583,6 +5583,8 @@ static int ice_suspend(struct device *dev)
>  		return 0;
>  	}
> =20
> +	ice_ptp_suspend(pf);
> +
>  	ice_setup_mc_magic_wake(pf);
> =20
>  	ice_prepare_for_shutdown(pf);

[Severity: Medium]
Should ice_suspend() and ice_resume() gate these calls on
ICE_FLAG_PTP_SUPPORTED, and should ice_ptp_suspend() and ice_ptp_resume()
check pf->ptp.state?

Other PTP lifecycle hooks in ice_main.c check ICE_FLAG_PTP_SUPPORTED, and
the helpers in ice_ptp.c check pf->ptp.state before touching hardware.  If
ice_ptp_init() or an earlier ice_ptp_rebuild() failed, ice_pf_src_tmr_owned=
()
is still true, so suspend and resume will access uninitialized or errored
PHC registers and write a non-zero phc->update_time, undoing
ice_ptp_clear_update_time() and marking the cached time valid while PTP is
in ICE_PTP_UNINIT or ICE_PTP_ERROR.

> @@ -5653,6 +5655,8 @@ static int ice_resume(struct device *dev)
>  		dev_err(dev, "Reinitialize RDMA during resume failed: %d\n",
>  			ret);
> =20
> +	ice_ptp_resume(pf);
> +
>  	clear_bit(ICE_DOWN, pf->state);
>  	/* Now perform PF reset and rebuild */
>  	reset_type =3D ICE_RESET_PFR;

[Severity: High]
Does ice_ptp_resume() run before the control queues are reinitialized?

During suspend, ice_prepare_for_shutdown() calls ice_shutdown_all_ctrlq(),
which zeroes cq->sq.count.  Control queues are not reinitialized until the
subsequent ice_schedule_reset(pf, ICE_RESET_PFR) runs ice_rebuild() ->
ice_init_all_ctrlq().  On E810, E82X, and E825C, ice_ptp_resume() ->
ice_ptp_init_time() writes PHY registers through SBQ/AdminQ, so
ice_sq_send_cmd() fails immediately with -EIO before ICE_PTP_INIT_TIME is
executed.

Because ice_ptp_rebuild() skips ice_ptp_rebuild_owner() for ICE_RESET_PFR,
the failed time initialization (and any PHC, incval, or TSPLL state lost
across D3cold) is never recovered after resume.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index 597aade0dbaa5..f874d688af7d9 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c

[ ... ]

> +	now =3D ktime_get_boottime();
> +	delta =3D ktime_ms_delta(now, phc->update_time[0]);
> +	if (phc->update_time[0] && delta > 2000) {
> +		dev_warn(dev, "%lld msecs passed between update to cached PHC time\n",
> +			 delta);
> +		pf->ptp.late_cached_phc_updates++;
> +	}

[Severity: Low]
Will this emit a spurious warning and increment late_cached_phc_updates on
every suspend/resume cycle longer than 2 seconds?

Unlike jiffies, ktime_get_boottime() advances during system suspend.  Since
ice_ptp_suspend() stores the pre-suspend boottime in phc->update_time[0] and
ice_ptp_resume() calls ice_ptp_reset_cached_phctime() ->
ice_ptp_update_cached_phctime() while that timestamp is still set, delta
includes the full suspend duration and triggers dev_warn().

[ ... ]

> +void ice_ptp_suspend(struct ice_pf *pf)
> +{
> +	struct ice_hw *hw =3D &pf->hw;
> +
> +	if (!ice_pf_src_tmr_owned(pf))
> +		return;
> +
> +	mutex_lock(ice_hw_to_ptp_lock(hw));
> +	ice_ptp_update_cached_phctime(pf);
> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
> +}

[Severity: High]
Can ice_ptp_periodic_work() keep running after ice_ptp_suspend() and
overwrite the pre-suspend PHC snapshot from PCI_D3hot?

ice_ptp_init_work() creates pf->ptp.kworker without KTW_FREEZABLE, so the
PM freezer does not stop it.  ice_ptp_suspend() neither cancels pf->ptp.work
nor changes pf->ptp.state from ICE_PTP_READY, allowing the worker to fire
every 500 ms after control queues and interrupts are torn down and the
device enters D3hot:

ice_suspend()                     ice_ptp_periodic_work()
  ice_ptp_suspend()
    save adapter->phc snapshot
  ice_prepare_for_shutdown()
  pci_set_power_state(PCI_D3hot)
                                  ice_ptp_update_cached_phctime()
                                    rd32(GLTSYN_TIME_L/H) -> ~0ULL
                                    phc->cached_time[] =3D ~0ULL  <-- corru=
pts
ice_resume()
  ice_ptp_resume()
    ns =3D phc->cached_time[0] + delta  <-- wraps to bogus time

The wrapped timestamp is then programmed into the PHC on resume, while
ice_ptp_tspll_monitor() and ice_ptp_maybe_trigger_tx_interrupt() also issue
SBQ/MMIO accesses against the suspended device.  Cancelling pf->ptp.work
and transitioning pf->ptp.state out of ICE_PTP_READY in ice_ptp_suspend()
would prevent this.

[ ... ]

> +	err =3D ice_ptp_init_time(hw, ns);
> +	if (err)
> +		dev_err(ice_pf_to_dev(pf), "Failed to initialize PTP time during resum=
e, err %pe\n",
> +			ERR_PTR(err));
> +
> +	ice_ptp_reset_cached_phctime(pf);

[Severity: Medium]
Should ice_ptp_reset_cached_phctime() be skipped when ice_ptp_init_time()
fails?

Unlike ice_ptp_settime64(), ice_ptp_adjtime(), and ice_ptp_rebuild_owner(),
this unconditionally reads the uninitialized GLTSYN_TIME register into
adapter->phc and stamps phc->update_time with the current boottime.  All
PFs sharing the adapter then treat the uninitialized hardware clock as
valid for Rx and Tx timestamp extension instead of discarding timestamps.
Clearing phc->update_time on error instead would match the other init and
rebuild error paths.

> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethe=
rnet/intel/ice/ice_txrx.c
> index 3166055bc26af..fe9b604a8303e 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx.c
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
> @@ -963,6 +964,9 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ri=
ng, int budget)
>  		cached_ntu =3D xdp_ring->next_to_use;
>  	}
> =20
> +	hwts =3D rx_ring->ptp_rx &&
> +		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
> +
>  	/* start the loop to process Rx packets bounded by 'budget' */

[Severity: Medium]
Does calling ice_is_ptp_cached_time_valid() unconditionally at NAPI poll
entry add avoidable overhead on empty, Tx-only, and pure XDP polls?

Because ice_napi_poll() shares a q_vector between Tx and Rx rings, every
Tx-only completion interrupt, idle busy-poll iteration, and XDP poll that
never reaches construct_skb now pays for the cross-PF adapter->phc latch
read and ktime_get_coarse_boottime() whenever rx_ring->ptp_rx is enabled.
The same happens in ice_clean_rx_irq_zc(), where hwts is only used on the
rare XDP_PASS fallback.  Evaluating hwts lazily on first entry into
construct_skb would avoid this overhead when no skb is built.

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
Does ice_xdp_rx_hw_ts() perform the staleness check and seqcount_latch read
twice per XDP packet?

Unlike the skb path, ice_xdp_rx_hw_ts() calls ice_is_ptp_cached_time_valid()
on every packet before even checking ICE_PTP_TS_VALID, executing a
seqcount_latch read loop (with smp_rmb()), ktime_get_coarse_boottime(), and
ktime_ms_delta().  ice_ptp_get_rx_hwts() -> ice_ptp_extend_32b_ts() then
immediately runs a second seqcount_latch read loop on adapter->phc for the
same packet.  Checking ICE_PTP_TS_VALID first and reusing a poll-level
validity flag or doing a single latch read would avoid the duplicate barrier
and per-packet timekeeper access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-jk-e825-e8=
30-timecounter-v6-0-0ec1a718cb8a@intel.com?part=3D5
