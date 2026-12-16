Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8B8606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 22:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=u0x/L3RZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hV/cUiPN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0EFA81FA2;
	Wed, 16 Dec 2026 22:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fg9SVEJ8D9bh; Wed, 16 Dec 2026 22:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7F5BB81EC0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797461906;
	b=iAgL/iRHHLesiCHkZg9vhgqmw5jn1ERXDzVb9/vJFK98WVDHqixRZAIsY9yX6us1dSUG
	 XzZZ6J5VhnXV4UtTIttTDBw+/Pco716m5wYObK4nsO32K8pKrFTJ6OI6ughDCm8WHjTku
	 0qxX5z6mzvzCoUuXw79tC+MuJxRvt3tg4mU0DpQdBiVOZwRy85GrPK+9lHD5Vvd0LLZtT
	 Pfmp5wlJ6eRYVg2t8hiW2/X8LkNwvojFOv+S/2X4F1VDeOWfQdCRIC0jpS5i7q4zaT/6O
	 nQPH0DhdpSL7eVYy1w8vPU6wXEIERDCL4Xde68r3RByicFURwvyxBQTjQSwvbCM/Rmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797461906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=R3Z9a0rn4grEVNjXKnR6YHNvv/fHhZ5tNvt4dxHifv8=;
	b=QP0hh4HWrOAHwHNdZWrLzjIYG4IkXkWBD/zJGeGZxXiU4w5PHGDqda9DWZcA1+3ueXdY
	 +2e8Hwm5ecWxw1OlWAqVhsB+tPzMhUXxSmT+FvQ2ze02ibys8aYB+P1vIur6zHSttrXD5
	 SgREEgvUAv0ZRM6Gp3Vz06cAfM5hCTMGjODT0KwgRwbQiW+Jc4PvAP9yNWYX9PvUdwNAR
	 yzxGBuQZTZlj0e2wwq7SYmgfy68gC5OAiQgxJRyPzk9yWo58gKKWxuD1kZvHgKiFkYsVE
	 kv0fF9g06WIYB1xCuZ+U1AyiXXJI7gsNymoCgK8AgZ4MX0xG6zsbgzZua+qc1vG2Xpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797461906;
	bh=R3Z9a0rn4grEVNjXKnR6YHNvv/fHhZ5tNvt4dxHifv8=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u0x/L3RZKA13VggIxc4lQlit/UqfXKB6z89WONMp7fgdjbVFUgaPi7tXpIOiLo6ff
	 FSneDlYeEYD7IEBSgRytEZjwa8RhSX62Gk1TRjd/CZuNIHCoEn3z3xAo2tHu9KXudE
	 LsNSA4XnCR04K0DWRxPFDwfywjyv/meb0QjTV1ky0vu7jPTH+9zLs6gnqkvRz0UH5D
	 L6aiJx9m4Wj8giWfmXDkfXDDhstJfwFUm12eVLH/MFLFMWjir9/AKGqD9BxfRT320c
	 cBsOcOi30oRq92u/kSGbwhVrnuM7KzSkfEBVXIo/bSF7FgE/0htCc8och60xB2NxH8
	 klyQJ/41+LTEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F5BB81EC0;
	Wed, 16 Dec 2026 22:58:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 35D53F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 22:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1BB5E40B03
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 22:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2742MlnL0bsw for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 22:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E3B8040AEB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::bf"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::bf; helo=mta1.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=hV/cUiPN
Received: from mta1.migadu.com (out-191.mta1.migadu.com
 [IPv6:2001:41d0:203:375::bf])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E3B8040AEB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 22:58:21 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=takWEbZctp+tuzEDKNIiHtyN3JL12B/OkbC1PIVJbCg=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797461899; v=1; x=1798066699;
 b=hV/cUiPNKeDw63O5rhow83V6n/Vuom06PXzRzdE4jk5izdy6gvYTLda6HGaL8ZA4tykDa2db
 KZDrfO5KCKFGXhoSDU+l/x22JjcmY6PENL7LVoJSRvRmKkQMj9+h05hqx+4xK4f/1jeoIYZgMul
 WnGLHXU6+7+awZY86FjdAK0U=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 8d5339f3471b3e17;
 Wed, 16 Dec 2026 22:58:19 +0000
