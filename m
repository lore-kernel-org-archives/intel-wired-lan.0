Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFE3606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 14:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=O8oXuqKz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cY8d05fg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5982081EDF;
	Wed, 16 Dec 2026 14:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jBmg9Eo-cFnH; Wed, 16 Dec 2026 14:07:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B2C5C81EE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797430050;
	b=LVtQTSBLkRhC+Oer0dRQsZLjZ+TDe8vZppBmNBgobMyVuqpSP+mpJ+M4s9HsvsCE0qnD
	 mweuKCooIEJU0K0hOmzJug7wE/IMqcRXrT9YwVJuLwm0pTQrxoYZdjCLS2vNAOPYruqdq
	 AW9h8b1ngvhAxIUuVL74lrPjQ+5yerh6ouyaFnX4+rbUq+UQVSoyZ+BHhhCoYxAeYJgOn
	 OCX3x5xaNgsgxjrO6K8DpYjJz58QvUQsQjOV2ZRw6e+NfdUynX8AcldsLdSNOxDsg3roU
	 fpYeGS0xr5QVJiTZRvJkOOCSD2bLbHWAuzTzgh+9pUhDrY7HNNxNETmlvyNS1d3FfjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797430050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nhdpUGanOTgzxII/9eFgoZEsPmQEu+m/uR8lxJjDaF0=;
	b=Aaz8huxovrr1FBk8GlJludpMdp2Hny0QhKJvnonODMgnbiNMReAtvyF3SL+PN2BcoB7Q
	 Wr4WJ8XtIWIVI1riAcupkQpyYh5ftlnf/+0J4FUnupA5khhYmNbr6Mmd4qlElJ1ielJNt
	 d15SRUTV68vtAKqqdOEMOa+N/XPShgrlSzTQ6bcy2/IOJdlJ9kp7RJU7J2cbG2uDwSQ/0
	 vJdTW083wc2veNO8UyLid8nNVwzNLrWLbFbQVLM0oMUCsowcEcDRtsm9kPGR7hpR0awZs
	 xfjjWUjGUVMmp3X5y84A1tXd74w+a2kN509UTt99jMKuDKvoABS4MlZNFbC/m3jWj0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797430050;
	bh=nhdpUGanOTgzxII/9eFgoZEsPmQEu+m/uR8lxJjDaF0=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O8oXuqKzB4FNSAjiSpQISuP30uZS8g+y9EvjVT70pW27zkzEgtkAJDzDHuAKHcNaj
	 TAmDBD1Bc0WlCG3/3vdwCPqmsLC0pPkJy3w0plZfXvBxNRbEM2x83/9R1V0TH5rC66
	 AHlVRcPpxsH53UmJ2SkuCk3Lp5ATEglXHZ0ema7Bt5bYcLCYo/EHy+xwSBrir1qcce
	 ro2drPgu+TtijzWTuUQq2Jh1vf1Avhmrx5y6nv9Ss6h+ddr6s/vZUT9o/okSAnTQBg
	 UyCwdqcwkZx8ZkRicf2DWOPBpa0bva86Co47Uo1fuKaopbwfxgLvqQTkSsCyFs41ey
	 hJowHS4nZ3MAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B2C5C81EE8;
	Wed, 16 Dec 2026 14:07:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F2101A6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 14:07:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F8B1400CB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 14:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KYTdFMdJhW4d for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 14:07:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EE9A24008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::9a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::9a; helo=mta0.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=cY8d05fg
