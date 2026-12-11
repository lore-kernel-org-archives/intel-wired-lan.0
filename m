Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D362D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 11:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6rv4pbVR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltK6OvCv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACF7440781;
	Fri, 11 Dec 2026 11:11:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pAiqlHdq3Nv4; Fri, 11 Dec 2026 11:11:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 896F840872
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796987487;
	b=C7f4gwOjDstxpy4qNZ3V13reFqPYTpF6V9Cx8H0ePJZcnz4YyiAWLohR2486XQvhAYY3
	 TJvKogeEgYXAxUwLooKBAkS966HaK0fy+NnKzLzp5oEjZ54q3oOebwXACrX9gGhYavXxW
	 zezz6uVUZhzWaUdTivNPYdre8qm4itfZtggdQWi7RHIehim0zesqulfw5wqrU/slU8zSP
	 cO1n1joqrEKENJO2FwZWlXDnFx/NoJD8nTljK03NEmnXUzZWXfDRmlgRUS9e2EtoYMaPv
	 nlnuWjSzjgU7yPlrTN6cVzraVq5r0QiBoWVYebehJ12YZNZERrlTxsewMF6Y7a94m3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796987487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XJcFotMNrIM3IrQGgLbeaSbewcf0c8Z3K5R7KuOoXZQ=;
	b=T1XxrGSQNVz2QKWVre3EkNvBmxlT5Msplj095V4tIJoylTBIuJIWsVJit63Z1u25cigB
	 MrsGQSt/uZQb4esAQFB7wZ0z9kdMkmJc6zwI3944jQviOjbIFfYfnN7hWiC0VEoBlmjNr
	 857oHobQfOdlhgQhenvV6JQK7dLRPc95ycYjPsS+j5kTYeAM7ZR98JmzXZEZAWnOvCJZ8
	 Evt6FcswOjsIvpBazoec1ekynw+wuawV9vEGkDZViCMYM6ntavKCZGb+j9UfynMsmmlYX
	 6f8dqYJ8putUCQPOt06I4N5H6wTXroUXbg2dkgR0T6rUMbscnTEARn9kL0AcHW4TIaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltK6OvCv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796987487;
	bh=XJcFotMNrIM3IrQGgLbeaSbewcf0c8Z3K5R7KuOoXZQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6rv4pbVRkRzvSRm5EP2ITZ0aQNeYpvKiEi8qUT/a3s21uzpFmtmbvQfcoufsnbyqg
	 xLN60z6e7R2zdQ2gaspD/7MRcCODbvMgV0YnAz97wN8AkPhhdNub0hKdA5R1hm8QSx
	 hFEbdJ45WNPyoVaVuuMrgz61oQwSo2EuxqMToLMBszIl+7TtYawKuV8RHjyrrtS4tY
	 kpf4aXo3y7LCCa47WrUr1UFG1Yx3OME1lfEvMg6SQ02jZRf3k1JrhxZXbyiNKX10OL
	 iy/kd1buoOQRnD8JSTVajVTB+snwOqrCDp4XDy8ZNIGq+SzaUKsxS65OxdOCZ9guPF
	 OMjw3gnoS20MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 896F840872;
	Fri, 11 Dec 2026 11:11:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D8FE2FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:11:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6336840781
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:11:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jpQxzQKyx9r9 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 11:11:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0225240902
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ltK6OvCv
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0225240902
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:11:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6F0440051;
 Fri, 11 Dec 2026 11:11:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5BAA1F0093B;
 Fri, 11 Dec 2026 11:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796987483;
 bh=XJcFotMNrIM3IrQGgLbeaSbewcf0c8Z3K5R7KuOoXZQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=ltK6OvCvrKvGhfZ4t/LEG4LRxvOGVZP42SDvGDWdRL+qFpHy8axMiEFw4m3v3pIF9
 h9JGrgl8+2t1GFjAsrOwjKkYbLdNiCJDZKf7k6LlTrw0hvBlzeBrUU+O6kEseMHxs3
 VdMZPJJR42s4s7oi1Rdt1Y9M38ZQLlNOiM6fpne/lrL0NiZlPfbS4p7B2Fpf0iC7jH
 vb1YxRrP79io5ZA1bjQoeuaKk+CPwJpHo3z4hBj6SN6FQvjtMxVJAdLI4GOBOyRLkT
 LZpnsS/GEySNwLme2Mqv47esi2OvkK6yPahippk94rikA3MYLg8CBmtoPDuSCHvghC
 ddKp/YjBltMyQ==
Subject: Re: [PATCH net v4 2/2] ice: clear Flow Director entries before reset
 cleanup
