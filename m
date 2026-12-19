Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9437606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 14:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5qf00JkC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oW4eenwl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA8F960652;
	Sat, 19 Dec 2026 14:49:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ht2iXIbWZN2e; Sat, 19 Dec 2026 14:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8FE3760661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691750;
	b=p8O5zbqHcCwgN5ZK0D2D26mE6Jb4bVqq1tA45BdGfWum954jzMSbFftP/vLYq2/pNEkn
	 XuHNDTbqsjr+oZ3O1TCey74UhkvU5WV+x42Ikvew53fRofxT+V8oQd8olZa7rPylCIw1z
	 Ct+sH6yOTwmSTsruqdxZI3rcRBRVPOZXs82p3kMEx6pVDWkjGApbTJkngMQ1YF6ROABaw
	 zcLCeAOjKD/5amco8ZQCF7NPkUEichIWpiS3+hP4AI58iVN4O6WTnJ5lCwQMxt10VDAfN
	 /IIZ29wcp0qvmN0AHDLadvZ7Y/XdpOoBHGQwYDdSx3+B6U1aRNTZpl6a3Gk/wpcEPtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=f7p+mKDKTXaFZgCjzdTpDsg9iGXupW5ieS8dU9G1KPw=;
	b=dcJqKapV0VPbgKvs6J679pG0QdkqieAlVdRADCJYlDujyddOk33cno3ov1HUiHsRE6ZH
	 2Yct44+DTGL2LbjlllY3gdTxIGCyK5FaO0or6KpjrDruFQUE4UU3S/fJBAfjAv3BawCNw
	 ZsVBjEBqabsYBrRudo0GBV/T04fQf2sjL+6I0u/MyizGfbYseSWpHpZW3mnDR3zKkMaeE
	 f6EHVWmBgR7WGMrK7mAZrYLp3+lqq3FESyG5hivAzSAN8RkE36oPSrM77wYZ6TJLC6WBV
	 wRBXkhQemr9/yOc028ihqn1wuchdtrS8wBc928Qw2pzZtvpO3aGihsCk3JdKAgPaETg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797691750;
	bh=f7p+mKDKTXaFZgCjzdTpDsg9iGXupW5ieS8dU9G1KPw=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=5qf00JkCPuf1rVWhHyz5xJzCm3OR+XY/t43qFByEak8tVuJiMJ2w17jmp2aLprMGT
	 85ZCGNj/+cuEGg8kyQCq8mJQmsoe33gnRETAgMyOFKGm2v7MPa9Mjh/uZLN07vsARy
	 OME7s9VmZRSdd8ZOFYydJ/wAGWT/5tqgTY0smW+x5uwXMKwx5fkPK1TRYvxHRS8SM/
	 bYGhyF1NTY2vYf/6fc/R/dw4MhDj3so4d9P/y7PGsEk7x9pA49u1XsL+t3o0jYl4y3
	 5fP1K2rn4MxFjS/hxur5zJ1+hV4cJV/K+Ckaq1tG1t0mhE6CY8PF9fKYuSD0KDmjtI
	 lNIx3gCxPMK7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FE3760661;
	Sat, 19 Dec 2026 14:49:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FD5DF3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 14:49:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4E79F8222E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 14:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NDeI0Nw74k39 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 14:49:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2B5798222D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=oW4eenwl
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2B5798222D
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 14:49:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7DB3F6015B;
 Sat, 19 Dec 2026 14:49:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20DC51F000D9;
 Sat, 19 Dec 2026 14:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797691746;
 bh=f7p+mKDKTXaFZgCjzdTpDsg9iGXupW5ieS8dU9G1KPw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oW4eenwl0RGF0LR+yq4qnFMI8qdYN8ouZvnMO/FiIJywLqo/pWLzqWmbrMKASO06E
 X0MXicdqindGqdPg3nyx+/GY//zfthPeToeth5lMBcxC0qY8jHlIOW+bEWHAux1Nif
 7hFasRTPWrXHcI262eGZ5I52REJb61G6PcCOcqnNjKSLsVSv9FS5h1ylTSfZQgsiO9
 Lt4V9O6TxhYJZCtOxNqVwULZ//JdK3++Kg8tpvgnQgq5Ipiw7fDLKpp8i/NVJYkDoz
 cBA41KflmnQZ5xge5CCnNpImVkpPZ39L52MZ4wTKjd8PrTz7Huqwf8hgK9tdvkYfDP
 bVV7tPrQntZhA==
Message-ID: <sashiko-outbox-279542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] ice: make devlink param to configure misc ITR
To: "Vadim Fedorenko" <vadim.fedorenko@linux.dev>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218144846.3040308-1-vadim.fedorenko@linux.dev>
References: <20261218144846.3040308-1-vadim.fedorenko@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 14:49:05 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ice: misc_interrupt_rate not persisted across resets or
  resume
- [Medium] ice: -EPERM in ice_devlink_misc_irq_rate_get() aborts param
  dumps
- [Medium] ice: stale oicr_irq MMIO in misc_interrupt_rate after reinit
  down
- [Medium] ice: unsynchronized misc_interrupt_rate MMIO and reinit state
  gap
- [Low] ice: misaligned RST list-table indentation in ice.rst
- [Low] ice: misc_interrupt_rate assumes 2 us granularity before
  GLINT_CTL init
--

commit 8c9083a7905b2b82525686f9a622e94d07919ec7
Author: Vadim Fedorenko <vadim.fedorenko@linux.dev>

ice: make devlink param to configure misc ITR

This commit adds a runtime devlink parameter, misc_interrupt_rate, to
configure the interrupt moderation interval of the misc IRQ between 24
and 124 us.

> diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/net=
working/devlink/ice.rst
> index 792e9f8c846ab..e2294a6740fe5 100644
> --- a/Documentation/networking/devlink/ice.rst
> +++ b/Documentation/networking/devlink/ice.rst
> @@ -104,6 +104,9 @@ Parameters
>          one port capacity at cost of the another. User needs to disable
>          local forwarding on one of the ports in order have increased cap=
acity
>          on the ``prioritized`` port.
> +   * - ``misc_interrupt_rate``
> +     - runtime
> +     - Set the misc interrupt rate.  The range is from 24 to 124 us

[Severity: Low]
The new list-table row is indented by 3 and 5 spaces, whereas the
enclosing "Driver specific parameters implemented" table uses 4 and 6
spaces (matching local_forwarding above).  This causes an unexpected
unindent warning and a list-table parse error during make htmldocs.

> diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/n=
et/ethernet/intel/ice/devlink/devlink.c
> index 5a69f0f8a7bc4..c556c474fbb14 100644
> --- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
> +++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
> @@ -1639,10 +1639,84 @@ static int ice_devlink_enable_rdma_validate(struc=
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
> +	u32 val;
> +
> +	if (!ice_pf_state_is_nominal(pf)) {
> +		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
> +		return -EPERM;
> +	}

[Severity: Medium]
Should this return -EOPNOTSUPP instead of -EPERM when the PF state is
not nominal?

devlink_nl_param_get_dump_one() only skips parameters that return
-EOPNOTSUPP; any other error breaks out of the dump and propagates to
userspace.  Because ice_devlink_register_params() registers
misc_interrupt_rate even in firmware recovery mode (where ICE_DOWN
stays permanently set), returning -EPERM aborts "devlink dev param
show" for the remaining parameters on this PF and any subsequent
devlink devices.

> +=09
> +	val =3D rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));

[Severity: Medium]
Can this read (and the matching write in ice_devlink_misc_irq_rate_set())
access GLINT_ITR using a freed pf->oicr_irq.index after
ice_devlink_reinit_down()?

ice_devlink_reinit_down() calls ice_free_irq_msix_misc() (which frees
pf->oicr_irq without invalidating pf->oicr_irq.index), issues a PFR
reset, and clears the interrupt scheme, but never sets ICE_DOWN or any
other bit before ICE_STATE_NOMINAL_CHECK_BITS in pf->state.  During a
driver_reinit reload with a netns change, devlink_reload_netns_change()
calls ice_devlink_misc_irq_rate_get() while torn down and reports the
post-reset register value (0), and if ice_devlink_reinit_up() fails,
both get and set keep performing MMIO against the freed vector index.

> +	if (val =3D=3D U32_MAX) {
> +		NL_SET_ERR_MSG_MOD(extack, "The bus is not ready");
> +		return -ENXIO;
> +	}
> +	val <<=3D ICE_ITR_GRAN_S;

[Severity: Low]
Does shifting by ICE_ITR_GRAN_S here (and in
ice_devlink_misc_irq_rate_set()) assume 2 us granularity before
GLINT_CTL has been programmed?

On 25G-class hardware (ICE_MAX_AGG_BW_25G), GLINT_CTL defaults to 4 us
granularity at power-on and after core/global/EMP resets until
ice_cfg_itr_gran() overrides it via ice_vsi_cfg_msix().  If
ice_init_fdir() fails during probe or the device resets while the
netdev is down, set() programs double the requested interval and get()
reports half the actual hardware interval; in safe mode, validate()
blocks set() but get() still misreports the value.

[ ... ]

> +static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
> +					 struct devlink_param_gset_ctx *ctx,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct ice_pf *pf =3D devlink_priv(devlink);
> +	struct ice_hw *hw =3D &pf->hw;
> +
> +	if (!ice_pf_state_is_nominal(pf)) {
> +		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
> +		return -EPERM;
> +	}

[Severity: Medium]
Is ice_pf_state_is_nominal(pf) synchronized against concurrent state
transitions in ice_devlink_misc_irq_rate_get() and
ice_devlink_misc_irq_rate_set()?

Devlink param callbacks hold only devl_lock, while ethtool self-tests
hold rtnl_lock and reset/suspend paths run without devl_lock:

CPU0                                  CPU1
ice_devlink_misc_irq_rate_set()
  devl_lock()
  ice_pf_state_is_nominal(pf) =3D=3D true
                                      ice_self_test()
                                        rtnl_lock()
                                        set_bit(ICE_TESTING, pf->state)
                                        ice_reg_pattern_test()
                                          orig_val =3D rd32(GLINT_ITR)
                                          wr32(GLINT_ITR, pattern)
  wr32(GLINT_ITR, new_val)
                                          rd32(GLINT_ITR) !=3D pattern
                                            <-- test fails, orig_val lost

The same TOCTOU window races with ice_reset_subtask() and ice_suspend(),
allowing BAR0 MMIO during an active reset or D3hot transition and
letting concurrent rebuilds overwrite the new rate or cause spurious
-E2BIG / 0 us reads.

> +
> +	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
> +	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
> +	ice_flush(hw);

[Severity: Medium]
Should the configured misc_interrupt_rate be saved in struct ice_pf so
it survives resets and suspend/resume?

ice_req_irq_msix_misc() unconditionally reprograms
GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index) to ICE_ITR_20K (50 us) during
ice_rebuild() and ice_reinit_interrupt_scheme(), silently discarding
the runtime setting without notifying userspace and reintroducing the
Tx timestamp rate cap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218144846.3040=
308-1-vadim.fedorenko@linux.dev?part=3D1
