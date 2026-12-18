Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84270606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=suVbedNu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MRLiJWJF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E35641026;
	Fri, 18 Dec 2026 14:04:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ff1GwDl7aioi; Fri, 18 Dec 2026 14:03:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 972AE40D5C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602638;
	b=EjTLMkxIZO8bSfCXA1d73fSt0tzW5wcYn86N8FXiqSzAo1eF8689786k1YGqM4tB8z2U
	 s7waU47nK1eenlyT22ox8pA80x8zNg69nDOq/EfI7ti7so5qyy2Z2Eul0cCE1yhm0H4PO
	 3b/Di7FTWYkp2cYsuRGDNWwj3+D0v2wd5SWj/Cwte4XWMxaq4puU6A8jI1uO8PvXut/Jj
	 ilMZqoGgS6F5Q1E976ulIPsb7dz5VSa5JAILwHxCAlRdffpELT5GTkm8uc3bSxXY3MCu1
	 Oi5jQVxN/78HCl1UmEv9AHjiuxLdENX1N0z69f5LWmugAdaaBTBTzc0Pc0MuvE9Ep3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602638;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6fQjcVE424fELwzI9fFuTKmulCNGDiEGZ0JF3KJp6JI=;
	b=XaKLHIRLadBPh8L/jz8kjoKhxgGiu1zRP//yXgOqx6HyTIPjB/TDDtPkXg97HMT+Q4pN
	 RSu93g08MzpPax5fiePBHT23At0YqAQmS/b8b5rxY/qwDYFKyizMQpDwNklCU+56K3xTX
	 PMU+ZyYSyUrEYNo0Rmu3aWnW5gEleEtIqLboATeEaQrgWpp//cZctXuDqpYqPWRv0WCed
	 jwCg7S7/thMSVpmAMIYyzFQ6OVIy0MZduRWbPQMyKc6cSSi5TorHQnUCPEjVCPcz9LPVc
	 UqfbBlAySkdwhaD3UE8kwTuD6NFTTAED53XiQTqju9nRX94409OCRnmhKsfVI1r0Mtw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MRLiJWJF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602638;
	bh=6fQjcVE424fELwzI9fFuTKmulCNGDiEGZ0JF3KJp6JI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=suVbedNu2SGeUwLOjUQtrUL4cqA6OB0AL4YF46Hyp4a6fE5CDHutxiooTHxfCqsUI
	 MkisSX+Yt4RAp0Zi0Vv3frREVp9ZpUG6OktEDl/EJY8RG81CcZc/pZuhv6GWDU2fZ5
	 RrjBALFGWkuWV3prS4zxO2h9l1dlbeSOGFFbi89uO07XBc+Omj786OYjs4diV13K4B
	 vqr7ggsHUxHAHgtQ3KA0fYLf9IqVrTqCCwhxRmcoRm6iTmDxPY4Vvoz1n4o53KhdBh
	 HzFmqvZ/CxluN8iNjI+YLjnb5PrfEpnESTh/Z9D5JF0q0GIAGX+WAb6KYcH/WM5r7k
	 rQNcIU2f4bJfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 972AE40D5C;
	Fri, 18 Dec 2026 14:03:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 065C5475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:03:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E0A5940D5C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01jFtCJeQRBf for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB1C140C48
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::31; helo=mta0.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=MRLiJWJF
Received: from mta0.migadu.com (out-49.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB1C140C48
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:03:53 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=NfpYTITWFGGi6GZ6peOpgzEZiv7WnwUWlFe8rIxweTc=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797602632; v=1; x=1798207432;
 b=MRLiJWJFMIZzvynKFqFDcrDCCc7RyF+LCLAKMPCr6lD8KssfjUEY/3gajgSzK8Y7uZOLOlK4
 RGuKvJPHQmuArk8YRVVxuoekWqooIU8D1Gb7ivZ6hGOFCEqJ4uICp89rJvZKfFNAYU4v7f57RRV
 NIkm3r+0Au1jBBufBMqkAlKw=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id f5f5d3327e165440;
 Fri, 18 Dec 2026 14:03:52 +0000
X-Mizu-Trace-ID: f5f5d3327e165440
X-Migadu-Flow: FLOW_OUT
Message-ID: <49890bc0-4bb4-4635-a119-216dfa9d5414@linux.dev>
Date: Fri, 18 Dec 2026 14:03:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] ice: make devlink param to configure misc ITR
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
 <sashiko-outbox-276423@kernel.org>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <sashiko-outbox-276423@kernel.org>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 23:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 11 potential
