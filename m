Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B316606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qeungXsy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUu11KEr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 554EE606D6;
	Thu, 17 Dec 2026 21:44:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pd-QKCjCCXqs; Thu, 17 Dec 2026 21:44:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F0A660B56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797543855;
	b=o2pwJFCektqCBO0quLpZAmbG0aP8Crmtuiuoxoh5k8mTRIWb5x4dlYDvGpAsw9mZNX8/
	 EN7VBllndw7b4AUwWl9wRDUbepFGSvOl5L7PL+howmloqZg+nIAeUvw00qfC+dtaU+nJj
	 cog6NDzmarJ+UHprNSgSwUwTCEm1Q+tbo9hR2dTDTettYr9soFgzj7ccCjaRuuA6WHTRZ
	 CoBTAq59k9ZZ0OzlGvw+k2+W1iMiDbXKJe+uWMVapwhrHb61ckS1ckXoVmO55RX0C5N3F
	 Bq4Ex3uEZZsc8XANb1QsCY91/N6NPtK+wySxxT8rdbT32KedMg89tpr+oG6dj2af2aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797543855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=0ZkiWdwNE486ueWvq1Ao5BbiruA1vTdvIuxb8UBIA8E=;
	b=CO3+SfF2aLzPngP6DlcCq7IP3o8yPg/Wx/+GKjky3txeY1KtuseB5Xpp0uQzIw6hw9og
	 6xYtsKypL74CcrFObwytmzNtDpiR8L6woWJ7BKon+b5ZXYN7x0uoMtEIQxdVGtGq18jV0
	 1Bino7qCidPi4+eEqgTuXjD27kqdOcmwLQrNO7/6eYBFQnzWEqtiODuYb3IOs0tzUc9LW
	 qQcaEkdNrFqDOW5xX4Bn4Ch2Mtk5bwnr2A4pq6uyP6kp/g/q0Fqxo7asFGbwv2u4pPMF4
	 rqEGKjLUADjE3tFJ1x2WmSyokTMOq3BS3wBZ8cF3/lNjJEzC8l1Le92k1Tck3XaxvnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797543855;
	bh=0ZkiWdwNE486ueWvq1Ao5BbiruA1vTdvIuxb8UBIA8E=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=qeungXsym4zpAXi8tDuRE5oAc3hDi2xM4JhUggfircAecQN0GbrWGuuBunUXqIZ2q
	 VQUhKCpoqyoJ7UFJhneATVRlDltzXWNCPX09RKjUlO7j3djuqgXSZWqgn6Nfsq7G2t
	 WAYF2/rEwYgsgbdOSPfgrRTRpul01huWOY2U8vPuDSiPQGZcJa3L9h0Di0QLtdgZnL
	 1X2XsKiJ8tGh1HeVjD0pKMdXC35HSqxdb+UbYnuDALF0EoZYFyHg1thhbee8EeaTYA
	 bH1u8cKM4EvUu9iP9atdfiZk5eV+K8XMzZpzuKPHysY20YwKhcjuA7DpAKCOSveubv
	 WVeTWvVQtt+cQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F0A660B56;
	Thu, 17 Dec 2026 21:44:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 60AFE2B1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:44:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5274F402AE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4EicFaPsQC79 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:44:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E4D8740286
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=lUu11KEr
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E4D8740286
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:44:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CC3E961FAA;
 Thu, 17 Dec 2026 21:44:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683391F000E7;
 Thu, 17 Dec 2026 21:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543849;
 bh=0ZkiWdwNE486ueWvq1Ao5BbiruA1vTdvIuxb8UBIA8E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lUu11KEragr3n1ooONP7e08G1zp9G6+U3FMAvtpBahpzC9KiqkaqeaWWNB/246TSn
 YAkNoPDhRWoiu9QdTR1NTqSoMMH0WMOiNnN/lgqxgMdReWVBGafy0JyhpNyib4j20R
 x/E+mGgAafn9r5hRzUjgFG6Afb3ZmnXY3bNOBfM2kAFYHos10pZKp2AoNls0LNIe6j
 kuHeU+VBNlKLodyRBFkAnHD127Ytdkc+mDuGsLQyiiACVJPVdquMOgDnrt2Q4nZruV
 L25Sr829BHSKalqCjU6ijrjMUgDGomy8w9Ta3E0WK5PSydN34SFGcohcn97G1RySlV
 G9uFmX+itqLkQ==
Message-ID: <sashiko-outbox-276282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 5/8] ice: use struct timecounter for E825
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261217-jk-e825-e830-timecounter-v7-5-b2071436060a@intel.com>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-5-b2071436060a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:44:09 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ice: 32-bit cyclecounter mask corrupts PHC phase and
  gettimex64_tc()
