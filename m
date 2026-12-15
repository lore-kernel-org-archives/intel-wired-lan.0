Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEA1606A326
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 00:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PLL0SH7U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6SL/fhq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95F79405A1;
	Tue, 15 Dec 2026 00:37:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KKRQ1FEOi0cy; Tue, 15 Dec 2026 00:37:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 90A4A40621
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295072;
	b=FvF6MCJ3SAfBAEjVGOzTdRX/26DwBOHU13lwq3o2BMVNphKNGxG4snTSVqTXtJHqFKW9
	 aTfdn7x4wIgQzaPs5twj2g7ibRDVxM2Tw6qDfdB/0ja7j0FDWfNtmBUMEgYz6jrd7b+Ve
	 e0eUKL7ha9u8HgzaLABDGms3L+HeijoaYzQqAmiQNCx8TYkTBBd8zVEH20syBkCHf8j17
	 CUITCa2gO4CVc8Eg1MNmj9xAdSFuQ7845o8OD2PbNjdnKzHoQ1Ph8dTyFWmMyB7PHJhdj
	 VgKqHEBtA8oOCmghS6saUOLKhDsNXndLhBfZ5sZMBGvRsFYReKGH4vT8bArnIGy5z7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295072;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=d+MjqwQdQHdKHs0QSSVkVQtS35At9LrQzFYkY6lDgT0=;
	b=SqkFbBC5REGa33Huu0T0y7FZkqRrlvx7L6fJyKq6grTRSB7MwnXvf/GoVqvXV4Dg02kt
	 352qa2Q82ih55Q8IZJ2+ejtOWumlFQjWUh036Pzlfk8wM/FcHtOa3kMYA9kA+Wu8oZghV
	 zP0rUSVb4uECLoakMjiGzk3Lda/7VRH2+nyM9BeNB5cUBBnEr1o/run6ke3RRbFHg66EI
	 kvXCOY/mbGoOApAqOlg+6zh1iDr0vAshJGajOODz94KToi0wDu9qMu44xgjdqSuQJGnX/
	 4S7vQBXQHH9SUtkkSL02qPmi6dNUW5c4rlfQ9VzFydUlOM3+FhEK/u2WwG08nQkFe4A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797295072;
	bh=d+MjqwQdQHdKHs0QSSVkVQtS35At9LrQzFYkY6lDgT0=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=PLL0SH7UGi2x8KbmzF/vhiimJHmAbKJpl6kijjd3r0d1UKbAsX+sgtxsH+fs3OBQq
	 7xqIrLsr/2pRr3l+unHvzlM2F+9k8SJ5qViQMmtcMpYkfQzC/jTaSmD5Rh9Q350xkL
	 15vCfsZxn+gt14BGu1yxD9ksIy1CGsIO1xlA4zbgGzIGXawCUs8r4BDuywDwHMnq33
	 6al25Kr9YZvp7iosz+EhxoXKxdIrtG4zgwhVeBm2FHvQTkxrNkgrDwUpKLbxvhw99k
	 /tv00S5QzEA/3eL4RgUB/Vom+Qq6l70XHQfuRaq5qTOJ9lGtNOu/du6AzKmi2VOqr9
	 CuR/pJYHsnGkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 90A4A40621;
	Tue, 15 Dec 2026 00:37:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 38D971A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:37:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E2A7400E9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:37:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dGk_MLuE_01v for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 00:37:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 07F8740068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=e6SL/fhq
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 07F8740068
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 00:37:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B0D7A43245;
 Tue, 15 Dec 2026 00:37:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81F3E1F00936;
 Tue, 15 Dec 2026 00:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295068;
 bh=d+MjqwQdQHdKHs0QSSVkVQtS35At9LrQzFYkY6lDgT0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=e6SL/fhqWBDs1av3RdF/Ki87Ox7Nyk3SUxa7mnl8G0+fE3L0gfxcrs4Yd5nh3nNCj
 5ea5N1aS+fe+xfGyzEZTbnhUSqXFhxO47r2YaCnyd+i5MGC/398xh36e5QdVe8/gOb
 IvBj2Ac+3/MO6oxOAWcZLIOT+XAul+9xPySFawQGjYdHi3ViC1B7IR3rc2CCAh/dNk
 GUmteItgl5asLAmyXNB4ymksMAQCY52DB45oLIha2R0WcmMTYJon862lwDD0u+o2J7
 zygV8EMhQWrkOV+XU8oGHYEhSLabXpeVqidaL19JiFmkmm/SFKQWzahslYrHQeqgMH
 tOPB0+30lNkqw==
