Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ABD606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 11:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ss0owNBE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=h/PVHdYS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0CB76066A;
	Sat, 19 Dec 2026 11:57:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tnnbXiWj6p6W; Sat, 19 Dec 2026 11:57:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4EC9D60669
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797681424;
	b=ibkl2tY9pvNE7kKYCnyBUpMq3G9RnKSXcvdWjf0yk/b6HObxTOQ/EXfQ8EgI1J9o4NVU
	 bm16+5hofIrolOKs7CoSUpDyzDyNBmvsnA9fzVR7meLTwtTOmKEQl+mxncHqiIDuMfwWn
	 frM1bWGswOzXLDgyIpaFpk+vLls9m8H3kkq+e7MlKG1+GN/NRVMjuZm/m57QRTJH4J348
	 56sRlkLRVt/rfGjNBFQ4H8/xwBPxRZi0Q5KOUtManJZIBWEsLVWAbCnzW2MPbnFGXAGB1
	 FO7OzGqkTeDpNnEftPzAdUdVu/ldfI9BM4E3kAG8kPCv96t/tHc+PWtoMkUQJc+NxGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=O5ib7evngsJEMSPIS0H8pjTCcJcEXso0rQ9Hurpk3Og=;
	b=UFNXggyhagTTXRl9TZTDiF/BkUmYN6v8LTmlL8XQiGPc/oVuVguxtAscU8rJXgGbkXG+
	 o7S+yXRzwUHI4cb7Q5pZIN05f77JjugExeff9MMiesuUzODZTKGKS9Z8beJpw4eiw20Qx
	 aFJWbRNiUdA7us51wDhu/i9Jx8oP01uK4gP7mbfASpEI+xV4sqHoT5wVLoD7ONQ3S5NPq
	 aKRIy3BM2eOlmV5sKQuUxd0GQ2I30AUVgr7sOtUGRoW2264I8zgO8mk5F95J3ptEf6v9r
	 Xvz5C7H1L6Ba7AMonZQXrdyB9i+7/y26i6XxaSarboyNKLRnM7mzD0tE94CUXBiSn7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797681424;
	bh=O5ib7evngsJEMSPIS0H8pjTCcJcEXso0rQ9Hurpk3Og=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ss0owNBErTCyK5PYxEQvq9GaaBrtWE8zLIS7B6rxGHMfbc4MzzmwDnmpjz7ijspzl
	 kneZWZ1pkKFZVjs/bqKvBTnyR4mSRRkqCbhEKccHxjZlBtHgyU5aimjj9X5RuOuim/
	 I5pJUc/fdMaUQCUpooAbRnw83iKeC9YfwWoKX7j/leFungHLtM3BIk448MnsE6fB5M
	 1AYcd7dVElpaEJYdOaH+ri/Fgn2AhSW8G4p/lFUzbhSdhdwoG3oJhvZ4EkbCClbWQW
	 XQ0rlx3sm/x9Xxp9GViepgs0fys9zzWzgUlNCwIDVb4gJJdLrtlHaJmKVu+2GO9gF5
	 57+bR0cGf0sTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EC9D60669;
	Sat, 19 Dec 2026 11:57:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CA0D2A8
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 11:57:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2C78C40D29
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 11:57:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hFF5KoHUnudj for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 11:57:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C61AC40B9F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::2b; helo=mta0.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=h/PVHdYS
Received: from mta0.migadu.com (out-43.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C61AC40B9F
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 11:56:55 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=BF/YIHwN1HE0Ij/P6yiycuYX/R/adgNlM2ZHr0U1DJw=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797681414; v=1; x=1798286214;
 b=h/PVHdYSd2Lm4vq/k5gge1YQXzeWctVK8Nxkt84i45/KcZnvrzkyOtg5H3hwUOy6GBiQqp5B
 NQ5MBQQeaabCicOdUFcE6nD0P/hQ08TZPK3fCJzOGY3ckewhHaTN7GuJmLVNJejqxzzgJD5f/F4
 FV17Aq5y/LgH/Q7au9YKYl8E=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 099a4bec8666ab33;
 Sat, 19 Dec 2026 11:56:53 +0000
X-Mizu-Trace-ID: 099a4bec8666ab33
X-Migadu-Flow: FLOW_OUT
Message-ID: <e77687bc-f333-4342-b85c-39e63071d8f3@linux.dev>
Date: Sat, 19 Dec 2026 11:56:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 3/5] idpf: serialize PHC cache updates with clock
 changes
