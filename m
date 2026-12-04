Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200EA606A68C
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 04:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GNluiTo5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVu10RPq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1A3760ED4;
	Fri,  4 Dec 2026 04:27:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5IINhIBu3YL5; Fri,  4 Dec 2026 04:27:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD35460E00
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796358443;
	b=g1I9zSZDXf+zOiMgdX1lEAn6AE6q1SNTdx5EVMRGiZjpJWISa0nRo1A5dW4GhbQhmR/d
	 hdlBpsyj4jCQ0xdpjFSDzUrWAxnCl1VUcmUFGaEiJvypL/uikGw9efOfV7yRqmlp13IfR
	 B+wrUNB/hiJNHpr5xga4jdEnBp+RxnYq48rMgqOpmXQ2NfxeiJrDgdtyou4yt3BOzPykW
	 VAnR/CkO14maxPLGas9aSEqARpEsqSHj4xRzM+gaDxJewTaVvm4VpA5DPxpibRSGivYPo
	 apTIIfoKuOsTdZHuv3eFefzKp3Q4LCx/PulRt2MZ79Ef0dhmP8QobtGvX08HdPQRIdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796358443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DQGCnZtdX/N9ie2JgKvLr6jcgQeezwpBp88i6vQZMKw=;
	b=Lg4mTDExqKC6daT2Nf/TAZ8IGY5q77OeeTkK1OmtgLfAPTnHYUbOWdBrbVuQDnX7KNft
	 bulvdWqJmcwjhcQY8svr/YwG1VA9jUGF4t6oEn9Coh01v9Vtb2SqajG27+8VzLpbNKCZK
	 mO4QYmakgKBo4NC5HqJWOB6bLCcMu7M0gIxTMmUtpsqTKXy7HQbud/YQ9rYAtr5dgur8G
	 Rrgb5+UCJMgcUlBkom7XAq+izVjNMWPnRWscMvEnj3ByhLyJL5W+sTXQOLpPURlwDB9Cw
	 +ItYdJ31MR/8vYGPTK6G/VHC7PlMXNecs3Wdceq2NIkZO4Qh6tmJSNYU1HSKes+y/Fw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796358442;
	bh=DQGCnZtdX/N9ie2JgKvLr6jcgQeezwpBp88i6vQZMKw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GNluiTo5QfZ0HDGSH5DiZGolv5lQjE2pA4CAmCEn8WqhVuW/HIFkXxpEoERHQtEa5
	 cM31XVAKCtFH2EE6eTEQtl2YSCvgXiK5ITnwY/e55qh7/YGpj8e7/y2XRnLBLhuNEO
	 BnGwa8kKjljS1utyVLCRKEzsq+B7S/pG7KEWjKpn9YQOAcZv/Oczc3qmiefR4RkYzm
	 lSK9TOPreUGsTE8gWEO9Yr+BxGmhIj1JMT90g1mRtGRCxTd65WO95mR2+ttJEt+Xh2
	 IfEq1zCSI6laElYttG9flVncm7T0mMaI8W39eAYjsE/iNaXW5sR/GwMb3+ybGXKMkQ
	 vH5pteNnHvLcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD35460E00;
	Fri,  4 Dec 2026 04:27:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F317476B
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 04:27:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D9D2240D40
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 04:27:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6dCcdj89BssV for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 04:27:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B64E240C93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=jVu10RPq
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B64E240C93
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 04:27:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1146A60E2B;
 Fri,  4 Dec 2026 04:27:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BB21F00933;
 Fri,  4 Dec 2026 04:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796358436;
 bh=DQGCnZtdX/N9ie2JgKvLr6jcgQeezwpBp88i6vQZMKw=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=jVu10RPqP8gBPBxPhjHeJQmCBnxzY3P5OKqYb/pvfCU2jv6B+W1/19aqJwMBBPRjY
 bwWERpb+BZQG2bqy63ugauu6M3FcrlrPQAilOR1iQBzGZYHkn9IgG+df1h2dl6VQ3T
 oQpOdgIDCIfduFaaPKIwA8hZKYs3VO5FknmemHRlEk8IkZ1PzkNPGtgZv7hkMhbwmR
 mV1Po+7HjMgDC9Hi1EjZ0ize/FiV9xzhn4pJwBIhoDYZ0vdFrJVGXV6yHYMLYO/wO6
 /2su+OqKDADvCXZ+OG9D3NloFZPJWJaWimI/tXpH98m/6mFP2Jqz1BZeKRo1rCKdRA
 2N/tKnMF9fQ1Q==
Subject: Re: [PATCH net v3 2/2] ice: clear Flow Director entries before reset
 cleanup
From: netdev-bot+sashiko@kernel.org
To: aaron.ma@canonical.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 henry.w.tieman@intel.com, intel-wired-lan@lists.osuosl.org
Date: Fri, 04 Dec 2026 04:27:15 +0000
Message-ID: <179635843579.3146.11258874149190474073@kernel.org>
In-Reply-To: <20261203035320.187412-2-aaron.ma@canonical.com>
References: <20261203035320.187412-2-aaron.ma@canonical.com>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If ice_flow_add_prof() fails in ice_fdir_replay_flows(), the
  new error path only logs and continues.
- [Low] The commit message understates the VF half of the use-after-free.
- [Low] The patch makes ice_vsi_manage_fdir() return int and adds kernel-
  doc saying 'Return: 0 on success, negative errno on failure.' The…

