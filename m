Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A980606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7xcns95L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km1/BvcU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57A9582064;
	Thu, 17 Dec 2026 01:34:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Zt4KTnRs8xP; Thu, 17 Dec 2026 01:34:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1DD8820BE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797471248;
	b=MFA5U21i3ic72iuZIIegYmsCqt4MioB1O/xQCol4YN5GuXR/r9/RomXgulaJp/IZoBZP
	 aUAdFMZXpOrEqCI2y9s0hrOBEjiC93fP0C+r2J8E7CSN4uCIxTcpKoeWxQl/kC3zfNLko
	 U4jEfngdHSa/ZbjdeZcz6f6296jEo9ET4T77gwrqXxomxnGD87ncI0E7GGR8pZJGFfpfq
	 YgYmWDVLGQMF/aT5nNOL1UiOzkYGR/ad5KGPnDzKB7so3Yw6O1ix9PM9Tnd84/a6u55YC
	 7afNkXIk7YuVAZRGs3KGrZanUuyAHkoH1rY/zH8cjVFKCBO7bQ/xIm5XBWCwxI/us8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797471248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=kXWR2/+C1oeEboWhg2NlvZeuJA6Jl5oWsAIsiwQ4U3w=;
	b=iv1hMRIIBkIGAqaj5rK86/0DANwaNfq0HX3iE2xUO7lizZd49CJkR9Wttip2lticb+zc
	 1tdJ3tnZnP/ImodRr7xfGePFIvm0BGrAW8/Q1yKIh8oNdEWbMK8n2SoxHJuvsQai1+49q
	 9RUS8OChISgLykdBY9ejv2xFpllSSyc3ZQe6VwDInzxzt/Wf30/FhOfyf+L33MTWOtMlH
	 9NB1mbyObG7A3oM3hBxugxfgAavAylwCTsNVfRRkyv0RwVzVuF9X/A9xQMMnkCvuRtpuY
	 3gzf7G6/b6DZDYppYl430mqVcFDt/Hyu5RIHBEA2ft/cbshXZL6L4X2Ay2YtI78e/oA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797471247;
	bh=kXWR2/+C1oeEboWhg2NlvZeuJA6Jl5oWsAIsiwQ4U3w=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=7xcns95LRdHligzqyrVxIurAMlM6bQvrsuR7Mowb+epkAvculUOe6usOEn5t1HSHm
	 JuQUScRrgqkD0UWurthskC+M/cZdiqq1l/EJngDZwbhyKbkuCxEeMd6QKypN2rdF5B
	 x3Z5rwhZAS7+wW07pTZJSq8c0B/zHj0wGtcw6zpXZdLqnW5DXu+YoRXZoRfGKlBWz1
	 M89jlc9gx7ZP4D4S3PBCKAYfHkvzCW6dQyIMz8bacVv8bbRfXzLqw3CgTZeiEnE2AV
	 xrqfyKkquvRy2tEo7QCULAHlowJODBIquIQKqgnupnqW4mmPsq9PjI1Nq/Y0sJCk4O
	 mH7+SLAqD8kmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1DD8820BE;
	Thu, 17 Dec 2026 01:34:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B22AC1BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:34:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8D916406BA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T154d-PEP0wK for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC32240111
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Km1/BvcU
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC32240111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:34:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E3D2760F16;
 Thu, 17 Dec 2026 01:34:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813711F00936;
 Thu, 17 Dec 2026 01:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797471241;
 bh=kXWR2/+C1oeEboWhg2NlvZeuJA6Jl5oWsAIsiwQ4U3w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Km1/BvcUoVQJ2yoX56D38U+rzs6lzHrMfy+tnZXUUyTCRQXVI8IKS9fXMlKHgoDkm
 THd0hlCmYbHDaVjB+6QrJEjUZwimcFKhJu0m6I4igmxopdTKDKeRdVm4G3SlrRuEGw
 F2Cgxc5dvuubxDLM11fkRIysBBDiuthg4eLJ/m74NMmO4MnX6w0IYW/lbHJttfxvlU
 deiUVeJIGOQ40Qrwh8kku3tK36dRNDflBXGN0RafsJvdeR+yrybmt/pajoLmYR1pS/
 3RjQvW1SZJsbMEl0Jumq+xab+3Sm4g3PGke3ZTcfKwrmz+JGStJcaOwkXKl675n6UZ
 U4wue/yoTiQkA==
Message-ID: <sashiko-outbox-274321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 6/6] ice: use struct timecounter for E825
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261216-jk-e825-e830-timecounter-v6-6-0ec1a718cb8a@intel.com>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
 <20261216-jk-e825-e830-timecounter-v6-6-0ec1a718cb8a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:34:01 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ice: 32-bit cyclecounter mask corrupts PHC phase and
  gettimex64_tc()