From: netdev-bot+sashiko@kernel.org
To: aaron.ma@canonical.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 aleksandr.loktionov@intel.com, henry.w.tieman@intel.com, qi.z.zhang@intel.com, 
 beilei.xing@intel.com, yahui.cao@intel.com, jia.guo@intel.com,
 simei.su@intel.com, intel-wired-lan@lists.osuosl.org
Date: Fri, 11 Dec 2026 11:11:22 +0000
Message-ID: <179698748241.3148.6065835321942723575@kernel.org>
In-Reply-To: <20261208080908.109246-2-aaron.ma@canonical.com>
References: <20261208080908.109246-2-aaron.ma@canonical.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch turns any FDIR profile or entry replay failure into
  a fatal PF rebuild failure.
- [Medium] ice: stale FDIR profiles after ice_init_fdir() error abort
  future resets
- [Low] ice_set_features() now returns the -EBUSY from
  ice_vsi_manage_fdir() after it has already applied the RXHASH…
- [Low] The patch makes ice_vsi_manage_fdir() return int and adds the
  kernel-doc 'Return: 0 on success, -EBUSY if reset is in progress.' The…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it remains in
  the lock scheme the patch builds.
- [High] This problem wasn't introduced by this patch, but the patch's
  serialisation leaves it open.

--

ice: clear Flow Director entries before reset cleanup

This patch addresses use-after-free of freed flow entries during reset.
Before ice_clear_hw_tbls() runs, it invalidates the PF Flow Director entry
handles and profile IDs and frees the VF Flow Director profiles.

It also widens hw->fdir_fltr_lock to cover PF Flow Director updates, reset
cleanup and replay, and moves the lock's init and destroy into
ice_init_dev() and ice_deinit_dev(). PF rebuild now fails when
ice_fdir_replay_flows() fails.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index 8805f0efe9773..a2071b21d0a85 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c

[ ... ]