To: Konstantin Ilichev <konstantin.ilichev@intel.com>,
 intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksander.lobakin@intel.com, przemyslaw.korba@intel.com,
 aleksandr.loktionov@intel.com, samuel.salin@intel.com
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-4-konstantin.ilichev@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261219002359.3255522-4-konstantin.ilichev@intel.com>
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

On 19/12/2026 00:23, Konstantin Ilichev wrote:
> The PTP auxiliary worker can read the PHC before a settime or adjtime
> operation and publish that value after the operation has changed the
> clock and refreshed the cache. The old value is then published in the
> adapter cache with a recent jiffies value and propagated to Rx queues.
> 
> Tx and Rx timestamp extension uses the cached PHC time to reconstruct
> 64-bit timestamps from 32-bit hardware values. If the cached time is
> more than approximately 2.147 seconds from the captured timestamp, the
> extension can select the wrong 32-bit wrap. The Tx freshness check can
> accept the stale value because its jiffies value was just updated.
> 
> Serialize clock changes and cache updates with a mutex, which can be
> held across mailbox operations. Hold it across both the PHC read and the
> cache publication so that an older read cannot overwrite a newer cache
> update. Use a separate spinlock to publish and read the Tx cached PHC
> time and jiffies as a consistent pair without waiting for the mailbox
> under that lock.
> 
> A slow settime or adjtime mailbox transaction can delay the periodic
> refresh even when PHC reads use MMIO. The design relies on timely
> control-plane replies: a prolonged stall can cause Tx timestamps to be
> discarded and Rx timestamps to be extended from a stale cache.
> 
> This does not synchronize packet timestamp capture with clock changes
> or change the handling of slow or failed PHC reads or lockless per-queue
> Rx cache access.
> 
> The issue was identified by GitHub Copilot through AI-assisted static
> code analysis. It has not been observed on hardware, and the fix has not
> been tested on real hardware.
> 
> Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
> Signed-off-by: Konstantin Ilichev <konstantin.ilichev@intel.com>
> ---
>   drivers/net/ethernet/intel/idpf/idpf_ptp.c | 83 ++++++++++++++++++----
>   drivers/net/ethernet/intel/idpf/idpf_ptp.h |  4 ++
>   2 files changed, 73 insertions(+), 14 deletions(-)

[...]