> issues to consider:
> - [Medium] ice: leak misc_interrupt_rate param in
>    ice_devlink_unregister_params()
> - [Medium] ice: unconditionally unregister sched params in
>    ice_devlink_register_params()
> - [Medium] ice: misc_interrupt_rate is not persisted across resets or
>    resume
> - [Medium] ice: unguarded GLINT_ITR MMIO in misc_interrupt_rate get/set
>    callbacks
> - [Medium] ice: race between misc_interrupt_rate callbacks and reset/PCI
>    recovery
> - [Low] ice: 32-bit GLINT_ITR read truncated to u8 in
>    ice_devlink_misc_irq_rate_get()
> - [Low] ice: missing ice_flush() after wr32() in
>    ice_devlink_misc_irq_rate_set()
> - [Low] ice: misc_interrupt_rate documented under Generic parameters in
>    ice.rst
> - [Low] ice: commit message states 124 us misc ITR default instead of
>    actual 50 us
> - [Low] ice: shift constant misused as bitmask in
>    ice_devlink_misc_irq_rate_validate()
> - [Low] ice: misc_interrupt_rate assumes 2 us granularity before
>    GLINT_CTL init
> --
> 
> commit b1cc823217b9761294456903480b0179512bdd30
> Author: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> 
> ice: make devlink param to configure misc ITR
> 
> This commit adds a runtime devlink parameter, misc_interrupt_rate, to
> read and configure the OICR miscellaneous interrupt moderation interval
> between 24 and 124 us, along with its documentation and ICE_ITR_40K
> definition.
> 
>> At 124us the hardware holds ready timestamps long enough to cap
>> the Tx timestamp rate on high pps rates. Make the rate configurable
>> through devlink param with the range of 24 to 124 us keeping 124 us
>> as default.
> 
> [Severity: Low]
> Is 124 us still the default misc ITR?  Commit 0b1419908406 ("ice:
> increase OICR interrupt moderation rate to 20K interrupts/sec") already
> changed ice_req_irq_msix_misc() to program ICE_ITR_20K (50 us), and this
> patch leaves that untouched, so the actual default is 50 us.

Agree, old value was used because of testing on 7.3.x builds, will 
update it in v2

> 
>> diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
>> index 792e9f8c846ab..4b1af6647add2 100644
>> --- a/Documentation/networking/devlink/ice.rst
>> +++ b/Documentation/networking/devlink/ice.rst
>> @@ -79,6 +79,9 @@ Parameters
>>        - Set the min MSI-X that will be used by the PF. This value inform how many
>>          MSI-X will be allocated statically. The range is from 2 to value set
>>          in msix_vec_per_pf_max.
>> +   * - ``misc_interrupt_rate``
>> +     - runtime
>> +     - Set the misc interrupt rate.  The range is from 24 to 124 us
>>   
>>   .. list-table:: Driver specific parameters implemented
>>       :widths: 5 5 90
> 
> [Severity: Low]
> Should misc_interrupt_rate be listed under the "Driver specific
> parameters implemented" table below instead of the generic parameters
> table?  It is registered with DEVLINK_PARAM_DRIVER(), not
> DEVLINK_PARAM_GENERIC().

Sure, will in the proper section in v2

> 
>> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> index 5a69f0f8a7bc4..141cb317c15e5 100644
>> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
>> @@ -1639,10 +1639,57 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
>>   	return 0;
>>   }
>>   
>> +static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
>> +					 struct devlink_param_gset_ctx *ctx,
>> +					 struct netlink_ext_ack *extack)
>> +{
>> +	struct ice_pf *pf = devlink_priv(devlink);
>> +	struct ice_hw *hw = &pf->hw;
>> +
>> +	ctx->val.vu8 = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
>> +	ctx->val.vu8 <<= ICE_ITR_GRAN_S;
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can ice_devlink_misc_irq_rate_get() and ice_devlink_misc_irq_rate_set()
> issue BAR0 MMIO reads or writes to GLINT_ITR when pf->oicr_irq is not
> allocated or the device is not operational?
> 
> For instance, ice_probe_recovery_mode() calls ice_init_devlink() without
> allocating MSI-X vectors (leaving pf->oicr_irq.index at 0), and
> ice_suspend() frees oicr_irq and enters PCI D3hot while devlink remains
> registered.  Because DEVLINK_CMD_PARAM_GET is unprivileged, any local
> user can trigger an invalid MMIO read, returning garbage such as 254 us
> or causing PCIe AER errors in D3hot.

Fair. Will add status check in v2.

> 
> [Severity: Low]
> Can assigning rd32() directly to u8 ctx->val.vu8 and shifting left by
> ICE_ITR_GRAN_S silently truncate the 12-bit GLINT_ITR value?  If the
> register holds a value >= 128 or rd32() returns 0xFFFFFFFF on a PCIe
> read error, this wraps and reports a bogus value (254 us for 0xFFFFFFFF)
> with a 0 return instead of an error.

Will correct it in v2

> 
>> +
>> +static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
>> +					 struct devlink_param_gset_ctx *ctx,
>> +					 struct netlink_ext_ack *extack)
>> +{
>> +	struct ice_pf *pf = devlink_priv(devlink);
>> +	struct ice_hw *hw = &pf->hw;
>> +
>> +	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
>> +	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Is the configured misc_interrupt_rate lost across resets, suspend/resume,
> and devlink driver_reinit?  Because ice_devlink_misc_irq_rate_set() only
> writes the volatile GLINT_ITR register without saving the value in struct
> ice_pf, ice_req_irq_msix_misc() unconditionally overwrites GLINT_ITR back
> to ICE_ITR_20K (50 us) during ice_rebuild() and resume.

Not sure we have to keep the value. Reinit has to reset configurations
to defaults.

> 
> [Severity: Medium]
> Can ice_devlink_misc_irq_rate_set() and ice_devlink_misc_irq_rate_get()
> race with asynchronous resets or PCI error recovery?
> 
> Devlink holds only devl_lock around these callbacks, while
> ice_reset_subtask() and PCI error handlers never acquire devl_lock and
> these callbacks do not call ice_wait_for_reset() or check reset state:
> 
> CPU0                              CPU1
> ice_devlink_misc_irq_rate_set()   ice_reset_subtask()
>    wr32(hw, GLINT_ITR(...), val)     ice_rebuild()
>    return 0                            ice_req_irq_msix_misc()
>                                          wr32(hw, GLINT_ITR(...), ...)
>                                            <-- overwrites val with ICE_ITR_20K
> 
> A concurrent get() during reset or PCI channel offline can likewise read
> transient 0 or 0xFFFFFFFF from BAR0.

ice_reset_subtask() doesn't aquire any locks. The simplest way to avoid
biggest issues is to add state check which is already planned for v2.

> 
> [Severity: Low]
> Does ice_devlink_misc_irq_rate_set() need an ice_flush(hw) after wr32()?
> When no netlink listener is subscribed, devlink_param_notify() returns
> without calling the getter, leaving the posted PCIe write to GLINT_ITR
> unflushed until a later MMIO read, unlike ice_set_rc_coalesce() and
> ice_req_irq_msix_misc().

yep, will add ice_flush()

> 
> [Severity: Low]
> Can ice_devlink_misc_irq_rate_set() and ice_devlink_misc_irq_rate_get()
> assume 2 us ITR granularity before GLINT_CTL has been initialized?
> 
> On 25G-class hardware (ICE_MAX_AGG_BW_25G), GLINT_CTL defaults to 4 us
> granularity at power-on/reset until ice_cfg_itr_gran() runs from
> ice_vsi_cfg_msix().  In safe mode or after a non-fatal ice_init_fdir()
> failure, devlink params are exposed before any VSI is opened, so shifting
> by ICE_ITR_GRAN_S programs double the requested interval (48-248 us)
> while get() reports half the actual interval.

Safe mode will block updates to this parameter in v2

> 
>> +
>> +static int
>> +ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
>> +				   union devlink_param_value *val,
>> +				   struct netlink_ext_ack *extack)
>> +{
>> +	if (val->vu8 & ICE_ITR_GRAN_S) {
>> +		NL_SET_ERR_MSG_FMT_MOD(extack,
>> +				       "ITR granularity is always %ld us",
>> +				       ICE_ITR_GRAN_US);
>> +		return -EINVAL;
>> +	}
> 
> [Severity: Low]
> Should this check use !IS_ALIGNED(val->vu8, ICE_ITR_GRAN_US) instead of
> masking with the shift count ICE_ITR_GRAN_S?  Masking with ICE_ITR_GRAN_S
> only works by coincidence while ICE_ITR_GRAN_S is 1 (BIT(1) - 1 == 1).
> Also, ICE_ITR_GRAN_US is unsigned long, so %lu matches its type better
> than %ld.
> 

Will change it in v2

> [ ... ]
> 
>> @@ -1797,6 +1854,11 @@ int ice_devlink_register_params(struct ice_pf *pf)
>>   	if (status)
>>   		goto unregister_msix_params;
>>   
>> +	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
>> +				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
>> +	if (status)
>> +		goto unregister_sched_params;
>> +
> 
> [Severity: Medium]
> Does this leak the devlink_param_item for misc_interrupt_rate on PF
> teardown?  ice_devlink_unregister_params() does not call
> devl_params_unregister() for ice_dvl_misc_irq_rate_params, and
> xa_destroy(&devlink->params) in devlink_free() does not free remaining
> entries, leaking the allocation on every ice_remove() or probe rollback.

Agree, rollback is forgotten, will be in v2

> 
> [ ... ]
> 
>> @@ -1813,6 +1875,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
>>   
>>   	return 0;
>>   
>> +unregister_sched_params:
>> +	devl_params_unregister(devlink, ice_dvl_sched_params,
>> +			       ARRAY_SIZE(ice_dvl_sched_params));
>>   unregister_msix_params:
>>   	devl_params_unregister(devlink, ice_dvl_msix_params,
>>   			       ARRAY_SIZE(ice_dvl_msix_params));
> 
> [Severity: Medium]
> Can this unwind path trigger WARN_ON(!param_item) in
> devlink_param_unregister()?  ice_dvl_sched_params is only registered when
> hw->func_caps.common_cap.tx_sched_topo_comp_mode_en is true, so if
> registering ice_dvl_misc_irq_rate_params fails when that flag is false
> (for example in ice_probe_recovery_mode()), unregister_sched_params
> unregisters parameters that were never registered.
> 

Got it. will re-order registration

