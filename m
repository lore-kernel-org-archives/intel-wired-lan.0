Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C0F606A684
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 23:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dhxahtrD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFF5fNOX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C02140CF4;
	Thu, 17 Dec 2026 23:52:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Qaoy4E0FGgh; Thu, 17 Dec 2026 23:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 697FA40CF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797551552;
	b=fOY4ehNoGbUSaBcPzgd2UzFBicwyjI7Vrbb/K7cvmxQd/BF3lPU6CPtlCmNNFHjAdFxW
	 Zvlyyz8Qhw16r5qwPn/QbC29LVWyZ34g5Y6V5jAEKvpSivu7efp/nO1y0+ADEr8Hs2TF0
	 fUB4Xi/WuGtoxE1XY1ZoP+jWBYecDI/N7+2ZfagxR+aNOu5DQekaVmTBoq6OLxWAWTatB
	 vOcCdyj87WjYnT6fbDG0q35LnBcBw4aIAM5Tb9DzInNiw5ZBYch+fJTN2fZuH7w+jA8Lr
	 OOV4uSv+7cp5Xp/hbzBSgBnCJtte3zkNWjGkBjWi80rHv/Q/+tqkvB2MXUS5NME9pWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797551552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=HItX4QOh+AUXsDWn6B1C7oSjXM7amcTIwS98DM6/rZ0=;
	b=DEKNHoYnGVpwH4750kK51/lQ7GVlwI0r/cy/7vhVgsdXJHFFaS0dA/+qzy8YI/e2E+MN
	 WVNNp9xVHKYQpFcSm51PEMxWnhs31GJnwaCLNI6MJAuO88dCoVVU33Osj6XYzJlyngBMD
	 Nsd2mgFbPf97TacXY50XMmBNxLH6LHtOFfZ699ETx6xdzd9AqOtUpS6iDk7vKRRIQFutA
	 JyVKj/5/CLMQsVlntKtIY7wvhq6Rrd0XFioFPkjztbHGFoElsOokYKEPM/k8NJw4rkWlw
	 LtoJwBCLvyXHyPx7UmFpEGNSzmrittyIMJZVyY/Q2hczc59m6aElWXO1qg1T/p1JlQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFF5fNOX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797551552;
	bh=HItX4QOh+AUXsDWn6B1C7oSjXM7amcTIwS98DM6/rZ0=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=dhxahtrDElzk49m/ohMHo8yEIbF4Z7Fb3DnMmIzthwHrLBZZCjjLe+RWH3sX2YP1y
	 P3BbGC93OUZfp7k+WW+6LZn/LF2XpwUW2VXhBkDSaWrH6NMsicLRpbK5n3QEU2wm4X
	 xDPZqLJmWRJPo5To2S440r1Qw2KaZifc98J+Dti1HXQyiqpU3GTMKEpjRVaIdfykek
	 jhWFUe1lYRzNDOv1sNvBDqocXqbXKAoeUVLJAvTa9346Nd8drK0bXCPVTWoI9nN1I8
	 96X7dHO2knaE7pPPcIGdqjJTdDQDN+O4jwkFUqNDefM/j4rAG4chLz8gq9IJRub3L8
	 qu3oMrpj40RGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 697FA40CF9;
	Thu, 17 Dec 2026 23:52:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 639B2F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 23:52:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4964A40CF9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 23:52:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kAdPd_4rooOq for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 23:52:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 178DD40CF4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QFF5fNOX
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 178DD40CF4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 23:52:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A835640DE3;
 Thu, 17 Dec 2026 23:52:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795551F008B5;
 Thu, 17 Dec 2026 23:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797551548;
 bh=HItX4QOh+AUXsDWn6B1C7oSjXM7amcTIwS98DM6/rZ0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QFF5fNOXt0vBkud66c59OnmDFJicQt1XvGoQTn02TOvJ+GKFx8VtSPZKd89rCexBB
 smSTz6uDCTh1dtK0Rt6QwrzF04l/aitNydyKZVTLqeVVXs+FOqvRFrFXbz5FdXHCcN
 7+jROLXhODZXgVNa4X7IC4yutq2ZHNnyye58w7PsJ3JDH5EB8OhD5OrpG6IDF3Q09L
 p9nstisPnhkfgaUx+MVuaSOYDdPXk8imIW629zkGYmV1P6/Tm5fvFf3meKs6fhr6CL
 8rj094rCZyLAfRXm+3j0YYKiJC0KqgTMbdzfMHq2V+XJ3z5R0IOIrIfwvKFaXNV6gQ
 ICwZXN2Jc/HLw==
