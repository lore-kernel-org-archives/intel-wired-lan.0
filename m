Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DC3606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 00:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=L3I/ge/T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvIphJd8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2514440592;
	Mon, 21 Dec 2026 00:09:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MIH7H950v_QR; Mon, 21 Dec 2026 00:09:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE36E40598
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797811753;
	b=V8dL6kEMkVbnXU3z4PcUDhEQYsS7PpUA0GWsNRMfnKS827FLDuuIk8XOEZzZb4mGcB0Z
	 tZGLwCu0wojlaBx2I5NZGrQsofFxDSArQRug+7RrUOqBR7c059IWOMYRasavhELxH/S++
	 vy1uODHdmH5AMTrXy1WkJrv4qECQhfYKDhB4HtUtIMRN6lOzY7lpRHEsBZ0xXLaQPdZlR
	 hZELPr5o7yxT33RoWs2M0u4DLZIXxH/2K3kt1zJ3Ggc7etPt19SJGQ94sJdiF+m6Bw2NS
	 ZTV8Yr95aHHYVNIfYiA1oEXgwUyilpSSUEUGaA+xXacBe/Ix4yzWbShTZ/qx9XH9Fug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797811753;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ydmeBrU96dm4pDapYi6PuzY7xCFNTX17CZAXk4PxdVE=;
	b=XHL3jMTESdR22Nv6Q6nvDVtuTNDFve7L8ti2cvdMN4yJTCEFc3RXrAvdNOgLl6fhIXyk
	 4chg0MbuIDeLMGwQxnKZCoAjEXRDLY+qQB6eWL3oNlt371mPsd/9wYamhlQv7Qa3F0O33
	 33aTnVCfcxZp/qcWy9FXW+8N3w0tWP+7/RQrH/rFvW68juHyXMqJGPQu/8gM21bSL+kcn
	 RhjiDmNmBpODY1zTe6Pbd12dZVIvgKLQb9f6aJluQmcOsHMgqsD2naH5YZu4c9efGW5SN
	 BHFxPNzqdm0nfwbaxxCw4bn/s2VJm2xC8Qf0TnOQFuaOBpC/VQUCEYQ/Zj20r3VaO3Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797811753;
	bh=ydmeBrU96dm4pDapYi6PuzY7xCFNTX17CZAXk4PxdVE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L3I/ge/TdxMUirKuRt6ocDAyVROl6uGw18wPmhtMXm4GXkGnW13C3REcOHs+w2fdE
	 8EaZ3dHZSZ61xxZbmeFaOvHg9JFXPih7tGTqMjpMTGFwbL722HGWdEHV+q0xL0strA
	 RyYFDnocVYJQrNh0j4uIX1RDV76L+2d/wlMKwQRIcP8f3xhEpIfjABSnFL5719pg19
	 Tur3+YfcpOQjNP0Pu0dSDu2zKlZdPcNib5TR1Fv+/oGema02ThiPWjlYfMqDEExwyU
	 LR3GqXhlQ0qcS9w+12GfIgnrrcFWamUSyaE2vOIj5I5y9+vu8ZmAHFdlUNjEBtjntT
	 ESqT6wWh/TeBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE36E40598;
	Mon, 21 Dec 2026 00:09:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 67F8A2A8
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 00:09:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5960180D18
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 00:09:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DqwQB_aWhRno for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 00:09:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E2AF80D15
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bvIphJd8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E2AF80D15
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 00:09:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E49E660604;
 Mon, 21 Dec 2026 00:09:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031BD1F000D9;
 Mon, 21 Dec 2026 00:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797811748;
 bh=ydmeBrU96dm4pDapYi6PuzY7xCFNTX17CZAXk4PxdVE=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=bvIphJd80R/4THUc486Z5j4HNtyrsXSMh1HCAU5U5H+qOkB4EUxFl6gEV+qyjJBBN
 Eno+DoXiRA0jwsuUk1us66yfx+nwA7WiS8uzF9pID1BNqVsYMs44IjOPsmMvM0dF7K
 xlf/ONVM4Okrd3fONdkIRa8qPq4V/t3CsNURzEzTZXLwWtGCcRzbo0XVmlttxoubjU
 ECfByCSf/ZU7os+Kv76PUfAO4BybG7hYKmmYI9kEpaNn5bXKSFBxYBY9PJmjak2GS4
 GjCvhEkc5abYKV7XgcsUQAkjXMpKbl5j1R+0iO6IuYc1uCZifJe5YtE1UZjF0jmnVw
 4yXXSJHImLoYw==
Subject: Re: [PATCH net-next] ice: make devlink param to configure misc ITR
From: netdev-bot+sashiko@kernel.org
To: vadim.fedorenko@linux.dev
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksandr.loktionov@intel.com, jacob.e.keller@intel.com, kuba@kernel.org,
 jiri@resnulli.us, andrew+netdev@lunn.ch, pabeni@redhat.com,
 willemb@google.com, edumazet@kernel.org, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org