- [High] ice: ice_suspend() leaves non-freezable PTP worker running in
  D3hot
- [Medium] ice: ice_ptp_gettimex64_tc() ignores ptp.state and
  update_time validity
- [Medium] ice: missing adapter->ptp_lock around perout config in reset
  and release
- [Medium] ice: unlocked ptp.state TOCTOU in settime64_tc() and
  adjtime_tc()
- [Medium] ice: unsynchronized phase addition in
  ice_capture_crosststamp()
- [Low] ice: reloading phc->use_timecounter risks -Wmaybe-uninitialized
--

commit a5abe7c40c6b561986aa65f0801f8c1dd94277d4
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: use struct timecounter for E825

This commit switches E825 devices to track PTP time with a latched pair of
struct timecounter instances instead of adjusting the hardware clock
directly, avoiding E825 PCS timer sync failures.

> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/e=
thernet/intel/ice/ice_adapter.c
> index 29be4c7c7d930..469b1fa86e119 100644
> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
[ ... ]
> @@ -60,8 +72,18 @@ static int ice_adapter_init(void *priv, void *init_par=
am)
>  	INIT_LIST_HEAD(&adapter->ports.list);
>  	mutex_init(&adapter->ptp_lock);
> =20
> +	adapter->phc.cc.mask =3D CYCLECOUNTER_MASK(32);
> +	adapter->phc.cc.mult =3D 1;
> +	adapter->phc.cc.shift =3D 0;
> +	adapter->phc.cc.read =3D ice_ptp_read_cycles;

[Severity: High]
Can setting cc.mask to CYCLECOUNTER_MASK(32) while ice_ptp_read_cycles()
returns the full 64-bit MAC timer corrupt the PHC phase offset?

In timecounter_read_delta(), cycle_delta is masked to 32 bits before being
added to tc->nsec, while tc->cycle_last is overwritten with the unmasked
64-bit cycle_now.  Whenever at least 2^32 ns (~4.295 s) elapses between
timecounter_read() calls -- such as across suspend/resume, where
ice_resume() schedules ICE_RESET_PFR and ice_ptp_rebuild() skips
ice_ptp_rebuild_owner() -- tc->nsec drops multiples of 2^32 ns while
tc->cycle_last advances by the full delta.

That permanently shifts ice_phc_get_phase() backwards by multiples of
~4.295 s, corrupting PHC time, timestamps, and periodic outputs until a
manual settime64 or non-PFR reset.

Separately, ice_ptp_gettimex64_tc() reads only 32-bit GLTSYN_TIME_L and
passes it to timecounter_cyc2time(), so a periodic-work delay between
~2.147 s and ~4.295 s makes the delta look negative and jumps the clock
backwards by ~4.295 s.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index 65a8846b9350f..c5ef49780e628 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
[ ... ]
> @@ -354,7 +483,14 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>  		idx =3D seq & 0x1;
> =20
>  		update_time =3D phc->update_time[idx];
> -		cached_phc_time =3D phc->cached_time[idx];
> +
> +		if (phc->use_timecounter) {
> +			cycle_last =3D phc->tc[idx].cycle_last;
> +			nsec =3D phc->tc[idx].nsec;
> +			ns =3D timecounter_cyc2time(&phc->tc[idx], in_tstamp);
> +		} else {
> +			cached_phc_time =3D phc->cached_time[idx];
> +		}
>  	} while (read_seqcount_latch_retry(&phc->seq, seq));
> =20
>  	/* Discard the timestamp if update_time isn't initialized */
> @@ -365,6 +501,14 @@ static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>  	if (!rx && ktime_ms_delta(ktime_get_coarse_boottime(), update_time) > 2=
000)
>  		return 0;
> =20
> +	/* The timestamp was already converted for timecounter mode */
> +	if (phc->use_timecounter) {
> +		if (rx)
> +			ice_trace(rx_hwtstamp, phc->use_timecounter,
> +				  cycle_last, nsec, 0, in_tstamp, ns);
> +		return ns;
> +	}

[Severity: Low]
Can reloading phc->use_timecounter here trigger -Wmaybe-uninitialized
warnings?

Because phc->use_timecounter is read again after read_seqcount_latch_retry()
and ktime_get_coarse_boottime(), the compiler cannot prove it stayed the
same across the barrier and call, leaving cycle_last, nsec, ns, and
cached_phc_time conditionally initialized.  The same pattern occurs in
ice_ptp_cfg_perout() around div64_u64() (an extern call on 32-bit builds),
where tc_phase is also typed as u64 despite storing an s64 from
ice_phc_get_phase().

Caching phc->use_timecounter in a local bool once in each function and
typing tc_phase as s64 avoids the warning.

[ ... ]