> @@ -382,8 +386,10 @@ static int idpf_ptp_update_cached_phctime(struct idpf_adapter *adapter)
>   	 * These values are used to extend Tx timestamp values to 64 bit
>   	 * expected by the stack.
>   	 */
> -	WRITE_ONCE(adapter->ptp->cached_phc_time, systime);
> -	WRITE_ONCE(adapter->ptp->cached_phc_jiffies, jiffies);
> +	spin_lock_bh(&adapter->ptp->cached_phc_snapshot_lock);
> +	adapter->ptp->cached_phc_time = systime;
> +	adapter->ptp->cached_phc_jiffies = jiffies;
> +	spin_unlock_bh(&adapter->ptp->cached_phc_snapshot_lock);
>   
>   	idpf_for_each_vport(adapter, vport) {
>   		struct idpf_q_vec_rsrc *rsrc;

[...]

> @@ -625,10 +666,16 @@ u64 idpf_ptp_tstamp_extend_32b_to_64b(u64 cached_phc_time, u32 in_timestamp)
>    */
>   u64 idpf_ptp_extend_ts(struct idpf_vport *vport, u64 in_tstamp)
>   {
> +	unsigned long cached_phc_jiffies, discard_time;
>   	struct idpf_ptp *ptp = vport->adapter->ptp;
> -	unsigned long discard_time;
> +	u64 cached_phc_time;
> +
> +	spin_lock(&ptp->cached_phc_snapshot_lock);
> +	cached_phc_time = ptp->cached_phc_time;
> +	cached_phc_jiffies = ptp->cached_phc_jiffies;
> +	spin_unlock(&ptp->cached_phc_snapshot_lock);

so now every txq worker will fight for a adapter-wide spin lock per each
TX timestamp? this lock will be contended on any meaningful amount of
traffic. please, consider using seqlock to not starve readers.

>   
> -	discard_time = ptp->cached_phc_jiffies + 2 * HZ;
> +	discard_time = cached_phc_jiffies + 2 * HZ;
>   
>   	if (time_is_before_jiffies(discard_time)) {
>   		u64_stats_update_begin(&vport->tstamp_stats.stats_sync);
> @@ -638,7 +685,7 @@ u64 idpf_ptp_extend_ts(struct idpf_vport *vport, u64 in_tstamp)
>   		return 0;
>   	}
>   
> -	return idpf_ptp_tstamp_extend_32b_to_64b(ptp->cached_phc_time,
> +	return idpf_ptp_tstamp_extend_32b_to_64b(cached_phc_time,
>   						 lower_32_bits(in_tstamp));
>   }
>   
> @@ -780,7 +827,9 @@ static long idpf_ptp_do_aux_work(struct ptp_clock_info *info)
>   {
>   	struct idpf_adapter *adapter = idpf_ptp_info_to_adapter(info);
>   
> +	mutex_lock(&adapter->ptp->cached_phc_update_lock);
>   	idpf_ptp_update_cached_phctime(adapter);
> +	mutex_unlock(&adapter->ptp->cached_phc_update_lock);
>   
>   	return msecs_to_jiffies(500);
>   }
> @@ -963,10 +1012,12 @@ int idpf_ptp_init(struct idpf_adapter *adapter)
>   	}
>   
>   	spin_lock_init(&adapter->ptp->read_dev_clk_lock);
> +	spin_lock_init(&adapter->ptp->cached_phc_snapshot_lock);
> +	mutex_init(&adapter->ptp->cached_phc_update_lock);
>   
>   	err = idpf_ptp_create_clock(adapter);
>   	if (err)
> -		goto free_ptp;
> +		goto destroy_mutex;
>   
>   	if (adapter->ptp->get_dev_clk_time_access != IDPF_PTP_NONE)
>   		ptp_schedule_worker(adapter->ptp->clock, 0);
> @@ -1000,6 +1051,9 @@ int idpf_ptp_init(struct idpf_adapter *adapter)
>   	ptp_clock_unregister(adapter->ptp->clock);
>   	adapter->ptp->clock = NULL;
>   
> +destroy_mutex:
> +	mutex_destroy(&adapter->ptp->cached_phc_update_lock);
> +
>   free_ptp:
>   	kfree(adapter->ptp);
>   	adapter->ptp = NULL;
> @@ -1029,6 +1083,7 @@ void idpf_ptp_release(struct idpf_adapter *adapter)
>   		ptp_clock_unregister(ptp->clock);
>   	}
>   
> +	mutex_destroy(&ptp->cached_phc_update_lock);
>   	kfree(ptp);
>   	adapter->ptp = NULL;
>   }
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_ptp.h b/drivers/net/ethernet/intel/idpf/idpf_ptp.h
> index 785da03e4cf5..0cf3c50bfec1 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_ptp.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_ptp.h
> @@ -165,6 +165,8 @@ struct idpf_ptp_vport_tx_tstamp_caps {
>    * @cmd: HW specific command masks
>    * @cached_phc_time: a cached copy of the PHC time for timestamp extension
>    * @cached_phc_jiffies: jiffies when cached_phc_time was last updated
> + * @cached_phc_update_lock: serializes PHC changes and cached time updates
> + * @cached_phc_snapshot_lock: protects the cached PHC time and its jiffies
>    * @dev_clk_regs: the set of registers to access the device clock
>    * @caps: PTP capabilities negotiated with the Control Plane
>    * @get_dev_clk_time_access: access type for getting the device clock time
> @@ -186,6 +188,8 @@ struct idpf_ptp {
>   	struct idpf_ptp_cmd cmd;
>   	u64 cached_phc_time;
>   	unsigned long cached_phc_jiffies;
> +	struct mutex cached_phc_update_lock;
> +	spinlock_t cached_phc_snapshot_lock;
>   	struct idpf_ptp_dev_clk_regs dev_clk_regs;
>   	u32 caps;
>   	enum idpf_ptp_access get_dev_clk_time_access:2;