Date: Mon, 21 Dec 2026 00:09:07 +0000
Message-ID: <179781174756.3147.7585673845540272510@kernel.org>
In-Reply-To: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
References: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the misc (OICR) ITR is 124 us today
  and that the patch keeps "124 us as default".
- [Medium] ice_devlink_misc_irq_rate_set() writes the user's value only
  to hardware (GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index)) and keeps no…
- [Medium] The patch registers ice_dvl_misc_irq_rate_params in
  ice_devlink_register_params() but never unregisters it.
- [Medium] The new error label `unregister_sched_params` in
  ice_devlink_register_params() always calls…
- [Low] In ice_devlink_misc_irq_rate_validate(), the granularity check
  `val->vu8 & ICE_ITR_GRAN_S` uses ICE_ITR_GRAN_S, which is a shift…
- [Low] The new driver-specific devlink param is named
  "misc_interrupt_rate" and documented as a 'rate'.
- [Low] misc_interrupt_rate is also registered when the device probes in
  firmware recovery mode.
- [Low] Two paths write the same register with no shared lock.
- [Low] ice_devlink_misc_irq_rate_get() assigns the full 32-bit rd32()
  result to the u8 ctx->val.vu8 without masking the 12-bit interval…

--

ice: make devlink param to configure misc ITR

This adds a runtime, driver-specific devlink parameter named
misc_interrupt_rate. It programs the ITR of the misc (OICR) interrupt
vector, and accepts values from 24 to 124 us in 2 us steps. The devlink
documentation for ice is updated to match.

> At 124us the hardware holds ready timestamps long enough to cap
> the Tx timestamp rate on high pps rates. Make the rate configurable
> through devlink param with the range of 24 to 124 us keeping 124 us
> as default.

[Severity: Medium]
Is the 124 us default still accurate for this tree?
ice_req_irq_msix_misc() already programs the OICR ITR to ICE_ITR_20K,
which is 50 us:

drivers/net/ethernet/intel/ice/ice_main.c:ice_req_irq_msix_misc() {
    ...
	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
	     ITR_REG_ALIGN(ICE_ITR_20K) >> ICE_ITR_GRAN_S);
    ...
}

That came from commit 0b1419908406 ("ice: increase OICR interrupt
moderation rate to 20K interrupts/sec"), which gave the same Tx timestamp
latency as its reason. This patch doesn't change that line, so devlink
reads back 50, not 124, after boot.

Could the commit message describe the current default, and explain how
the 24..124 us range relates to it?

> diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
> index 792e9f8c846ab..4b1af6647add2 100644
> --- a/Documentation/networking/devlink/ice.rst
> +++ b/Documentation/networking/devlink/ice.rst
> @@ -79,6 +79,9 @@ Parameters
>       - Set the min MSI-X that will be used by the PF. This value inform how many
>         MSI-X will be allocated statically. The range is from 2 to value set
>         in msix_vec_per_pf_max.
> +   * - ``misc_interrupt_rate``
> +     - runtime
> +     - Set the misc interrupt rate.  The range is from 24 to 124 us
>  
>  .. list-table:: Driver specific parameters implemented
>      :widths: 5 5 90

[Severity: Low]
This isn't a bug, but I have a few notes on this entry and on the
parameter name.

The row goes into the generic parameters table, but the parameter is
registered with DEVLINK_PARAM_DRIVER. Should it go in the "Driver
specific parameters implemented" table below? tx_scheduling_layers is
already in the wrong table, but that doesn't make this one right.

The register holds an interrupt throttling interval in microseconds, not
a rate. A larger value means fewer interrupts. The name could also be
confused with the separate GLINT_RATE/INTRL rate limiter. Devlink param
names are user visible and hard to change once released. Would an
interval-style name such as misc_itr_usecs be clearer?

The description also doesn't say that odd values are rejected because of
the 2 us granularity check in ice_devlink_misc_irq_rate_validate().

> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> index 5a69f0f8a7bc4..141cb317c15e5 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -1639,10 +1639,57 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
>  	return 0;
>  }
>  
> +static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
> +					 struct devlink_param_gset_ctx *ctx,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct ice_pf *pf = devlink_priv(devlink);
> +	struct ice_hw *hw = &pf->hw;
> +
> +	ctx->val.vu8 = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
> +	ctx->val.vu8 <<= ICE_ITR_GRAN_S;

[Severity: Low]
rd32() returns the full 32-bit register. The code stores it in a u8 and
shifts it inside that u8, without masking the interval field. Would a
register value of 128 units (256 us) or more read back wrapped? For
example, 0x80 would read as 0, and an all-ones read during a PCIe error
or reset would show as 254.

The values this driver writes (12..62 units) fit. Could the interval
field be masked and the shift done in a wider type before the result is
narrowed to u8?

[Severity: Low]
What does pf->oicr_irq.index hold when the device probes in firmware
recovery mode?

ice_probe_recovery_mode() calls ice_init_devlink(), which registers
this param. It never sets up the interrupt scheme or calls
ice_req_irq_msix_misc(), so pf->oicr_irq stays zeroed.