> @@ -431,16 +455,25 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
>  		for (tun = 0; tun < ICE_FD_HW_SEG_MAX; tun++) {
>  			struct ice_flow_prof *hw_prof;
>  			struct ice_fd_hw_prof *prof;
> -			int j;
> +			int err, j;
>  
>  			prof = hw->fdir_prof[flow];
> -			ice_flow_add_prof(hw, ICE_BLK_FD, ICE_FLOW_RX,
> -					  prof->fdir_seg[tun], TNL_SEG_CNT(tun),
> -					  false, &hw_prof);
> +			if (!prof->fdir_seg[tun])
> +				continue;
> +
> +			err = ice_flow_add_prof(hw, ICE_BLK_FD, ICE_FLOW_RX,
> +						prof->fdir_seg[tun],
> +						TNL_SEG_CNT(tun), false,
> +						&hw_prof);
> +			if (err) {
> +				dev_err(ice_hw_to_dev(hw), "Could not replay Flow Director, flow type %d\n",
> +					flow);
> +				return err;
> +			}

[Severity: Medium]
Combined with the new error return from ice_fdir_replay_flows(), this
error path can leave the device in a state where every later reset
fails.

ice_set_pf_caps() has already set ICE_FLAG_FD_ENA by the time
ice_init_fdir() runs. ice_init_features() treats an ice_init_fdir()
failure as non-fatal and does not clear the flag.

Suppose the IPV4_TCP default rule is created and a later rule then
fails. The IPV4_TCP profile in hw->fdir_prof[] already has fdir_seg[]
allocated, cnt = 2, vsi_h[0] set to the main VSI and vsi_h[1] set to
the control VSI.

ice_fdir_release_flows() only removes the HW profiles and entries and
leaves fdir_seg[], vsi_h[] and cnt in place. The error path then
releases the control VSI and sets pf->ctrl_vsi_idx to ICE_NO_VSI, so
vsi_h[1] now refers to a VSI that no longer exists.

On the next reset or resume, ice_rebuild() still sees ICE_FLAG_FD_ENA,
finds no control VSI to rebuild, and calls ice_fdir_replay_flows(). The
ice_flow_add_entry() call for vsi_h[1] fails ice_is_vsi_valid() and
returns -EINVAL.

Before this patch that failure was logged and skipped. Now it is
returned, and ice_rebuild() jumps to err_vsi_rebuild. The port is then
left with ICE_RESET_FAILED and ICE_NEEDS_RESTART set until the driver
is reloaded.

If the VSI slot has since been reused by a VF or channel VSI, the
replay would instead attach the PF profile to that unrelated VSI.

Since pf->ctrl_vsi_idx is ICE_NO_VSI, ice_deinit_fdir() also returns
early. ice_vsi_manage_fdir(vsi, false) therefore never runs, and the
fdir_seg[] buffers left behind are not freed on ice_unload() or
devlink reload.

Should the ice_init_fdir() error path tear the partial profiles down
the way ice_fdir_rem_flow() does (free fdir_seg[], clear vsi_h[] and
cnt) and also clear ICE_FLAG_FD_ENA, instead of only calling
ice_fdir_release_flows()?

[ ... ]

> @@ -452,13 +485,14 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
>  				if (err) {
>  					dev_err(ice_hw_to_dev(hw), "Could not replay Flow Director, flow type %d\n",
>  						flow);
> -					continue;
> +					return err;
>  				}

[Severity: Medium]
Before this patch, a failed ice_flow_add_entry() was skipped. Now the first
failure of ice_flow_add_prof() or ice_flow_add_entry() returns, and
ice_rebuild() then does:

		if (err)
			goto err_vsi_rebuild;

By then ice_rebuild() has already rebuilt and enabled the PF VSI, any ADQ
channel VSIs and the control VSI. The error path only does:

err_vsi_rebuild:
err_sched_init_port:
	ice_sched_cleanup_all(hw);
err_init_ctrlq:
	ice_shutdown_all_ctrlq(hw, false);
	set_bit(ICE_RESET_FAILED, pf->state);

netif_device_attach() is then skipped, so the netdev detached in
ice_prepare_for_reset() stays detached, and ICE_NEEDS_RESTART is set.

Does one failed FDIR profile or entry replay now take the whole port down
until the driver is reloaded? Examples would be -ENOMEM, a transient AQ
error, or -ENOSPC from ice_flow_add_prof_sync() or ice_flow_assoc_prof().
The queues and IRQs armed by the rebuild would also be left in place with
the AdminQ shut down.

Is this escalation needed for the use-after-free fix? Before
ice_clear_hw_tbls() runs, ice_fdir_clear_flow_handles() already zeroes
prof->entry_h and sets prof->prof_id to all ones. So a partial replay looks
safe at unload: ice_fdir_erase_flow_from_hw() skips zero entry_h, and
ice_flow_rem_prof() with that id fails with -ENOENT.

The commit message says failing the rebuild is intentional, but it doesn't
say why a degraded FDIR state has to be fatal. ice_fdir_replay_fltrs() in
the same block still treats per-filter failures as non-fatal and only calls
dev_dbg(). Would skipping the failed entry, as before, keep the rest of the
device working?

[ ... ]

> @@ -1636,20 +1670,27 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi)
>   * ice_vsi_manage_fdir - turn on/off flow director
>   * @vsi: the VSI being changed
>   * @ena: boolean value indicating if this is an enable or disable request
> + *
> + * Return: 0 on success, -EBUSY if reset is in progress.
>   */
> -void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
> +int ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
>  {
>  	struct ice_pf *pf = vsi->back;
>  	struct ice_hw *hw = &pf->hw;
>  	enum ice_fltr_ptype flow;
> +	int ret = 0;
>  
> +	mutex_lock(&hw->fdir_fltr_lock);
>  	if (ena) {
> +		if (ice_is_reset_in_progress(pf->state)) {
> +			ret = -EBUSY;
> +			goto release_lock;
> +		}
>  		set_bit(ICE_FLAG_FD_ENA, pf->flags);
>  		ice_fdir_create_dflt_rules(pf);
> -		return;
> +		goto release_lock;
>  	}

[Severity: Low]
The new kernel-doc says this returns 0 on success. However, the return
value of ice_fdir_create_dflt_rules() is still discarded, so ret stays 0
when creating the default perfect TCP/UDP rules fails. Ignoring that error
predates this patch, but the new int return implies that errors are
reported.

ice_set_features() now acts on this return value and calls ice_init_arfs()
as if Flow Director were fully enabled. ice_init_fdir() treats the same
helper's failure as fatal.

Should the error from ice_fdir_create_dflt_rules() be returned here?

>  
> -	mutex_lock(&hw->fdir_fltr_lock);
>  	if (!test_and_clear_bit(ICE_FLAG_FD_ENA, pf->flags))
>  		goto release_lock;
>  

[Severity: High]
This is a pre-existing issue, but the serialisation added here still leaves
it open. Unlike the enable branch, the disable branch has no reset check
under fdir_fltr_lock.

ice_set_features() checks ice_is_reset_in_progress() once at the top, with
no lock held. ice_prepare_for_reset() holds fdir_fltr_lock only around
ice_fdir_clear_flow_handles() and ice_clear_hw_tbls(). ice_rebuild() then
rebuilds the control VSI without the lock:

	if (test_bit(ICE_FLAG_FD_ENA, pf->flags)) {
		err = ice_vsi_rebuild_by_type(pf, ICE_VSI_CTRL);

Suppose "ethtool -K <dev> ntuple off" passes the unlocked check just before
a reset starts. It can then take fdir_fltr_lock after
ice_prepare_for_reset() has dropped it, and run:

ice_vsi_manage_fdir(vsi, false)
  ice_fdir_del_all_fltrs()
    ice_fdir_write_all_fltr(pf, f_rule, false)
      ice_fdir_write_fltr()
        ice_prgm_fdir_fltr()
          tx_ring = vsi->tx_rings[0];

This would run at the same time as ice_vsi_rebuild()->ice_vsi_decfg(),
which calls ice_vsi_clear_rings() and ice_vsi_free_arrays() on the control
VSI.

Can this dereference the freed control VSI tx_rings array, or write
descriptors into freed ring memory?

[ ... ]

> @@ -1986,29 +2029,36 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
>  	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
>  		return -EOPNOTSUPP;
>  
> +	mutex_lock(&hw->fdir_fltr_lock);
>  	/* Do not program filters during reset */
>  	if (ice_is_reset_in_progress(pf->state)) {
>  		dev_err(dev, "Device is resetting - adding Flow Director filters not supported during reset\n");
> -		return -EBUSY;
> +		ret = -EBUSY;
> +		goto release_lock;
>  	}

[Severity: High]
This is a pre-existing issue, but the new locking scheme leaves it in
place. Here and in ice_del_ntuple_ethtool(), ICE_FLAG_FD_ENA is tested
before hw->fdir_fltr_lock is taken. Once the lock is held, only the reset
state is checked.

ice_unload() runs under devl_lock without rtnl. It tears down Flow Director
before the netdev is unregistered:

ice_unload()
    ice_deinit_features(pf);
    ice_tc_indir_block_unregister(vsi);
    ice_unregister_netdev(vsi);

ice_deinit_fdir() also drops the lock before it releases the control VSI:

	ice_vsi_manage_fdir(vsi, false);
	ice_vsi_release(vsi);

Take an "ethtool -N" add that has passed the FD_ENA test and is waiting on
fdir_fltr_lock. It can wake up after ice_vsi_manage_fdir() clears FD_ENA,
pass the reset check, and go on to:

ice_cfg_fdir_xtrct_seq()->ice_fdir_set_hw_fltr_rule()  (reads ctrl_vsi->idx)
ice_fdir_write_all_fltr()->ice_fdir_write_fltr()->ice_prgm_fdir_fltr()
    tx_ring = vsi->tx_rings[0];

Meanwhile ice_vsi_release()->ice_vsi_decfg() may be freeing the control
VSI's rings and arrays.

Can this use the freed control VSI rings? Profiles or entries added at this
point would also never be removed.

ice_set_features() with ntuple on looks similar.
ice_vsi_manage_fdir(vsi, true) can set ICE_FLAG_FD_ENA again after
ice_deinit_fdir() has run.

Should ICE_FLAG_FD_ENA be checked again once fdir_fltr_lock is held?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 14934e6a2d8bb..b5c5dc629253c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -6558,7 +6568,9 @@ ice_set_features(struct net_device *netdev, netdev_features_t features)
>  	if (changed & NETIF_F_NTUPLE) {
>  		bool ena = !!(features & NETIF_F_NTUPLE);
>  
> -		ice_vsi_manage_fdir(vsi, ena);
> +		ret = ice_vsi_manage_fdir(vsi, ena);
> +		if (ret)
> +			return ret;

[Severity: Low]
Before this point, ice_set_features() may already have applied changes to
hardware:

  RXHASH via ice_vsi_manage_rss_lut()
  VLAN via ice_set_vlan_features()
  RXFCS via ice_vsi_cfg_crc_strip() and ice_down_up()

The new -EBUSY can only come from the reset check under fdir_fltr_lock in
ice_vsi_manage_fdir(). That means a reset started after the unlocked
ice_is_reset_in_progress() check at the top of ice_set_features().

On a negative return, __netdev_update_features() leaves dev->features
unchanged. Could that leave dev->features out of sync with the RSS, VLAN
and CRC settings already programmed into hardware?

>  		ena ? ice_init_arfs(vsi) : ice_clear_arfs(vsi);
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208080908.109246-1-aaron.ma%40canonical.com