Received: from mta0.migadu.com (out-154.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::9a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EE9A24008E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 14:07:26 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=XRRkK8PvqSCU+JO+RsXREInxV9ZiDGut3ONLysbAMwg=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797430044; v=1; x=1798034844;
 b=cY8d05fgITRayZLOQk7CsZMlN58af0mcIYxutrK+WSXPuRjh0xW5za5l84CJE1oCClYFYQ+4
 hOEmxIbjPYqGXEiI/2BTPUe2fd8VZolrTPGuK6Pr4yFDfxoA+pv8BTuLvqQrc00TLT8JV9W0QBI
 akMKDcUgzz7HBCsos7gDnbyA=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 33f49a1f2532a3ea;
 Wed, 16 Dec 2026 14:07:24 +0000
X-Mizu-Trace-ID: 33f49a1f2532a3ea
X-Migadu-Flow: FLOW_OUT
Message-ID: <2546c97b-2e67-4bad-a776-2272ddc401ee@linux.dev>
Date: Wed, 16 Dec 2026 14:07:23 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 5/5] ice: use struct timecounter for E825
To: Jacob Keller <jacob.e.keller@intel.com>,
 Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-5-04afed17f504@intel.com>
 <sashiko-outbox-269715@kernel.org>
 <c13802ec-bf9b-46e1-b0fa-7e75bbe4e11c@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <c13802ec-bf9b-46e1-b0fa-7e75bbe4e11c@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 22:00, Jacob Keller wrote:
> On 12/14/2026 4:37 PM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 4 potential
>> issues to consider:
>> - [High] ice: 32-bit cyclecounter mask corrupts 64-bit PHC phase on
>>    >4.295s gap
> 
> This is known limitation of timecounters, which require that they are
> updated within their period.
> 
>> - [Medium] ice: unlocked ptp.state TOCTOU in ice_ptp_settime64_tc() and
>>    adjtime_tc()
>> - [Medium] ice: race in ice_ptp_gettimex64() and
>>    ice_capture_crosststamp()
>> - [Low] ice: struct ice_phc splits legacy Rx cachelines and loads unused
>>    cached_time
>> --
>>
>> commit bc625eb12a67a670d2988a1d889b8d4515c1f6f3
>> Author: Jacob Keller <jacob.e.keller@intel.com>
>>
>> ice: use struct timecounter for E825
>>
>> This commit switches E825 devices to track PTP Hardware Clock time with
>> struct timecounter in struct ice_phc instead of adjusting the hardware
>> clock directly.  It updates timestamp extension, clock get/set/adjust
>> callbacks, external timestamps, periodic outputs, cross-timestamping, and
>> TxTime launch descriptors to apply the timecounter phase offset, and
>> disables VF PTP support when timecounter mode is active.
>>
>>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
>>> index 29be4c7c7d930..469b1fa86e119 100644
>>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.c
>>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
>>
>> [ ... ]
>>
>>> @@ -60,8 +72,18 @@ static int ice_adapter_init(void *priv, void *init_param)
>>>   	INIT_LIST_HEAD(&adapter->ports.list);
>>>   	mutex_init(&adapter->ptp_lock);
>>>   
>>> +	adapter->phc.cc.mask = CYCLECOUNTER_MASK(32);
>>> +	adapter->phc.cc.mult = 1;
>>> +	adapter->phc.cc.shift = 0;
>>> +	adapter->phc.cc.read = ice_ptp_read_cycles;
>>> +
>>> +	timecounter_init(&adapter->phc.tc[0], &adapter->phc.cc, 0);
>>> +	timecounter_init(&adapter->phc.tc[1], &adapter->phc.cc, 0);
>>
>> [Severity: High]
>> Can the 32-bit cyclecounter mask permanently corrupt the 64-bit PHC phase
>> when more than 2^32 ns (~4.3 s) passes between timecounter_read() calls?
>>
> 
> This is why we have a periodic task scheduled to prevent this, and the
> reset path uses a separate mechanism to restore correct time after a reset.
> 
>> ice_ptp_read_cycles() returns the full 64-bit MAC counter, which
>> timecounter_read_delta() stores verbatim in tc->cycle_last while masking
>> (cycle_now - tc->cycle_last) with cc.mask before adding to tc->nsec.  If
>> more than 2^32 ns elapses between periodic updates, tc->cycle_last
>> advances by the full 64-bit delta while tc->nsec drops the upper bits,
>> permanently shifting ice_phc_get_phase() (tc.nsec - tc.cycle_last)
>> backwards by multiples of 2^32 ns.
>>
>> This happens deterministically on suspend/resume: ice_resume() schedules
>> ICE_RESET_PFR, and ice_ptp_rebuild() skips ice_ptp_rebuild_owner() for
>> ICE_RESET_PFR, so the first post-resume timecounter_read() spans the
>> entire suspend duration (or sees GLTSYN_TIME reset to 0 after D3).  All
>> subsequent E825 PHC reads, timestamps, and periodic outputs stay offset
>> until a manual settime64 or non-PFR reset.
> 
> Suspend/resume should probably do something here to fix the timer after
> a resume.
> 
>>
>>> diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
>>> index 9bddf30e9430d..fa910c2a4b533 100644
>>> --- a/drivers/net/ethernet/intel/ice/ice_adapter.h
>>> +++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
>>
>> [ ... ]
>>
>>> @@ -59,9 +71,14 @@ struct ice_phc {
>>>   	/* Legacy timestamp extension fields */
>>>   	u64 cached_time[2];
>>>   
>>> +	/* struct timecounter fields */
>>> +	struct timecounter tc[2];
>>> +	struct cyclecounter cc;
>>> +
>>>   	/* General fields */
>>>   	ktime_t update_time[2];
>>>   	seqcount_latch_t seq;
>>> +	bool use_timecounter;
>>>   };
>>
>> [Severity: Low]
>> Does placing tc[2] and cc between cached_time[2] and the general fields
>> split the legacy Rx timestamping hot path across two cachelines?
>>
>> Previously struct ice_phc fit in a single 64-byte cacheline, whereas the
>> 104 bytes of timecounter state now separate cached_time[2] from
>> update_time[2], seq, and use_timecounter, adding a cacheline touch per
>> timestamped Rx packet on non-E825 devices.  In addition,
>> ice_ptp_extend_32b_ts() loads phc->cached_time[idx] unconditionally before
>> checking phc->use_timecounter, pulling that unused cacheline on E825 as
>> well.
>>
>> Moving the general fields next to cached_time (or putting the mutually
>> exclusive fields in a union) and guarding the cached_time load under else
>> would avoid both extra cacheline touches.
>>
> 
> I can check at re-ordering. I'm not sure a union would do what we want
> here since it could still be too far split.
> 
>>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
>>> index db29adc750770..6691f3f92904f 100644
>>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>>
>> [ ... ]
>>
>>> @@ -1980,6 +2153,9 @@ ice_ptp_gettimex64(struct ptp_clock_info *info, struct timespec64 *ts,
>>>   	u64 time_ns;
>>>   
>>>   	time_ns = ice_ptp_read_src_clk_reg(pf, sts);
>>> +	if (pf->adapter->phc.use_timecounter)
>>> +		time_ns += ice_phc_get_phase(&pf->adapter->phc);
>>> +
>>>   	*ts = ns_to_timespec64(time_ns);
>>>   	return 0;
>>>   }
>>
>> [Severity: Medium]
>> Can ice_ptp_gettimex64() (and ice_capture_crosststamp()) race with a
>> device reset or clock step between reading the hardware counter and
>> calling ice_phc_get_phase()?
>>
>> Neither path holds adapter->ptp_lock or retries the hardware read across
>> a sequence counter, unlike ice_ptp_gpio_enable() around
>> ice_ptp_cfg_perout():
>>
>> CPU0                              CPU1
>> ice_ptp_gettimex64()
>>    ice_ptp_read_src_clk_reg()
>>      /* reads pre-reset uptime U */
>>                                    ice_ptp_rebuild_owner()
>>                                      /* GLTSYN_TIME restarts near 0 */
>>                                      ice_phc_init(phc, T + 1s)
>>                                        /* phase becomes ~T + 1s */
>>    ice_phc_get_phase()
>>      /* adds new phase to old U */ <-- returns T + U + 1s
>>
>> A concurrent ice_ptp_settime64_tc() or ice_ptp_adjtime_tc() has the same
>> window, pairing pre-step system timestamps (or ART in
>> ice_capture_crosststamp()) with the post-step phase and disturbing PTP
>> servo synchronization.
>>
> 
> Hm. I'm not sure how to fix this without causing other problems. We have
> some work to try and add proper state locking around timer commands
> which could hold the ptp_lock for this. We could potentially do sequence
> counter retry here.