The get and set callbacks would then access GLINT_ITR for vector 0,
which was never set up as the OICR. Should this param be skipped in
recovery mode?

> +
> +	return 0;
> +}
> +
> +static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
> +					 struct devlink_param_gset_ctx *ctx,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct ice_pf *pf = devlink_priv(devlink);
> +	struct ice_hw *hw = &pf->hw;
> +
> +	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
> +	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);

[Severity: Medium]
Does the configured value survive a reset or a resume? It is written
only to hardware and is not saved in struct ice_pf.

ice_req_irq_msix_misc() always writes ICE_ITR_20K to the same register.
It runs from:

ice_rebuild()->ice_req_irq_msix_misc()
ice_reinit_interrupt_scheme()->ice_req_irq_msix_misc()

So a PF reset, CORER, GLOBR, EMPR, Tx timeout recovery or
suspend/resume would set it back to 50 us. The get callback reads the
live register, so devlink shows the reverted value with no warning.

Could the value be kept in struct ice_pf, with ice_req_irq_msix_misc()
programming it instead of the hard-coded ICE_ITR_20K?

[Severity: Low]
Related to this, what orders this write against a reset running at the
same time?

The devlink callbacks run under devl_lock only and don't check
ice_is_reset_in_progress(pf->state). The service task runs
ice_rebuild()->ice_req_irq_msix_misc() without devl_lock.

A set issued between ice_prepare_for_reset() and the end of
ice_rebuild() writes MMIO on a device that is being reset and returns 0.
The value is then overwritten with ICE_ITR_20K. A get during the reset
reports whatever the register reads back.

> +
> +	return 0;
> +}
> +
> +static int
> +ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
> +				   union devlink_param_value *val,
> +				   struct netlink_ext_ack *extack)
> +{
> +	if (val->vu8 & ICE_ITR_GRAN_S) {
> +		NL_SET_ERR_MSG_FMT_MOD(extack,
> +				       "ITR granularity is always %ld us",
> +				       ICE_ITR_GRAN_US);

[Severity: Low]
ICE_ITR_GRAN_S is a shift count, not a mask:

#define ICE_ITR_GRAN_S		1	/* ITR granularity is always 2us */
#define ICE_ITR_GRAN_US		BIT(ICE_ITR_GRAN_S)

The check is only correct because the shift happens to be 1. If the
shift became 2, the "& 2" test would let misaligned values through.
Would !IS_ALIGNED(val->vu8, ICE_ITR_GRAN_US) say what is meant?

ICE_ITR_GRAN_US is an unsigned long from BIT(), so should the format be
%lu rather than %ld?

> +		return -EINVAL;
> +	}

[ ... ]

> @@ -1797,6 +1854,11 @@ int ice_devlink_register_params(struct ice_pf *pf)
>  	if (status)
>  		goto unregister_msix_params;
>  
> +	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
> +				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
> +	if (status)
> +		goto unregister_sched_params;
> +

[Severity: Medium]
Does this leak the devlink_param_item for misc_interrupt_rate?
ice_devlink_unregister_params() was not updated to unregister
ice_dvl_misc_irq_rate_params:

void ice_devlink_unregister_params(struct ice_pf *pf)
{
	...
	devl_params_unregister(devlink, ice_dvl_rdma_params,
			       ARRAY_SIZE(ice_dvl_rdma_params));
	devl_params_unregister(devlink, ice_dvl_msix_params,
			       ARRAY_SIZE(ice_dvl_msix_params));

	if (hw->func_caps.common_cap.tx_sched_topo_comp_mode_en)
		devl_params_unregister(devlink, ice_dvl_sched_params,
				       ARRAY_SIZE(ice_dvl_sched_params));
}

devlink_param_register() allocates the item with kzalloc() and inserts
it into devlink->params. Only devlink_param_unregister() frees it.
devlink_free() only calls xa_destroy(&devlink->params), which doesn't
free the stored items.

The item would leak on every ice_remove(), in both normal and recovery
mode. It would also leak on the ice_init_devlink() error path.

> @@ -1813,6 +1875,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
>  
>  	return 0;
>  
> +unregister_sched_params:
> +	devl_params_unregister(devlink, ice_dvl_sched_params,
> +			       ARRAY_SIZE(ice_dvl_sched_params));

[Severity: Medium]
The sched params are only registered when
hw->func_caps.common_cap.tx_sched_topo_comp_mode_en is set. Suppose that
capability is clear and registering ice_dvl_misc_irq_rate_params fails,
for example with -ENOMEM. Won't this label then unregister two params
that were never registered?

devlink_param_unregister() would hit this once for each of them:

	param_item = devlink_param_find_by_id(&devlink->params, param->id);
	if (WARN_ON(!param_item))
		return;

Should this label use the same capability check as
ice_devlink_unregister_params()?

>  unregister_msix_params:
>  	devl_params_unregister(devlink, ice_dvl_msix_params,
>  			       ARRAY_SIZE(ice_dvl_msix_params));

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216235204.2366330-1-vadim.fedorenko%40linux.dev