Message-ID: <sashiko-outbox-276423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] ice: make devlink param to configure misc ITR
To: "Vadim Fedorenko" <vadim.fedorenko@linux.dev>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
References: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:52:28 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] ice: leak misc_interrupt_rate param in
  ice_devlink_unregister_params()
- [Medium] ice: unconditionally unregister sched params in
  ice_devlink_register_params()
- [Medium] ice: misc_interrupt_rate is not persisted across resets or
  resume
- [Medium] ice: unguarded GLINT_ITR MMIO in misc_interrupt_rate get/set
  callbacks
- [Medium] ice: race between misc_interrupt_rate callbacks and reset/PCI
  recovery
- [Low] ice: 32-bit GLINT_ITR read truncated to u8 in
  ice_devlink_misc_irq_rate_get()
- [Low] ice: missing ice_flush() after wr32() in
  ice_devlink_misc_irq_rate_set()
- [Low] ice: misc_interrupt_rate documented under Generic parameters in
  ice.rst
- [Low] ice: commit message states 124 us misc ITR default instead of
  actual 50 us
- [Low] ice: shift constant misused as bitmask in
  ice_devlink_misc_irq_rate_validate()
- [Low] ice: misc_interrupt_rate assumes 2 us granularity before
  GLINT_CTL init
--

commit b1cc823217b9761294456903480b0179512bdd30
Author: Vadim Fedorenko <vadim.fedorenko@linux.dev>

ice: make devlink param to configure misc ITR

This commit adds a runtime devlink parameter, misc_interrupt_rate, to
read and configure the OICR miscellaneous interrupt moderation interval
between 24 and 124 us, along with its documentation and ICE_ITR_40K
definition.

> At 124us the hardware holds ready timestamps long enough to cap
> the Tx timestamp rate on high pps rates. Make the rate configurable
> through devlink param with the range of 24 to 124 us keeping 124 us
> as default.

[Severity: Low]
Is 124 us still the default misc ITR?  Commit 0b1419908406 ("ice:
increase OICR interrupt moderation rate to 20K interrupts/sec") already
changed ice_req_irq_msix_misc() to program ICE_ITR_20K (50 us), and this
patch leaves that untouched, so the actual default is 50 us.

> diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/net=
working/devlink/ice.rst
> index 792e9f8c846ab..4b1af6647add2 100644
> --- a/Documentation/networking/devlink/ice.rst
> +++ b/Documentation/networking/devlink/ice.rst
> @@ -79,6 +79,9 @@ Parameters
>       - Set the min MSI-X that will be used by the PF. This value inform =
how many
>         MSI-X will be allocated statically. The range is from 2 to value =
set
>         in msix_vec_per_pf_max.
> +   * - ``misc_interrupt_rate``
> +     - runtime
> +     - Set the misc interrupt rate.  The range is from 24 to 124 us
> =20
>  .. list-table:: Driver specific parameters implemented
>      :widths: 5 5 90

[Severity: Low]
Should misc_interrupt_rate be listed under the "Driver specific
parameters implemented" table below instead of the generic parameters
table?  It is registered with DEVLINK_PARAM_DRIVER(), not
DEVLINK_PARAM_GENERIC().

> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/n=
et/ethernet/intel/ice/devlink/devlink.c
> index 5a69f0f8a7bc4..141cb317c15e5 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -1639,10 +1639,57 @@ static int ice_devlink_enable_rdma_validate(struc=
t devlink *devlink, u32 id,
>  	return 0;
>  }
> =20
> +static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
> +					 struct devlink_param_gset_ctx *ctx,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct ice_pf *pf =3D devlink_priv(devlink);
> +	struct ice_hw *hw =3D &pf->hw;
> +
> +	ctx->val.vu8 =3D rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
> +	ctx->val.vu8 <<=3D ICE_ITR_GRAN_S;
> +
> +	return 0;
> +}

[Severity: Medium]
Can ice_devlink_misc_irq_rate_get() and ice_devlink_misc_irq_rate_set()
issue BAR0 MMIO reads or writes to GLINT_ITR when pf->oicr_irq is not
allocated or the device is not operational?

For instance, ice_probe_recovery_mode() calls ice_init_devlink() without
allocating MSI-X vectors (leaving pf->oicr_irq.index at 0), and
ice_suspend() frees oicr_irq and enters PCI D3hot while devlink remains
registered.  Because DEVLINK_CMD_PARAM_GET is unprivileged, any local
user can trigger an invalid MMIO read, returning garbage such as 254 us
or causing PCIe AER errors in D3hot.

[Severity: Low]
Can assigning rd32() directly to u8 ctx->val.vu8 and shifting left by
ICE_ITR_GRAN_S silently truncate the 12-bit GLINT_ITR value?  If the
register holds a value >=3D 128 or rd32() returns 0xFFFFFFFF on a PCIe
read error, this wraps and reports a bogus value (254 us for 0xFFFFFFFF)
with a 0 return instead of an error.