seqlock_t + read_seqlock + write_seqlock is what is used in other
vendors drivers with no issues so far. I believe it can be used here
as well.

> 
> Though.. I question if this race with clock steps is valid at all
> though. We never directly modify the time value in timecounter mode. So
> whether we read it before or after a phase adjustment is not really
> relevant. Either the gettime call sees the old phase or the new phase,
> and we adjust the measured timestamp accordingly.
> 
> The only potential case is a reset which (in theory) could have us read
> a value and then have the timer reset by hardware and thus have a
> significant jump if the wrong phase offset is used.
> 
>> [ ... ]
>>
>>> @@ -2036,6 +2212,44 @@ ice_ptp_settime64(struct ptp_clock_info *info, const struct timespec64 *ts)
>>>   	return 0;
>>>   }
>>>   
>>> +static int ice_ptp_settime64_tc(struct ptp_clock_info *info,
>>> +				const struct timespec64 *ts)
>>> +{
>>> +	struct ice_pf *pf = ptp_info_to_pf(info);
>>> +	struct ice_phc *phc = &pf->adapter->phc;
>>> +	struct ice_hw *hw = &pf->hw;
>>> +	u64 ns;
>>> +
>>> +	if (pf->ptp.state != ICE_PTP_READY)
>>> +		return -EIO;
>>> +
>>> +	ns = timespec64_to_ns(ts);
>>> +
>>> +	mutex_lock(ice_hw_to_ptp_lock(hw));
>>> +
>>> +	ice_ptp_disable_all_perout(pf);
>>> +
>>> +	ice_phc_init(phc, ns);
>>> +
>>> +	ice_ptp_mark_all_tx_tracker_stale(pf);
>>> +
>>> +	/* Reenable periodic outputs */
>>> +	ice_ptp_enable_all_perout(pf);
>>> +
>>> +	mutex_unlock(ice_hw_to_ptp_lock(hw));
>>> +
>>> +	return 0;
>>> +}
>>
>> [Severity: Medium]
>> Can ice_ptp_settime64_tc() (and ice_ptp_adjtime_tc()) race with a reset or
>> PTP teardown because pf->ptp.state is checked outside adapter->ptp_lock?
>>
>> Neither ice_ptp_prepare_for_reset() nor ice_ptp_release() takes
>> adapter->ptp_lock when updating pf->ptp.state, disabling periodic outputs,
>> or clearing GLTSYN_ENA:
> 
> Hm. At least disabling periodic outputs should have been under lock
> already...
> 
>> CPU0                              CPU1
>> ice_ptp_settime64_tc()
>>    pf->ptp.state == ICE_PTP_READY
>>                                    ice_ptp_prepare_for_reset()
>>                                      ptp->state = ICE_PTP_RESETTING
>>                                      ice_ptp_disable_all_perout(pf)
>>                                      wr32(..., ~GLTSYN_ENA_TSYN_ENA_M)
>>    mutex_lock(ptp_lock)
>>    ice_phc_init(phc, ns)           <-- reads disabled clock, overwrites
>>                                        phc->tc and phc->update_time
>>    ice_ptp_enable_all_perout(pf)   <-- re-enables perout during reset
>>
>> The same race occurs against ice_ptp_release(), which can leave periodic
>> outputs and E825C CGU 1PPS re-enabled after teardown disables them.
>> Checking pf->ptp.state under adapter->ptp_lock and serializing reset and
>> teardown state transitions with the same lock would close the window.
>>
> 
> This is true, but it is a pre-existing issue with a bunch of the PTP
> callbacks. I have work to address this but also do not think it should
> be done in this series.
> 
> Thanks,
> Jake
> 