--

ice: clear Flow Director entries before reset cleanup

Before ice_clear_hw_tbls() runs during reset, this patch frees the VF
Flow Director profiles and invalidates the PF Flow Director entry handles
and profile IDs. It also serializes PF Flow Director updates, reset
cleanup and replay with hw->fdir_fltr_lock, and checks the return value
of ice_flow_add_prof() during replay.

> PF and VF Flow Director profiles keep handles to flow entries freed by
> ice_clear_hw_tbls() during reset. If PF rebuild fails during system
> resume before replay replaces them, driver unload dereferences a freed
> entry:

[ ... ]

> By code inspection, VF Flow Director profiles are not replayed across
> reset, and ice_fdir_replay_flows() uses hw_prof without checking
> ice_flow_add_prof().

[Severity: Low]
Does this understate the VF side of the use-after-free? Before this
patch, the VF part did not seem to need a rebuild failure, a resume or a
driver unload. Any PFR, CORER, GLOBR or EMPR reset with VF Flow Director
rules installed looks like enough to trigger it:

ice_prepare_for_reset()
  ice_clear_hw_tbls()
    ice_free_flow_profs()
      frees every ice_flow_prof and ice_flow_entry on
      hw->fl_profs[ICE_BLK_FD], including the entries referenced by
      vf->fdir.fdir_prof[flow]->entry_h[][]

ice_do_reset() or ice_reset_subtask()
  ice_rebuild()
  ice_reset_all_vfs()
    ice_vf_fdir_exit()
      ice_vc_fdir_rem_prof_all()
        ice_vc_fdir_rem_prof()
          ice_flow_rem_entry(hw, ICE_BLK_FD, vf_prof->entry_h[i][tun])

ice_flow_rem_entry() then reads entry->prof from the freed entry. It
also calls list_del() and devm_kfree() on it a second time.

The new ice_vc_fdir_free_prof_all() call in ice_prepare_for_reset() is
what fixes this common path. The message presents it as an extra found
by code inspection.

Could the commit message describe the VF trigger? Would a Fixes: tag for
the commit that added VF Flow Director support also make sense? The
current tag only points at the PF Flow Director init commit.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index 8805f0efe9773..38d7aea103ee6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c

[ ... ]

> @@ -431,16 +453,25 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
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
> +				continue;
> +			}

[Severity: Medium]
If ice_flow_add_prof() fails here, can the Flow Director state for this
flow get stuck? For example, ice_flow_add_prof_sync() can return -ENOSPC
or -ENOMEM.

ice_fdir_clear_flow_handles() zeroed entry_h[] and set prof_id[] to all
0xff. It left prof->fdir_seg[tun] and prof->cnt unchanged. After this
continue, software still holds a segment for a profile that no longer
exists in hardware.

A later ethtool -N with the same input set goes through:

ice_add_ntuple_ethtool()
  ice_cfg_fdir_xtrct_seq()
    ice_fdir_set_hw_fltr_rule()

That function finds the leftover segment:

ice_fdir_set_hw_fltr_rule() {
    ...
	old_seg = hw_prof->fdir_seg[tun];
	if (old_seg) {
		...
		if (!memcmp(old_seg, seg, sizeof(*seg)))
			return -EEXIST;
    ...
}

ice_cfg_fdir_xtrct_seq() then turns that into success:

	if (ret == -EEXIST) {
		/* Rule already exists, free memory and count as success */
		ret = 0;

The filter is added to the SW list and programmed through the control
VSI. However, no HW flow profile or entry backs it for this flow type,
so it would never match. Filters that ice_fdir_replay_fltrs() replays
for that flow seem to end up the same way.

Nothing appears to re-create the profile until the input set changes,
which is only allowed once fdir_fltr_cnt[flow] is 0, or until ntuple is
turned off and on again.

The ice_flow_add_entry() failure branch later in this loop seems to have
the same problem. Both are an improvement over the old code, which used
an uninitialized hw_prof.

Would clearing prof->fdir_seg[tun], or calling ice_fdir_rem_flow() for
this flow on replay failure, let a later add re-create the profile?

[ ... ]

> @@ -1636,20 +1666,27 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi)
>   * ice_vsi_manage_fdir - turn on/off flow director
>   * @vsi: the VSI being changed
>   * @ena: boolean value indicating if this is an enable or disable request
> + *
> + * Return: 0 on success, negative errno on failure.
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
The new kernel-doc says this returns a negative errno on failure. Should
the result of ice_fdir_create_dflt_rules() be passed back here?

Through ice_create_init_fdir_rule(), ice_fdir_create_dflt_rules() can
fail with -EOPNOTSUPP, -ENOMEM or -EINVAL. ice_init_fdir() treats that
failure as fatal and calls ice_fdir_release_flows().

In this branch ret stays 0, so on enable the only error ice_set_features()
can see is -EBUSY:

ice_set_features() {
    ...
		ret = ice_vsi_manage_fdir(vsi, ena);
		if (ret)
			return ret;
		ena ? ice_init_arfs(vsi) : ice_clear_arfs(vsi);
    ...
}

A failed default rule setup therefore looks like success, with
ICE_FLAG_FD_ENA set and profiles only partly created. The runtime
behavior is the same as the old void version. The documented return
contract now says otherwise, though.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203035320.187412-1-aaron.ma%40canonical.com
