Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F14606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=El1sokdE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VVAx7Qm7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 02ABE4055C;
	Mon, 21 Dec 2026 14:21:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fmWC7bqdDSLy; Mon, 21 Dec 2026 14:21:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 138DA40526
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797862873;
	b=sJeUVb6xuM86N6DgHOcNByyX85DQJU87LJcsN7NzxvH+a4NwsOmRAHqHdwBImDjbU7eB
	 IJr5o43r4eJ7xnyIh0R22ylfHhtG28mJHYL+mlHZVU0cwTFf9CTEvlSIE5auPTj6dMi9y
	 a9RmPXs7OksRJvXGTe3cPrIzL0g1CamK2XWjFF42H6aBIBKKFxd2V2aoZLq3ySIcBNTkn
	 dcDT6bSsNrM5kte9ygS5O5YsySHvnA/Pgtum9yhqppXHY2xIAPv3+I/nvkklo2Ta6/422
	 P5i+qEqi9jsrhsQdIhZrBllywjsBTo1UqG9ItIVgI1YTKdUK7JwNCtmK3CDfTfclhzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797862873;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RseiOP2L1SToL9i83oLpyEhtmvxHrrUjsThJoPqfw7I=;
	b=BjvmhMtmCEGMg/+AyHcWXw3zTgDkEl2DVAVvjzu6jgn7QTMEz4nEQLKr6MRplFYb0qXy
	 zlUujdHKK7iSq5Nxfr3vlEf3gMDV9CeVOSU/K+NIxkwF0XX0w7EA94+gekxrHMgzTpe4N
	 AW7dZIwMmA1c6kwxUoOVy9Pv33DPusuw85Ta38aQM/WNWBgfjnWPUbDbb5Tb1x0122+zG
	 fnyLpKsrWB2R8CeHSaII+8hF4S495PoG0ABEmu/uwAAyl1ahNV1XxDlMor/ezJtYFcJkK
	 8YujpY8Q93yLgEbSe5aHxo72aqLH7T17pkWsMjiSOtoK97uhkvuZHF2PPJ6okXhMuKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VVAx7Qm7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797862873;
	bh=RseiOP2L1SToL9i83oLpyEhtmvxHrrUjsThJoPqfw7I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=El1sokdEjG10mFljsQJcrwCYDGeQofsiuf2nTWBEYa2GsEwNAk17RkO09Cx7lhKnQ
	 29gWXh8KbC9WwvU3MHq45+73BaWQS5aAWd1C9HQ8eVw9BlrfM8H19uSniyM6LNIONU
	 6VVWF/6f113woWbfzGPwzxAJFAR/FniNOcc6WRx6Cz52rTTGYh2NL+6CtkeOWCDtJz
	 a0yTBklLXhfSUmpBkZU97B7VZittIsTbp9q3drJK5/zSWAem7wVSQuZMJOjd85gEM6
	 akG2YHLemujBKEPI9GXy9DDAAcKGL6VLEx+WnMmeb0Zh5VnTH50sLNE3ufjpDxFGLm
	 +pqIq9FG1mDUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 138DA40526;
	Mon, 21 Dec 2026 14:21:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C971AF3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:21:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BAA6D40523
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:21:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rnuJvcN6rsue for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 14:21:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1A0F140531
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::49"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::49; helo=mta1.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=VVAx7Qm7
Received: from mta1.migadu.com (out-73.mta1.migadu.com
 [IPv6:2001:41d0:203:375::49])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1A0F140531
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:21:06 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=C3r4J6uofI7U+QK5eO0dSDMx0XPTjcDuDq0JvNLi4Qw=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797862864; v=1; x=1798467664;
 b=VVAx7Qm78FQSyhJAtm4Nu2x4uxdIvUrhb1cy6N5YVytHoBXdSYxg4nCeshslnoq3Hrme02m9
 R+kdVtYkVYwtGa/bVdbA+c/t7L1+1hXs4k3L7XAqJ5VjePW4EOWpUlaaWP97DQBWg3inL6776G7
 NXOeX4dCq+/wxjjOgwvrt0Bw=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 5b30f99ce61237fb;
 Mon, 21 Dec 2026 14:21:03 +0000