Message-ID: <sashiko-outbox-269715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 5/5] ice: use struct timecounter for E825
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261214-jk-e825-e830-timecounter-v5-5-04afed17f504@intel.com>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-5-04afed17f504@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 00:37:48 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ice: 32-bit cyclecounter mask corrupts 64-bit PHC phase on
  >4.295s gap
- [Medium] ice: unlocked ptp.state TOCTOU in ice_ptp_settime64_tc() and
  adjtime_tc()
- [Medium] ice: race in ice_ptp_gettimex64() and
  ice_capture_crosststamp()
- [Low] ice: struct ice_phc splits legacy Rx cachelines and loads unused
  cached_time
--

commit bc625eb12a67a670d2988a1d889b8d4515c1f6f3
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: use struct timecounter for E825

This commit switches E825 devices to track PTP Hardware Clock time with
struct timecounter in struct ice_phc instead of adjusting the hardware
clock directly.  It updates timestamp extension, clock get/set/adjust
callbacks, external timestamps, periodic outputs, cross-timestamping, and
TxTime launch descriptors to apply the timecounter phase offset, and
disables VF PTP support when timecounter mode is active.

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
> +
> +	timecounter_init(&adapter->phc.tc[0], &adapter->phc.cc, 0);
> +	timecounter_init(&adapter->phc.tc[1], &adapter->phc.cc, 0);

[Severity: High]
Can the 32-bit cyclecounter mask permanently corrupt the 64-bit PHC phase
when more than 2^32 ns (~4.3 s) passes between timecounter_read() calls?

ice_ptp_read_cycles() returns the full 64-bit MAC counter, which
timecounter_read_delta() stores verbatim in tc->cycle_last while masking
(cycle_now - tc->cycle_last) with cc.mask before adding to tc->nsec.  If
more than 2^32 ns elapses between periodic updates, tc->cycle_last
advances by the full 64-bit delta while tc->nsec drops the upper bits,
permanently shifting ice_phc_get_phase() (tc.nsec - tc.cycle_last)
backwards by multiples of 2^32 ns.

This happens deterministically on suspend/resume: ice_resume() schedules
ICE_RESET_PFR, and ice_ptp_rebuild() skips ice_ptp_rebuild_owner() for
ICE_RESET_PFR, so the first post-resume timecounter_read() spans the
entire suspend duration (or sees GLTSYN_TIME reset to 0 after D3).  All
subsequent E825 PHC reads, timestamps, and periodic outputs stay offset
until a manual settime64 or non-PFR reset.

> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/e=
thernet/intel/ice/ice_adapter.h
> index 9bddf30e9430d..fa910c2a4b533 100644
> --- a/drivers/net/ethernet/intel/ice/ice_adapter.h
> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.h

[ ... ]

> @@ -59,9 +71,14 @@ struct ice_phc {
>  	/* Legacy timestamp extension fields */
>  	u64 cached_time[2];
> =20
> +	/* struct timecounter fields */
> +	struct timecounter tc[2];
> +	struct cyclecounter cc;
> +
>  	/* General fields */
>  	ktime_t update_time[2];
>  	seqcount_latch_t seq;
> +	bool use_timecounter;
>  };