> @@ -1064,14 +1209,26 @@ static void ice_ptp_update_cached_phctime(struct =
ice_pf *pf)
> =20
>  	write_seqcount_latch_begin(&phc->seq);
> =20
> -	/* Read the current PHC time */
> -	systime =3D ice_ptp_read_src_clk_reg(pf, NULL);
> +	if (phc->use_timecounter) {
> +		(void)timecounter_read(&phc->tc[0]);
> +	} else {

[Severity: High]
Can ice_suspend() leave the periodic PTP worker running in PCI_D3hot and
permanently corrupt phc->tc[0]?

ice_suspend() puts the device into PCI_D3hot without cancelling the
non-freezable PTP periodic kthread worker or clearing ICE_PTP_READY.  When
the worker runs in D3hot, GLTSYN_TIME_L/H reads return 0xffffffffffffffff
and timecounter_read(&phc->tc[0]) accumulates that bogus delta into
tc[0].nsec and tc[0].cycle_last.

Unlike legacy cached_time mode, the first D0 read does not overwrite the
error, and ice_resume() schedules ICE_RESET_PFR which skips
ice_ptp_rebuild_owner(), leaving tc[0].nsec and ice_phc_get_phase()
permanently corrupted after resume.

[ ... ]

> @@ -1973,6 +2145,8 @@ static int ice_ptp_gpio_enable(struct ptp_clock_inf=
o *info,
>  		struct ptp_perout_request *cached =3D
>  			&pf->ptp.perout_rqs[rq->perout.index];
> =20
> +		/* Serialize against concurrent timecounter updates */
> +		mutex_lock(ice_hw_to_ptp_lock(&pf->hw));
>  		err =3D ice_ptp_cfg_perout(pf, &rq->perout, on);
>  		if (!err) {
>  			*cached =3D rq->perout;
> @@ -1980,6 +2154,7 @@ static int ice_ptp_gpio_enable(struct ptp_clock_inf=
o *info,
>  			cached->period.sec =3D 0;
>  			cached->period.nsec =3D 0;
>  		}
> +		mutex_unlock(ice_hw_to_ptp_lock(&pf->hw));
>  		return err;
>  	}

[Severity: Medium]
Should ice_ptp_enable_all_perout() and ice_ptp_disable_all_perout() also
hold adapter->ptp_lock in the reset and teardown paths?

ice_ptp_rebuild_owner() calls ice_ptp_enable_all_perout() after unlocking
adapter->ptp_lock, and ice_ptp_prepare_for_reset() and ice_ptp_release()
call ice_ptp_disable_all_perout() without holding it while pf->ptp.clock is
still registered:

CPU0                              CPU1
ice_ptp_rebuild_owner()
  mutex_unlock(ptp_lock)
  ice_ptp_enable_all_perout()
    ice_ptp_cfg_perout()
      clk =3D read_src_clk_reg()
                                  ice_ptp_settime64_tc()
                                    mutex_lock(ptp_lock)
                                    ice_phc_init()
                                    ice_ptp_enable_all_perout()
                                    mutex_unlock(ptp_lock)
      tc_phase =3D ice_phc_get_phase()
      ice_ptp_write_perout()  <-- races on perout HW / stale phase

Because ice_ptp_gpio_enable() also does not check pf->ptp.state, concurrent
PTP_PEROUT_REQUEST ioctls can race with reset/rebuild on pf->ptp.perout_rqs
and perout registers, or re-enable periodic outputs in ice_ptp_release()
before ptp_clock_unregister() drains callbacks.

[ ... ]

> +static int
> +ice_ptp_gettimex64_tc(struct ptp_clock_info *info, struct timespec64 *ts,
> +		      struct ptp_system_timestamp *sts)
> +{
> +	struct ice_pf *pf =3D ptp_info_to_pf(info);
> +	struct ice_phc *phc =3D &pf->adapter->phc;
> +	struct ice_hw *hw =3D &pf->hw;
> +	unsigned int seq, idx;
> +	u32 cycles;
> +	u8 tmr_idx;
> +	u64 ns;
> +
> +	tmr_idx =3D ice_get_ptp_src_clock_index(hw);
> +
> +	do {
> +		seq =3D read_seqcount_latch(&phc->seq);
> +		idx =3D seq & 0x1;
> +
> +		/* We only need the lower 32 bits to convert using the
> +		 * timecounter, so avoid unnecessarily reading the
> +		 * GLTSYN_TIME_H register.
> +		 */
> +		scoped_guard(spinlock, &pf->adapter->ptp_gltsyn_time_lock) {
> +			ptp_read_system_prets(sts);
> +			cycles =3D rd32(hw, GLTSYN_TIME_L(tmr_idx));
> +			ptp_read_system_postts(sts);
> +		}
> +
> +		ns =3D timecounter_cyc2time(&phc->tc[idx], cycles);
> +	} while (read_seqcount_latch_retry(&phc->seq, seq));
> +
> +	*ts =3D ns_to_timespec64(ns);
> +
> +	return 0;
> +}

[Severity: Medium]
Should ice_ptp_gettimex64_tc() check pf->ptp.state and phc->update_time[idx]
and return -EIO when the timecounter is not ready?

Unlike ice_ptp_settime64_tc() and ice_ptp_adjtime_tc(), this callback does
not check pf->ptp.state =3D=3D ICE_PTP_READY or whether update_time is zero.
During a device reset (ICE_PTP_RESETTING) or after a failed PTP rebuild
(ICE_PTP_ERROR, where ice_ptp_clear_update_time() zeroes update_time and
periodic updates stop), clock_gettime() and PTP_SYS_OFFSET_EXTENDED
silently return bogus or +/-2.147 s wrapping timestamps with status 0
instead of -EIO.

[ ... ]

> +static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
> +				const struct timespec64 *ts)
> +{
> +	struct ice_pf *pf =3D ptp_info_to_pf(info);
> +	struct ice_phc *phc =3D &pf->adapter->phc;
> +	struct ice_hw *hw =3D &pf->hw;
> +	u64 ns;
> +
> +	if (pf->ptp.state !=3D ICE_PTP_READY)
> +		return -EIO;
> +
> +	ns =3D timespec64_to_ns(ts);
> +
> +	mutex_lock(ice_hw_to_ptp_lock(hw));
> +
> +	ice_ptp_disable_all_perout(pf);
> +
> +	ice_phc_init(phc, ns);
> +
> +	ice_ptp_mark_all_tx_tracker_stale(pf);
> +
> +	/* Reenable periodic outputs */
> +	ice_ptp_enable_all_perout(pf);
> +
> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
> +
> +	return 0;
> +}

[Severity: Medium]
Can checking pf->ptp.state before taking adapter->ptp_lock race with device
reset or PTP teardown?

Neither ice_ptp_prepare_for_reset() nor ice_ptp_release() holds
adapter->ptp_lock when updating pf->ptp.state and disabling periodic
outputs:

CPU0                              CPU1
ice_ptp_settime64_tc()
  pf->ptp.state =3D=3D ICE_PTP_READY
                                  ice_ptp_prepare_for_reset()
                                    ptp->state =3D ICE_PTP_RESETTING
                                    ice_ptp_disable_all_perout()
                                    wr32(..., GLTSYN_ENA, ~TSYN_ENA)
  mutex_lock(ptp_lock)
  ice_phc_init()                  <-- reads disabled GLTSYN_TIME
  ice_ptp_enable_all_perout()     <-- re-enables perout during reset
  mutex_unlock(ptp_lock)

The same race occurs against ice_ptp_release() before
ptp_clock_unregister() drains callbacks, leaving periodic outputs enabled
after teardown, and ice_ptp_adjtime_tc() has the same unlocked state check.

[ ... ]

> @@ -2271,6 +2566,11 @@ static int ice_capture_crosststamp(ktime_t *device,
>  	ts_lo =3D rd32(hw, cfg->dev_time_l[tmr_idx]);
>  	ts_hi =3D rd32(hw, cfg->dev_time_h[tmr_idx]);
>  	ts =3D ((u64)ts_hi << 32) | ts_lo;
> +
> +	/* Account for timecounter phase offset if necessary */
> +	if (pf->adapter->phc.use_timecounter)
> +		ts +=3D ice_phc_get_phase(&pf->adapter->phc);
> +
>  	*device =3D ns_to_ktime(ts);

[Severity: Medium]
Can adding ice_phc_get_phase() outside phc->seq or adapter->ptp_lock
corrupt cross-timestamps across a reset or clock step?

Unlike ice_ptp_gettimex64_tc(), ice_capture_crosststamp() does not link
the latched hardware counter read to the phase lookup with phc->seq or
adapter->ptp_lock:

CPU0                              CPU1
ice_capture_crosststamp()
  latch ART and dev_time (U)
                                  CORER/GLOBR resets GLTSYN_TIME to ~0
                                  ice_ptp_rebuild_owner()
                                    ice_phc_init(phc, T + dt)
  ts +=3D ice_phc_get_phase()       <-- adds post-reset phase to pre-reset U

That produces a split-epoch jump of +/- pre-reset uptime in
PTP_SYS_OFFSET_PRECISE results; a concurrent ice_ptp_settime64_tc() or
ice_ptp_adjtime_tc() similarly pairs a pre-step ART capture with a
post-step timecounter offset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-jk-e825-e8=
30-timecounter-v7-0-b2071436060a@intel.com?part=3D5