> +
> +static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
> +					 struct devlink_param_gset_ctx *ctx,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct ice_pf *pf =3D devlink_priv(devlink);
> +	struct ice_hw *hw =3D &pf->hw;
> +
> +	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
> +	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
> +
> +	return 0;
> +}

[Severity: Medium]
Is the configured misc_interrupt_rate lost across resets, suspend/resume,
and devlink driver_reinit?  Because ice_devlink_misc_irq_rate_set() only
writes the volatile GLINT_ITR register without saving the value in struct
ice_pf, ice_req_irq_msix_misc() unconditionally overwrites GLINT_ITR back
to ICE_ITR_20K (50 us) during ice_rebuild() and resume.

[Severity: Medium]
Can ice_devlink_misc_irq_rate_set() and ice_devlink_misc_irq_rate_get()
race with asynchronous resets or PCI error recovery?

Devlink holds only devl_lock around these callbacks, while
ice_reset_subtask() and PCI error handlers never acquire devl_lock and
these callbacks do not call ice_wait_for_reset() or check reset state:

CPU0                              CPU1
ice_devlink_misc_irq_rate_set()   ice_reset_subtask()
  wr32(hw, GLINT_ITR(...), val)     ice_rebuild()
  return 0                            ice_req_irq_msix_misc()
                                        wr32(hw, GLINT_ITR(...), ...)
                                          <-- overwrites val with ICE_ITR_2=
0K

A concurrent get() during reset or PCI channel offline can likewise read
transient 0 or 0xFFFFFFFF from BAR0.

[Severity: Low]
Does ice_devlink_misc_irq_rate_set() need an ice_flush(hw) after wr32()?
When no netlink listener is subscribed, devlink_param_notify() returns
without calling the getter, leaving the posted PCIe write to GLINT_ITR
unflushed until a later MMIO read, unlike ice_set_rc_coalesce() and
ice_req_irq_msix_misc().

[Severity: Low]
Can ice_devlink_misc_irq_rate_set() and ice_devlink_misc_irq_rate_get()
assume 2 us ITR granularity before GLINT_CTL has been initialized?

On 25G-class hardware (ICE_MAX_AGG_BW_25G), GLINT_CTL defaults to 4 us
granularity at power-on/reset until ice_cfg_itr_gran() runs from
ice_vsi_cfg_msix().  In safe mode or after a non-fatal ice_init_fdir()
failure, devlink params are exposed before any VSI is opened, so shifting
by ICE_ITR_GRAN_S programs double the requested interval (48-248 us)
while get() reports half the actual interval.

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
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this check use !IS_ALIGNED(val->vu8, ICE_ITR_GRAN_US) instead of
masking with the shift count ICE_ITR_GRAN_S?  Masking with ICE_ITR_GRAN_S
only works by coincidence while ICE_ITR_GRAN_S is 1 (BIT(1) - 1 =3D=3D 1).
Also, ICE_ITR_GRAN_US is unsigned long, so %lu matches its type better
than %ld.

[ ... ]

> @@ -1797,6 +1854,11 @@ int ice_devlink_register_params(struct ice_pf *pf)
>  	if (status)
>  		goto unregister_msix_params;
> =20
> +	status =3D devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
> +				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
> +	if (status)
> +		goto unregister_sched_params;
> +

[Severity: Medium]
Does this leak the devlink_param_item for misc_interrupt_rate on PF
teardown?  ice_devlink_unregister_params() does not call
devl_params_unregister() for ice_dvl_misc_irq_rate_params, and
xa_destroy(&devlink->params) in devlink_free() does not free remaining
entries, leaking the allocation on every ice_remove() or probe rollback.

[ ... ]

> @@ -1813,6 +1875,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
> =20
>  	return 0;
> =20
> +unregister_sched_params:
> +	devl_params_unregister(devlink, ice_dvl_sched_params,
> +			       ARRAY_SIZE(ice_dvl_sched_params));
>  unregister_msix_params:
>  	devl_params_unregister(devlink, ice_dvl_msix_params,
>  			       ARRAY_SIZE(ice_dvl_msix_params));

[Severity: Medium]
Can this unwind path trigger WARN_ON(!param_item) in
devlink_param_unregister()?  ice_dvl_sched_params is only registered when
hw->func_caps.common_cap.tx_sched_topo_comp_mode_en is true, so if
registering ice_dvl_misc_irq_rate_params fails when that flag is false
(for example in ice_probe_recovery_mode()), unregister_sched_params
unregisters parameters that were never registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216235204.2366=
330-1-vadim.fedorenko@linux.dev?part=3D1
