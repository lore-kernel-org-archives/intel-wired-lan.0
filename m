Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D077606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 13:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZPQ4pQav;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kkQw5lWV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 691A88216B;
	Fri, 18 Dec 2026 13:47:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G-8aIcix5pFV; Fri, 18 Dec 2026 13:47:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 042B381F3B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601633;
	b=Eqxf/yvLpMCngmppvb++LZfNNkZl6IDPV5j91UyGnnLhxNqL2Ueod2q35pp1FL0vPyJY
	 bC9dhJkh28YV8hmkUDrJinlOlKUsMGKiXxWdetAmKLutdNuW2Rb58SooINlwKfntLgePN
	 86ldhBAugz9O89SGy52fB/J9qinfTGffjDXrauEfPh1bGlU+VhX1OAIC30nmLUREUlg41
	 iOfqvFS+VzJJ+4pfNRyxfxnstVOpT457ZLS9EIJz54XVNELseI1ANUKo1YbwHhjkpjD6z
	 SDfY4LzZ4fwsNCl6no4d17bcj5iAN0+zH+dNgrLtv2jDVADcUqrQWjq/nMDdkegYQ5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601633;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MJssVPM49xweJ1nag+Wd3IPOG9jrbcvnh0Ujr0Zoaps=;
	b=NXxAqILtWpYL87k7J2OTWBbZgkNDHFdXQZorB8IuDs40oRxfVUKoM2JJKkquzteFS+/7
	 ntMPo6FeSvXR7Sx3cb3JTPfEAPNlZBzHy7lYT1XiG0SSy4dNGIJUsZj11jrCJ9LT3Goa2
	 dfbTkIjgT/qEPaLLpPLgCWVa5RJZ/xYB6M64XY/lSZZPsaB468R2LfhbZPzyllcOjjPGh
	 1qhk7G7OhaEDOg5XC2T6utYT0UQah1YE4T3mDxY39EM4N1BZpNwh92gE2tF3cgIMnV4A5
	 BGxa7MG2jOTykUR81jcSncnS/hR6cBIJamWkPVfLtl9IBsgt8D5N+7OV2auqrHq6G9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797601633;
	bh=MJssVPM49xweJ1nag+Wd3IPOG9jrbcvnh0Ujr0Zoaps=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZPQ4pQavWC8x8/rZgpq6tw5Hyzi/vaHfq6z+fA2ub4O4yGwn3dHvsu5LmVkZyC/Q2
	 fyaepFCKv3XIXAGRH55KdNojilCWmxfPPBtC0Oi6LLhgQTGgb4qW5GNtGpZNRKeZ3f
	 abqF8WCGd5ic0/wbjpW1mUgHF8s4Zn50CBKrgstH5gmHA34g4+85/oCiCvxf+xp+Gr
	 cwpUWRdIDYDoEm4YYV08TEwx9Zx/ffAzm9IAc63KWrYAgBzzP+a4tdSZpt6Jn79LB4
	 GxyipW4Vss3e8HKARymHX7tLCv6vaSVx6McabIeGEFLtpqx3a+qWSpAicTLw20NdvQ
	 ANWxp/kUkalng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 042B381F3B;
	Fri, 18 Dec 2026 13:47:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A7BC6F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:47:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 996E040F83
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:47:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1TpW9MtXAIVF for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 13:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E4EA740F8A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::99"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::99; helo=mta0.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=kkQw5lWV
Received: from mta0.migadu.com (out-153.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::99])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E4EA740F8A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:47:03 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=29f+E5+Ry8mR/GuUT51JbPCv9Ot7X9GHzbcsm/359V8=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797601620; v=1; x=1798206420;
 b=kkQw5lWV0+801EAQ7ajzc2W5QdPI8Z3L1A/ILb9TDEIyxmbzRPcbHtq/42hWPISnKEI1UmxR
 tpohu8qejZnCmXuXDe3PQDZpm1ejYcrzBwiLDyHSi+CmHKUzB9kPMbzHjwANYVdbH7jKJJHfBrV
 Xsr87QcI5yAFCPIdDg5w+1Ro=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 670f95e4978b2e29;
 Fri, 18 Dec 2026 13:47:00 +0000
X-Mizu-Trace-ID: 670f95e4978b2e29
X-Migadu-Flow: FLOW_OUT
Message-ID: <40ed819a-262f-4fa9-8f6e-0ffcc80aea13@linux.dev>
Date: Fri, 18 Dec 2026 13:46:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 8/8] ice: convert ice_ptp_periodic_work to
 .do_aux_work
To: Jacob Keller <jacob.e.keller@intel.com>,
 Intel Wired LAN <intel-wired-lan@lists.osuosl.org>,
 Anthony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Przemyslaw Korba <przemyslaw.korba@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Maciej Machnikowski <maciej.machnikowski@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-8-b2071436060a@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-jk-e825-e830-timecounter-v7-8-b2071436060a@intel.com>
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 21:20, Jacob Keller wrote:
> The ice driver creates a kworker thread for each PF, used to operate the
> periodic work required for updating the cached PHC time, among other tasks.
> The PTP subsystem also creates a kworker thread and manages it as part of
> the PTP clock device.
> 
> Historically, the ice driver created its own thread for two reasons. First,
> it needed to perform tasks on each PF, but the PTP auxiliary thread was
> per-clock and the clock was shared among multiple functions. Second, the
> driver had other tasks besides the periodic work operate out of the thread
> including the E822 offset validation task and the Tx timestamp thread.
> 
> Since then, the ice driver has migrated to using the miscellaneous thread
> function for Tx timestamps, and the periodic work now only performs tasks
> on behalf of the clock owner. The driver now allocates a thread that is
> unused other than to wake a CPU every 500 milliseconds per port.
> 
> Convert the ice_ptp_periodic_work to use the .do_aux_work infrastructure,
> dropping the extra unnecessary thread created per port. This way we do not
> create many useless threads.
> 
> Since the ice_ptp_update_cached_phctime() function no longer accesses the
> VSIs, reschedule the PTP periodic work at the end of ice_ptp_rebuild()
> instead of delaying until VSI reconfiguration. Remove the
> ice_ptp_queue_work() function.
> 
> Suggested-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>

[...]

> +	mutex_lock(ice_hw_to_ptp_lock(hw));
> +	ice_ptp_update_cached_phctime(pf);
> +	mutex_unlock(ice_hw_to_ptp_lock(hw));

Looks like full mutex is still in place. Do you plan to replace it
seqlock later?

>   
>   	ice_ptp_maybe_trigger_tx_interrupt(pf);
>   
>   	/* Run twice a second */
> -	kthread_queue_delayed_work(ptp->kworker, &ptp->work,
> -				   msecs_to_jiffies(500));
> +	return msecs_to_jiffies(500);
>   }

[...]

> +	/* Restart periodic work now that the state is READY */
> +	if (ice_pf_src_tmr_owned(pf))
> +		ptp_schedule_worker(ptp->clock, msecs_to_jiffies(10));
> +

What is the reason to delay first run by 10msec?

>   	dev_info(ice_pf_to_dev(pf), "PTP reset successful\n");
>   	return;
>   

[...]


>   	/* Start periodic work now that the state is READY */
> -	kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
> +	if (ice_pf_src_tmr_owned(pf))
> +		ptp_schedule_worker(ptp->clock, msecs_to_jiffies(10));

The same question here, why do you want it to wait for 10ms?
Original code kicked off thread immediately. Correct me if I'm
wrong (the init logic is quite complicated), but cached_phc_time
may not be initialized, while PTP device is already exposed.
PTP aux work is supposed to init cached values, but it will 10ms
later...