X-Mizu-Trace-ID: 5b30f99ce61237fb
X-Migadu-Flow: FLOW_OUT
Message-ID: <44582a1f-2710-4b6b-9bab-b9f19d5b44b8@linux.dev>
Date: Mon, 21 Dec 2026 14:21:03 +0000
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
 <b4eef4e6-b7b3-447c-993c-1dfd6d95cb8a@linux.dev>
 <SA1PR11MB6613A80BF988B7468AA1C8D884592@SA1PR11MB6613.namprd11.prod.outlook.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <SA1PR11MB6613A80BF988B7468AA1C8D884592@SA1PR11MB6613.namprd11.prod.outlook.com>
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

On 21/12/2026 09:37, Ilichev, Konstantin wrote:
> 
>>>>> The PTP auxiliary worker can read the PHC before a settime or
>>>>> adjtime operation and publish that value after the operation has
>>>>> changed the clock and refreshed the cache. The old value is then
>>>>> published in the adapter cache with a recent jiffies value and propagated to
>> Rx queues.
>>>>>
>>>>> Tx and Rx timestamp extension uses the cached PHC time to
>>>>> reconstruct 64-bit timestamps from 32-bit hardware values. If the
>>>>> cached time is more than approximately 2.147 seconds from the
>>>>> captured timestamp, the extension can select the wrong 32-bit wrap.
>>>>> The Tx freshness check can accept the stale value because its jiffies value
>> was just updated.
>>>>>
>>>>> Serialize clock changes and cache updates with a mutex, which can be
>>>>> held across mailbox operations. Hold it across both the PHC read and
>>>>> the cache publication so that an older read cannot overwrite a newer
>>>>> cache update. Use a separate spinlock to publish and read the Tx
>>>>> cached PHC time and jiffies as a consistent pair without waiting for
>>>>> the mailbox under that lock.
>>>>>
>>>>> A slow settime or adjtime mailbox transaction can delay the periodic
>>>>> refresh even when PHC reads use MMIO. The design relies on timely
>>>>> control-plane replies: a prolonged stall can cause Tx timestamps to
>>>>> be discarded and Rx timestamps to be extended from a stale cache.
>>>>>
>>>>> This does not synchronize packet timestamp capture with clock
>>>>> changes or change the handling of slow or failed PHC reads or
>>>>> lockless per-queue Rx cache access.
>>>>>
>>>>> The issue was identified by GitHub Copilot through AI-assisted
>>>>> static code analysis. It has not been observed on hardware, and the
>>>>> fix has not been tested on real hardware.
>>>>>
>>>>> Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
>>>>> Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
>>>>> ---
>>>>>     drivers/net/ethernet/intel/idpf/idpf_ptp.c | 83 ++++++++++++++++++----
>>>>>     drivers/net/ethernet/intel/idpf/idpf_ptp.h |  4 ++
>>>>>     2 files changed, 73 insertions(+), 14 deletions(-)
>>>>
>>>> [...]
>>>>
>>>>> @@ -382,8 +386,10 @@ static int
>>>>> idpf_ptp_update_cached_phctime(struct
>>>> idpf_adapter *adapter)
>>>>>     	 * These values are used to extend Tx timestamp values to 64 bit
>>>>>     	 * expected by the stack.
>>>>>     	 */
>>>>> -	WRITE_ONCE(adapter->ptp->cached_phc_time, systime);
>>>>> -	WRITE_ONCE(adapter->ptp->cached_phc_jiffies, jiffies);
>>>>> +	spin_lock_bh(&adapter->ptp->cached_phc_snapshot_lock);
>>>>> +	adapter->ptp->cached_phc_time = systime;
>>>>> +	adapter->ptp->cached_phc_jiffies = jiffies;
>>>>> +	spin_unlock_bh(&adapter->ptp->cached_phc_snapshot_lock);
>>>>>
>>>>>     	idpf_for_each_vport(adapter, vport) {
>>>>>     		struct idpf_q_vec_rsrc *rsrc;
>>>>
>>>> [...]
>>>>
>>>>> @@ -625,10 +666,16 @@ u64 idpf_ptp_tstamp_extend_32b_to_64b(u64
>>>> cached_phc_time, u32 in_timestamp)
>>>>>      */
>>>>>     u64 idpf_ptp_extend_ts(struct idpf_vport *vport, u64 in_tstamp)
>>>>>     {
>>>>> +	unsigned long cached_phc_jiffies, discard_time;
>>>>>     	struct idpf_ptp *ptp = vport->adapter->ptp;
>>>>> -	unsigned long discard_time;
>>>>> +	u64 cached_phc_time;
>>>>> +
>>>>> +	spin_lock(&ptp->cached_phc_snapshot_lock);
>>>>> +	cached_phc_time = ptp->cached_phc_time;
>>>>> +	cached_phc_jiffies = ptp->cached_phc_jiffies;
>>>>> +	spin_unlock(&ptp->cached_phc_snapshot_lock);
>>>>
>>>> so now every txq worker will fight for a adapter-wide spin lock per
>>>> each TX timestamp? this lock will be contended on any meaningful amount of
>> traffic.
>>>> please, consider using seqlock to not starve readers.
>>>
>>> Thank you for the review! I agree that an adapter-wide lock would be
>>> concerning if the Tx queues took it independently on the completion
>>> path. However, I don't think that is the case for this patch.
>>>
>>> The only reader is idpf_ptp_extend_ts(), which is called when a Tx
>>> timestamp mailbox response is processed. Those responses are handled
>>> by the adapter's mbx_task, rather than by individual Tx queue workers.
>>> Consequently, the Tx queues do not concurrently acquire this lock to
>>> read the snapshot.
>>>
>>> The lock protects only the copy of the cached PHC time and its jiffies.
>>> It is not held across the PHC read or any mailbox operation. It can
>>> still contend with a cache update, but the periodic update runs every
>>> 500 ms, with additional updates on clock changes. The lock is also
>>> taken only when processing a returned hardware Tx timestamp, not for
>>> every transmitted packet.
>>>
>>> A seqlock would also be a valid way to read the pair consistently.
>>> Given the existing serialization of the readers and the short critical
>>> section, though, I'd prefer to keep the spinlock for this fix rather
>>> than introduce a retry loop.
>>>
>>> Would you be OK with keeping it as is? Please let me know if I missed
>>> another path that calls idpf_ptp_extend_ts() concurrently.
>>
>> If I read code properly, idpf_ptp_extend_ts() is called in a callback for message
>> processing, the messages can be sent by multiple vports in parallel, because each
>> vport sets up its own tstamp_task. Do all the responses end up in a single
>> mbx_task then? If yes, what is the performance of this design in terms of Tx
>> timestamps pps? I believe it's quite low with huge variance in latency of
>> delivering timestamps back to socket's queue...
> 
> Yes, that's correct. Each vport has its own tstamp_task and can
> initiate requests independently, but the responses for a given adapter
> are processed by its single mbx_task. The timestamp callback runs
> as part of that mailbox processing, so the vport tasks do not
> concurrently call idpf_ptp_extend_ts().
> 
> The mailbox round trip and serialized response processing can indeed
> limit the Tx timestamp rate and introduce variability in delivery
> latency. The rate and latency depend on factors including control-plane
> response time, batching, workqueue scheduling and the number of
> available timestamp latches.
> 
> This patch does not change the existing mailbox processing. It adds a
> lock only around the copy of the cached PHC time and its jiffies. The
> lock is not held across a mailbox operation. Since the timestamp
> readers are already serialized in the current path, I'd prefer to
> keep the spinlock for this correctness fix.
Ok, basically spinlock covers two u64 writes and reads, but it adds
4-bytes structure on a different cacheline. Let's combine spinlock
and cached values on the same cache line:

struct idpf_ptp {
         struct ptp_clock_info      info;                 /*     0   208 */

         /* XXX last struct has 1 hole */

         /* --- cacheline 3 boundary (192 bytes) was 16 bytes ago --- */
         struct ptp_clock *         clock;                /*   208     8 */
         struct idpf_adapter *      adapter;              /*   216     8 */
         u64                        base_incval;          /*   224     8 */
         u64                        max_adj;              /*   232     8 */
         struct idpf_ptp_cmd        cmd;                  /*   240     8 */
         u64                        cached_phc_time;      /*   248     8 */
         /* --- cacheline 4 boundary (256 bytes) --- */
         long unsigned int          cached_phc_jiffies;   /*   256     8 */
         struct mutex               cached_phc_update_lock 
__attribute__((__aligned__(8))); /*   264    24 */
         spinlock_t                 cached_phc_snapshot_lock 
__attribute__((__aligned__(4))); /*   288     4 */

         /* XXX 4 bytes hole, try to pack */

         struct idpf_ptp_dev_clk_regs dev_clk_regs;       /*   296   136 */
         /* --- cacheline 6 boundary (384 bytes) was 48 bytes ago --- */