[Severity: Low]
Does placing tc[2] and cc between cached_time[2] and the general fields
split the legacy Rx timestamping hot path across two cachelines?

Previously struct ice_phc fit in a single 64-byte cacheline, whereas the
104 bytes of timecounter state now separate cached_time[2] from
update_time[2], seq, and use_timecounter, adding a cacheline touch per
timestamped Rx packet on non-E825 devices.  In addition,
ice_ptp_extend_32b_ts() loads phc->cached_time[idx] unconditionally before
checking phc->use_timecounter, pulling that unused cacheline on E825 as
well.

Moving the general fields next to cached_time (or putting the mutually
exclusive fields in a union) and guarding the cached_time load under else
would avoid both extra cacheline touches.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index db29adc750770..6691f3f92904f 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c

[ ... ]

> @@ -1980,6 +2153,9 @@ ice_ptp_gettimex64(struct ptp_clock_info *info, str=
uct timespec64 *ts,
>  	u64 time_ns;
> =20
>  	time_ns =3D ice_ptp_read_src_clk_reg(pf, sts);
> +	if (pf->adapter->phc.use_timecounter)
> +		time_ns +=3D ice_phc_get_phase(&pf->adapter->phc);
> +
>  	*ts =3D ns_to_timespec64(time_ns);
>  	return 0;
>  }

[Severity: Medium]
Can ice_ptp_gettimex64() (and ice_capture_crosststamp()) race with a
device reset or clock step between reading the hardware counter and
calling ice_phc_get_phase()?

Neither path holds adapter->ptp_lock or retries the hardware read across
a sequence counter, unlike ice_ptp_gpio_enable() around
ice_ptp_cfg_perout():

CPU0                              CPU1
ice_ptp_gettimex64()
  ice_ptp_read_src_clk_reg()
    /* reads pre-reset uptime U */
                                  ice_ptp_rebuild_owner()
                                    /* GLTSYN_TIME restarts near 0 */
                                    ice_phc_init(phc, T + 1s)
                                      /* phase becomes ~T + 1s */
  ice_phc_get_phase()
    /* adds new phase to old U */ <-- returns T + U + 1s

A concurrent ice_ptp_settime64_tc() or ice_ptp_adjtime_tc() has the same
window, pairing pre-step system timestamps (or ART in
ice_capture_crosststamp()) with the post-step phase and disturbing PTP
servo synchronization.

[ ... ]

> @@ -2036,6 +2212,44 @@ ice_ptp_settime64(struct ptp_clock_info *info, con=
st struct timespec64 *ts)
>  	return 0;
>  }
> =20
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
Can ice_ptp_settime64_tc() (and ice_ptp_adjtime_tc()) race with a reset or
PTP teardown because pf->ptp.state is checked outside adapter->ptp_lock?

Neither ice_ptp_prepare_for_reset() nor ice_ptp_release() takes
adapter->ptp_lock when updating pf->ptp.state, disabling periodic outputs,
or clearing GLTSYN_ENA:

CPU0                              CPU1
ice_ptp_settime64_tc()
  pf->ptp.state =3D=3D ICE_PTP_READY
                                  ice_ptp_prepare_for_reset()
                                    ptp->state =3D ICE_PTP_RESETTING
                                    ice_ptp_disable_all_perout(pf)
                                    wr32(..., ~GLTSYN_ENA_TSYN_ENA_M)
  mutex_lock(ptp_lock)
  ice_phc_init(phc, ns)           <-- reads disabled clock, overwrites
                                      phc->tc and phc->update_time
  ice_ptp_enable_all_perout(pf)   <-- re-enables perout during reset

The same race occurs against ice_ptp_release(), which can leave periodic
outputs and E825C CGU 1PPS re-enabled after teardown disables them.
Checking pf->ptp.state under adapter->ptp_lock and serializing reset and
teardown state transitions with the same lock would close the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-jk-e825-e8=
30-timecounter-v5-0-04afed17f504@intel.com?part=3D5
