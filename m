Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BE0606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 13:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nC8481/t;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SEgevsAa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA081810AD;
	Sun, 20 Dec 2026 13:53:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fNSeFHDoYOo9; Sun, 20 Dec 2026 13:53:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 41790810AC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797774827;
	b=l24BpKLPFjKaWIjePZw3Gt1HhOJpxar0yUk0wbl6ZLE9x47Cmd7oZJuT92h3bXJx+uM9
	 yk9H4j+Z2+4dTzbHsTQ832oBGXXsmI/XYQdu0NttCTrO7zzguxOCStHrzEPsXuKemoyTG
	 JPlOxnMhR7ULLjJ2uxjpNLaQBk10BwigT2Qsz7WLPGaQpOkVTzmZIFYKJo4H/8JlsdDCQ
	 dkDSuEZsfs3DsS31VPSKLE3PnQvHrJC6C/54RYZ5gjuOuqn1rwSGtVy+TqQziz/73jYP2
	 xSo5XJ+My2Gnfs8mXBn6NBI9akxyAesKeatLo20cCcthO3HLGomf3Cx2CW2nq/owfhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797774827;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+WRCxtU6ulLV8iZ4ALLL5K6XteIh0h6lmRh24Mbo1RU=;
	b=pwebRkS+CmK+G8/bVhrbjfpll302V6XJGB53Y47Vui4IeFpRPNh7VAfkco20To9/KL/n
	 ikOMGhAS12X6fJ3DGNyDbqE9DN+Qb8WqjvMNe8vbVDtoeNPjcYDIKFmF2wTtQM9VeuLZN
	 2yAbnlt/D5d5UDrlR4cCuSuHrt1ChsSp3qcgbfyfmgEvv0Nx990DsxKVEx11PdNsa2aeu
	 igZWPlvkxUDWcD2idkvRL6erqu7uuVwOBUPktDwyu2b27xs44Hhl6igzCElL/HZ2Lf4vo
	 HujOLJFpu01f9hiMdsHi6C5z0xyveY8ZE2cSKau0bah38TTL0YAKQlEr+DN7nTeQIDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SEgevsAa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797774827;
	bh=+WRCxtU6ulLV8iZ4ALLL5K6XteIh0h6lmRh24Mbo1RU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nC8481/twl+i2b8oTHJGUeEqKs7CpXi5j9PATfBkjPxs6baBbraZpbRsnkw/dHvOt
	 cA41ak2nl5ra9uaa4N/mB8P/89x/hV+7havIXzmo5krxdpYO9WNz0/Us1p1wtYMpjR
	 beztd6u1N/qZaZ56Gjg5N7hCDTl47a90emCoE/hmVY5Ob9aGB7S2YT2WgjyAkZV3vu
	 anubWqHt//cX/3gw0W7lTMlmctgqI+piEH3SSZpqufE5fSz4ck8pZPg1P9NqSRxPcE
	 RJguqZil6uqY2U1prZ9sFfvf4BAe0K+0Y6IlYDkltE+WrTmuunIjrHssVBEh0B4sfv
	 /pa1VLPXaedpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41790810AC;
	Sun, 20 Dec 2026 13:53:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CC4525C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 13:53:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0A0A2810AC
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 13:53:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NlM_tra5NQI1 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 13:53:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7210810A5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::9d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::9d; helo=mta0.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=SEgevsAa
Received: from mta0.migadu.com (out-157.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::9d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C7210810A5
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 13:53:41 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=uipFiKd7UwaH6ItGiNJpC3ouX+uqTIpubPETG8o2DhI=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797774819; v=1; x=1798379619;
 b=SEgevsAabgqFHXEZO6WOuvFjBMJPj+o0rFnCGTOzH1yLvv+aJvt32NkuaQGoJYDoiT/dURJO
 M63hdxeHF19jcw8F2IPOs1enGcHc7KyBuwpRlS355ZAxaxDGNaEY0zddcYOwkZNsYSw7vYWRZ8f
 M9wSOR+DdVENA5AseeFkBotY=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 9ce0591e0dda9e22;
 Sun, 20 Dec 2026 13:53:39 +0000
X-Mizu-Trace-ID: 9ce0591e0dda9e22
X-Migadu-Flow: FLOW_OUT
Message-ID: <b4eef4e6-b7b3-447c-993c-1dfd6d95cb8a@linux.dev>
Date: Sun, 20 Dec 2026 13:53:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 3/5] idpf: serialize PHC cache updates with clock
 changes