X-Mizu-Trace-ID: 8d5339f3471b3e17
X-Migadu-Flow: FLOW_OUT
Message-ID: <5f4e899a-f7cf-4a97-94b0-44dbb7762054@linux.dev>
Date: Wed, 16 Dec 2026 22:58:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
To: Jacob Keller <jacob.e.keller@intel.com>,
 Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
 <sashiko-outbox-269716@kernel.org>
 <2f5ef9fd-766c-47a5-a3d8-3004763e9366@intel.com>
 <8e0d7e81-de5d-4239-9e6c-68688ee85522@linux.dev>
 <2158c0c6-5703-4962-961b-7a20f877e575@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <2158c0c6-5703-4962-961b-7a20f877e575@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 21:23, Jacob Keller wrote:
> On 12/16/2026 6:00 AM, Vadim Fedorenko wrote:
>> On 15/12/2026 21:38, Jacob Keller wrote:
>>> On 12/14/2026 4:37 PM, sashiko-bot@kernel.org wrote:
>>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>>> issue to consider:
>>>> - [Medium] ice: ice_ptp_init() frees kworker before
>>>>     ptp_clock_unregister()
>>>> -- 
>>>>
>>>> commit 3165b2f94e31b43920f67f00beff739474edee0b
>>>> Author: Jacob Keller <jacob.e.keller@intel.com>
>>>>
>>>> ice: add PF to PTP port list only after initializing
>>>>
>>>> This commit reorders ice_ptp_init() so that the PTP kworker and port
>>>> timestamp tracker are initialized before ice_ptp_setup_pf() adds the PF
>>>> to the shared PTP port list, and delays queuing the periodic work until
>>>> the state is ICE_PTP_READY.
>>>>
>>>>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/
>>>>> ethernet/intel/ice/ice_ptp.c
>>>>> index 4ac30bb92a075..58872e25c2340 100644
>>>>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>>>>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>>>> [ ... ]
>>>>> @@ -3551,16 +3556,19 @@ void ice_ptp_init(struct ice_pf *pf)
>>>>>          ptp->state = ICE_PTP_READY;
>>>>>    -    err = ice_ptp_init_work(pf, ptp);
>>>>> -    if (err)
>>>>> -        goto err_exit;
>>>>> +    /* Start periodic work now that the state is READY */
>>>>> +    kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
>>>>>          dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
>>>>>        return;
>>>>>    -err_clean_pf:
>>>>> +err_release_tx_tracker:
>>>>> +    ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
>>>>> +err_release_kworker:
>>>>> +    kthread_cancel_delayed_work_sync(&ptp->work);
>>>>> +    kthread_destroy_worker(ptp->kworker);
>>>>> +    ptp->kworker = NULL;
>>>>>        mutex_destroy(&ptp->port.ps_lock);
>>>>> -    ice_ptp_cleanup_pf(pf);
>>>>>    err_exit:
>>>>>        /* If we registered a PTP clock, release it */
>>>>>        if (pf->ptp.clock) {
>>>>
>>>> [Severity: Medium]
>>>> Can err_release_kworker destroy ptp->kworker while a concurrent /dev/
>>>> ptpN
>>>> callback is still using it?
>>>>
>>>> On the clock-owner PF, ice_ptp_init_owner() publishes /dev/ptpN before
>>>> ice_ptp_init_work() and ice_ptp_init_port() run.  If ice_ptp_init_port()
>>>> fails, err_release_kworker cancels ptp->work, destroys ptp->kworker, and
>>>> clears it to NULL before err_exit calls ptp_clock_unregister() to drain
>>>> active callbacks:
>>>>
>>>
>>> We really should delay ptp_clock_register until everything is
>>> initialized. I'll see how hard that is to fixup.
>>
>> Ok, as you are already thinking of how to rewrite this part, could you
>> please move periodic work into ptp_clock_info->do_aux_work. That should
>> simplify worker management and make infrastructure work easier as there
>> will be common name for the ptp worker process
> 
> The reason periodic work today isn't part of PTP is because the work
> task was previously required to execute on each PF, since each PF needed
> a cached copy. After patch 4 of this series, thats no longer true.
> 
> I was hoping to get a chance to send some of this series (well, a
> version of this patch and the semaphore lock change) in this window
> assuming Tony gets some space before things close. At this rate it looks
> like timecounter as a whole must be delayed.
> 
> I can include a change to switch to the auxiliary work thread after the
> timecounter changeover, would that be acceptable?

We are waiting for other patches to get to upstream. And they are
blocked on this change. We can make aux work thread change as a part of
next work.