- [High] ice: ice_ptp_suspend() leaves non-freezable ptp.work running in
  D3
- [Medium] ice: ice_ptp_resume() omits marking Tx trackers stale in
  timecounter mode
- [Medium] ice: ice_ptp_gettimex64_tc() ignores ptp.state and
  update_time validity
- [Medium] ice: ice_ptp_read_cycles() can UAF dangling adapter->ctrl_pf
- [Medium] ice: unlocked ptp.state TOCTOU in settime64_tc() and
  adjtime_tc()
- [Medium] ice: unsynchronized phase addition races in
  ice_capture_crosststamp()
- [Medium] ice: disabling VIRTCHNL_VF_CAP_PTP breaks E825 VF PHC reading
- [Low] ice: reloading phc->use_timecounter across barriers risks
  -Wmaybe-uninitialized
--

commit f01815f6187fec890bc9e4cac0db829a4beebd52
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: use struct timecounter for E825

This commit switches E825 devices to use struct timecounter and struct
cyclecounter for PTP clock adjustments and timestamp extension instead of
adjusting the hardware timers directly.  It adds timecounter-specific PTP
callbacks, phase-offset compensation for external timestamps, periodic
outputs, cross-timestamping, and TxTime, and disables VF PTP support when
timecounter mode is active.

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
Does using CYCLECOUNTER_MASK(32) here corrupt the timecounter phase and
ice_ptp_gettimex64_tc() whenever periodic updates are delayed?

ice_ptp_read_cycles() returns the full 64-bit MAC timer, which
timecounter_read_delta() stores unmasked in tc->cycle_last while masking
(cycle_now - tc->cycle_last) to 32 bits before updating tc->nsec.  If at
least 2^32 ns (~4.295s) elapses between ice_ptp_update_cached_phctime()
calls, such as during an ICE_RESET_PFR where ice_ptp_rebuild() skips
ice_ptp_rebuild_owner(), tc->nsec drops multiples of 2^32 ns while
tc->cycle_last advances by the full delta, permanently shifting
ice_phc_get_phase() backwards and desynchronizing active periodic outputs
and timestamps until a manual settime64 or non-PFR reset.

Separately, ice_ptp_gettimex64_tc() reads only 32-bit GLTSYN_TIME_L and
passes it to timecounter_cyc2time().  If periodic work is delayed past
2^31 ns (~2.147s), timecounter_cyc2time() treats delta > cc->mask / 2 as
backwards, making clock_gettime() jump backwards by 4.295s.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index f874d688af7d9..9d099ece564d1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> @@ -295,6 +295,129 @@ static void ice_ptp_clear_update_time(struct ice_pf=
 *pf)