To: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Cc: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 "Korba, Przemyslaw" <przemyslaw.korba@intel.com>,
 "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
 "Salin, Samuel" <samuel.salin@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-4-konstantin.ilichev@intel.com>
 <e77687bc-f333-4342-b85c-39e63071d8f3@linux.dev>
 <SA1PR11MB661319739B937FA03773A914845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <SA1PR11MB661319739B937FA03773A914845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/12/2026 10:11, Ilichev, Konstantin wrote:
> 
> 
>> -----Original Message-----
>> From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
>> Sent: Saturday, December 19, 2026 12:57 PM
>> To: Ilichev, Konstantin <konstantin.ilichev@intel.com>; intel-wired-
>> lan@lists.osuosl.org
>> Cc: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; Lobakin, Aleksander
>> <aleksander.lobakin@intel.com>; Korba, Przemyslaw
>> <przemyslaw.korba@intel.com>; Loktionov, Aleksandr
>> <aleksandr.loktionov@intel.com>; Salin, Samuel <samuel.salin@intel.com>
>> Subject: Re: [PATCH iwl-net 3/5] idpf: serialize PHC cache updates with clock
>> changes
>>
>> On 19/12/2026 00:23, Konstantin Ilichev wrote:
>>> The PTP auxiliary worker can read the PHC before a settime or adjtime
>>> operation and publish that value after the operation has changed the
>>> clock and refreshed the cache. The old value is then published in the
>>> adapter cache with a recent jiffies value and propagated to Rx queues.
>>>
>>> Tx and Rx timestamp extension uses the cached PHC time to reconstruct
>>> 64-bit timestamps from 32-bit hardware values. If the cached time is
>>> more than approximately 2.147 seconds from the captured timestamp, the
>>> extension can select the wrong 32-bit wrap. The Tx freshness check can
>>> accept the stale value because its jiffies value was just updated.
>>>
>>> Serialize clock changes and cache updates with a mutex, which can be
>>> held across mailbox operations. Hold it across both the PHC read and
>>> the cache publication so that an older read cannot overwrite a newer
>>> cache update. Use a separate spinlock to publish and read the Tx
>>> cached PHC time and jiffies as a consistent pair without waiting for
>>> the mailbox under that lock.
>>>
>>> A slow settime or adjtime mailbox transaction can delay the periodic
>>> refresh even when PHC reads use MMIO. The design relies on timely
>>> control-plane replies: a prolonged stall can cause Tx timestamps to be
>>> discarded and Rx timestamps to be extended from a stale cache.
>>>
>>> This does not synchronize packet timestamp capture with clock changes
>>> or change the handling of slow or failed PHC reads or lockless
>>> per-queue Rx cache access.
>>>
>>> The issue was identified by GitHub Copilot through AI-assisted static
>>> code analysis. It has not been observed on hardware, and the fix has
>>> not been tested on real hardware.
>>>
>>> Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
>>> Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
>>> ---
>>>    drivers/net/ethernet/intel/idpf/idpf_ptp.c | 83 ++++++++++++++++++----
>>>    drivers/net/ethernet/intel/idpf/idpf_ptp.h |  4 ++
>>>    2 files changed, 73 insertions(+), 14 deletions(-)
>>
>> [...]
>>
>>> @@ -382,8 +386,10 @@ static int idpf_ptp_update_cached_phctime(struct
>> idpf_adapter *adapter)
>>>    	 * These values are used to extend Tx timestamp values to 64 bit
>>>    	 * expected by the stack.
>>>    	 */
>>> -	WRITE_ONCE(adapter->ptp->cached_phc_time, systime);
>>> -	WRITE_ONCE(adapter->ptp->cached_phc_jiffies, jiffies);
>>> +	spin_lock_bh(&adapter->ptp->cached_phc_snapshot_lock);
>>> +	adapter->ptp->cached_phc_time = systime;
>>> +	adapter->ptp->cached_phc_jiffies = jiffies;
>>> +	spin_unlock_bh(&adapter->ptp->cached_phc_snapshot_lock);
>>>
>>>    	idpf_for_each_vport(adapter, vport) {
>>>    		struct idpf_q_vec_rsrc *rsrc;
>>
>> [...]
>>
>>> @@ -625,10 +666,16 @@ u64 idpf_ptp_tstamp_extend_32b_to_64b(u64
>> cached_phc_time, u32 in_timestamp)
>>>     */
>>>    u64 idpf_ptp_extend_ts(struct idpf_vport *vport, u64 in_tstamp)
>>>    {
>>> +	unsigned long cached_phc_jiffies, discard_time;
>>>    	struct idpf_ptp *ptp = vport->adapter->ptp;
>>> -	unsigned long discard_time;
>>> +	u64 cached_phc_time;
>>> +
>>> +	spin_lock(&ptp->cached_phc_snapshot_lock);
>>> +	cached_phc_time = ptp->cached_phc_time;
>>> +	cached_phc_jiffies = ptp->cached_phc_jiffies;
>>> +	spin_unlock(&ptp->cached_phc_snapshot_lock);
>>
>> so now every txq worker will fight for a adapter-wide spin lock per each TX
>> timestamp? this lock will be contended on any meaningful amount of traffic.
>> please, consider using seqlock to not starve readers.
> 
> Thank you for the review! I agree that an adapter-wide lock would be
> concerning if the Tx queues took it independently on the completion
> path. However, I don't think that is the case for this patch.
> 
> The only reader is idpf_ptp_extend_ts(), which is called when a Tx
> timestamp mailbox response is processed. Those responses are handled by
> the adapter's mbx_task, rather than by individual Tx queue workers.
> Consequently, the Tx queues do not concurrently acquire this lock to
> read the snapshot.
> 
> The lock protects only the copy of the cached PHC time and its jiffies.
> It is not held across the PHC read or any mailbox operation. It can
> still contend with a cache update, but the periodic update runs every
> 500 ms, with additional updates on clock changes. The lock is also
> taken only when processing a returned hardware Tx timestamp, not for
> every transmitted packet.
> 
> A seqlock would also be a valid way to read the pair consistently.
> Given the existing serialization of the readers and the short critical
> section, though, I'd prefer to keep the spinlock for this fix rather
> than introduce a retry loop.
> 
> Would you be OK with keeping it as is? Please let me know if I missed
> another path that calls idpf_ptp_extend_ts() concurrently.

If I read code properly, idpf_ptp_extend_ts() is called in a callback
for message processing, the messages can be sent by multiple vports
in parallel, because each vport sets up its own tstamp_task. Do all the
responses end up in a single mbx_task then? If yes, what is the
performance of this design in terms of Tx timestamps pps? I believe it's
quite low with huge variance in latency of delivering timestamps back to
socket's queue...

> 
>>
>>>
>>> -	discard_time = ptp->cached_phc_jiffies + 2 * HZ;
>>> +	discard_time = cached_phc_jiffies + 2 * HZ;
>>>
>>>    	if (time_is_before_jiffies(discard_time)) {
>>>    		u64_stats_update_begin(&vport->tstamp_stats.stats_sync);
>>> @@ -638,7 +685,7 @@ u64 idpf_ptp_extend_ts(struct idpf_vport *vport, u64
>> in_tstamp)
>>>    		return 0;
>>>    	}
>>>
>>> -	return idpf_ptp_tstamp_extend_32b_to_64b(ptp->cached_phc_time,
>>> +	return idpf_ptp_tstamp_extend_32b_to_64b(cached_phc_time,
>>>    						 lower_32_bits(in_tstamp));
>>>    }
>>>
>>> @@ -780,7 +827,9 @@ static long idpf_ptp_do_aux_work(struct
>> ptp_clock_info *info)
>>>    {
>>>    	struct idpf_adapter *adapter = idpf_ptp_info_to_adapter(info);
>>>
>>> +	mutex_lock(&adapter->ptp->cached_phc_update_lock);
>>>    	idpf_ptp_update_cached_phctime(adapter);
>>> +	mutex_unlock(&adapter->ptp->cached_phc_update_lock);
>>>
>>>    	return msecs_to_jiffies(500);
>>>    }
>>> @@ -963,10 +1012,12 @@ int idpf_ptp_init(struct idpf_adapter *adapter)
>>>    	}
>>>
>>>    	spin_lock_init(&adapter->ptp->read_dev_clk_lock);
>>> +	spin_lock_init(&adapter->ptp->cached_phc_snapshot_lock);
>>> +	mutex_init(&adapter->ptp->cached_phc_update_lock);
>>>
>>>    	err = idpf_ptp_create_clock(adapter);
>>>    	if (err)
>>> -		goto free_ptp;
>>> +		goto destroy_mutex;
>>>
>>>    	if (adapter->ptp->get_dev_clk_time_access != IDPF_PTP_NONE)
>>>    		ptp_schedule_worker(adapter->ptp->clock, 0); @@ -1000,6
>> +1051,9 @@
>>> int idpf_ptp_init(struct idpf_adapter *adapter)
>>>    	ptp_clock_unregister(adapter->ptp->clock);
>>>    	adapter->ptp->clock = NULL;
>>>
>>> +destroy_mutex:
>>> +	mutex_destroy(&adapter->ptp->cached_phc_update_lock);
>>> +
>>>    free_ptp:
>>>    	kfree(adapter->ptp);
>>>    	adapter->ptp = NULL;
>>> @@ -1029,6 +1083,7 @@ void idpf_ptp_release(struct idpf_adapter *adapter)
>>>    		ptp_clock_unregister(ptp->clock);
>>>    	}
>>>
>>> +	mutex_destroy(&ptp->cached_phc_update_lock);
>>>    	kfree(ptp);
>>>    	adapter->ptp = NULL;
>>>    }
>>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_ptp.h
>>> b/drivers/net/ethernet/intel/idpf/idpf_ptp.h
>>> index 785da03e4cf5..0cf3c50bfec1 100644
>>> --- a/drivers/net/ethernet/intel/idpf/idpf_ptp.h
>>> +++ b/drivers/net/ethernet/intel/idpf/idpf_ptp.h
>>> @@ -165,6 +165,8 @@ struct idpf_ptp_vport_tx_tstamp_caps {
>>>     * @cmd: HW specific command masks
>>>     * @cached_phc_time: a cached copy of the PHC time for timestamp
>> extension
>>>     * @cached_phc_jiffies: jiffies when cached_phc_time was last
>>> updated
>>> + * @cached_phc_update_lock: serializes PHC changes and cached time
>>> + updates
>>> + * @cached_phc_snapshot_lock: protects the cached PHC time and its
>>> + jiffies
>>>     * @dev_clk_regs: the set of registers to access the device clock
>>>     * @caps: PTP capabilities negotiated with the Control Plane
>>>     * @get_dev_clk_time_access: access type for getting the device
>>> clock time @@ -186,6 +188,8 @@ struct idpf_ptp {
>>>    	struct idpf_ptp_cmd cmd;
>>>    	u64 cached_phc_time;
>>>    	unsigned long cached_phc_jiffies;
>>> +	struct mutex cached_phc_update_lock;
>>> +	spinlock_t cached_phc_snapshot_lock;
>>>    	struct idpf_ptp_dev_clk_regs dev_clk_regs;
>>>    	u32 caps;
>>>    	enum idpf_ptp_access get_dev_clk_time_access:2;
> 