>  	}
>  }
[ ... ]
> +u64 ice_ptp_read_cycles(struct cyclecounter *cc)
> +{
> +	struct ice_adapter *adapter;
> +	struct ice_phc *phc;
> +	struct ice_pf *pf;
> +	u64 time;
> +
> +	phc =3D container_of(cc, struct ice_phc, cc);
> +	adapter =3D container_of(phc, struct ice_adapter, phc);
> +
> +	pf =3D adapter->ctrl_pf;
> +	if (!pf)
> +		return phc->tc[0].cycle_last;
> +
> +	time =3D ice_ptp_read_src_clk_reg(pf, NULL);

[Severity: Medium]
Can ice_ptp_read_cycles() dereference a dangling adapter->ctrl_pf?

Neither ice_ptp_release() nor the err_exit unwind in ice_ptp_init() clears
adapter->ctrl_pf to NULL.  If the clock-owning PF is unbound while a
sibling PF keeps the shared ice_adapter alive, adapter->ctrl_pf points to
freed memory; if that PF is then re-probed in safe mode (skipping
ice_ptp_setup_adapter()), ice_suspend() or ice_resume() still invokes
ice_ptp_suspend() / ice_ptp_resume() and reaches ice_ptp_read_cycles(),
passing the freed ctrl_pf to ice_ptp_read_src_clk_reg() and causing a
use-after-free.  Clearing adapter->ctrl_pf on teardown and init failure
would prevent this.

[ ... ]

> @@ -343,7 +472,7 @@ static void ice_ptp_clear_update_time(struct ice_pf *=
pf)
>  static u64 ice_ptp_extend_32b_ts(struct ice_phc *phc,
>  				 u32 in_tstamp, bool rx)
>  {
> -	u64 ns, cached_phc_time;
> +	u64 ns, cached_phc_time, cycle_last, nsec;
>  	u32 delta, phc_time_lo;
>  	unsigned int seq, idx;
>  	ktime_t update_time;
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
[ ... ]
> +	/* The timestamp was already converted for timecounter mode */
> +	if (phc->use_timecounter) {
> +		if (rx)
> +			ice_trace(rx_hwtstamp, phc->use_timecounter,
> +				  cycle_last, nsec, 0, in_tstamp, ns);
> +		return ns;
> +	}

[Severity: Low]
Can reloading phc->use_timecounter across the seqcount barrier trigger
-Wmaybe-uninitialized warnings for cycle_last, nsec, ns, and
cached_phc_time?

read_seqcount_latch_retry() executes smp_rmb() and ktime_get_coarse_boottim=
e()
is called before the second check, so the compiler cannot prove both loads
return the same value.  The same pattern occurs in ice_ptp_cfg_perout()
for tc_phase across div64_u64(), which is an extern call on 32-bit builds.
Caching phc->use_timecounter in a local bool in both functions avoids the
hazard.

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

[Severity: Medium]
Should ice_ptp_gettimex64_tc() check pf->ptp.state and phc->update_time[idx]
before returning a timestamp?

Unlike ice_ptp_settime64_tc(), ice_ptp_adjtime_tc(), and
ice_ptp_extend_32b_ts(), this callback never checks for ICE_PTP_READY or a
non-zero update_time.  During a reset or after a failed ice_ptp_rebuild()
(which zeros update_time and sets ICE_PTP_ERROR while leaving pf->ptp.clock
registered), it converts a stopped or zeroed GLTSYN_TIME_L against the stale
timecounter and returns 0 instead of -EIO, feeding bogus timestamps to
ptp4l/phc2sys.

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

[Severity: Medium]
Can the unlocked pf->ptp.state check in ice_ptp_settime64_tc() and
ice_ptp_adjtime_tc() race with ice_ptp_release() or
ice_ptp_prepare_for_reset()?

CPU0                              CPU1
ice_ptp_settime64_tc()
  pf->ptp.state =3D=3D ICE_PTP_READY
                                  ice_ptp_release()
                                    pf->ptp.state =3D ICE_PTP_UNINIT
                                    ice_ptp_disable_all_perout()
                                    ptp_clock_unregister() /* waits */
  mutex_lock(ptp_lock)
  ice_phc_init()
  ice_ptp_enable_all_perout()     <-- re-enables outputs after teardown
  mutex_unlock(ptp_lock)

Neither ice_ptp_release() nor ice_ptp_prepare_for_reset() holds
adapter->ptp_lock.  A concurrent settime64 or adjtime can leave periodic
outputs (and E825C CGU 1PPS) enabled after teardown, or read a disabled
GLTSYN_TIME register during reset and overwrite phc->tc and
phc->update_time.  Checking pf->ptp.state under adapter->ptp_lock and
serializing reset/release state transitions under the same lock would close
this race.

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
Can ice_capture_crosststamp() return a mismatched device/ART pair when
racing with a reset or clock step?

CPU0                              CPU1
ice_capture_crosststamp()
  /* HW latches ART and U */
  ts =3D U
                                  ice_ptp_rebuild_owner()
                                    /* GLTSYN_TIME reset to ~0 */
                                    ice_phc_init(phc, T + dt)
  ts +=3D ice_phc_get_phase(phc)    <-- adds post-reset phase to pre-reset U

Unlike ice_ptp_gettimex64_tc() and ice_ptp_gpio_enable(), this function
latches the hardware counter and adds ice_phc_get_phase() in two
unsynchronized steps.  Preemption between them across a reset or a
concurrent ice_ptp_settime64_tc() / ice_ptp_adjtime_tc() pairs the latched
ART timestamp with a device timestamp shifted by device uptime or a
post-step offset, disturbing PTP servo synchronization.

[ ... ]

> @@ -3302,16 +3617,24 @@ void ice_ptp_resume(struct ice_pf *pf)
>  	if (phc->update_time[0]) {
>  		s64 delta =3D ktime_sub(ktime_get_boottime(), phc->update_time[0]);
> =20
> -		ns =3D phc->cached_time[0] + delta;
> +		if (phc->use_timecounter)
> +			ns =3D phc->tc[0].nsec + delta;
> +		else
> +			ns =3D phc->cached_time[0] + delta;
>  	} else {
>  		ns =3D ktime_get_real_ns();
>  	}

[Severity: High]
Can ice_ptp_periodic_work() run while the device is in D3hot and corrupt
phc->tc[0].nsec and phc->update_time[0] before ice_ptp_resume() uses them?

PM suspend/resume                 kworker (ice-ptp)
ice_suspend()
  ice_ptp_suspend()
  pci_set_power_state(D3hot)
                                  ice_ptp_periodic_work()
                                    ice_ptp_update_cached_phctime()
                                      timecounter_read(&phc->tc[0])
                                        rd32(GLTSYN_TIME_*) -> 0xffffffff
                                        /* overwrites tc[0] & update_time */
ice_resume()
  ice_ptp_resume()
    ns =3D phc->tc[0].nsec + delta  <-- restores from corrupted timecounter

ice_ptp_init_work() creates pf->ptp.kworker with flags =3D 0 (non-freezable=
),
and neither ice_ptp_suspend() nor ice_prepare_for_shutdown() cancels
pf->ptp.work before entering PCI_D3hot.  On any suspend longer than 500ms,
the periodic worker reads 0xffffffff from D3hot (or spans a >4.295s gap on
early wakeup) and overwrites phc->tc[0].nsec and phc->update_time[0],
permanently corrupting PHC time after resume.  Cancelling pf->ptp.work in
ice_ptp_suspend() and requeuing it in ice_ptp_resume() would prevent this.

> -	err =3D ice_ptp_init_time(hw, ns);
> -	if (err)
> -		dev_err(ice_pf_to_dev(pf), "Failed to initialize PTP time during resum=
e, err %pe\n",
> -			ERR_PTR(err));
> =20
> -	ice_ptp_reset_cached_phctime(pf);
> +	if (phc->use_timecounter) {
> +		ice_phc_init(phc, ns);
> +	} else {
> +		err =3D ice_ptp_init_time(hw, ns);
> +		if (err)
> +			dev_err(ice_pf_to_dev(pf), "Failed to initialize PTP time during resu=
me, err %pe\n",
> +				ERR_PTR(err));
> +
> +		ice_ptp_reset_cached_phctime(pf);
> +	}

[Severity: Medium]
Should the timecounter branch in ice_ptp_resume() also call
ice_ptp_mark_all_tx_tracker_stale(pf)?

The legacy branch calls ice_ptp_reset_cached_phctime() which marks all Tx
trackers stale, as do ice_ptp_settime64_tc() and ice_ptp_adjtime_tc().
Because ice_resume() schedules ICE_RESET_PFR and ice_ptp_rebuild() skips
ice_ptp_rebuild_owner() for PFR, any pre-suspend Tx timestamps stay
unflagged and can be extended against the new phase offset.  This branch
also skips resynchronizing the PHY timers on resume, leaving them
unsynchronized until a later link-up triggers ice_ptp_link_change().

> diff --git a/drivers/net/ethernet/intel/ice/virt/virtchnl.c b/drivers/net=
/ethernet/intel/ice/virt/virtchnl.c
> index b76b1320951a3..4780f4b86bb5a 100644
> --- a/drivers/net/ethernet/intel/ice/virt/virtchnl.c
> +++ b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
> @@ -326,7 +326,12 @@ static int ice_vc_get_vf_res_msg(struct ice_vf *vf, =
u8 *msg)
>  	if (vf->driver_caps & VIRTCHNL_VF_OFFLOAD_QOS)
>  		vfres->vf_cap_flags |=3D VIRTCHNL_VF_OFFLOAD_QOS;
> =20
> -	if (vf->driver_caps & VIRTCHNL_VF_CAP_PTP)
> +	/* Do not enable VF PTP capability on devices which use a timecounter.
> +	 * Proper support for these devices requires extensions to the
> +	 * virtchnl interface that have not yet been developed.
> +	 */
> +	if (vf->driver_caps & VIRTCHNL_VF_CAP_PTP &&
> +	    !vf->pf->adapter->phc.use_timecounter)
>  		vfres->vf_cap_flags |=3D VIRTCHNL_VF_CAP_PTP;

[Severity: Medium]
Does stripping VIRTCHNL_VF_CAP_PTP here unnecessarily break VF PHC clock
reading on E825?

While VF Rx timestamping (VIRTCHNL_1588_PTP_CAP_RX_TSTAMP) requires
virtchnl changes for timecounter mode, ice and iavf already negotiate
VIRTCHNL_1588_PTP_CAP_READ_PHC independently.  Keeping VIRTCHNL_VF_CAP_PTP
enabled, omitting only VIRTCHNL_1588_PTP_CAP_RX_TSTAMP in
ice_vc_get_ptp_cap(), adding ice_phc_get_phase() in ice_vc_get_phc_time(),
and gating ena_ts in ice_vc_cfg_qs_msg() on vf->ptp_caps &
VIRTCHNL_1588_PTP_CAP_RX_TSTAMP would preserve guest /dev/ptp* clock
synchronization without any virtchnl or iavf changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-jk-e825-e8=
30-timecounter-v6-0-0ec1a718cb8a@intel.com?part=3D6
